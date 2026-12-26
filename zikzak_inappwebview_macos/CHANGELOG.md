## 6.8.2 - 2026-12-26


### Bug Fixes

- [Android/iOS] Blocked custom-scheme navigations (deep links, OAuth callbacks) no longer vanish without an event: when no host policy handles the URL the plugin now fires `onLoadStart` followed by `onReceivedError` for the main frame so the host app learns the navigation was blocked, and Android additionally consults `shouldOverrideUrlLoading` for these URLs, matching iOS (#519).
## 6.8.1 - 2026-12-23


### Bug Fixes

- [iOS] Disposing a headless web view while it is still waiting for a scene no longer lets it be re-attached afterwards (#515, #516): `HeadlessInAppWebView.dispose` detaches the view from `HeadlessWebViewContainer` before teardown, the container now skips any queued view whose web view is already disposed when the scene activates, and a weak `disposedViews` backstop recognizes a view whose web view teardown already removed it from the hierarchy. Re-attaching an invalidated `WKWebView` threw `NSInternalInconsistencyException` from its WebKit/ScreenTime KVO teardown.
## 6.8.0 - 2026-12-15


### Features

- [Tooling] The monorepo now declares its per-package commands in a root `scripts.yaml` for `sip_cli` (#511): `sip run test umbrella`, `sip run analyze all`, `sip run grep_gate`, `sip run ci`, `sip run publish all` and the rest of the pub get / format / codegen / build / docs entries, so there is one canonical command list instead of per-package `cd` invocations. `sip` stays a global CLI because the monorepo has no root pubspec.

### Bug Fixes

- [macOS] Files dropped on the web view are delivered at the drop position with real MIME types taken from `UTType`, falling back to plain input delivery when the cursor position cannot be resolved (#507).
- [macOS] `isElementFullscreenEnabled` is applied to `WKPreferences` when the web view is created, so a page requesting element fullscreen gets the configured behavior from its first load (#502).
## 6.7.1 - 2026-12-05


### Features

- [Windows] The document title callback is wired end to end (#500): `webview_windows` publishes the title only as a single-subscription stream, so the old `getTitle()` opened a second subscription, threw, and `onTitleChanged` was never reached. The platform now caches `currentTitle`, re-reads it after each completed navigation via `refreshDocumentTitle`, and reports it, so the browser pane has a title to show.
- [macOS] Files dropped on the web view are delivered to the page (#490). The Flutter platform-view container is the responder-chain view for an embedded `WKWebView`, which bypasses WebKit's own file-drop path; a `FileDropContainerView` now forwards the dropped URLs as a real `DataTransfer` drop, so `dataTransfer.files` is populated for the page's `dragover`/`drop` handlers.

### Bug Fixes

- [All packages] The shared Flutter floor is back at 3.47.0 (#498), so OpenHarmony consumers (OH 3.47 ≈ upstream 3.50) resolve the federated chain again instead of being rejected by pub before a line compiles. A split floor is impossible, so the 3.50.0 iOS rendering-path minimum (#331) stays enforced by the `build-ios` CI pin and documented in the README. The `resolve-floor` job now also overrides the in-repo `zikzak_webview_windows`, so the gate proves this checkout's declared floor rather than a published artifact's.
- [OHOS] ArkWeb is initialized and mounted before the first navigation (#499), removing an early-navigation race on HarmonyOS.
- [macOS] KVO observers use `#keyPath(WKWebView.<prop>)` instead of string keys (#492), and a large `text`/`html` initial payload is routed through `loadHTMLString` (#480).
- [Docs] In-body links are emitted root-relative under the Starlight base (#485, #487), and the docs site serves a real landing page at `/zikzak_inappwebview/` (#489).
## 6.7.0 - 2026-11-29


### Features

- [macOS] Web Notifications are now wired end to end: a page's `Notification.requestPermission()` resolves through a native permission bridge, notifications are delivered to the macOS notification center, and a user's click on a notification is delivered back to the page as a tap event (#478). The platform interface gains the matching `platformWebNotification` surface (`requestPermission`, delivery, and tap callbacks) with `UnimplementedError` defaults on every other platform.
- [iOS/Android/macOS] The headless live-instance cap is now configurable from Dart instead of being a compile-time native constant (#474). A new process-wide `HeadlessInAppWebView.maxLiveWebViews` getter/setter lets a consumer raise or lower the cap at runtime (values below `1` are rejected, and the cap cannot be changed while a headless view is live); `HeadlessWebViewRegistryConfig.platformDefaults()` and the module-tier `WebViewPoolConfig.platformDefaults()` read the configured cap. iOS/Android recycle the least-recently-used live instance when a create reaches the cap; macOS keeps its full-cap refusal behavior.

### Bug Fixes

- [macOS] Find-in-page is hardened against virtualized and shadow content (#472, #475): the DOM walker descends shadow DOM and same-origin iframes (#1155, #473); an active find query is rescanned after scrolling and when highlights disappear; zero-match navigations and DOM-walk failures now post their counts instead of silently dropping the result mid-walk; and pending find rescans are cancelled when the query is cleared.
- [Android] Cookie and browser code uses only supported APIs (#469): legacy incognito cookie deletion is removed, cookie operations use the API-24-supported surface throughout, and browser `Bundle` collections are read with checked types.
- [Android] Browser activities guard nullable menu list reads, so a missing menu list no longer throws (#470).

### Dependencies

- Took the dependency upgrades the 6.6.0 release left behind (#468).
## 6.6.0 - 2026-11-25


### Features

- [OHOS] A new federated platform package, `zikzak_inappwebview_ohos`, implements the plugin against the system ArkWeb engine on HarmonyOS/OHOS (#463). It uses the same federated wiring as the other platforms (`dartPluginClass: OhosInAppWebViewPlatform`) and ships on its own version line (0.1.0), outside the lockstep 6.x packages; it is not yet listed in the umbrella's `platforms:` map, so a consumer opts in by depending on it directly. Review follow-ups landed in #464 and #465.

### Bug Fixes

- [Linux] The visible `InAppWebView` reads pixels back through an EGL image on the WPEPlatform backend, fixing the DMA-BUF readback path that left the texture stale (#442).
- [iOS] A headless `run()` with no initial load now completes instead of hanging — the run is settled when there is nothing to load (#460).
- [iOS] KVO teardown is idempotent: disposing a webview that was never prepared no longer aborts the app, and the fullscreen state is observed/unobserved through the helper pair (#459).
- [macOS] A live proxy change is now applied to the per-profile cookie/data stores that already exist, not only to stores created afterwards (#461).
- [macOS] The GUI creation-path initial load is dispatched through `makeInitialLoad`, so `initialData`/`initialUrl` are honored on the on-screen path exactly as they already were headless (#425, #458).
- [macOS] The user-script Dart overrides are implemented to match what the Swift side already served, and the open panel honors the `webkitdirectory` attribute and fails fast in headless mode (#458).
- [macOS/iOS] Passkey ceremonies are corrected end to end: iframe ceremonies resolve through the reply-capable `PasskeyBridge` handler (#446, #455); `crossOrigin` is assigned before `topOrigin` in the client data; Apple's `clientDataJSON` key order is preserved by string insertion rather than a dictionary rebuild; hybrid/cable transports map to `bluetooth` for cross-device passkeys; and the shared shim gains a `telemetryEnabled` static (#457).

### Dependencies

- Took the dependency upgrades the 6.5.0 release left behind (#454).
## Unreleased

- [macOS] A proxy change now reaches the per-profile data stores that already exist. `setProxyOverride` stored the resolved configuration in the `profileProxies` registry — read only at data-store CREATION, by the WebView factory — and wrote `WKWebsiteDataStore.default()`. A per-profile WebView owns a custom `WKWebsiteDataStore(forIdentifier:)` created once at WebView init, so editing a profile's proxy in a browser's settings recorded the new route for future stores and never applied it to the store in use; WebKit routes only loads started after the write, so every open tab kept its old route until the profile's WebViews were recreated (backlog arrrrny/zuraffa_browser_backlog#24: "proxy change on a profile is NOT IMMEDIATE AS IT MUST"). The macOS port now mirrors the iOS design of #410: a weak `liveStores` registry populated by `applyProxy(forIdentifier:to:)` — the only place a profile's store is created — rewritten by `setProxyOverride` and by the profile-scoped `clearProxyOverride`, with registry keys canonicalised through the same trim `persistentUUID(from:)` applies. A per-profile set still never stamps its route onto the shared store.
- [macOS] The Dart user-script surface is implemented — `addUserScript`, `addUserScripts`, `removeUserScript`, `removeUserScriptsByGroupName` and `removeAllUserScripts` now override `PlatformInAppWebViewController` instead of inheriting its defaults, which throw `UnimplementedError`. The Swift side has always dispatched all five (`InAppWebView.swift` `case "addUserScript"` / `"removeUserScript"` / `"removeUserScriptsByGroupName"` / `"removeAllUserScripts"`), so every Dart-side call died at the first await while the native capability was already in place — the same shape as the `reloadFromOrigin` gap below. A consumer that injects a document-start script and then replaces or clears it by group (zuraffa_browser's live time-zone switch) silently did nothing, and the failure was invisible: the platform default throws before any channel call, so nothing reached the native side to log (zuraffa_browser#996). The overrides mirror the iOS port's bookkeeping: a `_userScripts` map keyed by injection time makes a repeated `addUserScript` a no-op (the native side would stack it), gives `removeUserScript` the index the native case expects, and lets a group removal clear the tracked entries before it dispatches
- [macOS] A user-script rebuild no longer drops the plugin's own scripts. `WKUserContentController` has no single-script removal, so a removal rebuilds the whole list — and `rebuildUserOnlyScripts()` re-added only the JS bridge, silently discarding the console bridge, the passkeys shim, the print and find-interaction scripts and the web-message scripts along with the group it was asked to remove. Every group removal (`removeUserScriptsByGroupName`, `removeUserScript`, `removeAllUserScripts`) therefore broke console ingestion, passkeys, printing and find-in-page until the next reload. The plugin now tracks what it injects (`pluginUserScripts`) and the rebuild restores that list first, then the Dart-added scripts
- [macOS] Passkey ceremonies started in a cross-origin iframe resolve instead of hanging (#446 follow-up). App Store Connect runs its ceremony inside an `idmsa.apple.com` iframe, and the legacy reply path answered with a main-frame `evaluateJavaScript` — a reply the iframe's `postMessage` promise never sees, so the page waited for the RP's timeout and rendered the generic "browser needs to be updated" banner. `PasskeyBridge` is now registered through the reply-capable `addScriptMessageHandler(_:contentWorld:name:)` overload (macOS 12+), so WebKit resolves the reply in the frame that sent the request. The new reply-capable entry reads `message.body` through the same `#309` defensive deserializer as every other handler, and it answers a `NotAllowedError` when the bridge is disarmed or the body could not be deserialized instead of silently dropping the reply and hanging the page


## 6.5.0 - 2026-11-18

### Features
- `HeadlessWebViewRegistry.acquire` queues registrations FIFO-style when the registry is full of active instances: it parks the caller until `markIdle`/`evict`/`disposeAll` frees a slot (waking waiters in arrival order), bounded by the new `HeadlessWebViewRegistryConfig.slotAcquireTimeout` (default 30s, `Duration.zero` preserves the immediate `track`-style failure). `track` keeps its loud failure; the queue makes "pool is busy" a wait, not a crash.
### Bug Fixes
- A headless WebView create at the live cap now recycles the oldest live instance FIFO instead of failing with `headless_cap_exceeded` (iOS/Android): native instances outlive a Dart hot restart (the dead isolate cannot dispose them), so the cap used to stay saturated and refuse every later create for the rest of the process — HTTP pre-initialization among the casualties.
### Documentation
- The Flutter floor is raised to **3.50.0** (Dart 3.14.0) across all packages: the iOS platform-view "rendering layer confusion" regression is fixed only from Flutter 3.50.0 (#331, upstream `flutter/flutter#193363`). The prior 3.47.0 floor — set by the zuraffa 7.x `meta ^1.19.0` pin (#393) — is superseded; 3.50.0 still satisfies that pin. The `resolve-floor` CI job now pins 3.50.0 and the READMEs document the new minimum.
## 6.4.1 - 2026-11-18


### Bug Fixes

- [Windows] WebView2 cookie operations now share the browser profile: `initializeShared` resolves the requested `userDataFolder` / `browserExecutableFolder` against the one already in use and names both in its `StateError`, and path comparison is null-safe and separator-tolerant (#445). `deleteCookie` reads the cookie back and deletes it under the domain it is actually stored with — a cookie set for `'.example.com'` was stored dotted while `url.host` is `'example.com'`, so the CDP delete matched nothing and the method still answered `true`.
- [Windows] DevTools `Fetch.requestPaused` no longer throws `PlatformException(method_failed)` on a second fetch-enabled load (#443). `isForMainFrame` is derived from the request's `frameId` (resolved once from `Page.getFrameTree`) instead of hardcoded `true`, so subframe navigations report correctly; cancelled navigations no longer leak an auth header into a later navigation; `loadData` no longer fulfils a later navigation with stale HTML; user scripts honour `forMainFrameOnly` / `allowedOriginRules` and are fully removable (`removeUserScripts`, `removeAllUserScripts`, `removeUserScriptsByGroupName`); `addUserScripts` gained rollback.
- [Windows] The main-frame id is resolved from `Page.getFrameTree` rather than approximated by an absent `frameId`, which had inverted `isForMainFrame` for ordinary top-level navigations (#443 follow-up). `callbackController` is resolved lazily and cached; user-script sources are guarded with a block statement instead of an IIFE; DevTools listener registration is tracked in one shared set so a duplicate is impossible on every path.
- [Linux] The visible `InAppWebView` now paints its content through a verified frame path — previously it showed a black or white area while the page was alive (#447). The EGL image import is checked with `glGetError` plus an empty-texture check before a frame is accepted; zero-copy latches off on failure so the pixel path reallocates and fetches pixels from WPE. `ZIKZAK_INAPPWEBVIEW_LINUX_DISABLE_ZERO_COPY=1` forces the pixel path from the first frame. `initialUserScripts` are parsed in the headless `run()`, which had dropped them.
- [iOS] `getUrl` stays `null` on the healthy path: the `MissingPluginException` fallback no longer returns a stale `_cachedUrl` when the native side answers `null` (#444). The URL cache is now documented as best-effort across a channel gap.
- [iOS] `getUrl` tolerates a missing view channel instead of throwing, with the cache consulted only on the exception path.
- [iOS] `hideCloseButton` is now authoritative for the `InAppBrowser` (#439).
- [Android] `InAppBrowserSettings` parses `hideCloseButton` (default `false`), reports it in `toMap`, and resolves the close item's visibility in one writer — `hideDefaultMenuItems` keeps its all-items meaning while `hideCloseButton` hides only the close item (#440).
- [macOS/iOS] Passkey ceremonies sign the web caller origin: both `createCredential` and `getCredential` build browser requests from `ASPublicKeyCredential` client-data (macOS 13.5+, iOS 17.4+) whenever the caller origin is known, so a cross-origin iframe ceremony sends its own origin in `clientDataJSON` instead of the RP origin (#446). The origin comes from `WKScriptMessage.frameInfo.securityOrigin`, never from the page.
- [macOS/iOS] The `host:` label is passed to `bracketed` in both passkey bridges — the fixes round on #448 had called it without the label, breaking the Swift build (#448).
## 6.4.0 - 2026-11-16


### Features

- [Windows] The WebView2 DevTools protocol is now reachable from Dart. `callDevToolsProtocolMethod`, `addDevToolsProtocolEventListener` and `removeDevToolsProtocolEventListener` are implemented against the WebView2 `Fetch` domain, so a consumer can intercept and settle requests (`Fetch.enable`, `Fetch.failRequest`, `Fetch.disable`) with Fetch ownership serialized per webview (#429). They join the platform interface as `UnimplementedError` defaults on every other platform and are exposed on the app-facing `InAppWebViewController`. The native side needs the companion package `zikzak_webview_windows` — see Dependencies.
- [Linux] The package is re-based on **WPE WebKit** and no longer builds against WebKitGTK (#420). Pages render off-screen through the headless `WPEPlatform` backend and are shown as a Flutter texture, with input, resize, HiDPI scaling, IME, popups, context menus and cookies handled by the plugin. The runtime requirement is now WPE WebKit 2.50+ (`wpe-webkit-2.0`, `wpe-platform-2.0`, `wpe-platform-headless-2.0`, `wpe-1.0`) plus CMake 3.12+, and a non-system WPE prefix works through `*_LINK_LIBRARIES`. A new `tool/wire_parity` harness pins the Dart↔native enum and settings wire format so the two halves cannot drift.

### Bug Fixes

- [macOS] `createPDF` failures are no longer silent: the native error is logged through `os_log` (with the correct privacy interpolation) and surfaced as a typed `FlutterError` carrying its failure code as a named constant, instead of failing invisibly to the Dart caller (zuraffa_browser#970).
- [macOS] `isUvPaa` is answered from the platform capability rather than from window presence, so the availability static is decoupled from the window and a headless webview reports the same answer as an on-screen one (#422); it is also derived from the device's actual passkey configuration instead of Touch ID enrolment (#427, consumer pin over #425).
- [macOS] `isDeviceConfiguredForPasskeys` resolves through the ObjC runtime, so it works on SDKs older than 26.2 instead of failing against a missing symbol (#427).
- [macOS] `injectCSSFileFromAsset` / `injectJavascriptFileFromAsset` are implemented on the macOS controller — they threw `UnimplementedError` — with a missing-asset error-path test to match (#419, #424); the `inject*` overrides are also ported into `MacOSInAppWebViewController` (#416).
- [iOS] The proxy profile registry is applied at data-store creation and `profileId` is forwarded, so per-profile proxy settings take effect instead of being dropped (#410).
- [iOS] `WKUIDelegate.runOpenPanelWith` is implemented with `NSOpenPanel`, so `<input type="file">` opens a file chooser (#408).
- [Linux] Stale frames from destroyed EGL images no longer render, native info logs are gated by the debug-logging setting, and dialog lifetime plus the custom-scheme registry were fixed in review of the WPE port (#420).

### Dependencies

- `zuraffa_session` moves to `^7.5.0`, the current release of the zuraffa family (`zuraffa` and `zuraffa_session` are both at 7.5.0), and the dev-only module lock is refreshed to match. The `SessionPort` / `PortableSession` contract this package codes against is unchanged across the 7.x line, so this is a version-line move rather than an API break (#421).
- **New dependency: `zikzak_webview_windows` 0.5.0** — a BSD-3 fork of `webview_windows` 0.4.0 (Niklas Schulze, `jnschulze/flutter-webview-windows` at `ba0940e`), renamed and published by this project because the WebView2 DevTools protocol API is in no hosted `webview_windows` release (upstream PR #334 is still open). `zikzak_inappwebview_windows` now depends on it by hosted constraint instead of a git `dependency_overrides` entry, so consumers resolve a real package instead of a facade that could not compile. The fork carries its own version line (0.5.0, not the lockstep 6.x) and is published by `scripts/publish_windows_fork.sh` before the rest of the fleet.

### Docs

- `CONTRIBUTING.md` and the pull-request template now state that maintainer edits are allowed on PRs, so an external contribution can be fixed up in place instead of bounced back (#436).
- README title and badges refreshed, and the requirements table corrected: Flutter 3.47.0+ (was 3.10.0+) and Linux WPE WebKit 2.50+ (was WebKitGTK 2.40+).

### CI

- Linux native runners are bootstrapped against a pinned Flutter source, so the WPE port is compiled and exercised in CI rather than only analyzed (#420).
- `build-ios` drops the retired `macos-14` runner and is now `macos-15`-only (#412).

### Internal

- Every fix above is guarded by host-runnable tests, including the 568-line WebView2 DevTools suite (`in_app_webview_windows_devtools_test.dart`) and the Linux `wire_parity` harness. Swift changes remain gated by `build-ios` / `build-macos`; the Windows native side of `zikzak_webview_windows` is compiled by neither — see "The `zikzak_webview_windows` fork" in `AGENTS.md`.
## Unreleased

- [macOS] `createPdf` no longer swallows native render failures. A failed `WKWebView.createPDF` logs the full `NSError` to the unified log and answers the Dart caller with a typed `PlatformException(code: createPdfFailed)` whose `details` carry the NSError's `domain` and `code`; `null` is returned only on the unsupported-platform path (macOS < 11), so "unsupported platform" and "render failure" are distinguishable again (#431)

## 6.3.4 - 2026-11-01

* fix: address review comments on #406

## 6.3.3 - 2026-10-31


### Bug Fixes

- [Linux] The headless WebView is no longer dead on arrival. `LinuxHeadlessInAppWebView` never overrode `PlatformHeadlessInAppWebView.id`, so `run()` threw `UnimplementedError: id is not implemented on the current platform` inside `_init()` before any channel call — every published `zikzak_inappwebview_linux` version (4.10.0 → 6.3.2) carries the gap, so no downgrade helps. The macOS port assigns `IdGenerator.generate()` in its constructor; the Linux port now mirrors that, so the generated id backs the per-instance method channels, the `id` arg on the shared `run`/`dispose` channel calls, and `webViewController` creation. `dispose`/`setSize`/`getSize` were already safe (they guard on `_running` and never touch `id` directly) (#405)
- [Android] `WebViewCompat.addDocumentStartJavaScript` is no longer called unguarded on release cold starts, and `dispose()` no longer wipes the app-wide WebView cache (#399, PR #399). All four call sites are wrapped in `try/catch (RuntimeException)` with a log and the script left unregistered so a later add retries — `UserContentController.updateContentWorldsCreatorScript()` (releasing `contentWorldsCreatorScript = null`), `addUserOnlyScript()`, `addPluginScript()` (both leaving the script out of `scriptHandlerMap`), and the deferred-registration `Runnable` posted from the `InAppWebView` constructor, where an uncaught throw takes down the main thread. `RuntimeException` is what Chromium's browser process throws before it finishes starting ("Must be started before we block!", upstream #2843/#2849, prior art #2844). Separately, the `clearCache(true)` call removed from `InAppWebView.dispose()` was wiping the per-application HTTP disk cache shared by every other WebView in the app — including for each short-lived headless WebView; `clearHistory()` stays, and explicit clearing remains available via `clearAllCache()`
- [iOS] No private UIKit class names ship in the binary anymore — the fullscreen-window detection is ported from upstream v6.2.0-beta.3 (PR #402). Apps embedding the plugin were rejected under App Review Guideline 2.5.1 for `NSClassFromString`-ing `PGHostedWindow`. `isVideoPlayerWindow` becomes `isFullscreenMediaWindow`, qualifying a window only when it shares the web view's `windowScene`, covers ≥90% of the screen's width and height, has `windowLevel >= .normal`, and its class name (plain `NSStringFromClass`, no `NSClassFromString`) is not Keyboard / TextEffects / Alert / StatusBar / Accessibility. The `windowLevel` requirement also skips the headless host window (level `normal - 1`), so a headless run no longer surfaces as `onEnterFullscreen`. `WKWebView.fullscreenState` KVO (iOS 16+) replaces the dead 15.0 branch, and enter/exit double-fire guards plus `fullscreenWindow` tracking match the upstream behavior; keyboard/alert/text-effects windows still produce no events
- [iOS] The `createWebViewWith` popup fallback now goes through the navigation policy (PR #403). `loadUrl(urlRequest:allowingReadAccessTo:)` gained an `overridingNavigationPolicy` argument; the Dart-facing entry points keep `true` (the `isNavigatingWithCustomAction` bypass from #132 is unchanged), while the fallback used when the host does not handle `onCreateWindow` passes `false`, so the popup's main-frame load runs through `decidePolicyFor` — `URLValidationManager` and the Dart `shouldOverrideUrlLoading` see it, exactly as in flutter_inappwebview 6.1.5. A host navigation allow-list or custom-scheme hand-off now also applies to `window.open` popups, matching Android; if the app's policy cancels the popup load, the popup simply does not navigate (#394)
- [macOS] `PlatformInAppWebViewController.reloadFromOrigin()` is implemented. The macOS port never overrode it, so the call hit the platform-interface default and threw `UnimplementedError` before any method-channel call — while the platform docs list macOS as supported and the Swift side already dispatches it (`InAppWebView.swift` `case "reloadFromOrigin"` → the official `WKWebView.reloadFromOrigin()`). The Dart override invokes the `reloadFromOrigin` channel method, styled after the neighbouring `reload()`; no native change was needed (#400, PR #400)

### Docs

- The READMEs no longer claim iOS 14.0 as the minimum — the package floor is iOS 15.0 (the passkey bridge's availability guards are measured from the SDK headers against it), and the installation and requirements sections now say so (#396, PR #401)

### Tests

- Every fix above is guarded by host-runnable tests: `headless_in_app_webview_test` (Linux — `run()` reaches the shared channel with a generated id, `dispose()` tears the same id down, ids are unique per instance), `js_bridge_registration_guard_contract_test` (Android — all four guarded call sites and no `clearCache(true)` in `dispose()`), `swift_fullscreen_no_private_api_test` (iOS — no private class names and no `NSClassFromString` in any Swift source), `swift_popup_fallback_navigation_policy_test` (iOS — the fallback load carries `overridingNavigationPolicy: false`), and `in_app_webview_controller_test` (macOS — `reloadFromOrigin` invokes the channel instead of throwing). The Swift ones read the `.swift` files as text; `build-ios` remains the layer that proves compilation, and both iOS PRs re-verified `flutter build ios --release --no-codesign` from this checkout
## 6.3.2 - 2026-10-29

Version-line release alongside `zikzak_inappwebview` 6.3.2 — no code changes; the family re-publishes together so the root package's `zuraffa_session: ^7.3.0` constraint resolves against a coherent set.

## 6.3.1 - 2026-10-27


### Features

- [iOS] WebAuthn / passkey ceremonies now work on iOS — the macOS passkey bridge (#358) is ported (#384, PR #385). `navigator.credentials.create` / `.get` with `publicKey` options are intercepted by an injected `PasskeysJS` shim (installed as a `WKUserScript` at `documentStart` in every frame) and forwarded over the plugin's JS-handler channel to a native `PasskeyBridge.swift` driving `ASAuthorizationController`, which hands a WebAuthn-shaped `PublicKeyCredential` back to JS. Per-API availability guards are measured from the SDK headers against the package's iOS 15.0 floor: platform and security-key provider/request classes are iOS 15.0, `ASAuthorizationController.cancel()` is iOS 16.0, platform-registration `excludedCredentials` and security-key `residentKeyPreference` are iOS 17.4 (macOS 13.5 / 14.4 parity). Headless detection consults the `HeadlessInAppWebViewManager` registry instead of `window == nil`, because iOS headless webviews live in a real off-screen `UIWindow` (#371); `window.open` children resolve their bridge from the `_windowId` they post through, sharing the opener's user content controller; errors map to the same `DOMException`s as macOS (`NotAllowedError` for user cancel / timeout / no credentials, `TypeError` for malformed options, `SecurityError` for a non-domain `rpId`); headless webviews fail fast with `NotAllowedError` and non-`publicKey` credentials fall through to the platform default. Device-gated acceptance (webauthn.io ceremonies, consent prompts) stays recorded as open verification debt on the issue, per the spec
- [iOS/macOS] New `InAppWebViewSettings.passkeyBridgeEnabled` (default `true`) is an explicit consumer opt-out: it gates bridge creation AND shim injection on both platforms, and an explicitly requested `webAuthenticationSupport == NONE` disarms as well. iOS records `webAuthenticationSupportExplicitlyRequested` in `parse()` because its native default is `NONE` (the honest read-back of #352) — only an explicit request disarms there; macOS reads the raw creation-time map, where key presence is the explicitness signal (#384)

### Bug Fixes

- [iOS/macOS] `ProxyController` `https://` proxies no longer connect in cleartext, and proxy URL credentials are no longer dropped (#387, PR #391). `resolveProxyConfiguration` mapped both `HTTP` and `HTTPS` to a plain `httpCONNECTProxy` with no `tlsOptions:`, so a TLS-only proxy received a plaintext `CONNECT` and reset the connection; and `components.user` / `components.password` were never read and `applyCredential` was never called, so an authenticated proxy answered `407 Proxy Authentication Required` and pages silently never loaded even though `setProxyOverride` returned `true`. An `https://` proxy now builds the CONNECT configuration with `tlsOptions: NWProtocolTLS.Options()` (initializer is iOS 17.0+ / macOS 14.0+, the same availability scope as the existing `ProxyConfiguration` usage); `http://` and `socks5://` keep `nil`. URL userinfo is now applied via `applyCredential(username:password:)` iff `components.user` is non-empty, passed through *without* an extra `removingPercentEncoding` pass — `URLComponents.user` / `.password` already return percent-decoded values, and a second pass would corrupt credentials containing a literal `%`. The `UNSUPPORTED_PROXY_SCHEME` diagnostic now states the real per-scheme TLS/auth support matrix, and the same matrix is documented on `IOSProxySettings.proxyUrl` (consumed by iOS and macOS alike); the explicit-port requirement is kept and now stated in the docs
- [iOS] The passkey bridge compiles against older SDKs again (#386, PR #388). The headless check in `PasskeyBridge` touched a `webView` property that only exists on newer SDKs; it now calls the `webView()` accessor contract, which the new `passkey_bridge_test` pins

### Docs

- The READMEs gain a ⚠️ Known Issues entry for the Flutter 3.47.x platform-view rendering artifact (overlaid WebView + Bottom Sheet / WebView-in-ListView: AppBar, sheet footer and list items below a WebView card vanish from the frame). Investigation on iPhone 17/16e simulators with Flutter 3.47.4/3.47.5 left the artifact unchanged for every plugin-side candidate — control `UiKitView`, Impeller disabled, `Opacity(0.99)` snapshot wrap, native `clipsToBounds`, `PlatformViewLink` construction — so this is an engine TLHC overlay-compositing regression (flutter/flutter#193363, still open), not a plugin defect; the plugin-side hardening (`clipsToBounds = true` pinned on the WKWebView root) already shipped via #336 in 6.1.0. The canonical copy is the package README (pub.dev-facing, GitHub-absolute links), with a pointer from the root README; no rendering fix is claimed and #331 stays open with the `upstream` label (#331, PR #389)

### Internal

- The canonical passkey JS shim body is now single-sourced in the platform interface (`lib/src/web_authentication/passkeys_js_source.dart`); `scripts/generate_passkeys_shim.sh` renders both native `PasskeysJS.swift` copies from it, and the iOS suite pins the three copies byte-identical, so the shims cannot drift (#384)
- `WebViewPool` (dev-only `zikzak_inappwebview_module`, not published) gains an optional `HeadlessWebViewInstanceFactory` seam (default factory preserves the previous about:blank + `run()` behavior and now applies the caller's `InAppWebViewSettings`), the max-live / max-per-domain caps are actually enforced (max-live evicts the globally oldest idle instance or throws the new `WebViewPoolExhaustedException`; max-per-domain at creation — previously the pool silently created instances past both caps), and reused idle sessions are re-issued as fresh `PoolSession` handles over the same webview so `sessions()` reports current sessionId/eTLD+1 while warm state survives. Plugin core untouched; 18 new acceptance behaviors, 13/18 proven test-first with the remainder filed as remediation tasks (#264, PR #390)
- Every fix above is guarded by host-runnable tests: `passkey_bridge_test` (iOS, including a Swift availability-usage checker over the new guards), `passkey_opt_out_test` (macOS), `passkey_bridge_setting_test` (platform interface), and `proxy_manager_tls_auth_contract_test` (iOS + macOS, 5 tests each). The Swift ones read the `.swift` files as text — `build-ios` / `build-macos` remain the layer that proves compilation. Swift compile gates from this checkout's example app both pass: `flutter build ios --release --no-codesign` and `flutter build macos --debug`

---
## 6.3.0 - 2026-10-26


### Features

- [Headless] The headless WebView lifecycle is now real (#371, PR #380). `HeadlessInAppWebView` now shares a single dispose across webviews, renders into an off-screen container, enforces the live cap, and waits for the first render before reporting ready.

### Bug Fixes

- [iOS] `useOnDownloadStart` no longer cancels displayable main-frame responses (#382, PR #383). With `useOnDownloadStart` enabled, the `decidePolicyFor navigationResponse` handler cancelled every main-frame response whose MIME type did not start with `text/`, so JSON, image and PDF navigations never rendered even though WebKit reported `canShowMIMEType == true` for them; a response now counts as a download only when WebKit cannot show it or the Content-Disposition type is `attachment`.
- [macOS] Only responses WebKit cannot display or that the server marks `attachment` reach the download pipeline now (#374, PR #377).
- [macOS] The `callAsyncJavaScript` controller override is implemented; calls no longer fall through to the platform-interface stub and throw `UnimplementedError` (#375, PR #379).
- [macOS] `evaluateJavascript` now surfaces the JS exception text and location instead of discarding it (#373, PR #378).
- [iOS] The WebView storyboard IB deployment target was raised to iOS 15.0 (#372, PR #372).

### Internal

- CI Swift build jobs resolve the platform interface from this checkout instead of pinning pub.dev's 6.2.2; the macOS resolution assertion covers that package too.
- Restored the `dependency_overrides:` dev setup by hand after the 6.2.2 release.

### Docs

- Standardized AGENTS.md (misfire rule, forklift pool PR rule, /tmp clone rule, test concurrency).

### Style

- Reformatted `lib/` with the resolved language version, as published.
## 6.2.2 - 2026-10-20


### Bug Fixes

- The `zuraffa_session` cap that 6.2.1 introduced is lifted. 6.2.1 held the dependency at `">=1.1.0 <1.2.0"` so Flutter Web consumers would stop resolving zuraffa 7.x, whose CLI subtree (`lib/src/cli/zfa_executable.dart`, reachable from the public barrel) used 64-bit integer literals that fail dart2js in every Web build (arrrrny/zuraffa#1729). That upstream issue is closed and the fix shipped in zuraffa 7.2.0, where the FNV-1a digest helper is computed with `BigInt` instead of 64-bit integer literals, so the cap is no longer needed and the constraint is `^1.1.0` again — 6.2.2 resolves `zuraffa_session` 1.2.1 and the zuraffa 7.x line. A consumer dart2js build over `package:zuraffa/zuraffa.dart` + `package:zuraffa_session/zuraffa_session.dart` was re-verified against zuraffa 7.2.0 / zuraffa_session 1.2.1 and compiles cleanly. The cap also broke version solving well beyond Web builds: `zuraffa_session` 1.1.x requires `zuraffa: ^6.2.2`, so any app that also needs `zuraffa: ^7.x` could not resolve this package at all — 6.2.1 was unreachable for zuraffa-7 apps while 6.2.0 stayed resolvable, which silently pinned those consumers to the older release. `zuraffa_session` 1.1.0 and 1.2.x carry identical session code; only the `zuraffa` range differs, so widening the constraint changes no behaviour (#369)
## 6.2.1 - 2026-10-17


### Features

- [Windows] `getUrl()`, `getProgress()`, `canGoBack()` and `canGoForward()` return real values instead of placeholders. `webview_windows` publishes the current URL, the loading state and the history depth only as event streams, with no synchronous getter, while the platform interface asks for them on demand — so `getUrl()` was a hardcoded `null` and `getProgress()` a hardcoded `100`. `InAppWebViewWindowsController` is the long-lived owner of the `WebviewController` and the only listener that can cache them (`url` is a single-subscription stream), so it now subscribes once to `url` / `loadingState` / `historyChanged`, mirrors them, and answers the four getters from that cache; progress maps `loading` → `0` and `navigationCompleted` → `100`, the same mapping `onProgressChanged` already reports. The widget reads the cached URL instead of opening a second subscription, so the URL handed to `onLoadStart`/`onLoadStop` and the one returned by `getUrl()` cannot drift apart (#367)

### Bug Fixes

- [Windows] Load events are no longer dropped. Every `onLoadStart` / `onLoadStop` / `onProgressChanged` callback vanished while the WebView rendered normally and the host waited forever for an `onLoadStop` that never arrived. `dispatchLoadingStateChange` declared its `controller` parameter as `PlatformInAppWebViewController`, but the value forwarded to the callbacks is whatever `params.controllerFromPlatform` returned, and in the federated plugin that is the app-facing `InAppWebViewController`, which *wraps* a `PlatformInAppWebViewController` instead of implementing one. The implicit downcast therefore threw a `TypeError` inside a `Stream.listen` callback, where it escaped as an unhandled zone error and killed the event. The parameter is now typed `Object` — the shape the `void Function(T, ...)` callback contract actually passes (#368)
- [Windows] An unmounted `InAppWebView` no longer leaks its platform controller. `InAppWebViewWindowsController` holds three `WebviewController` stream subscriptions, and `WebviewController.dispose()` never closes its stream controllers, so those listeners outlived the widget and kept the graph alive. The controller is created asynchronously in `initPlatformState`, held on the `State`, and disposed from `State.dispose()` — mirroring `MacOSInAppWebViewWidget` — with teardown forwarded immediately when the state was torn down while the win32 environment was still coming up (#367)
- [Android] The first `window.open()` popup is reported to Dart with `windowId` 1 instead of 2. `InAppWebViewChromeClient.onCreateWindow` allocated an id at the top of the request, then allocated a *second* one inside `shouldOverrideUrlLoading` and forwarded that one, burning an id and shifting every popup id reported to Dart (#362)
- [Android] `window.open()` no longer throws when a parked `WebViewTransport` has been recycled. The parked `Message` was read with `get()` and left in `windowWebViewMessages`, while `onCreateWindow`'s default-behaviour callback re-parked a message whose `obj` the Looper had already recycled to `null`, so a later creation for the same `windowId` dereferenced null. The message is now consumed with `remove()` on lookup, `obj` is null-checked, and the popup URL reaches Dart through the `CreateWindowAction` request instead of a re-parked message. Both consumers also fall back to their own initial load when the transport could not be wired — previously `InAppBrowserActivity` and the platform-view path both skipped it, leaving a blank window (#357)
- [iOS] `webAuthenticationSupport` no longer claims a level it never applied. No iOS version exposes a `webAuthenticationSupport` key on `WKWebView` / `WKWebViewConfiguration` — the symbol is absent from every WebKit header, and the runtime `responds(to:)` guard is false on the iOS 26.3 simulator runtime — so both non-`NONE` levels were dropped without a word and `getRealSettings()` echoed the *requested* value out of its `toMap()` seed. `FOR_BROWSER` and `FOR_APP` now log a native diagnostic at WebView creation, including below the iOS 16.4 availability gate where the in-block `else` is unreachable, and the read-back reports the applied level only: such a WebView reads back as `NONE`, which means "no passkeys are enabled via this setting", not "FOR_BROWSER was requested" (#352)
- [macOS] The same honesty fix as iOS: `webAuthenticationSupport` is unsupported on every macOS version — `WKWebViewConfiguration` exposes no public `webAuthenticationSupport` on any macOS SDK, and the KVC path behind the `responds(to:)` guard is false at runtime — so a requested `FOR_BROWSER` or `FOR_APP` is now reported at creation instead of vanishing, and `getRealSettings()` reports the applied level (`NONE`) rather than echoing the request out of `toMap()` (#351)
- [iOS] Window access goes through the UIScene lifecycle. `UIApplication.shared.keyWindow`, `UIApplication.shared.windows` and `UIApplication.shared.delegate?.window` are deprecated, and the AppDelegate `window` is `nil` once an app adopts the UIScene lifecycle — mandatory with the iOS 27 SDK — which left `HeadlessInAppWebView`, `InAppBrowser` teardown, `visibleViewController` and the `ASWebAuthenticationSession` presentation anchor with no window to use. A new `UIApplication.sceneKeyWindow` extension resolves the foreground-active connected `UIWindowScene`'s `keyWindow`, consulting another connected scene only when no foreground-active scene exists (a foreground-active scene whose `keyWindow` is momentarily `nil` still yields `nil`), and every one of those call sites now uses it (#355)
- Held `zuraffa_session` at `>=1.1.0 <1.2.0` so Flutter Web consumers stop resolving zuraffa 7.x, whose CLI subtree (`lib/src/cli/zfa_executable.dart`, reachable from the public barrel) uses 64-bit integer literals that fail dart2js. 1.2.0 differs from 1.1.0 only by widening its `zuraffa` constraint to `^7.0.1` — the session code is identical. Note the cap also keeps `zuraffa` below 7.0.0 on every platform, not just under dart2js: an app whose graph requires `zuraffa: ^7.x` will fail pub version solving after taking this release, where previously only its Web build failed. Root cause upstream: arrrrny/zuraffa#1729 (#363)

### Internal

- `scripts/local_ci.sh` runs the repository's GitHub Actions workflow locally. GitHub Actions is billing-blocked on these repos — every run ends in ~3 s with zero steps executed — so a red check meant nothing; the script reads `.github/workflows/*` at run time and executes that workflow's jobs and steps in order, which is why it cannot drift from CI. It prints what it cannot reproduce (Linux runners, GitHub context, `uses:` actions, container jobs) instead of guessing, and reports a step that fails naming only gitignored/untracked paths as LOCAL-ONLY rather than as a CI failure. Documented in AGENTS.md
- The `webAuthenticationSupport` documentation in the platform interface now states the truth instead of a supported-versions list: a per-value matrix (`NONE` / `FOR_APP` / `FOR_BROWSER` × Android/iOS/macOS/Windows/Linux/Web), an explicit definition of "applied" vs "ignored", the iOS/macOS warning-and-read-back-`NONE` behavior, and the fact that no Apple platform offers a browser-mode WebAuthn surface for arbitrary relying parties — passkey ceremonies there are gated by the host app's `webcredentials` Associated Domains entry plus `apple-app-site-association`, not by this setting
- Every fix above is guarded by tests runnable on any host: `window_open_id_allocation_test` and `window_open_transport_test` (Android), `swift_uiscene_window_api_test` and `web_authentication_support_ios_test` (iOS), `web_authentication_support_macos_test` (macOS), and `in_app_webview_windows_load_events_test` / `in_app_webview_windows_navigation_state_test` / `in_app_webview_windows_widget_wiring_test` (Windows). The Swift ones read the `.swift` files as text, so they are evidence about code shape only — `build-ios` and `build-macos` are what prove the sources compile
- `PUBLISH.md` records the 6.2.0 release gotchas: an `HTTPS_PROXY` with embedded credentials makes pub reject every command (run the pub-touching scripts with the proxy unset), `restore_dev_setup.sh` must not be the last step of a release because it writes `path:` entries under `dependencies:` and turns `invalid_dependency` into a warning that fails CI, and `publish.sh` runs `dart format lib/` per package so a formatting pre-check belongs before the release starts

---
## 6.2.0 - 2026-10-07


### Changes

- Bump `zorphy` / `zorphy_annotation` to `^2.4.3` (from `^2.4.0`). The 2.4.3 generators add a `copyWithField<T>(Field<TEntity, T> field, T value)` method to every entity family, which delegates to `copyWith` and never mutates the receiver. Entity JSON output is unchanged — regenerating produced **no** `.g.dart` diffs. The two hand-written `TrustedWebActivityDisplayMode` implementations (`TrustedWebActivityDefaultDisplayMode`, `TrustedWebActivityImmersiveDisplayMode`) now satisfy the widened interface: the fieldless default mode rejects every field name, and the immersive mode routes `displayCutoutMode` / `isSticky` through its parameterless `copyWith`

### Features

- [macOS] WebAuthn / passkey support via a JS→native bridge. `navigator.credentials.create` / `.get` with `publicKey` options are intercepted by an injected shim (`PasskeysJS.swift`, installed as a `WKUserScript` at `documentStart` in every frame) and forwarded over the plugin's JS-handler channel to a native `PasskeyBridge.swift` driving `ASAuthorizationController`, which hands a WebAuthn-shaped `PublicKeyCredential` back to JS. This bypasses WebKit's in-page WKWebView mediation, which is broken for entitled custom-browser apps — `ASCAgent` dies with `AuthorizationError Code=1` ~2 ms after "Allowing request from web browser." and no sheet is ever shown. WebAuthn options map onto platform registration/authentication requests (`rpId` defaulting to `location.hostname`, COSE algorithm identifiers, `excludeCredentials`/`allowCredentials`, `attestation`, `userVerification`, `residentKey` on macOS 14.4+); results serialize back as base64url and failures surface as real `DOMException`s — `NotAllowedError` for user cancel / timeout / no credentials, `TypeError` for malformed options, `SecurityError` for a non-domain `rpId`. Headless webviews fail fast with `NotAllowedError`, `PublicKeyCredential.isUserVerifyingPlatformAuthenticatorAvailable()` bridges to native availability, and non-`publicKey` credentials fall through to the platform default implementation (#358)
- [macOS] An example WebAuthn passkey test page plus a local relying-party host, wired into the example drawer, for manual passkey validation

### Bug Fixes

- [iOS] `contentBlockers` no longer silently drops the initial navigation. The first load was issued only from inside the `WKContentRuleListStore.compileContentRuleList` completion, so a compilation error, a `(nil, nil)` completion, or an undelivered completion left the webview blank with no `onLoadStart` and no `onLoadError` — no error, no logs. iOS now mirrors the macOS #338 machinery: a shared `applyContentBlockers` funnel (stale-completion token, guarded add, main-thread completion) plus a `loadAfterContentRuleLists` gate that holds the initial load until compilation settles on success **and** on error; the content-rule store identifier is now derived from a SHA-256 of the rule content instead of a fixed `ContentBlockingRules` identifier that was recompiled across launches and webviews. Wired through `makeInitialLoad`, `InAppBrowserWebViewController.viewDidLoad` and `setSettings`. `URLRequest(fromPluginMap:)` now logs the rejected url before the `about:blank` fallback (#349)
- [macOS] `URLResponse.suggestedFilename` is `String?` on macOS, so the empty-filename → `nil` mapping added for #345 did not compile and broke the build. The property is now bound to a non-optional local with `?? ""` before the emptiness check — the idiom already used throughout `InAppWebView.swift` — so a nil name unwraps to `""` and still maps to `nil`, preserving both the intended behavior and the pinned `X.isEmpty ? nil : X` shape (#346)
- [macOS] `onDownloadStartRequest` drops a malformed download event instead of throwing out of the decode (#346)

### Internal

- CI now compiles the macOS Swift sources. A `build-macos` job (`macos-15`) builds the example app from this checkout via a `pubspec_overrides.yaml` path override, taking the matrix from 15 to 17 jobs. This closes a real gap: the macOS package's tests are source-contract tests that read the `.swift` files as text and assert on their shape, so they pass on Swift that does not compile — before this job landed, all 73 of them passed while nothing compiled the package at all. A green macOS test run is a floor, not evidence of compilation (#347)
- `scripts/publish.sh` analyzes with `--no-fatal-infos`, matching the CI gate. Bare `flutter analyze` exits 1 on every package's tolerated info baseline, which under `set -e` aborted the release before the first package shipped
- `PasskeyBridge` compiles against the macOS SDK surface rather than the iOS one: `ASCOSEAlgorithmIdentifier` on macOS (`ASAuthorizationCOSEAlgorithmIdentifier` is iOS-only), the excluded-credentials protocol guarded to macOS 13.5+, no `residentKeyPreference` on the platform registration request (it exists only on the security-key request, already guarded at macOS 14.4), and `ASAuthorizationController.cancel()` guarded to macOS 13.0+
- Passkey option errors are carried in a private `PasskeyOptionError` struct instead of a `(String, String)` tuple — Swift's `Result` requires its `Failure` to conform to `Error` and tuples do not (same shape as `ProxyManager`'s private `ProxyConfigurationError`)
- Every gap above is guarded by tests runnable on any host, including a red-phase source-contract regression gate for the iOS content-rule load path (`content_blockers_initial_load_test`) and the passkey bridge (`passkey_bridge_test`); the macOS bridge also clears a real compile gate (`flutter build macos --debug`)
- The spec-kit fleet extension set is installed and the `worktrees` extension removed, putting the triage/assess workflow on the default branch so a fresh clone already has `speckit-bug-assess` / `speckit-chore-assess` / `speckit-gh-triage`. Installed: `spec-stats`; already present: `bug`, `chore`, `gh-triage`, `gym`, `tdd`, `git`. No source files change

---
## 6.1.0 - 2026-09-29


### Features

- [macOS] `InAppWebViewSettings.contentBlockers` is now actually applied. The setting was declared and decoded on macOS but never consumed — no `WKContentRuleList` was ever compiled or added, so ad/tracker blocking was silently inert while the identical setting works on iOS. `setSettings` now removes all content rule lists, serializes the decoded blockers, compiles them through `WKContentRuleListStore` under the shared `ContentBlockingRules` identifier, and adds the result to `configuration.userContentController`; an empty list clears blocking without compiling. Compilations are serialized with a token so a stale completion can no longer re-add rules a newer update removed, and a single `applyContentBlockers` funnel serves platform views, `InAppBrowser`, headless webviews and runtime updates (#338)
- [macOS] `useOnDownloadStart` / `onDownloadStartRequest` are now wired. macOS declared the setting and accepted the Dart callback, but no Swift code read the flag and no `WKDownload` plumbing existed, so the documented support could never fire. The package now adopts `WKDownloadDelegate`, returns `.download` from the navigation-response policy when the MIME type cannot be shown (with an iOS-style main-frame/non-text-mime fallback that dispatches the event and cancels), dispatches the event and cancels the native download from the destination callback so Dart streams the bytes, maps Dart policy `DOWNLOAD` to `.download` in `shouldOverrideUrlLoading`, bridges through `WebViewChannelDelegate`, and routes the event in the Dart controller. The action-stage handoff now reports a real `contentLength` and derives `suggestedFilename` from the URL path (#339, #340, #344)
- [macOS] `InAppBrowser` forwards `onDownloadStartRequest` to its event handler — downloads started in the browser never surfaced an event before (#344)
- [iOS/macOS] The platform-view root is now pinned to its Flutter bounds. On iOS `clipsToBounds` is set unconditionally at view setup; on macOS `layer.masksToBounds = true` is pinned at construction time (after `wantsLayer`, so the pin cannot be a silent no-op) and re-asserted after the web view is embedded. An `NSView` does not clip by default, so a native layer could paint over sibling Flutter content on a mis-clipped compositing path (#331, #336, #337)

### Bug Fixes

- [iOS] Forward private custom URL schemes to `shouldOverrideUrlLoading`. Payment and authentication deep links such as `weixin://` were cancelled by the native pre-navigation gate before the host navigation delegate ran, so a host could not intercept them and open the URL externally. The gate now blocks only what `URLValidationManager` already treats as dangerous (blocked schemes, failing scheme-specific checks, schemeless URLs, a rejecting custom validator); a custom scheme that no host policy handles is still cancelled
- [macOS] Stop an `EXC_BREAKPOINT` crash on macOS 15.x. `WKNavigationAction.sourceFrame` is declared non-optional by the Swift overlay, but WebKit can deliver a nil runtime object, and member access then traps in the unconditional Objective-C bridge. Navigation source frame and request/security origin are now read through a KVC-based accessor that yields nil for a nil runtime frame, at both the `shouldOverrideUrlLoading` and `onCreateWindow` call sites. With a present frame the emitted map is unchanged; with a nil frame Dart receives `sourceFrame: null`, which `NavigationAction`/`CreateWindowAction` already model as nullable (#327)
- [Dart] `onDownloadStartRequest` tolerates a null arguments map and drops a URL-less payload instead of throwing out of `DownloadStartRequest.fromJson` (#344)
- [iOS] The pre-navigation gate and `URLValidationManager` no longer evaluate a custom scheme twice — one scheme policy returns an explicit block / defer-to-host / allow decision that is reused as the delegate fallback, so a host custom validator runs once per navigation. The fallback stays fail-closed

### Internal

- Every macOS parity gap above is guarded by source-contract and behavioral tests runnable on any host (`content_blockers_parity_test`, `content_blockers_rule_list_test`, `download_start_request_parity_test`, `swift_sourceframe_kvc_test`, `swift_platform_view_clipping_test`, `ios_custom_scheme_navigation_test`)
- `InAppWebView`/`WebViewChannelDelegate` param-listener tests hardened: `handleMethod` now proves a decoded download event reaches the params callback and that a malformed one is dropped
- Bug and feature records for #327, #331, #337, #338, #339 and the iOS custom-scheme navigation fix live under `.specify/bugs/`, with TDD cycle logs and verification reports

### Docs

- Record the macOS WKWebView passkey requirements (web credentials entitlement, `apple-app-site-association` host, document-focus gotcha) in INSIGHTS.md
- Upstream engine report for the Flutter 3.47.x platform-view overlay compositing artifact filed as [flutter/flutter#193363](https://github.com/flutter/flutter/issues/193363), with an on-device mitigation matrix and evidence frames under `.specify/bugs/flutter347-platformview-rendering/`

### Example

- Add a WebAuthn passkey test page plus a local relying-party host, wired into the macOS example drawer, for manual passkey validation

---
## 6.0.2 - 2026-09-14


### Changes

- Bump `zorphy` / `zorphy_annotation` to `^2.4.0`
- Bump `zuraffa_session` to `^6.3.0`
- Add centralized version constant system (`tool/versions.dart`, `tool/update_readmes.dart`)
- Fix stale `^4.6.0` install snippet in README to `^6.0.2`

### Bug Fixes

- [iOS] Restore the Swift 6 `evaluateJavaScript` override to stop a SIGBUS on first evaluation
- [iOS] Fail `build-ios` CI job when a runner stops compiling its ARM arm
- [iOS] Build the example on macOS 15 too so both `evaluateJavaScript` arms compile

---
## 6.0.2 - 2026-09-14

### Changes

- Bump `zorphy` / `zorphy_annotation` to `^2.4.0`
- Add centralized version constant system (`tool/versions.dart`, `tool/update_readmes.dart`)

### Bug Fixes

- [iOS] Restore the Swift 6 `evaluateJavaScript` override to stop a SIGBUS on first evaluation
- [iOS] Fail `build-ios` CI job when a runner stops compiling its ARM arm
- [iOS] Build the example on macOS 15 too so both `evaluateJavaScript` arms compile

---

## 6.0.1 - 2026-09-11

### Bug Fixes

- [iOS] Make `InAppWebView.evaluateJavaScript(_:completionHandler:)` portable across Xcode versions. Its completion handler was declared `@MainActor @Sendable (Any?, (any Error)?) -> Void`, which only matches the SDK bundled with recent Xcode. On older SDKs the method stopped overriding its superclass and the extra overload it left behind made every single-argument `evaluateJavaScript(...)` call ambiguous — 10 compile errors, meaning consumers on older Xcode could not build the iOS plugin at all
- [Web] `consoleLogEnabled: false` now actually disables console interception. The guard read `params.webviewParams?.settings`, a field that does not exist on `PlatformWebViewCreationParams` — it is `initialSettings` — so the web implementation did not compile either
- [iOS] Declare `dataStoreWasSelected` in the scope shared by the iOS 9 and iOS 11 availability blocks in `preWKWebViewConfiguration`; it was declared inside the iOS 9 block but read by the later cookie-setup block, so the file did not compile (#316, #329)
- [iOS] Remove two always-true `!= null` guards in `HttpAuthCredentialsDatabase` and an unused `dart:typed_data` import in its screenshot/PDF delegation test

### Internal

- CI passes end to end again, now 15 jobs. `flutter analyze` runs with `--no-fatal-infos`: compile errors and warnings fail the build, style-level infos do not
- `zikzak_inappwebview_ios` joined the analyze and test matrices, and a `build-ios` job compiles its Swift sources from this checkout — that job is what surfaced the `evaluateJavaScript` breakage above
- Fixed `constant_identifier_names` in `zikzak_inappwebview_platform_interface/analysis_options.yaml` — `linter: rules:` accepts only booleans, so `ignore` left the rule enabled and produced 558 findings
- Intra-repo dependencies resolve from local source through `dependency_overrides`, so CI exercises this checkout rather than the published artifacts
## 5.3.4 - 2026-09-06


### Bug Fixes

- [iOS] Fix `#available` usage and minimum platform version mismatch — resolves iOS build failures (#316, #319)
- [macOS] Implement `UserScript` initializer `init(source:injectionTime:forMainFrameOnly:in:)` for iOS parity (#317, #318)
## 5.3.3 - 2026-09-05


### Bug Fixes

- [macOS] Sanitize non-cloneable objects (DOMException, Error, RegExp, Promise, etc.) in console bridge JS before postMessage — prevents WebKit SIGSEGV on multi-tab same-profile navigation (#309, #312)
- [macOS] Restore `userContentController` public access to satisfy WKScriptMessageHandler protocol conformance (#314)

### Features

- Add `consoleLogEnabled` setting (default `true`) — when `false`, the console override script is not injected and console.log/error/warn messages are NOT forwarded to Dart. Wired on all 4 platforms that intercept console: macOS, iOS, Android, Web
## 5.3.3 - 2026-09-05

### Bug Fixes

- [macOS] Sanitize non-cloneable objects (DOMException, Error, RegExp, Promise, etc.) in console bridge JS before postMessage — prevents WebKit SIGSEGV on multi-tab same-profile navigation (#309, #312)
- [macOS] Restore `userContentController` public access to satisfy WKScriptMessageHandler protocol conformance (#314)

### Features

- Add `consoleLogEnabled` setting (default `true`) — when `false`, the console override script is not injected and console.log/error/warn messages are NOT forwarded to Dart. Wired on all 4 platforms that intercept console: macOS, iOS, Android, Web

## 5.3.2 - 2026-09-05


### Bug Fixes

- [Windows] Add missing `kDebugMode` import — fixes build error in 5.3.1 (#315)
## 5.3.2 - 2026-09-05

### Bug Fixes

- [Windows] Add missing `kDebugMode` import — fixes build error in 5.3.1 (#315)

## 5.3.1 - 2026-09-05


### Bug Fixes

- [macOS] Restore public access on `userContentController(_:didReceive:)` to satisfy `WKScriptMessageHandler` protocol conformance — fixes build breakage in 5.3.0 (#312, #313)
## 5.3.1 - 2026-09-05

### Bug Fixes

- [macOS] Restore public access on `userContentController(_:didReceive:)` to satisfy `WKScriptMessageHandler` protocol conformance — fixes build breakage in 5.3.0 (#312, #313)

## 5.3.0 - 2026-09-05


### Features

- [Windows] WebView2 environment reuse is now observable and regression-tested (#300, #303)
- [Windows] Enforce callback ordering and dispose safety for load events (#301, #304)
## 5.3.0 - 2026-09-05

### Features

- [Windows] WebView2 environment reuse is now observable and regression-tested (#300, #303)
- [Windows] Enforce callback ordering and dispose safety for load events (#301, #304)

## 5.2.1 - 2026-09-05


### Bug Fixes

- [macOS] Defensive deserialization of WKScriptMessage.body — prevents SIGSEGV crash when JS posts DOMException or other non-cloneable objects through the zikzak bridge (#309)
- [macOS] Add ObjC exception boundary (ZikzakExceptionCatcher) to catch WebKit deserialization exceptions in WeakScriptMessageHandler
- [macOS] Recursively sanitize message bodies for Flutter standard message codec — non-cloneable leaves converted to string representation
## 5.2.1 - 2026-09-05

### Bug Fixes

- [macOS] Defensive deserialization of WKScriptMessage.body — prevents SIGSEGV crash when JS posts DOMException or other non-cloneable objects through the zikzak bridge (#309)
- [macOS] Add ObjC exception boundary (ZikzakExceptionCatcher) to catch WebKit deserialization exceptions in WeakScriptMessageHandler
- [macOS] Recursively sanitize message bodies for Flutter standard message codec — non-cloneable leaves converted to string representation

## 5.2.0 - 2026-09-04


### Features

- [macOS] Per-profile proxy support via WKWebsiteDataStore.proxyConfigurations
- [macOS] ProxyController implementation using WKWebsiteDataStore.proxyConfigurations
- [Android] Honor PDFConfiguration page size/margins/orientation in createPdf
- HeadlessInAppWebView double-dispose guard for safe reuse
- Network capture: per-domain maxBodySize, maxBytes, maxEntries budget enforcement
- Network capture: redact auth-shaped secrets at source (URL/body params)
- Portable sessions (014), dismiss dialogues (002), dispose patterns (013)
- Platform interface: expose and export four domain controller delegates (navigation, javaScript, cookie, settings)
- Wave Z module scaffold — split map, ports, WebViewPool, VCR, grep gate
- [iOS/macOS] Per-instance persistent isolated WKWebsiteDataStore via persistentStoreIdentifier
- GYM real exercises for zikzak_inappwebview (warmup + js-bridge-round-trip)

### Fixes

- Remove duplicate delegate declarations and imports in android/iOS controllers
- [macOS] Use registrar.messenger property, not method call
- Controller forward urlResponse to navigation facade
- WebView sessions reject mismatched-origin sessions and clear prior state on load
- [Android] takeScreenshot reads laid-out size and defers capture until layout
- Platform add WebContent readiness gate, emit enum wire names
- Umbrella pin zuraffa to working hosted 6.0.1
- [Android] lower minSdkVersion to API 24 (closes #276)
- [iOS/Android] Bulletproof the WebAuthn/passkey wiring
- [macOS] Restore headless run() Dart test + make run() re-runnable after dispose
- [iOS] Route cookie ops through the webview's own data store
- [macOS] Enable WebAuthn/passkey sign-in by wiring webAuthenticationSupport into WKWebViewConfiguration
- [macOS] Dispatch onScrollChanged/onContentSizeChanged/onOverScrolled to callbacks
- [Linux] Platform gap analysis and hardening - API coverage, CookieManager, error reporting
- Address CodeRabbit review comments and auto-fixes

### Refactors

- Extract legacy dismissDialogues into testable seam

### Tests

- [iOS] dismissDialogues integration tests (A1-A6)
- [macOS] takeScreenshot PNG, JPEG, rect crop acceptance tests (mutant-verified)
- [Android] takeScreenshot rect crop acceptance test (mutant-verified)
- [iOS] takeScreenshot PNG and createPdf acceptance tests
- Dispose contract and keepAlive semantics tests across all controllers
- Platform delegate behavioral tests for navigation, settings, JS, and cookie controllers
- Full-feature conformance suite for Zorphy migration (Phase 4)

### Docs

- TDD audit and spec review comments addressed
- TDD cycle logs and verification records for specs 001, 010-014
- JS bridge rename documentation extended into API docstring and example assets

### Chores

- Exclude generated platform dirs from analyzer
- Add TDD stack profile for lifecycle/sessions verification
- Add generated coverage/lcov.info for platform_interface
- Add spec-kit TDD/bug/git extensions and .kimi-code skills
- Restore development path dependencies after 5.1.2 publish
## 5.2.0 - 2026-09-04

### Features

- [macOS] Per-profile proxy support via WKWebsiteDataStore.proxyConfigurations
- [macOS] ProxyController implementation using WKWebsiteDataStore.proxyConfigurations
- [iOS/macOS] Per-instance persistent isolated WKWebsiteDataStore via persistentStoreIdentifier

### Fixes

- [macOS] Use registrar.messenger property, not method call
- [macOS] Restore headless run() Dart test + make run() re-runnable after dispose
- [macOS] Enable WebAuthn/passkey sign-in by wiring webAuthenticationSupport into WKWebViewConfiguration
- [macOS] Dispatch onScrollChanged/onContentSizeChanged/onOverScrolled to callbacks

### Tests

- [macOS] takeScreenshot PNG, JPEG, rect crop acceptance tests (mutant-verified)

### Chores

- Exclude generated platform dirs from analyzer

## Unreleased

### Fixes

- Enable WebAuthn / passkey sign-in on macOS (#272): wire the `webAuthenticationSupport` setting into the native `WKWebViewConfiguration` (via KVC, `boundKeychainForPasskeys = true` when `WebAuthenticationSupport.FOR_APP`), matching the iOS wiring. The configuration is immutable after `WKWebView` init, so the setting is applied in the `init` config builder, guarded by `#available(macOS 13.3, *)`. Also adds the `getRealSettings` read-back so `PlatformInAppWebViewController.getSettings()` reports the effective value. Note: the host app still needs the `webcredentials:` Associated Domains entitlement and the site must serve a valid `apple-app-site-association`.
- Harden the WebAuthn/passkey wiring (#272 follow-up): guard the KVC `boundKeychainForPasskeys` write/read with `responds(to:)` against unexpected SDK states and log a warning when `webAuthenticationSupport` is changed through `setSettings` (creation-time only, as documented).

## 5.1.2 - 2026-08-24

### Fixes

- Implement `pressKey` in the macOS platform controller so the `PlatformInAppWebViewController.pressKey` API works on macOS (previously referenced but never implemented at the platform level).
## 5.1.1 - 2026-08-24

* chore: regenerate zorphy entity files for zorphy 2.3.0
* chore: restore dev path deps and bump zorphy/zorphy_annotation to ^2.3.0
* Prepare for publishing version
## 5.1.0 - 2026-08-24


### Fixes

- [Android] Remove deprecated `WebSettingsCompat.setRequestedWithHeaderOriginAllowList` / `getRequestedWithHeaderOriginAllowList` calls (marked for removal in `androidx.webkit`). Eliminates the `[removal]` build warnings introduced in 5.0.0. The Dart `requestedWithHeaderOriginAllowList` setting is retained for API compatibility (#235)
- [platform_interface] Correct the stale `in_app_webview_settings.dart` import in `PlatformSettingsDelegate` — the published 5.0.1 artifact shipped a broken relative import that broke every consumer; the source on `master` is corrected (`in_app_webview_settings` moved to `lib/src/domain/entities/`) (#249, #255, #257)
- [docs] Document the JavaScript bridge global rename to `window.zikzak_inappwebview` (was `window.flutter_inappwebview`) in the migration guide (#258)
## Unreleased

### Fixes

- [macOS] Prevent `addJavaScriptHandler` callbacks from crashing when their
  JSON-encoded result is a top-level value such as `null`, a string, or a
  number. The native bridge now consumes the JSON text already encoded by
  Dart instead of passing it through `JSONSerialization` a second time.

## 5.0.1 - 2026-08-22

### Fixes

- Fixed Android enum settings serialization so platform-channel consumers receive the expected integer wire values.

## [Unreleased]

## 5.0.0 - 2026-08-16

### Breaking Changes

- Migrated the entire `platform_interface` model layer to **Zorphy entities** — every model class is now a Zorphy entity instead of a hand-written `@ExchangeableObject`-style class (Phases 1–3j). This changes the public API surface of the platform interface (class structure, `toJson`/`fromJson`, equality) and may require updates to custom platform implementations.

### Features

- [platform_interface] Migrated model families to Zorphy entities: JS dialogue, ajax request, fetch request, console message, web resource, permission/safe-browsing, navigation, auth/ssl, pull-to-refresh, web storage, web message, web authentication session, context menu, webview environment, chrome safari browser, print job, `InAppBrowserMenuItem`, tracing settings, user script, image/rect/screenshot config, in-app webview settings, and script HTML tag attributes

### Chores

- Removed the dead `@ExchangeableObject` codegen toolchain
- Removed the Docusaurus website (to be replaced by a zread wiki)

## 4.10.0 - 2026-08-16

### Fixes

- [iOS] Gate `HeadlessInAppWebView.run()` on web-process readiness — the first real `loadUrl` after `run()` could be silently dropped by WKWebView while its content process was still booting, surfacing as "Unable to fetch data" on the very first request. `run()` now completes only after the initial navigation reaches a terminal state (`didFinish`/`didFail`); signal-driven, no timeout constant
- [iOS] Guard `run()` against a missing web view (no silent hang)
- [Android] Same headless readiness gate — `run()` completes only after `onPageFinished` or a main-frame error (both `InAppWebViewClient` and `InAppWebViewClientCompat`)
- [macOS] Same headless readiness gate — `run()` completes only after `didFinish`/`didFail`
- [Linux] Same headless readiness gate — the headless "run" channel handler responds only after the first `WEBKIT_LOAD_FINISHED`

### Features

- [example] Add First-Load Race Stress screen — reproduces the first-load race for headless and visible webviews (fresh webview + immediate `loadUrl`, 10 sequential attempts)

## 4.9.0 - 2026-08-14

### Features

- Session recipe — record and replay user sessions in the WebView: JS
  tap-listener injection, selector-candidate extraction, scripted click replay,
  and recipe models (#216)
- Navigation tracker — JS-assisted URL-cycle tracking through the webview (#216)
- Dialogue dismisser — inject JS to auto-dismiss modal dialogs (#216)
- Navigation guards — `keepNavigationInWebView` helper that keeps user-tapped
  links inside the WebView, avoiding iOS universal-link handoff (#216)
- [Windows] Virtual host name to folder mapping — CORS-safe serving of local
  folders (CORS bypass for local resources) (#185)
- [macOS] Popup windows — `window.open` / `target=_blank` now load their URL
  via `WKUIDelegate createWebViewWith` off-screen-window support, reparented
  into a Flutter platform view when `onCreateWindow` is handled (#182, #183, #187)

### Fixes

- [macOS] Popup window crash, settings key, and event delivery fixes (#187)
- [macOS] Network Capture API callbacks never fired — JS bridge name aligned
  with iOS/Android so `onNetworkRequest` / `onNetworkResponse` /
  `onNetworkLoadingFinished` reach Dart (#182)
- [Linux] Blue screen instead of webview — offscreen rendering via
  `GtkOffscreenWindow` + software rendering, plus `openDevTools` support (#184)
- [Linux] Native plugin compile regression — broken `takeScreenshot` string
  literal and missing include path (#179)
- Chore: renamed remaining `flutter_inappwebview` residuals to
  `zikzak_inappwebview` (JS bridge name, method channel, platform view type id) (#186)
- Chore: dependency bumps (npm deps, brace-expansion) (#189, #210)

## 4.8.0 - 2026-08-14

### Features

- [macOS] Add context-menu support — `disableContextMenu` / `disableLongPressContextMenuOnLinks` settings now honored, `onCreateContextMenu` event fired (#208, fixes #196)
- [macOS] Implement WKNavigationDelegate authentication challenges — HTTP basic/digest/NTLM/Negotiate, TLS server-trust, and client-certificate requests (#207, fixes #193)
- [macOS] Method-channel parity — ~50 controller methods implemented on iOS are now available on macOS (MissingPluginException resolved) (#205, fixes #197)
- [macOS] Implement print page support reusing the iOS pattern (#190, fixes #188)
- [Android] Add window-insets control for web content (`setInsetsForWebContentToIgnore` equivalent) (#206, fixes #198)
- [iOS] Add `UIScrollView` bouncesHorizontally / bouncesVertically (iOS 17.4+) (#209, fixes #199)
- [Android] Bump toolchain — androidx.webkit 1.15.0, AGP 8.13.1, JVM target 17 (#211, fixes #201)
- Refactor: split `InAppWebViewController` into domain-specific controllers (#176)
- Refactor: standardize dispose patterns across all wrapper classes (#175)

### Fixes

- [macOS] Implement media-capture permission prompts for `getUserMedia()` — no longer silently denied (#204, fixes #195)
- [macOS] Implement `webViewWebContentProcessDidTerminate` — no more blank/unrecoverable WebView after content-process kill (#203, fixes #194)
- [macOS] Await `shouldOverrideUrlLoading` response so cancellations are honored (#202, fixes #192)
- [macOS] Use `WKWebpagePreferences.allowsContentJavaScript` instead of deprecated `WKPreferences.javaScriptEnabled` (#212, fixes #200)
- [macOS] Replace deprecated `javaScriptEnabled` read in `getSelectedText` (#213)
- [macOS] Repair SPM build — duplicate `Util.swift`, iOS-only APIs, init ordering (#215)
- [macOS] Add missing `onPageCommitVisible` / `onDidReceiveServerRedirectForProvisionalNavigation` method-channel handlers (#217)
- [Windows] Forward `additionalBrowserArguments` to WebView2 (#214, fixes #178)
- [Windows] Implement `addJavaScriptHandler` + JS bridge (fixes #177)
- [Android] Use `androidx.core.view.OnApplyWindowInsetsListener` type directly (#217)

## 4.7.0 - 2026-07-29

## Unreleased

- Renamed remaining flutter_inappwebview residuals to zikzak_inappwebview
  (JS bridge name, method channel and platform view type id)

## Unreleased

- Fixed macOS: popup windows (window.open / target=_blank) never loaded their
  URL. Added WKUIDelegate createWebViewWith support: the popup webview is
  created in an off-screen NSWindow (required for navigation to start on
  macOS) and reparented into a new Flutter platform view when onCreateWindow
  is handled by the app.
- Fixed macOS: Network Capture API callbacks never fired — the JS bridge was
  exposed as `window.flutter_inappwebview` while iOS/Android and the Network
  Capture interceptor use `window.zikzak_inappwebview`, so captured events
  never reached the Dart side (fixes `onNetworkRequest` / `onNetworkResponse` /
  `onNetworkLoadingFinished`)

### Features

- Added iOS proxy support (iOS 17.0+) — set process-wide proxy for WKWebView
- Added Network Capture API — capture XHR/fetch requests and response bodies
- Added Network Capture Scraper example screen

### Fixes

- Fixed: Web/WASM build failure — `HeadlessInAppWebViewWeb.dispose()` missing
  `isKeepAlive` parameter that was added to `PlatformHeadlessInAppWebView.dispose`
  interface, causing `dart2wasm` and `dart2js` compile errors
- Fixed iOS: removed duplicate `else` clause in `ProxyManager` guard statement
- Fixed iOS: added missing Flutter import and fixed Swift API usage in `ProxyManager`
- Fixed Linux: removed unused `<iostream>` includes and call `load_initial` in
  `createHeadless`
- Fixed Linux: fixed pre-existing C++ issues in `in_app_webview.cc`
- Fixed: restored `Disposable` interface on `PlatformProxyController`

### Chores

- Removed network capture example from public package
- Added `.clangd` and `compile_flags.txt` for Linux Flutter header resolution
- Bumped svgo dependency

## Unreleased

- Fixed: macOS media-capture permission prompts were missing - the `WKUIDelegate`
  did not implement `requestMediaCapturePermissionForOrigin`, so any page calling
  `getUserMedia()` (camera/microphone) was silently denied on macOS. Ported the
  iOS implementation to macOS (gated `@available(macOS 12.0, *)`): the delegate
  now dispatches `onPermissionRequest` to Dart with the `PermissionResourceType`
  (`camera` / `microphone` / `cameraAndMicrophone`) and maps the returned
  `PermissionResponse.action` (`GRANT` / `DENY` / `PROMPT`) back to
  `WKPermissionDecision`, defaulting to `.deny` if Dart returns no action. Also
  implemented the sibling `requestDeviceOrientationAndMotionPermissionForOrigin`
  for parity with iOS. Added the supporting `PermissionRequest` /
  `PermissionResponse` / `StringOrInt` types and `WKFrameInfo` /
  `WKSecurityOrigin` `toMap()` extensions (ported from iOS). Documented the
  required `NSCameraUsageDescription` / `NSMicrophoneUsageDescription` Info.plist
  keys and `com.apple.security.device.camera` / `com.apple.security.device.audio-input`
  entitlements, and added a `getUserMedia()` test button to the example app.
  Closes #195
- Fixed: macOS `webViewWebContentProcessDidTerminate` now implemented on the
  `WKNavigationDelegate` — when WebKit kills the content process (memory
  pressure, crash) the `onWebContentProcessDidTerminate` callback now reaches
  Dart and the WebView auto-reloads after 500 ms (mirrors the iOS behavior from
  #154), instead of leaving a blank/unrecoverable WebView. Closes #194
- Fixed: macOS `InAppBrowser` now forwards `onWebContentProcessDidTerminate`
  to the `InAppBrowserEventHandler`, matching the standalone WebView path

## 4.6.3 - 2026-07-21

- Fixed: Web/WASM build failure — `HeadlessInAppWebViewWeb.dispose()` missing
  `isKeepAlive` parameter that was added to `PlatformHeadlessInAppWebView.dispose`
  interface, causing `dart2wasm` and `dart2js` compile errors

## 4.6.2 - 2026-07-21

- Fixed: Web/WASM compilation broken by unconditional `dart:io` import in platform
  interface — replaced with conditional export `if (dart.library.io)` to compile
  a stub on Web/WASM and the real `HttpServer`-based implementation on native

## 4.6.1 - 2026-07-21

- Fixed: iOS compile error in `URLValidationManager` integration — removed extraneous
  argument label `url:` from `validateURL` call that caused Swift compiler error
  when archiving for device

## 4.6.0 - 2026-07-21

- Fixed: iOS InAppBrowser crash after SPM migration — storyboard now loaded via
  `Bundle.module` instead of main bundle, resolving "Could not find a storyboard
  named 'WebView'" exception when opening the in-app browser
- Fixed: Android WebView lifecycle — `onFlutterViewDetached()` now properly
  destroys the WebView (guarded against keepAlive)
- Fixed: Android WebSettings OEM crash protection — 18 `WebSettingsCompat.*`
  calls wrapped in try/catch for Huawei/Honor/OnePlus devices
- Fixed: iOS `webViewWebContentProcessDidTerminate` now auto-reloads after
  500ms with `isDisposed` guard
- Fixed: iOS `URLValidationManager` wired into navigation flow — blocks
  `javascript:`, `vbscript:`, `jar`, `wyciwyg` schemes at native level
- Fixed: `InAppLocalhostServer` race condition — added `Completer` gate to
  prevent `SocketException: Address already in use` on rapid start/close
- Fixed: `PullToRefreshController` — added `_isDisposed` guard with
  `MissingPluginException` catch
- Fixed: Headless WebView cleanup — explicit `stopLoading()` and script
  removal in deinit/dispose across iOS, Android, and Dart layers
- Fixed: webkit2gtk-4.0 compile failure with proper memory cleanup
- Feature: Web platform — added `addJavaScriptHandler`/`removeJavaScriptHandler`/
  `hasJavaScriptHandler` via `postMessage` bridge
- Feature: Windows — wired `WebViewEnvironmentSettings.userDataFolder` into
  WebView2 initialization with writability verification
- Security: iOS native URL scheme validation via `URLValidationManager`
- Perf: CookieManager — all 7 methods wrapped with `Lock.synchronized()` for
  thread-safe concurrent access

## 4.5.3 - 2026-07-20

- Fixed: iOS InAppBrowser crash after SPM migration — storyboard now loaded via
  `Bundle.module` instead of main bundle, resolving "Could not find a storyboard
  named 'WebView'" exception when opening the in-app browser
- Cleaned up `any` version constraints from dev/example pubspec files

## 4.5.3 - 2026-07-20

- Fixed: iOS InAppBrowser crash after SPM migration — storyboard now loaded via
  `Bundle.module` instead of main bundle, resolving "Could not find a storyboard
  named 'WebView'" exception when opening the in-app browser
- Cleaned up `any` version constraints from dev/example pubspec files

## 4.5.2 - 2026-07-19

- Fixed: Generator no longer produces `InvalidType` for fields referencing
  other generated types (e.g. `PrintJobColorMode?`) — the `exchangeable_object_generator`
  now falls back to AST source text when the analyzer can't resolve a type
- Feature: Added camelCase convenience getters for all `SCREAMING_SNAKE_CASE`
  enum constants (e.g. `UserScriptInjectionTime.atDocumentStart`,
  `Sandbox.allowPopups`, `ConsoleMessageLevel.warning`)
- Fixed: `exchangeable_enum_generator` no longer attempts to generate getters
  for Dart reserved words (`default`, `switch`, etc.) or `@ExchangeableEnumCustomValue`
  fields with non-standard types
- Docs: Added `GENERATOR_NOTES.md` documenting the `console_message.g.dart`
  null-safety hand-edit and regeneration workflow

## 4.5.1 - 2026-07-19

- Fixed: macOS `addJavaScriptHandler` bridge now uses `postMessage` with a JSON
  string instead of structured clone — eliminates `EXC_BAD_ACCESS` crash in
  WebCore's `wrap<DOMException>` when passing large or complex data through
  `callHandler`
- Fixed: macOS `evaluateJavascript` now returns `null` to Dart instead of
  throwing `PlatformException` when WKWebView returns `nil` (e.g., for
  `undefined`, `void`, or Promise expressions)
- Fixed: macOS `initialUserScripts` parameter was silently ignored — WKWebView
  now properly injects user scripts during initialization
- Added: `UserScriptInjectionTime.atDocumentStart` and `atDocumentEnd`
  convenience getters (in addition to existing `AT_DOCUMENT_START` / `AT_DOCUMENT_END`)
- Removed: CocoaPods podspec files from iOS and macOS packages (project is now
  100% SPM)

## 4.5.0 - 2026-07-18

- Feature: Added `addJavaScriptHandler` / `removeJavaScriptHandler` /
  `hasJavaScriptHandler` support on macOS — the JavaScript bridge
  (`window.flutter_inappwebview.callHandler()`) is now fully functional,
  enabling bidirectional communication between Dart and JavaScript in
  macOS WKWebView
- Fixed: macOS `ConsoleMessage.fromMap` crash when receiving null `message`
  or `messageLevel` values from JavaScript — fixed at the Swift native layer
  (coerces null to empty string), Dart macOS controller (null-safe constructor)
  and shared `ConsoleMessage.fromMap` (null-safe defaults for all platforms)
- Tests: Added unit tests for macOS controller (`addJavaScriptHandler` lifecycle)
  and platform interface (`ConsoleMessage.fromMap` null safety)

## 4.4.5 - 2026-07-18

- Fixed: macOS InAppWebView no longer returns WKWebView directly as the platform
  view — it now wraps it in a container NSView with proper autoresizing masks,
  eliminating the blank screen caused by a zero-frame WKWebView that couldn't
  resize to fill its allocated space
- Fixed: macOS example app entitlements — added missing
  `com.apple.security.network.client` to both DebugProfile and Release
  entitlements, granting WKWebView's networking process outgoing access so it
  can load remote web pages under App Sandbox
- Updated: Flutter SDK upgrade with project configuration migration across all
  platforms (Android build.gradle → build.gradle.kts, iOS SceneDelegate, Xcode
  project updates, platform file regeneration)

## 4.4.4 - 2026-07-03

- Fixed: macOS headless WebView now uses a dedicated off-screen `NSWindow` instead
  of attaching to the main window with `alphaValue = 0.01` — eliminates potential
  mouse event interception behind the Flutter surface while still providing the
  view hierarchy `WKWebView` needs for rendering and JS execution

## 4.4.3 - 2026-06-24

- Fixed: iOS JavaScript handler error messages with newlines, backslashes, or
  carriage returns are now properly escaped via `JSONSerialization` instead of
  single-quote interpolation that produced `SyntaxError: Unexpected EOF` and
  left JS promises pending forever — matches Android's `JSONObject.quote()`

## 4.4.2 - 2026-06-19

- Fixed: Windows and Linux `onWebViewCreated` type mismatch — platform controllers
  (`InAppWebViewWindowsController`, `LinuxInAppWebViewController`) are now wrapped through
  `controllerFromPlatform` to return proper `InAppWebViewController` instances

## 4.4.1 - 2026-06-16

- Fixed: Android build failure — `URLRequest` constructor calls in `InAppWebViewClient`,
  `InAppWebViewClientCompat`, and `InAppWebViewChromeClient` now pass the 5th `timeoutInterval`
  parameter to match the updated constructor signature

## 4.4.1 - 2026-06-16

- Fixed: Android build failure — `URLRequest` constructor calls in `InAppWebViewClient`,
  `InAppWebViewClientCompat`, and `InAppWebViewChromeClient` now pass the 5th `timeoutInterval`
  parameter to match the updated constructor signature

## 4.4.0 - 2026-06-16

- Feature: Android URLRequest now supports `timeoutInterval` — the InAppWebView will stop
  loading after the specified interval, making rendered HTML available for extraction via
  `getHtml()` even if the page hasn't fully loaded
- Feature: macOS `URLRequest` native extension with full property support —
  `init(fromPluginMap:)` and `toMap()` covering method, body, headers, cache policy,
  network service type, timeout interval, and more
- Refactor: macOS `InAppWebView` uses the new `URLRequest(fromPluginMap:)` extension
  for cleaner URL loading in both initial load and `loadUrl()`
- Chore: `prepare_for_publish.sh` no longer attempts to update CocoaPods podspecs
  (migrated to Swift Package Manager)
- Chore: Updated dependency lock files

## 4.4.0 - 2026-06-16

- Feature: New `URLRequest` native extension with `init(fromPluginMap:)` and `toMap()` —
  supports method, body, headers, cache policy, network service type, timeout interval,
  and more (replaces inline URL construction)
- Refactor: `InAppWebView` uses the new `URLRequest(fromPluginMap:)` extension
  for cleaner URL loading in both initial load and `loadUrl()`

## 4.3.8 - 2026-06-15

- fixed macos setting and removed pods from example
- 'updated deps'

## 4.3.7 - 2026-06-15

- Remove debugPrint dealloc statements from Swift deinit blocks
- published

## 4.3.6 - 2026-06-14

- Merge pull request #147 from arrrrny/fix/issue144-stuck-loading
- fixed timer issue
- bumped gradle
- fix(android): resume global WebView timers when preparing a new InAppWebView
- chore(android): bump Gradle wrapper to 9.1.1 for AGP 9.0
- chore(android): upgrade AGP to 9.0.0
- chore(android): add .kotlin/ to gitignore
- chore: remove accidentally committed .kotlin session file
- fix(android): upgrade Gradle/AGP/Kotlin and migrate off kotlin-android
- Merge branch 'publish-4.3.5'
- 'pub get
- Merge pull request #146 from arrrrny/fix/v4.3.5-build-fixes

## 4.3.5 - 2026-06-12

- Fixed: macOS build failure — removed stray `}` that closed the `InAppWebView` class prematurely,
  leaving `WKNavigationDelegate`/`WKUIDelegate` methods outside the class scope. Also removed
  dead `result` variable reference from `shouldOverrideUrlLoading` (#145)
- Fixed: Android AGP 9+ build failure — replaced `getDefaultProguardFile('proguard-android.txt')`
  with `getDefaultProguardFile('proguard-android-optimize.txt')` in `android/build.gradle` (#143)
- Fixed: Linux build failure with WebKitGTK 2.52+ — migrated deprecated
  `webkit_web_view_run_javascript` → `webkit_web_view_evaluate_javascript` and replaced
  removed synchronous `webkit_web_view_get_snapshot` with async version (#142)
- Fixed: Windows build failure — removed `pluginClass` from pubspec.yaml; the Windows plugin
  is Dart-only (uses `webview_windows` package), so no native CMake project is needed (#142)
- Fixed: CMake include directory visibility for Linux plugin — changed `INTERFACE` to `PUBLIC`
  so the plugin can find its own headers (#142)

## 4.3.4 - 2026-06-12

- Fixed: iOS `type 'int' is not a subtype of type 'WebAuthenticationSupport?'` crash in
  `getHtml()`/`getSettings()` — `InAppWebViewSettings.fromMap()` now converts
  `webAuthenticationSupport` via `WebAuthenticationSupport.fromNativeValue()` instead of
  assigning the raw `int` value from the platform channel map

## 4.3.3 - 2026-06-04

-

## 4.3.2 - 2026-06-04

- fix: use KVC for webAuthenticationSupport to avoid SDK availability issue

## 4.3.1 - 2026-06-04

- Fixed: iOS Passkey/WebAuthn support — wired `webAuthenticationSupport` setting into
  native `WKWebViewWebAuthenticationSupport.boundKeychainForPasskeys` on iOS 16.4+ (#131)
- Fixed: macOS 26 crash in AppKit NSToolbar when InAppBrowser window closes — added
  `isClosing` guard and `window?.delegate = nil` before teardown (#87)
- Fixed: macOS WebView native frame drift with fractional platform view widths —
  overrode `layout()` to explicitly sync frame from superview bounds (#93)
- Fixed: iOS `shouldOverrideUrlLoading` deadlock when adding custom headers — added
  `isNavigatingWithCustomAction` flag to prevent re-entrant navigation callbacks (#132)
- Fixed: `InAppLocalhostServer` fails after app resumes from background — added
  `AppLifecycleListener` to close and reset server state on resume (#113)
- Fixed: `build_runner` fails due to missing `generators` package — added as dev_dependency
  in platform_interface pubspec (#139)
- Feature: `WebAuthenticationSession` now supports `additionalHeaderFields` for custom
  HTTP headers — available on iOS 17.4+ (#100)
- Chore: Raised minimum Flutter version from 3.29.0 to 3.38.6 for iOS touch fix (#128)

## 4.3.0 - 2026-06-03

- Fixed: iOS `onCreateWindow` not respecting client return value — now returns `nil` when
  the client handles the window creation, preventing WebKit from creating an unused
  window WebView (#107)
- Fixed: iOS crash on `InAppWebView.dispose()` when KVO observers fire after disposal —
  added `isDisposed` guard to `observeValue`, made `dispose()` idempotent with
  `isDisposed = true`, added `dispose()` call in `deinit` (#120, #129)
- Fixed: macOS SIGSEGV crash in `callAsyncJavaScript` — added `isDisposed` guard to
  `observeValue`, added optional chaining on `channel?.invokeMethod` calls (#126)
- Chore: Updated minimum iOS build version to 16.0

## 4.2.4 - 2026-06-03

- Feature: WebAuthn (passkey) support — added `webAuthenticationSupport` setting +
  `WebAuthenticationSupport` enum for native passkey authentication in WebViews
  (Upstream PR #2743 @susemeee)
- Feature: Google Pay support — added `paymentRequestEnabled` setting for
  `WebViewFeature.PAYMENT_REQUEST` (Upstream PR #2722 @AzarouAmine)
- Feature: Audio capture for file picker — added `getAudioIntent()` for
  `<input type="file" accept="audio/*">` support (Upstream PR #2823 @PrimozRatej)
- Fixed: takeScreenshot now renders content outside the viewport — disabled scrollbars
  during capture, added layout() before draw() (Upstream PR #2390 @lucasdessy)
- Fixed: AJAX blob interception — use `request.response` instead of undefined `blob`
  variable (Upstream PR #2099 @EArminjon)
- Fixed: Chrome not supported error handling — wrapped `onCustomTabsConnected` in
  try-catch with `onBrowserNotSupported` callback (Upstream PR #2070 @luckyhandler)
- Fixed: Restored working `.g.dart` files after build_runner regeneration
- Chore: Bumped `androidx.webkit:webkit` from 1.13.0 to 1.14.0
- Chore: Added `generators` dependency to platform_interface for proper code generation

## 4.2.4 - 2026-06-03

- Feature: WebAuthn (passkey) support — added `webAuthenticationSupport` setting +
  `WebAuthenticationSupport` enum for native passkey authentication in WebViews
  (Upstream PR #2743 @susemeee)
- Feature: Google Pay support — added `paymentRequestEnabled` setting for
  `WebViewFeature.PAYMENT_REQUEST` (Upstream PR #2722 @AzarouAmine)
- Feature: Audio capture for file picker — added `getAudioIntent()` for
  `<input type="file" accept="audio/*">` support (Upstream PR #2823 @PrimozRatej)
- Fixed: takeScreenshot now renders content outside the viewport — disabled scrollbars
  during capture, added layout() before draw() (Upstream PR #2390 @lucasdessy)
- Fixed: AJAX blob interception — use `request.response` instead of undefined `blob`
  variable (Upstream PR #2099 @EArminjon)
- Fixed: Chrome not supported error handling — wrapped `onCustomTabsConnected` in
  try-catch with `onBrowserNotSupported` callback (Upstream PR #2070 @luckyhandler)
- Fixed: Restored working `.g.dart` files after build_runner regeneration
- Chore: Bumped `androidx.webkit:webkit` from 1.13.0 to 1.14.0
- Chore: Added `generators` dependency to platform_interface for proper code generation

## 4.2.3 - 2026-06-03

- Fixed: Android onWebViewCreated not firing on ~50% release cold starts — deferred JS bridge
  registration (addJavascriptInterface, addDocumentStartJavaScript) to View.post() so binder IPC
  doesn't suppress engine's onPlatformViewCreated dispatch
- Fixed: Changed dismissDialogues setting default from true to false (opt-in behavior)
- Fixed: Android 15 edge-to-edge — skip deprecated setNavigationBarColor/setNavigationBarDividerColor
  APIs on SDK 35+ (PR #2729 @NIKDISSV-Forever)
- Fixed: Java deprecation cleanup — new Handler(Looper.getMainLooper()), clearSessionCookies()
  helper, @SuppressWarnings on WebViewClient classes (PR #2817 @Khairul989)
- Fixed: KeepAlive NPE — use remove() instead of put(null), copy-on-iterate in dispose()
  (PR #2638 @mustafayildiz12)
- Fixed: CVE-2020-6563 — sandbox file access protection in file picker (PR #2243 @AlexV525)
- Fixed: debugAssertNotDisposed() crash — use this.\_channel directly in disposeChannel()
  (PR #2558 @MSOB7YY)
- Fixed: onCreateWindow URL for window.open() — handle HitTestResult.UNKNOWN_TYPE
  (PR #1679 @zopagaduanjr)
- Fixed: pana/pub.dev analysis failure — analysis_options.yaml linter rules (PR #2758 @note11g)
- Fixed: Bumped example app AGP 8.4.0 → 8.6.0
- Feature: KeepAlive URL tracking — added currentUrl to InAppWebViewControllerKeepAliveProps
  (PR #2614 @Hamed233)
- Chore: Added .build/ to .gitignore — removed 3,344 tracked SPM build artifacts
- Chore: Improved changelog generation — root CHANGELOG.md as single source of truth,
  actual commit messages as fallback instead of generic placeholder
- Chore: Created UPSTREAM_ISSUES_TRIAGE.md — comprehensive triage of all 156 upstream issues
- Chore: Created 72 tracking issues, closed 18 non-applicable, notified 25+ upstream PR authors

## 4.2.3 - 2026-06-03

- Prepare for publishing version 4.2.3

## 4.2.2 - 2026-06-03

- Prepare for publishing version 4.2.2

## 4.2.1 - 2026-05-24

- Prepare for publishing version 4.2.1

## 4.2.0 - 2026-05-23

- Prepare for publishing version 4.2.0

## 4.1.0 - 2026-05-23

- Prepare for publishing version 4.1.0

## 4.0.10 - 2026-04-01

- Prepare for publishing version 4.0.10

## 4.0.9 - 2026-04-01

- Prepare for publishing version 4.0.9

## 4.0.9 - 2026-02-17

- Feature: Added clearCookies support for macos

## 4.0.8 - 2026-02-16

- Prepare for publishing version 4.0.8

## 4.0.7 - 2026-02-16

- Fixed: getHtml works on macos, tested on ios,android

## 4.0.6 - 2026-02-16

- Fixed: GetHtml is tested on mac/web

## 4.0.5 - 2026-02-16

- Fix: updated missing linux package reference

- Updated dependencies to use hosted references

## 4.0.3 - 2026-02-16

- Fixed: EdgeInsets conversion issue on getHtml
- Fix: Added getHtml method for macos,windows,web,linux platforms

- Updated dependencies to use hosted references

## 4.0.2 - 2026-02-16

- Prepare for publishing version 4.0.2
- Updated dependencies to use hosted references

## 4.0.0 - 2026-02-16

- Refactored with Gemini-3-Flash
- Updated dependencies to use hosted references
