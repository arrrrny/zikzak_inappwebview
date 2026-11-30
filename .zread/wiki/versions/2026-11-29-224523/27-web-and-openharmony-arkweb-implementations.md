Two very different engines sit at the edges of the ZikZak InAppWebView federated model: the **browser DOM** (via an `<iframe>`) and **OpenHarmony's system ArkWeb** (via a native ArkTS `Web` component). Both plug into the same `InAppWebViewPlatform` contract that every other platform implements, yet they reach it from opposite directions — one is a pure-Dart package compiled to JavaScript with no native layer at all, and the other is a full native HAR module written in ArkTS. This page explains how each one wires into the platform interface, how rendering and the controller bridge work, and — crucially — where the **capabilities diverge** from the "full" mobile/desktop implementations. Understanding these two backends is the key to knowing what your app can and cannot rely on when it targets the web or an OpenHarmony device.

Sources: [zikzak_inappwebview_web.dart](zikzak_inappwebview_web/lib/zikzak_inappwebview_web.dart#L1-L13) [platform.dart](zikzak_inappwebview_ohos/lib/src/platform.dart#L11-L37)

## Two Engines, One Contract

Although the two packages look nothing alike internally, they share a single architectural obligation: register an `InAppWebViewPlatform` instance so the umbrella package's public factories resolve to them. The diagram below shows where each sits relative to the shared contract and the native/engine layer beneath it.

```mermaid
graph TD
    App["Application code<br/>InAppWebView / Controller / CookieManager"]
    PI["InAppWebViewPlatform<br/>(platform_interface)"]
    Web["ZikzakInAppWebViewWebPlatform<br/>(Dart → JS)"]
    Ohos["OhosInAppWebViewPlatform<br/>(Dart)"]
    Iframe["HTMLIFrameElement<br/>+ ui_web view factory"]
    ArkWidget["OhosView<br/>wtf.zikzak/arkweb"]
    ArkNative["ArkWebView.ets<br/>(ArkTS PlatformView)"]
    Engine1["Browser rendering engine"]
    Engine2["System ArkWeb engine"]

    App --> PI
    PI --> Web
    PI --> Ohos
    Web --> Iframe --> Engine1
    Ohos --> ArkWidget --> ArkNative --> Engine2
```

The **endorsement status** is the first structural difference. The web package is *endorsed* — the umbrella declares `default_package: zikzak_inappwebview_web`, so it is pulled in automatically and you never import it directly. The OpenHarmony package is *unendorsed*: it is not in the umbrella's dependency list, so you must add `zikzak_inappwebview_ohos` to your app yourself, and OHOS Flutter auto-registers `OhosInAppWebViewPlatform` through its `dartPluginClass`. This distinction shapes the entire developer experience of each target.

Sources: [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L58-L71) [README.md](zikzak_inappwebview_ohos/README.md#L1-L8) [pubspec.yaml](zikzak_inappwebview_ohos/pubspec.yaml#L16-L23)

| Dimension | Web (`_web`) | OpenHarmony (`_ohos`) |
|---|---|---|
| Endorsement | Endorsed (auto-included) | Unendorsed (add manually) |
| Implementation language | Pure Dart → JS (`package:web`, `dart:js_interop`) | Dart + native ArkTS (`.ets`) HAR |
| Rendering primitive | `HTMLIFrameElement` | ArkUI `Web` component via `OhosView` |
| Registration entry | `registerWith(Registrar)` | `dartPluginClass` + `pluginClass` |
| Transport to engine | Direct DOM/JS interop | `MethodChannel` with JSON strings |
| Runtime requirement | Any modern browser | OHOS Flutter 3.47+, API 23+ |

## The Web Implementation: iframe-Backed Rendering

### Registration and Platform Wiring

The web package follows the standard Flutter web plugin convention: a `registerWith(Registrar)` entry point assigns a fresh `ZikzakInAppWebViewWebPlatform` to `InAppWebViewPlatform.instance`. That platform object overrides exactly three factory methods — the inline widget, the find-in-page interaction controller, and the headless view — mirroring the subset of the contract that a browser can meaningfully support.

Sources: [zikzak_inappwebview_web.dart](zikzak_inappwebview_web/lib/zikzak_inappwebview_web.dart#L6-L12) [in_app_webview_web_platform.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_platform.dart#L8-L35)

### The Element and the View Factory

`InAppWebViewWebElement` is the heart of web rendering. It creates a single `HTMLIFrameElement`, styles it to fill its parent, and instantiates an `InAppWebViewWebController` bound to that iframe. In `build`, it generates a **unique view type** string (keyed on `windowId` or a hash), registers a `platformViewRegistry` view factory that returns the iframe, and wraps it in an `HtmlElementView`. The initial load source is resolved in the constructor in a fixed priority — `initialUrlRequest`, then `initialFile`, then `initialData` — before `onWebViewCreated` fires. Disposal is guarded by a `_disposed` flag so both the widget-level and owning-State teardown paths are idempotent.

Sources: [in_app_webview_web_element.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_element.dart#L10-L79) [in_app_webview_web_element.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_element.dart#L89-L102)

### Controller Capabilities and the Cross-Origin Reality

The `InAppWebViewWebController` maps the platform controller surface onto iframe operations. Its defining characteristic is that **every meaningful operation is wrapped in `try/catch` fallbacks** because the browser's same-origin policy blocks access to `contentDocument`/`contentWindow` for cross-origin frames. Navigation sets `_iframe.src`; HTML data uses `srcdoc` (deliberately, to keep the frame same-origin so console interception and JS evaluation still work); `getUrl`, `getTitle`, `getHtml`, `reload`, `goBack`/`goForward`, and `evaluateJavascript` all degrade gracefully when the frame is cross-origin. `getHtml` in particular tries three strategies in sequence — `contentDocument`, `contentWindow.document`, then raw JS interop — before returning `null`.

Sources: [in_app_webview_web_controller.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_controller.dart#L169-L206) [in_app_webview_web_controller.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_controller.dart#L322-L374)

| Controller method | Web behavior | Limitation |
|---|---|---|
| `loadUrl` / `loadFile` / `loadData` | Sets `src` / `assets/` URL / `srcdoc` or data URI | — |
| `getUrl` / `getTitle` | Reads `contentWindow` / `contentDocument` | `null` when cross-origin |
| `evaluateJavascript` | Injects a `<script>` element | Return value **not captured** |
| `reload` / `goBack` / `goForward` | `contentWindow` history/location | No-op when cross-origin |
| `takeScreenshot` / `createPdf` | **Stubs returning `null`** | Out of scope by spec |
| `getProgress` | Returns `null` | Not supported on a bare iframe |

Sources: [in_app_webview_web_controller.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_controller.dart#L208-L320) [screenshot_pdf_delegation_test.dart](zikzak_inappwebview_web/test/screenshot_pdf_delegation_test.dart#L6-L25)

### Console Interception and the JavaScript Bridge

Because a browser iframe has no native console pipe, the web controller **synthesizes** one. On each `load`, it injects a small script that overrides `console.log/warn/error/debug/info` to `postMessage` a JSON envelope to the parent window; the controller listens on `window` for those messages and forwards them to `onConsoleMessage`. The same `window` `message` channel backs the JavaScript handler bridge — `addJavaScriptHandler` registers a callback in a map and lazily installs a listener that dispatches by `handlerName`. Disposal clears the handler map and removes the listener, keeping the global `window` clean.

Sources: [in_app_webview_web_controller.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_controller.dart#L22-L76) [in_app_webview_web_controller.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_controller.dart#L78-L167) [in_app_webview_web_controller.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_controller.dart#L388-L431)

### Headless and Find-in-Page

`HeadlessInAppWebViewWeb` reuses the same controller but appends an off-screen iframe (`visibility:hidden`, positioned at `-9999px`) to `document.body`, sizing it from `initialSize` and allowing runtime `setSize`/`getSize`. `FindInteractionControllerWeb`, by contrast, is an explicit **no-op** — all four methods are empty, so find-in-page silently does nothing on web.

Sources: [headless_in_app_webview_web.dart](zikzak_inappwebview_web/lib/src/headless_in_app_webview_web.dart#L10-L141) [find_interaction_controller_web.dart](zikzak_inappwebview_web/lib/src/find_interaction_controller_web.dart#L5-L27)

## The OpenHarmony (ArkWeb) Implementation

### Dual Plugin Classes and the Dart Layer

OpenHarmony needs *two* registered classes, declared together in the package's `pubspec.yaml`: a native `pluginClass: ZikzakInAppWebViewPlugin` (the ArkTS entry) and a `dartPluginClass: OhosInAppWebViewPlatform` (the Dart entry). On the Dart side, `OhosInAppWebViewPlatform` overrides the widget, controller (both instance and a `'static'` variant), and cookie-manager factories. Its `OhosInAppWebViewWidget` renders an `OhosView` — a widget supplied by the OHOS Flutter SDK fork, used here without an explicit import — with view type `wtf.zikzak/arkweb`, passing settings, user scripts, and the initial load source as a JSON `creationParams` string. Notably, the widget **refuses** headless/keepAlive/windowId adoption, throwing `UnsupportedError` rather than pretending to support it.

Sources: [pubspec.yaml](zikzak_inappwebview_ohos/pubspec.yaml#L16-L23) [platform.dart](zikzak_inappwebview_ohos/lib/src/platform.dart#L11-L96)

### The Dart Controller and Method-Channel Bridge

`OhosInAppWebViewController` speaks to native ArkWeb over a per-instance `MethodChannel('wtf.zikzak/arkweb_$id')`, passing **every argument and result as a JSON string**. The controller installs a method-call handler that decodes native events and fans them out to the app's callbacks (`onLoadStart`, `onProgressChanged`, `onReceivedError`, `shouldOverrideUrlLoading`, permission prompts, and JS-handler calls). A notable piece of cross-platform engineering is `_errorTypeFromCode`, which maps ArkWeb's `net_error_list.h`-style negative codes onto the shared `WebResourceErrorType` taxonomy so an app can distinguish DNS, timeout, and TLS failures instead of string-matching a description. Disposal is idempotent and, when not keep-alive, fires the native `dispose` while swallowing only `MissingPluginException` (a sign the platform-view owner already tore the native side down).

Sources: [controller.dart](zikzak_inappwebview_ohos/lib/src/controller.dart#L52-L188) [controller.dart](zikzak_inappwebview_ohos/lib/src/controller.dart#L7-L50) [controller.dart](zikzak_inappwebview_ohos/lib/src/controller.dart#L305-L323)

### The Native ArkTS Layer and JavaScript Bridge

The native side is where ArkWeb's real work happens. `ZikzakInAppWebViewPlugin` registers the `wtf.zikzak/arkweb` view factory and a separate `wtf.zikzak/arkweb_cookies` channel backed by `webview.WebCookieManager`. `ArkWebView.ets` implements the `PlatformView` around an ArkUI `Web` component, wiring every declarative callback (`onPageBegin`, `onProgressChange`, `onConsole`, `onErrorReceive`, `onShowFileSelector`, etc.) back to Dart. The JavaScript bridge is injected at document-start as a `BRIDGE` script that installs `globalThis.zikzak_inappwebview.callHandler` and routes replies through a `__zikzakArkWeb` `javaScriptProxy`. The sequence below shows a page-initiated handler call and its asynchronous reply.

```mermaid
sequenceDiagram
    participant Page as Page JS
    participant Bridge as __zikzakArkWeb proxy
    participant Native as ArkWebView.ets
    participant Dart as OhosInAppWebViewController

    Page->>Bridge: zikzak_inappwebview.callHandler('echo', args)
    Bridge->>Native: callHandler(JSON {handlerName,args,callId,documentId})
    Native->>Dart: ask('onCallJsHandler', ...)
    Dart-->>Native: JSON-encoded return value
    Native->>Page: runJavaScript setTimeout → __zikzakArkWebReply(...)
    Note over Native,Page: Reply runs in a new task to avoid re-entering runJavaScript
```

Sources: [ZikzakInAppWebViewPlugin.ets](zikzak_inappwebview_ohos/ohos/src/main/ets/ZikzakInAppWebViewPlugin.ets#L13-L48) [ArkWebView.ets](zikzak_inappwebview_ohos/ohos/src/main/ets/ArkWebView.ets#L70-L91) [ArkWebView.ets](zikzak_inappwebview_ohos/ohos/src/main/ets/ArkWebView.ets#L216-L232) [ArkWebView.ets](zikzak_inappwebview_ohos/ohos/src/main/ets/ArkWebView.ets#L382-L470)

### The Navigation-Policy Replay Boundary

ArkWeb's `onOverrideUrlLoading` veto callback is **synchronous**, but the public Dart navigation policy is **asynchronous**. The implementation reconciles this by cancelling and *replaying* only **main-frame GET** requests — preserving headers — while a generation counter invalidates any outstanding decision when a newer navigation arrives. POST bodies and subframe identities cannot be recovered from the native callback, so those requests continue natively and are never surfaced as cancellable async events. This is the single most important behavioral asymmetry to understand when porting navigation-guard logic to OpenHarmony.

Sources: [ArkWebView.ets](zikzak_inappwebview_ohos/ohos/src/main/ets/ArkWebView.ets#L234-L267) [README.md](zikzak_inappwebview_ohos/README.md#L55-L62)

### Cookie Management Without a Dart Mirror

`OhosCookieManager` deliberately does **not** mirror cookies in Dart. It formats a plain `set-cookie` string (using `HttpDate` only — never `dart:io`'s validating `Cookie`, which would reject values the engine accepts) and delegates storage to the native `WebCookieManager`, which owns persistence. `getCookies` filters the native inventory by host, path scope, and Secure transport; deletion expires the *stored* row (preserving its Secure/HttpOnly/SameSite flags) and verifies success against a re-read inventory. This keeps a single source of truth in the system cookie jar.

Sources: [cookie_manager.dart](zikzak_inappwebview_ohos/lib/src/cookie_manager.dart#L10-L110) [cookie_manager.dart](zikzak_inappwebview_ohos/lib/src/cookie_manager.dart#L145-L192)

### Settings and User Scripts Before Acknowledgment

Settings and user scripts are applied through an `@Observed` `ArkWebState` model. Pre-mount changes are stored and consumed by the first build; mounted changes go through `updateConfiguration`, which posts a frame callback so the configuration `Future` resolves only *after* ArkUI has applied it. User scripts run in the page content world (isolated worlds throw), with document-start/end ordering and origin rules; the bridge script itself is injected first at document-start. `pageZoom`/`textZoom` are intentionally **not** mapped, because ArkWeb's declarative `Web` exposes no equivalent page-zoom attribute.

Sources: [ArkWebView.ets](zikzak_inappwebview_ohos/ohos/src/main/ets/ArkWebView.ets#L93-L116) [ArkWebView.ets](zikzak_inappwebview_ohos/ohos/src/main/ets/ArkWebView.ets#L185-L199) [ArkWebView.ets](zikzak_inappwebview_ohos/ohos/src/main/ets/ArkWebView.ets#L325-L352) [ArkWebView.ets](zikzak_inappwebview_ohos/ohos/src/main/ets/ArkWebView.ets#L395-L407)

## Capability Comparison: What Each Backend Actually Delivers

The following matrix captures the practical envelope of each implementation, based strictly on the implemented surface and the documented exclusions.

| Capability | Web (`_web`) | OpenHarmony (`_ohos`) |
|---|---|---|
| Inline rendering | `<iframe>` via `HtmlElementView` | Native ArkUI `Web` via `OhosView` |
| URL / HTML / asset load | Yes (`src` / `srcdoc` / `assets/`) | Yes (native `loadUrl` / `loadData` / `$rawfile`) |
| Back / forward / reload / stop | Yes (cross-origin–limited) | Yes (native) |
| JS evaluation result | Not captured | Decoded JSON, incl. async handlers |
| Console messages | Synthesized via `postMessage` | Native `onConsole` |
| Navigation veto (async) | Not offered | Main-frame GET only (replay) |
| Cookies | Not implemented here | Full native jar (HttpOnly, scoping) |
| Screenshot / PDF | Stub `null` | Not in initial scope |
| Headless | Off-screen iframe | **Unsupported** (throws) |
| Find-in-page | No-op | Not in initial scope |
| Isolated content worlds | N/A | **Unsupported** (throws) |

Sources: [in_app_webview_web_controller.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_controller.dart#L208-L320) [platform.dart](zikzak_inappwebview_ohos/lib/src/platform.dart#L49-L56) [README.md](zikzak_inappwebview_ohos/README.md#L22-L66)

## Testing Each Backend

The two packages validate at different layers, which reflects their natures. The web package ships a **Dart behavioral test** that locks the screenshot/PDF contract to "returns `null` without throwing" — the only meaningful assertion for a browser stub. OpenHarmony splits validation in two: `test/arkweb_contract_test.dart` exercises the **Dart method-channel contracts** (JS-handler round-trips with Unicode, permission denial defaults, navigation-policy controller identity, net-error code mapping, cookie scoping/deletion, RFC 1123 expiry), while `example/integration_test/arkweb_test.dart` is the **on-device acceptance test** that proves real ArkWeb rendering, early-script timing, JS replies, and cookie persistence on an API 23+ device.

Sources: [screenshot_pdf_delegation_test.dart](zikzak_inappwebview_web/test/screenshot_pdf_delegation_test.dart#L12-L26) [arkweb_contract_test.dart](zikzak_inappwebview_ohos/test/arkweb_contract_test.dart#L44-L204) [arkweb_test.dart](zikzak_inappwebview_ohos/example/integration_test/arkweb_test.dart#L12-L128) [README.md](zikzak_inappwebview_ohos/README.md#L68-L81)

## Where to Go Next

Having seen how the browser and ArkWeb backends realize the shared contract, continue with the other native implementations to complete the platform picture — [Android Native Layer (Java)](23-android-native-layer-java), [Apple Native Layer (Swift and Swift Package Manager)](24-apple-native-layer-swift-and-swift-package-manager), [Linux WPE WebKit Backend](25-linux-wpe-webkit-backend), and [Windows WebView2 Facade and the DevTools Fork](26-windows-webview2-facade-and-the-devtools-fork). To understand the contract seam both packages implement, read [The Platform Interface: The Contract Seam](8-the-platform-interface-the-contract-seam); for the cross-platform JavaScript bridge these two approximate differently, see [The JavaScript Bridge Global and Handler Wiring](5-the-javascript-bridge-global-and-handler-wiring). Finally, [Cookies, Web Storage, and Credential Management](15-cookies-web-storage-and-credential-management) contrasts the ArkWeb native-jar approach against the other platforms' cookie stores.