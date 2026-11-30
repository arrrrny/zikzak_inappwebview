This page examines the Android implementation shipped by `zikzak_inappwebview_android`: a Java Android library that adapts Flutter platform views and method channels to Android `WebView`, Chrome Custom Tabs, headless WebViews, and process-wide WebView services. The focus is the native architecture an advanced contributor needs before modifying bridge behavior, lifecycle handling, security interception, or platform-view creation.

Sources: [build.gradle](zikzak_inappwebview_android/android/build.gradle#L28-L70), [InAppWebViewFlutterPlugin.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/InAppWebViewFlutterPlugin.java#L29-L72)

## Architectural Position

The Android native layer sits between the federated Dart platform implementation and the Android WebView runtime. `AndroidInAppWebViewPlatform` constructs Android controllers and widgets, while the Java plugin registers the platform-view factory and all native method-channel handlers. The native side therefore has two distinct object graphs: **process-scoped managers** for global services and **per-instance WebViews** for actual page content.

Sources: [inappwebview_platform.dart](zikzak_inappwebview_android/lib/src/inappwebview_platform.dart#L20-L67), [InAppWebViewFlutterPlugin.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/InAppWebViewFlutterPlugin.java#L87-L117)

```mermaid
flowchart TD
    A[Flutter Android Platform Interface] --> B[AndroidInAppWebViewPlatform]
    B --> C[AndroidInAppWebViewWidget]
    C --> D[FlutterWebViewFactory]
    D --> E[FlutterWebView]
    E --> F[InAppWebView]
    F --> G[WebViewChannelDelegate]
    F --> H[InAppWebViewClient / ChromeClient]
    F --> I[JavaScriptBridgeInterface]
    J[InAppWebViewFlutterPlugin] --> K[Process Managers]
    J --> D
    K --> L[Cookies / Proxy / Storage / Browser / Headless]
```

The important architectural distinction is that platform-view creation is not the same operation as WebView construction. The factory may reuse a kept-alive or headless instance, while the WebView constructor wires the per-instance channel and the `prepare()` method installs clients, settings, and deferred JavaScript infrastructure.

Sources: [FlutterWebViewFactory.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/FlutterWebViewFactory.java#L27-L79), [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L237-L262)

## Plugin Bootstrap and Native Package Map

`InAppWebViewFlutterPlugin` implements both `FlutterPlugin` and `ActivityAware`. Engine attachment stores the application context, binary messenger, assets, and nullable activity, then constructs the browser, headless, Custom Tabs, platform-view, cookie, storage, credential, service-worker, feature, proxy, print, tracing, and process-global managers. The activity may legitimately be absent at this point because engine attachment and activity attachment are ordered by the host lifecycle.

Sources: [InAppWebViewFlutterPlugin.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/InAppWebViewFlutterPlugin.java#L75-L117)

| Native package | Responsibility | Representative type |
|---|---|---|
| `webview` | Platform-view creation, per-view channel, WebView clients | `FlutterWebViewFactory`, `WebViewChannelDelegate` |
| `webview.in_app_webview` | Concrete WebView and composition/input behavior | `InAppWebView`, `InputAwareWebView` |
| `headless_in_app_webview` | Off-screen instances, LRU cap, readiness gate | `HeadlessInAppWebViewManager` |
| `in_app_browser` and `chrome_custom_tabs` | Activity-based browsing surfaces | `InAppBrowserManager` |
| `content_blocker` | Rule parsing and request-time matching | `ContentBlockerHandler` |
| `security` | URL, HTTPS, certificate, and response policy | `ZikZakSecurityManager` |
| `types` and `plugin_scripts_js` | Wire conversion and injected JavaScript | `UserContentController`, `JavaScriptBridgeJS` |

Sources: [InAppWebViewFlutterPlugin.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/InAppWebViewFlutterPlugin.java#L10-L21), [AndroidManifest.xml](zikzak_inappwebview_android/android/src/main/AndroidManifest.xml#L4-L39)

Engine detachment disposes managers in reverse service order and removes activity lifecycle callbacks when the activity detaches. Configuration changes unregister and later re-register the Custom Tabs activity callbacks, which prevents stale activity references from surviving recreation.

Sources: [InAppWebViewFlutterPlugin.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/InAppWebViewFlutterPlugin.java#L119-L181), [InAppWebViewFlutterPlugin.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/InAppWebViewFlutterPlugin.java#L183-L221)

## Platform-View Creation and Reuse

`FlutterWebViewFactory` is registered under the view type `wtf.zikzak/zikzak_inappwebview` and receives creation parameters using `StandardMessageCodec`. Its `create()` method first looks for a running headless WebView identified by `headlessWebViewId`; if found, it detaches that native instance and transfers it into the platform view. Otherwise it may reuse a `keepAliveId` instance, removing the old parent before reattachment.

Sources: [InAppWebViewFlutterPlugin.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/InAppWebViewFlutterPlugin.java#L92-L100), [FlutterWebViewFactory.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/FlutterWebViewFactory.java#L18-L60)

A reused instance skips the initial load. A newly constructed `FlutterWebView` is registered in the keep-alive map when applicable and receives `makeInitialLoad(params)` exactly once. This is the native mechanism that makes reattachment stateful rather than recreating a page from scratch.

Sources: [FlutterWebViewFactory.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/FlutterWebViewFactory.java#L62-L79)

`FlutterWebView` is a composition root rather than a `WebView` subclass. It parses initial settings and user scripts, creates `InAppWebView`, wraps it in `PullToRefreshLayout`, attaches a `FindInteractionController`, and returns the outer layout from `getView()`. This means the platform view’s visible root is normally the pull-to-refresh container, not the WebView itself.

Sources: [FlutterWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/FlutterWebView.java#L42-L88)

Initial navigation is deliberately deferred with `View.post()` unless a window transport was wired. The post ensures JavaScript bridge registration precedes renderer page execution, including cached pages and sleeping-tab restoration. For `windowId` creation, the factory path consumes a parked `WebViewTransport` message and, when document-start scripts are supported, schedules `prepareAndAddUserScripts()` separately because Chromium does not reliably apply them to window-id-created WebViews.

Sources: [FlutterWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/FlutterWebView.java#L90-L180)

The Dart widget supplies exactly the identifiers consumed by the factory: `windowId`, `headlessWebViewId`, and `keepAliveId`. Hybrid composition is selected from `initialSettings.useHybridComposition`, defaulting to true, and determines whether Flutter uses an expensive Android view surface or the virtual-display path.

Sources: [in_app_webview.dart](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview.dart#L227-L282), [in_app_webview.dart](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview.dart#L287-L300)

## Channel Topology

Every `InAppWebView` creates a method channel named `wtf.zikzak/zikzak_inappwebview_` plus the native object id. `WebViewChannelDelegate` installs itself as the handler and dispatches through the `WebViewChannelDelegateMethods` enum, which makes unknown methods fail explicitly with `notImplemented()` rather than silently falling through.

Sources: [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L128-L160), [WebViewChannelDelegate.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/WebViewChannelDelegate.java#L65-L85), [WebViewChannelDelegateMethods.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/WebViewChannelDelegateMethods.java#L3-L87)

| Channel | Scope | Native owner |
|---|---|---|
| `wtf.zikzak/zikzak_inappwebview_manager` | Global WebView package, cache, debugging, keep-alive disposal | `InAppWebViewManager` |
| `wtf.zikzak/zikzak_inappwebview_<id>` | One inline or browser WebView | `WebViewChannelDelegate` |
| `wtf.zikzak/flutter_headless_inappwebview` | Headless creation, cap, disposal | `HeadlessInAppWebViewManager` |
| `wtf.zikzak/flutter_headless_inappwebview_<id>` | One headless instance’s size and lifecycle | `HeadlessWebViewChannelDelegate` |
| `wtf.zikzak/zikzak_inappbrowser` | Browser activity and system-browser launch | `InAppBrowserManager` |
| `wtf.zikzak/zikzak_inappwebview_cookiemanager` | Process cookie store | `MyCookieManager` |
| `wtf.zikzak/zikzak_inappwebview_proxycontroller` | Global proxy override | `ProxyManager` |

Sources: [InAppWebViewManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/InAppWebViewManager.java#L33-L48), [HeadlessInAppWebViewManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/headless_in_app_webview/HeadlessInAppWebViewManager.java#L41-L77), [MyCookieManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/MyCookieManager.java#L28-L39), [ProxyManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/proxy/ProxyManager.java#L19-L30)

`ChannelDelegateImpl` centralizes handler installation and disposal: construction calls `setMethodCallHandler(this)`, while disposal clears the handler and nulls the channel. Native events travel back through typed callback classes; asynchronous callbacks return through `invokeMethod`, and synchronous operations use `Util.invokeMethodAndWaitResult` where the Android API requires a blocking result.

Sources: [ChannelDelegateImpl.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/types/ChannelDelegateImpl.java#L10-L36), [WebViewChannelDelegate.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/WebViewChannelDelegate.java#L1168-L1235)

## WebView Preparation and Clients

`InAppWebView` extends `InputAwareWebView`, which extends Android `WebView`. Its constructor installs the per-instance channel before any page work begins. `prepare()` resumes global timers, installs `InAppWebViewChromeClient`, selects a `WebViewClient` implementation, optionally installs a render-process client, applies settings, and schedules bridge registration.

Sources: [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L128-L134), [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L302-L350)

Client selection is version-sensitive. The implementation checks the current WebView package and Chromium major version; known Chromium WebView versions at or above 73 use `InAppWebViewClientCompat`, while other implementations fall back to `InAppWebViewClient` for compatibility with a documented Chromium defect.

Sources: [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L264-L300)

The base `InAppWebViewClient` is also a security interception point. Before normal navigation handling it validates URL safety, enforces HTTPS-only policy, optionally upgrades HTTP URLs, and only then invokes the configurable `shouldOverrideUrlLoading` behavior. Response processing can add security headers through `ZikZakSecurityManager` without replacing the original response on failure.

Sources: [InAppWebViewClient.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebViewClient.java#L62-L78), [InAppWebViewClient.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebViewClient.java#L104-L150), [InAppWebViewClient.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebViewClient.java#L152-L231)

`InAppWebViewChromeClient` handles browser chrome concerns that are not part of page navigation: file chooser activity results, custom fullscreen views, JavaScript dialogs, geolocation prompts, and permission requests. It registers itself with the plugin activity binding and, for browser activities, with the browser’s activity-result listener collection.

Sources: [InAppWebViewChromeClient.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebViewChromeClient.java#L72-L132)

## JavaScript Bridge and User Scripts

The Android bridge global is `window.zikzak_inappwebview`. Its injected `callHandler` function allocates a promise callback id, invokes the Java interface’s `_callHandler`, and stores `resolve` and `reject` on the global object. A cross-origin frame fallback forwards calls to `window.top` when the frame itself has no bridge object.

Sources: [JavaScriptBridgeJS.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/plugin_scripts_js/JavaScriptBridgeJS.java#L6-L19), [JavaScriptBridgeJS.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/plugin_scripts_js/JavaScriptBridgeJS.java#L217-L242)

Registration is deferred inside `prepare()` with `post()`. The native code explicitly avoids calling `addJavascriptInterface()` and document-start script registration synchronously during platform-view creation because their renderer binder IPC can interfere with Flutter’s platform-view-created dispatch. Runtime exceptions are logged instead of escaping from the main looper.

Sources: [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L453-L503)

`JavaScriptBridgeInterface._callHandler` marshals work onto the WebView looper. Internal handlers such as print, async JavaScript evaluation, and content-world evaluation are resolved natively; all other handler names are forwarded to Dart through `onCallJsHandler`. The Dart result is converted back into JavaScript that resolves or rejects the stored promise and deletes its callback entry.

Sources: [JavaScriptBridgeInterface.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/JavaScriptBridgeInterface.java#L46-L62), [JavaScriptBridgeInterface.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/JavaScriptBridgeInterface.java#L92-L168)

`prepareAndAddUserScripts()` registers the promise polyfill, bridge script, optional console and print scripts, focus/blur scripts, AJAX/fetch interception, resource-load reporting, and initial user scripts. `UserContentController` stores plugin and user scripts by injection time and uses AndroidX document-start script handlers when `DOCUMENT_START_SCRIPT` is available; failures are caught and logged because Chromium may not yet be ready during cold starts.

Sources: [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L974-L1023), [UserContentController.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/types/UserContentController.java#L43-L52), [UserContentController.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/types/UserContentController.java#L181-L239)

For broader bridge semantics and handler naming rules, continue with [The JavaScript Bridge Global and Handler Wiring](5-the-javascript-bridge-global-and-handler-wiring).

## Settings, Feature Gating, and Content Blockers

Settings are represented twice: as a wire map and as `InAppWebViewSettings`. Initial values are applied during `prepare()`, while `setSettings()` compares old and new values and applies only changed capabilities. AndroidX feature checks, SDK checks, and defensive `ClassCastException` handling are pervasive because OEM WebView wrappers do not always honor standard `WebSettings` contracts.

Sources: [InAppWebViewSettings.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebViewSettings.java#L1-L40), [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L566-L599), [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L2290-L2358)

The content blocker model is a list of trigger/action pairs. `ContentBlockerHandler.checkUrl()` matches URL filters, resource types, domains, load type, and top-frame constraints. A block returns an empty `WebResourceResponse`; CSS actions inject display-hiding JavaScript; HTTPS actions can fetch and reconstruct the response from the upgraded URL.

Sources: [ContentBlocker.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/content_blocker/ContentBlocker.java#L5-L32), [ContentBlockerHandler.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/content_blocker/ContentBlockerHandler.java#L52-L108), [ContentBlockerHandler.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/content_blocker/ContentBlockerHandler.java#L151-L230)

## Headless WebView Architecture

`HeadlessInAppWebViewManager` owns a map of live headless instances and a last-used timestamp map. The default hard cap is three. Creation at the cap evicts the least-recently-used instance, not the oldest registration, because long-lived sessions are more likely to be active and native instances can outlive a Dart hot restart.

Sources: [HeadlessInAppWebViewManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/headless_in_app_webview/HeadlessInAppWebViewManager.java#L45-L68), [HeadlessInAppWebViewManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/headless_in_app_webview/HeadlessInAppWebViewManager.java#L110-L146)

Each headless run constructs a `FlutterWebView`, wraps it in `HeadlessInAppWebView`, prepares its size, and attaches it to a dedicated off-screen container. The `run()` completion is gated by `firstNavigationCompleted`, which fires on the first terminal navigation event; if no initial load was requested, completion is immediate. This prevents a consumer’s first real navigation from racing renderer startup.

Sources: [HeadlessInAppWebViewManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/headless_in_app_webview/HeadlessInAppWebViewManager.java#L163-L206), [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L165-L172)

`HeadlessWebViewContainer` adds a non-focusable, non-touchable `WindowManager` window positioned off-screen. It late-binds an activity window when the first container was created from the application context, avoiding a permanently windowless container while never allowing window attachment failure to crash the app.

Sources: [HeadlessWebViewContainer.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/headless_in_app_webview/HeadlessWebViewContainer.java#L37-L79), [HeadlessWebViewContainer.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/headless_in_app_webview/HeadlessWebViewContainer.java#L82-L165)

When a headless instance becomes a visible platform view, `disposeAndGetFlutterWebView()` restores match-parent layout, removes the view from its old parent, and nulls the wrapper’s `flutterWebView` reference before disposal so the transferred WebView is not destroyed. The factory then treats it as an existing instance and skips the initial load.

Sources: [HeadlessInAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/headless_in_app_webview/HeadlessInAppWebView.java#L123-L143), [FlutterWebViewFactory.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/FlutterWebViewFactory.java#L36-L45)

## Keep-Alive and Input/Composition Lifecycle

`FlutterWebView.dispose()` only destroys the contained WebView when `keepAliveId` is null. Likewise, Flutter-view detachment destroys the WebView only for non-kept-alive instances. Kept-alive instances therefore survive view detachment and are removed explicitly through the manager’s `disposeKeepAlive` path.

Sources: [FlutterWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/FlutterWebView.java#L183-L225), [InAppWebViewManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/InAppWebViewManager.java#L143-L149)

`InputAwareWebView` exists for pre-N input-connection behavior and virtual-display composition. It mirrors Chromium’s proxy input connection onto the IME thread, locks that connection during resize-sensitive intervals, and resets it when focus leaves the WebView. Hybrid composition bypasses these proxy paths.

Sources: [InputAwareWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InputAwareWebView.java#L17-L37), [InputAwareWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InputAwareWebView.java#L67-L139)

## Browser Activities and Process Services

`InAppBrowserManager` serializes browser creation arguments into an activity `Bundle` and launches `InAppBrowserActivity`. Its system-browser path resolves candidate activities and excludes the current package when possible, preventing accidental recursive launches of the host app.

Sources: [InAppBrowserManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/in_app_browser/InAppBrowserManager.java#L111-L168), [InAppBrowserManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/in_app_browser/InAppBrowserManager.java#L170-L211)

The Android manifest declares the in-app browser, transparent Custom Tabs and Trusted Web Activity variants, single-instance variants, the action receiver, Flutter embedded-view preview support, and the AndroidX drop-data provider. These declarations are part of the native contract; browser features cannot work when the host manifest merger drops them.

Sources: [AndroidManifest.xml](zikzak_inappwebview_android/android/src/main/AndroidManifest.xml#L4-L47)

Process services use AndroidX and SDK feature gates rather than assuming every device exposes the same WebView capabilities. `ProxyManager`, for example, initializes `ProxyController` only when `PROXY_OVERRIDE` is supported and reports false when unavailable. `MyCookieManager` lazily initializes the Chromium cookie manager and handles missing WebView packages without treating every initialization failure as fatal.

Sources: [ProxyManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/proxy/ProxyManager.java#L33-L66), [MyCookieManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/MyCookieManager.java#L109-L141)

## Disposal and Threading Model

`InAppWebView.dispose()` is main-thread-affine: a background-thread call reposts itself to the main looper. It then disposes the channel first, stops loading, removes callbacks, clears JavaScript callback maps and web-message objects, disables JavaScript, removes the bridge interface, installs dummy clients, disposes controllers and real clients, removes window messages and views, clears history, and immediately calls `destroy()`.

Sources: [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L3777-L3826), [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L3828-L3904)

Disposal intentionally does not clear the HTTP cache. Android’s WebView HTTP cache is application-wide, so wiping it during every instance disposal would damage unrelated WebViews; explicit cache clearing remains available through `clearAllCache()`.

Sources: [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L3891-L3903), [InAppWebViewManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/InAppWebViewManager.java#L200-L204)

The native build targets Java 17, `compileSdk 36`, and `minSdk 24`, with AndroidX WebKit 1.15.0 and browser 1.8.0. Java unit tests exist for bundle and cookie utilities, while behavioral contracts for headless lifecycle, browser close behavior, controller calls, and bridge registration are exercised from the package’s Dart test suite.

Sources: [build.gradle](zikzak_inappwebview_android/android/build.gradle#L28-L70), [test directory](zikzak_inappwebview_android/test)

## Reading Path

After this page, inspect [Apple Native Layer (Swift and Swift Package Manager)](24-apple-native-layer-swift-and-swift-package-manager) for the contrasting native client architecture, then [Disposal Lifecycle and KeepAlive Patterns](16-disposal-lifecycle-and-keepalive-patterns) for cross-platform lifecycle semantics. For verification commands and platform-specific test boundaries, continue to [Testing Strategy and Per-Package Commands](28-testing-strategy-and-per-package-commands).