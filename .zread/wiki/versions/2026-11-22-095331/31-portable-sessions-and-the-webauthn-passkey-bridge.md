This page covers two capabilities that make an embedded WebView behave less like a rendering surface and more like a **stateful identity agent**: the portable session layer that lets a webview authenticate once and be restored months later at a named site, and the WebAuthn/passkey bridge that lets a page inside a WKWebView run a real platform ceremony even though WebKit's own in-page mediation is unusable for entitled custom-browser apps. Both are *intelligence-tier* features rather than platform ports: one is pure Dart over existing platform channels, the other is a JS-shim-over-native-bridge construct that deliberately routes around the platform WebView's own API. The through-line is that neither trusts the host WebView to manage identity state — sessions are externalised into a portable store, and ceremonies are lifted out of WebKit and into `ASAuthorizationController`.

Sources: [spec.md](specs/014-portable-sessions/spec.md#L1-L20), [spec.md](specs/015-webauthn-passkey-bridge/spec.md#L1-L28)

## Why Both Features Bypass the Platform WebView

The two features start from the same architectural premise and reach opposite conclusions about where state should live. Portable sessions treat the WebView's cookie jar and `localStorage` as *disposable caches* — the authoritative session lives in a `SessionPort` and is re-hydrated on demand, which is what makes named multi-account profiles possible and survives app restarts. The passkey bridge treats WebKit's WebAuthn mediation as *unfixable* and reimplements the ceremony surface in JS + Swift, because `ASCAgent` dies with `AuthorizationError Code=1` roughly 2 ms after logging "Allowing request from web browser." and never presents a sheet for an entitled custom-browser host app.

```mermaid
graph TB
    subgraph Dart["Main plugin package (pure Dart)"]
        WS["WebViewSessions<br/>save / load / list / delete"]
        CM["CookieManager<br/>getCookies / setCookie / deleteAllCookies"]
        EV["evaluateJavascript<br/>localStorage seam"]
    end
    subgraph Port["zuraffa_session"]
        SP["SessionPort"]
        PS["PortableSession<br/>CookieEntry / StorageEntry"]
        FSS["FileSessionStore"]
    end
    subgraph Page["Injected page surface"]
        SHIM["PasskeysJS shim<br/>navigator.credentials.*"]
    end
    subgraph Native["Apple native packages"]
        PB["PasskeyBridge.swift<br/>ASAuthorizationController"]
        CC["PasskeyCallerContext<br/>frameInfo.securityOrigin"]
    end

    WS --> CM
    WS --> EV
    WS --> SP
    SP --- PS
    FSS -.implements.-> SP
    SHIM -->|"callHandler('PasskeyBridge')"| PB
    PB --> CC
```

Read the diagram as two independent stacks that share only the WebView instance: the left column is platform-agnostic Dart persistence, the right column is Apple-only native ceremony handling. There is no code path connecting them — a portable session captures cookies and `localStorage`, not credentials, and the passkey bridge never touches the session store.

Sources: [webview_sessions.dart](zikzak_inappwebview/lib/src/webview_sessions/webview_sessions.dart#L42-L77), [spec.md](specs/015-webauthn-passkey-bridge/spec.md#L29-L44)

## Portable Sessions: the `WebViewSessions` Controller

`WebViewSessions` is the entire feature surface: four methods (`save`, `load`, `list`, `delete`) plus three pure statics (`toCookieEntry`, `harvestLocalStorage`, `applyLocalStorage`) and one origin helper. It lives in the federated main package because cookies and storage already travel over platform channels, so no per-platform implementation is required — this is the cheapest kind of cross-platform feature in the monorepo. Persistence is delegated wholesale to an injected `SessionPort` from `zuraffa_session`; the package defines no session format of its own, which is the single most important design constraint in the spec (FR-002).

The constructor deliberately carries three seams beyond the port itself: `cookieManager`, `evaluateJavascript`, and `clock`. Each exists because the corresponding production dependency is either a platform-channel object or wall-clock time, and both are untestable in a pure-Dart suite. In production `evaluateJavascript` is derived lazily from the `InAppWebViewController` passed to `save`/`load`; under test a closure stands in, and the controller argument can be `null`.

Sources: [webview_sessions.dart](zikzak_inappwebview/lib/src/webview_sessions/webview_sessions.dart#L46-L123), [plan.md](specs/014-portable-sessions/plan.md#L9-L38)

### Harvest and restore mechanics

Saving harvests cookies through `CookieManager.getCookies(url:)` and reads the page's storage with a single `JSON.stringify(window.localStorage)` evaluation, then stamps everything into a `PortableSession` whose origin is the URL's origin and whose timestamps come from the injected clock. Restoring is where the interesting semantics live: `load` returns `false` for an unknown session id, returns `false` again when the saved origin does not match the destination URL, and — only after both checks pass — **clears the destination origin's cookies and localStorage before applying anything**. That clearing step is what makes sequential A-then-B restore leak-free; without it, session B would inherit A's orphaned entries at the same origin.

Storage re-application uses one `setItem` call per key with `jsonEncode`-escaped key and value, rather than one concatenated script. The comment is explicit that this avoids the escaping pitfalls of a single blob, and the cost is negligible because localStorage maps in this use case are small.

| Operation | Mechanism | Failure mode |
|---|---|---|
| Cookie harvest | `CookieManager.getCookies(url:)` | platform error propagates |
| Storage harvest | `JSON.stringify(window.localStorage)` via evaluator | evaluation error propagates; empty/non-Map yields `[]` |
| Cookie restore | `CookieManager.setCookie` per entry | platform error propagates |
| Storage restore | one `localStorage.setItem(k,v)` per entry | evaluation error propagates |
| Missing session | `port.load` returns null | returns `false`, never throws |
| Origin mismatch | `session.origin != _originOf(url)` | returns `false` before clearing or applying |

Sources: [webview_sessions.dart](zikzak_inappwebview/lib/src/webview_sessions/webview_sessions.dart#L88-L176), [webview_sessions.dart](zikzak_inappwebview/lib/src/webview_sessions/webview_sessions.dart#L203-L246)

### Cookie mapping fidelity

The plugin's `Cookie` entity carries a `dynamic` value and nullable optionals; `CookieEntry` in the portable format is plain JSON-friendly data. `toCookieEntry` therefore coerces the value with `toString()`, defaults a null domain to `''` and a null path to `/`, and collapses null `isSecure`/`isHttpOnly` to `false`. The reverse direction is not a static function — it is inlined in `load`, which maps `expiresAt` back onto `expiresDate` and substitutes `null` for an empty domain. The asymmetry matters when reading the code: cookie fidelity is lossy exactly at the points where the two models disagree about nullability, and nothing else.

Sources: [webview_sessions.dart](zikzak_inappwebview/lib/src/webview_sessions/webview_sessions.dart#L186-L201), [webview_sessions.dart](zikzak_inappwebview/lib/src/webview_sessions/webview_sessions.dart#L156-L167)

## Testing Portable Sessions Without a WebView

The test strategy is the most instructive part of the feature, because `InAppWebViewController` is a hard type that cannot be faked. Rather than mocking a final class, the design pushes the controller-dependent logic into *evaluator closures* — which is precisely the shape `evaluateJavascript` already has — and unit-tests those directly. The suite then composes the public `save`/`load` path over a real `FileSessionStore` in a temp directory plus two hand-written fakes: `_FakeCookiePlatform extends PlatformCookieManager` (scripted cookies, recorded `setCookie` and `deleteAllCookies` calls) and `_Eval` (returns scripted localStorage JSON for the harvest script, records every script for assertion).

The resulting groups map one-to-one onto the spec's behaviours: cookie mapping, localStorage harvest/apply, port round-trip, load semantics, public save/load, port injection with a second `_InMemoryPort implements SessionPort`, save-overwrite, empty-cookies load, sequential A-then-B isolation, origin-mismatch rejection, and clock injection. The isolation and origin-mismatch tests are the strongest: the former asserts that A's `setItem` script is absent after B loads, the latter asserts that *no* cookies were set *and* `deleteAllCookies` was never called, proving the guard runs before any mutation.

Sources: [webview_sessions_test.dart](zikzak_inappwebview/test/webview_sessions_test.dart#L1-L79), [webview_sessions_test.dart](zikzak_inappwebview/test/webview_sessions_test.dart#L522-L695), [webview_sessions_test.dart](zikzak_inappwebview/test/webview_sessions_test.dart#L726-L808)

## The WebAuthn/Passkey Bridge: Three-Layer Anatomy

The bridge is best understood as three layers with strictly separated responsibilities, connected by a single JSON-ish protocol. The **shim** (JavaScript, injected as a `WKUserScript` at document start in every frame) overrides `navigator.credentials.create`/`get` for `publicKey` options only, normalises `rpId`, encodes `ArrayBuffer`s as `{"$b64url": "..."}` markers, and reconstructs a spec-shaped `PublicKeyCredential` from the native reply. The **bridge** (Swift) maps options onto `ASAuthorization*` provider requests, runs one `ASAuthorizationController`, and serialises the result back as base64url. The **wiring** in `InAppWebView.swift` registers the message handler, resolves the trusted caller context, and gates the whole thing at creation time.

Every native call resolves with either `{"ok": true, "credential": {...}}` / `{"ok": true, "available": Bool}` or `{"ok": false, "error": {"name": ..., "message": ...}}`. The shim converts the error shape into a real `DOMException`, which is what preserves the WebAuthn error-name contract that relying parties branch on.

Sources: [PasskeyBridge.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/PasskeyBridge.swift#L8-L57), [passkeys_js_source.dart](zikzak_inappwebview_platform_interface/lib/src/web_authentication/passkeys_js_source.dart#L1-L52)

```mermaid
sequenceDiagram
    participant RP as Relying party (page or iframe)
    participant Shim as PasskeysJS shim
    participant WK as WKScriptMessage
    participant Bridge as PasskeyBridge.swift
    participant ASC as ASAuthorizationController

    RP->>Shim: navigator.credentials.get({publicKey})
    Shim->>Shim: rpId normalize + registrable-suffix check
    Shim->>Shim: encodeBinary → $b64url markers
    Shim->>WK: postMessage({method:"get", options})
    WK->>Bridge: handleCall(argsJson, caller)
    Bridge->>Bridge: beginCeremony (headless / window / single-flight)
    Bridge->>ASC: platform + security-key requests
    ASC-->>Bridge: credential or NSError
    Bridge-->>WK: {ok:true, credential} or {ok:false, error}
    WK-->>Shim: reply in the sending frame
    Shim->>Shim: buildCredential + toJSON
    Shim-->>RP: PublicKeyCredential-shaped object
```

Sources: [passkeys_js_source.dart](zikzak_inappwebview_platform_interface/lib/src/web_authentication/passkeys_js_source.dart#L226-L256), [PasskeyBridge.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/PasskeyBridge.swift#L66-L109), [PasskeyBridge.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/PasskeyBridge.swift#L551-L564)

## Single-Sourcing the Shim Across Two Native Packages

Because the shim is a security- and correctness-critical surface that must behave identically on iOS and macOS, it is **generated**, not copied. The canonical body lives in the platform interface as `passkeysJsSource`, and `scripts/generate_passkeys_shim.sh` renders both native `PluginScriptsJS/PasskeysJS.swift` files from it. The generator has two named placeholders — `$javascriptBridgeName` (rendered to Swift interpolation of `JAVASCRIPT_BRIDGE_NAME`) and `__PK_TELEMETRY_ENABLED__` (rendered to `PasskeyBridge.telemetryEnabled`, since JS cannot read a Swift static) — and it performs backslash escaping *before* placeholder substitution so that `\(` in the emitted Swift stays single-backslashed and compiles.

Drift is enforced by a source-contract test rather than by convention: the iOS suite extracts all three bodies, normalises the placeholder spellings and the escaped-backslash difference, and asserts byte equality. A hand-edited Swift copy goes red without regenerating. This is the same pattern the rest of the repo uses for Swift behaviour it cannot execute in `flutter test` — see [Testing Strategy: Behavioral Tests, Hand-Written Fakes, and Concurrency Caps](32-testing-strategy-behavioral-tests-hand-written-fakes-and-concurrency-caps).

Sources: [generate_passkeys_shim.sh](scripts/generate_passkeys_shim.sh#L1-L40), [passkeys_js_source.dart](zikzak_inappwebview_platform_interface/lib/src/web_authentication/passkeys_js_source.dart#L1-L15), [passkey_bridge_test.dart](zikzak_inappwebview_ios/test/passkey_bridge_test.dart#L425-L500)

## Trusting the Frame, Not the Page: Origin Correctness

The subtlest correctness work in the bridge concerns *which origin gets signed*. A WebAuthn ceremony signs the origin of the frame that called `navigator.credentials`, and Apple's app-context provider request derives that origin from the relying-party identifier instead — so an RP loaded in a cross-origin iframe (App Store Connect's `idmsa.apple.com` widget) signed `https://apple.com` and the server rejected the assertion. The fix has three independent parts.

First, `PasskeyCallerContext` derives the origin from `WKScriptMessage.frameInfo.securityOrigin` — WebKit's own view of the frame — and never from a value the page supplies. It renders the origin in RFC 6454 form, omitting default ports and re-bracketing IPv6 literals so a `WKSecurityOrigin` and a parsed `URL` serialise identically. Second, the shim performs a spec-mandated `SecurityError` check that `rpId` is a registrable suffix of `location.hostname` *before* any user gesture is spent. Third, when the caller context is unavailable (below macOS 13.5 / iOS 17.4, or a `file://` frame with no security origin), the bridge falls back to the app-context request and **logs the fallback** rather than failing silently, because that fallback is the defect signature.

There is also a swizzle: `PasskeyClientDataJSONFixer` replaces `ASPublicKeyCredentialClientData.jsonForOperationType:` at the ObjC runtime because macOS never emits `topOrigin` even when the object carries one, and Chromium's `CollectedClientData` contract requires it for cross-origin ceremonies. The replacement calls Apple's original IMP, reads `topOrigin` via KVC behind a `responds(to:)` guard, and inserts the field into Apple's own emitted bytes immediately after `"crossOrigin":true` — string insertion rather than a dictionary rebuild, because a `JSONSerialization` round-trip randomises key order and App Store Connect's validator rejected a `clientDataJSON` whose `challenge` had moved to the end.

Sources: [PasskeyCallerContext.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/PasskeyCallerContext.swift#L1-L71), [PasskeyCallerContext.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/PasskeyCallerContext.swift#L93-L132), [passkeys_js_source.dart](zikzak_inappwebview_platform_interface/lib/src/web_authentication/passkeys_js_source.dart#L226-L243), [PasskeyBridge.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/PasskeyBridge.swift#L713-L869)

## Reply-Capable Dispatch: Why the Handler Registration Overload Matters

macOS registers `PasskeyBridge` through the **reply-capable** `addScriptMessageHandler(_:contentWorld:name:)` overload, and the wrapper class `WeakReplyScriptMessageHandler` conforms *only* to `WKScriptMessageHandlerWithReply`. Both details are load-bearing. The legacy `callHandler` reply is a main-frame `evaluateJavaScript`, which can never resolve a promise a cross-origin iframe registered — the iframe's promise hangs until the RP's own timeout, which the page reports as a generic "browser needs to be updated" banner. And if the wrapper also conformed to the plain `WKScriptMessageHandler`, Swift would resolve the plain overload at the call site, WebKit would register it as plain, `postMessage` would resolve `undefined`, and the shim would read that as a failed ceremony. The corresponding shim-side `bridgeCall` prefers `window.webkit.messageHandlers['PasskeyBridge'].postMessage` and only falls back to the Dart `callHandler` channel when the direct handler is absent.

Every reply path settles the page: a body-deserialisation failure answers with a `SecurityError` result, a disarmed bridge answers with `NotAllowedError` instead of dropping the reply, and the plain script-message entry point resolves the `_callHandlerID` promise explicitly. The design intent recorded in the tests is that a page's `postMessage` promise is never left pending.

Sources: [WeakReplyScriptMessageHandler.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/WeakReplyScriptMessageHandler.swift#L1-L37), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L418-L433), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L2672-L2723), [passkeys_js_source.dart](zikzak_inappwebview_platform_interface/lib/src/web_authentication/passkeys_js_source.dart#L20-L36)

## Arming, Opting Out, and Failing Fast

The bridge is armed at WebView creation time from the raw creation settings map: `passkeyBridgeEnabled` (default `true`) AND `webAuthenticationSupport != NONE`. The arming decision gates both the shim injection and the bridge construction, and it cannot be changed later because the shim rides the immutable `WKWebViewConfiguration` — a runtime change is surfaced as a native warning rather than silently dropped. iOS needs one extra bit: its native `webAuthenticationSupport` default is already `NONE` (the honest read-back of issue #352), so the settings class records `webAuthenticationSupportExplicitlyRequested` during `parse()` and only an *explicitly requested* `NONE` disarms.

Failure modes are specified per cause rather than collapsed into one error. Headless webviews fail fast with `NotAllowedError` — detected by `isHeadlessOffscreen` on macOS and by a `HeadlessInAppWebViewManager` registry walk on iOS, because an iOS headless webview lives in a real off-screen `UIWindow` so `window == nil` cannot detect it. A second concurrent ceremony gets `NotAllowedError` (a second `performRequests` would fail with `ASAuthorizationError` 1004). Every `ASAuthorizationError` surface — user cancel, timeout, no credentials, not interactive — maps to `NotAllowedError` per the WebAuthn contract, with the underlying message preserved for debugging. Malformed options map to `TypeError`, a URL-shaped `rpId` to `SecurityError`. On dispose, the outstanding ceremony is cancelled and the bridge dropped so the webview is not retained by a dangling controller.

| Condition | Detection | Surfaced error |
|---|---|---|
| Headless webview | `isHeadlessOffscreen` (macOS) / headless registry (iOS) | `NotAllowedError` |
| No window to anchor the sheet | `webView.window == nil` | `NotAllowedError` |
| Ceremony already running | `controller != nil` | `NotAllowedError` |
| No provider for the options | empty request list | `NotAllowedError` |
| User cancel / timeout / no credentials | `ASAuthorizationError` | `NotAllowedError` |
| Malformed payload or missing fields | option parsers | `TypeError` |
| `rp.id` is a URL, or outside caller origin | parsers / shim suffix check | `SecurityError` |
| Aborted `options.signal` | shim `signal.aborted` / `abort` event | `AbortError` |
| Bridge disarmed at creation | handler reply path | `NotAllowedError` |

Sources: [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L368-L398), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L717-L730), [InAppWebViewSettings.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebViewSettings.swift#L102-L110), [PasskeyBridge.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/PasskeyBridge.swift#L529-L549), [PasskeyBridge.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/PasskeyBridge.swift#L94-L128), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L873-L876)

## Platform Divergence Between the Two Apple Bridges

The iOS port is not a copy of the macOS one, and the differences are all consequences of the platform floor and the window model. Availability guards are measured from the SDK headers against the iOS 15.0 package floor: provider and request classes run unguarded at 15.0, `ASAuthorizationController.cancel()` sits behind iOS 16.0, and platform-registration `excludedCredentials` plus security-key `residentKeyPreference` behind iOS 17.4 (macOS 13.5 / 14.4 respectively). Popup children on iOS share the opener's `userContentController`, so their bridge is resolved from the `_windowId` they post through rather than by constructing a new one.

The `isUvPaa` availability static also diverges in substance, not just in numbers. On macOS it is a *capability* probe answered from the device's actual passkey configuration (macOS 26.2's `isDeviceConfiguredForPasskeys`, resolved through the ObjC runtime because the package compiles against older SDKs, falling back to `LAContext.canEvaluatePolicy(.deviceOwnerAuthentication)`), and it deliberately does **not** consult window presence — an earlier window check made every hidden tab advertise "no platform authenticator" and triggered App Store Connect's red warning. On iOS the static is still a presentation check (`window != nil` plus not-headless), with the consent-manager probe recorded as follow-up work pending on-device measurement.

| Aspect | macOS | iOS |
|---|---|---|
| Package floor for provider/request classes | macOS 13.0 | iOS 15.0 |
| Client-data (browser request) API | macOS 13.5 | iOS 17.4 |
| `ASAuthorizationController.cancel()` | macOS 13.0 | iOS 16.0 |
| `residentKeyPreference` | macOS 14.4 (security-key request only) | iOS 17.4 |
| Headless detection | `isHeadlessOffscreen` | `HeadlessInAppWebViewManager` registry walk |
| Popup routing | own configuration | resolved via `_windowId`, shares opener's controller |
| `isUvPaa` semantics | device capability (26.2 manager, LAContext floor) | presentation + not-headless |

Sources: [spec.md](specs/016-ios-passkey-bridge/spec.md#L52-L66), [PasskeyBridge.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/PasskeyBridge.swift#L94-L128), [PasskeyBridge.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/PasskeyBridge.swift#L129-L177), [CHANGELOG.md](zikzak_inappwebview/CHANGELOG.md#L27-L41)

## Observability: One Gate, Two Channels

Diagnostics are gated behind a single environment-variable check (`ZURAFFA_PASSKEY_DEBUG=1` or `ZIKZAK_PASSKEY_DEBUG=1`), read once into `PasskeyBridge.telemetryEnabled` and interpolated into the shim by the generator so that the page-side and native-side gates cannot disagree. When enabled, the shim adds three things: a `telemetry()` fire-and-forget bridge method (never `console`, because Apple's widget bundle no-ops `console.*` in production), a `fetch`/`XMLHttpRequest` wrapper that logs RP authentication round-trips from inside the frame that made them (the app's network capture and CDP do not mirror subframe traffic), and resolve/reject traces including the exact `toJSON()` bytes the relying party receives. The bridge mirrors this with `pkCompletion` wrapping so every error result is logged, and `logClientData` decoding the `clientDataJSON` macOS stamped so an origin mismatch on the hybrid/caBLE leg is observable rather than inferred.

Sources: [PasskeyBridge.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/PasskeyBridge.swift#L31-L49), [PasskeyBridge.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/PasskeyBridge.swift#L111-L125), [passkeys_js_source.dart](zikzak_inappwebview_platform_interface/lib/src/web_authentication/passkeys_js_source.dart#L38-L52), [passkeys_js_source.dart](zikzak_inappwebview_platform_interface/lib/src/web_authentication/passkeys_js_source.dart#L156-L218)

## Configuration Surface and Honest Diagnostics

Two settings govern these features, and both are documented in the platform interface against measured behaviour rather than intent. `passkeyBridgeEnabled` (default `true`) is the consumer opt-out for automation hosts and lean embeds that want zero interception; an explicitly requested `webAuthenticationSupport == NONE` disarms the bridge too. `webAuthenticationSupport` itself carries a per-value support matrix stating that `FOR_APP` and `FOR_BROWSER` are **never applied** on iOS or macOS — the symbol is absent from every WebKit header — and that such a WebView therefore reads back as `NONE`, meaning "no passkeys enabled via this setting", not "the requested level was applied". Android is the only platform where the non-`NONE` levels reach a real API, via `WebSettingsCompat.setWebAuthenticationSupport` behind a `WebViewFeature.WEB_AUTHENTICATION` check that logs when the installed WebView cannot support it.

The macOS `FOR_BROWSER` creation-time warning was rewritten (spec 016, follow-up B1) because the old text pointed integrators at the Associated Domains / AASA dead end; it now states that in-page ceremonies ride the unconditional bridge and the WebKit setting is diagnostic-only on macOS. This matters for integrators: **on Apple platforms the ceremony is gated by the host app's `webcredentials` associated-domain entitlement plus a reachable `apple-app-site-association`, not by any WebView setting** — a fact the project records as a hard-won insight covering 301-redirect and GitHub Pages `.well-known/` traps.

Sources: [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L1037-L1049), [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L565-L608), [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L774-L796), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L255-L266), [INSIGHTS.md](INSIGHTS.md#L32-L45)

## Verifying a Ceremony Locally

The example app ships a passkey harness for manual verification: `example/passkey_demo/index.html` is a self-contained relying-party page (probe of origin/`rpId`/secure context/`PublicKeyCredential` presence/`isUvPaa`/conditional mediation, then create and sign-in buttons), and `passkey_demo/server.dart` serves it alongside a generated AASA at both `/.well-known/apple-app-site-association` and the legacy path so the local origin has an association the host app can validate. The Flutter screen `passkey_example.screen.dart` loads the page in an `InAppWebView`, registers a `passkeyEvent` JS handler, and renders the page's own verdicts as a coloured log — which matters because on macOS the OS can refuse the ceremony before any sheet appears, leaving the caught `DOMException` as the only signal. The URL is injected with `--dart-define=PASSKEY_URL=...` so the same screen can point at a TLS-terminating tunnel for a real ceremony.

Sources: [passkey_example.screen.dart](zikzak_inappwebview/example/lib/passkey_example.screen.dart#L1-L58), [passkey_example.screen.dart](zikzak_inappwebview/example/lib/passkey_example.screen.dart#L107-L129), [server.dart](zikzak_inappwebview/example/passkey_demo/server.dart#L1-L19), [index.html](zikzak_inappwebview/example/passkey_demo/index.html#L130-L260)

## Boundaries and Known Debt

Portable sessions deliberately capture **cookies and `localStorage` only** — `sessionStorage`, IndexedDB, and the Cache API are out of scope, and per-instance persistent isolated data stores are tracked separately. The controller's own outstanding debt, recorded honestly in its task list, is the absence of an integration test through a real `InAppWebViewController` (all current tests use the evaluator seam) and a test-first remediation cycle that the verification pass failed.

The passkey bridge carries a different class of debt: the plugin-side evidence is a source-contract suite plus a Swift compile gate, while **ceremony evidence is device-gated and app-side** — webauthn.io registration/authentication, consent-prompt numbers, and Passwords.app visibility cannot be produced in this environment. Two deliberate parity decisions are also recorded rather than hidden: the shim overrides `navigator.credentials` in every frame with no `publickey-credentials-create/get` permissions-policy check (matching the shipped macOS shim, with the `rpId` suffix check binding scope), and conditional mediation (passkey autofill) reports `false` because it is not bridged at all.

Sources: [spec.md](specs/014-portable-sessions/spec.md#L74-L80), [tasks.md](specs/014-portable-sessions/tasks.md#L120-L175), [spec.md](specs/016-ios-passkey-bridge/spec.md#L68-L96), [passkeys_js_source.dart](zikzak_inappwebview_platform_interface/lib/src/web_authentication/passkeys_js_source.dart#L324-L368)

## Where to Go Next

Both features sit on top of infrastructure documented elsewhere. Portable sessions consume `CookieManager` and `evaluateJavascript` from [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings) and [Cookie, Storage, Proxy, Tracing, and Service Worker Managers](20-cookie-storage-proxy-tracing-and-service-worker-managers); the injected-shim mechanism they parallel is described in [JavaScript Bridge: callHandler Round-Trip, User Scripts, and Web Message Channels](19-javascript-bridge-callhandler-round-trip-user-scripts-and-web-message-channels). The passkey bridge's native context belongs with [Apple Platforms in Swift: WKWebView Divergence Between iOS and macOS](22-apple-platforms-in-swift-wkwebview-divergence-between-ios-and-macos), and the source-contract testing approach is shared with [Testing Strategy: Behavioral Tests, Hand-Written Fakes, and Concurrency Caps](32-testing-strategy-behavioral-tests-hand-written-fakes-and-concurrency-caps). For the pool-and-cassette neighbours of portable sessions in the module tier, see [WebView Pool, VCR Cassettes, and Agent Tool Surfaces in the Module Package](30-webview-pool-vcr-cassettes-and-agent-tool-surfaces-in-the-module-package); for the process behind these spec folders, see [Spec-Kit Workflow: Specs, Plans, Tasks, TDD Logs, and Bug Folders](35-spec-kit-workflow-specs-plans-tasks-tdd-logs-and-bug-folders).