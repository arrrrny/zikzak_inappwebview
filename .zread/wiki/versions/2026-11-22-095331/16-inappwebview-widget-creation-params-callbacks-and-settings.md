The `InAppWebView` widget is the primary entry point for embedding an inline native WebView in a Flutter widget tree. It is a thin `StatefulWidget` that delegates all construction and lifecycle work to a platform-abstracted `PlatformInAppWebViewWidget` instance. Understanding how its three constructor paths relate — the ergonomic factory, the raw platform constructor, and the underlying `PlatformInAppWebViewWidgetCreationParams` — is the prerequisite for using navigation callbacks, gesture handling, and per-instance settings correctly. This page documents that creation surface: what you pass in, what fires back, and how the settings object shapes native behaviour across six platforms.

Sources: [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L22-L40), [platform_inappwebview_widget.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_widget.dart#L155-L208)

## Three Constructors, One Widget

`InAppWebView` exposes two public construction paths plus one private state class. The **factory constructor** `InAppWebView(...)` is what application code calls; it accepts a flat list of roughly sixty named parameters (initial content, settings, callbacks, controllers) and internally builds a `PlatformInAppWebViewWidgetCreationParams` before delegating to `InAppWebView.fromPlatformCreationParams`. The **`fromPlatformCreationParams`** constructor wraps that params object in a `PlatformInAppWebViewWidget` (which dispatches to the registered platform implementation via `InAppWebViewPlatform.instance`). The **`fromPlatform`** constructor is the escape hatch for callers who already hold a platform-specific widget instance — it is `const` and performs no transformation.

```mermaid
flowchart TD
    A["InAppWebView(...) factory"] -->|"builds"| B["PlatformInAppWebViewWidgetCreationParams"]
    B --> C["InAppWebView.fromPlatformCreationParams"]
    C -->|"wraps in"| D["PlatformInAppWebViewWidget(params)"]
    D -->|"dispatches via"| E["InAppWebViewPlatform.instance"]
    E --> F["Android / iOS / macOS / Web / Windows / Linux impl"]
    G["InAppWebView.fromPlatform"] -->|"holds directly"| F
    A -.->|"delegates to"| C
```

The state class `_InAppWebViewState` is deliberately minimal: its `build` method simply returns `widget.platform.build(context)`, and its `dispose` method calls `widget.platform.dispose()`. All real behaviour — platform view creation, channel wiring, callback dispatch — lives behind the platform interface. The widget itself also implements `Disposable` and exposes `dispose({bool isKeepAlive = false})` so callers who own the widget (rather than letting the element tree own it) can release native resources explicitly.

Sources: [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L28-L40), [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L576-L598), [platform_inappwebview_widget.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_widget.dart#L14-L153)

## Creation Parameters

The factory's named parameters fall into four cohesive groups. **Initial content** is mutually exclusive across three slots: `initialUrlRequest` (a `URLRequest` with URL, method, headers, body, cache policy, and timeout), `initialFile` (an asset path loaded via `loadFile` semantics), and `initialData` (an `InAppWebViewInitialData` carrying a data string, MIME type, encoding, base URL, and history URL). Only one should be supplied; supplying multiple is a caller error even though the type system permits it.

**Initial configuration** covers `initialSettings` (an `InAppWebViewSettings` instance, documented in its own section below), `initialUserScripts` (an `UnmodifiableListView<UserScript>` injected at document start or end), `contextMenu` (a `ContextMenu` with custom menu items and lifecycle hooks), `webViewEnvironment` (a `WebViewEnvironment` used only by the Windows implementation to share process-level configuration), and `keepAlive` (an `InAppWebViewKeepAlive` token that preserves the native WebView across widget rebuilds).

**Layout and gesture** parameters are `gestureRecognizers` (a set of `OneSequenceGestureRecognizer` factories that claim pointer events before the platform view does), `layoutDirection` (a `TextDirection` override for the embedded WebView), `preventGestureDelay` (an iOS-specific flag that removes the 300 ms tap delay caused by Flutter's gesture arena), and `windowId` (used internally when a `CreateWindowAction` spawns a child WebView).

**Controllers and environment** include `pullToRefreshController` (a `PullToRefreshController` that wires a native refresh gesture to an `onRefresh` callback), `findInteractionController` (a `FindInteractionController` that exposes `findAll`, `findNext`, and `presentFindNavigator` methods), and `headlessWebView` (a `HeadlessInAppWebView` whose platform handle is reused to attach the widget to an already-warm native instance).

| Category | Parameters | Notes |
|---|---|---|
| Initial content | `initialUrlRequest`, `initialFile`, `initialData` | Mutually exclusive; pick one |
| Initial configuration | `initialSettings`, `initialUserScripts`, `contextMenu`, `webViewEnvironment`, `keepAlive` | `webViewEnvironment` is Windows-only |
| Layout & gesture | `gestureRecognizers`, `layoutDirection`, `preventGestureDelay`, `windowId` | `preventGestureDelay` is iOS-only |
| Controllers | `pullToRefreshController`, `findInteractionController`, `headlessWebView` | `headlessWebView` reuses a warm native instance |

Sources: [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L43-L301), [platform_inappwebview_widget.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_widget.dart#L101-L152), [in_app_webview_initial_data.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_initial_data/in_app_webview_initial_data.dart#L8-L33), [user_script.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/user_script/user_script.dart#L10-L45), [context_menu.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/context_menu/context_menu.dart#L12-L41), [url_request.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/url_request/url_request.dart#L17-L90)

## Callbacks: The Event Surface

Every callback on `InAppWebView` is passed through to `PlatformWebViewCreationParams`, where the canonical documentation and platform-support matrix live. The factory itself only wraps each callback to null-check the Dart-side function before forwarding — a guard that lets the platform layer distinguish "caller did not subscribe" from "caller subscribed with a no-op." Callbacks can be grouped by the phase of the WebView lifecycle they serve.

**Lifecycle callbacks** fire in a predictable order: `onWebViewCreated` once the native controller is ready, `onLoadStart` when a navigation begins, `onPageCommitVisible` when the first bytes of the new document arrive, `onProgressChanged` repeatedly with an integer 0–100, `onLoadStop` when the page finishes, `onReceivedError` and `onReceivedHttpError` on failure, `onTitleChanged` when `document.title` mutates, and `onUpdateVisitedHistory` when the History API or `window.location` changes without a reload. On Web, `onLoadStart` and `onLoadStop` fire at the same time because an iframe cannot expose its true load-start event; the `url` parameter falls back to `iframe.src` when `window.location.href` is cross-origin.

**Navigation-control callbacks** return a decision to the platform: `shouldOverrideUrlLoading` returns `NavigationActionPolicy.ALLOW` or `CANCEL`; `onNavigationResponse` (iOS/macOS only) returns `NavigationResponseAction.ALLOW` or `CANCEL` after the response headers are known; `onLoadResourceWithCustomScheme` returns a `CustomSchemeResponse` for custom-scheme requests; `shouldInterceptRequest` (Android only) returns a `WebResourceResponse` to short-circuit a resource load; and `onCreateWindow` returns `true` to honour a `window.open()` / `target="_blank"` request.

**JavaScript-dialog callbacks** mirror the browser's three modal primitives plus `onbeforeunload`: `onJsAlert`, `onJsConfirm`, `onJsPrompt`, and `onJsBeforeUnload`. Each returns a typed response (`JsAlertResponse`, `JsConfirmResponse`, `JsPromptResponse`, `JsBeforeUnloadResponse`) whose `handledByClient` flag tells the WebView whether the Dart side has taken ownership of the dialog. If `handledByClient` is `false`, the platform shows its default dialog or, for `onJsBeforeUnload`, returns `true` to JavaScript to accept navigation.

**Authentication callbacks** cover HTTP basic/digest auth (`onReceivedHttpAuthRequest` returning `HttpAuthResponse`), TLS server-trust validation (`onReceivedServerTrustAuthRequest` returning `ServerTrustAuthResponse` with `PROCEED` or `CANCEL`), client-certificate requests (`onReceivedClientCertRequest` returning `ClientCertResponse`), and deprecated-TLS opt-in (`shouldAllowDeprecatedTLS`, iOS 14+ / macOS 11+ only).

**Ajax and fetch interception** is a Dart-side feature driven by injected user scripts: `shouldInterceptAjaxRequest`, `onAjaxReadyStateChange`, `onAjaxProgress`, and `shouldInterceptFetchRequest`. These require `useShouldInterceptAjaxRequest` or `useShouldInterceptFetchRequest` to be `true` in settings, and on Android the interception script loads a few milliseconds after document start (inside the `flutterInAppWebViewPlatformReady` event) rather than synchronously.

**Rendering, permission, and capture callbacks** include `onPermissionRequest` (camera, microphone, geolocation, etc., returning `PermissionResponse`), `onGeolocationPermissionsShowPrompt` (Android-only legacy geolocation prompt), `onProgressChanged`, `onScrollChanged`, `onOverScrolled`, `onZoomScaleChanged` (iOS only), `onContentSizeChanged` (iOS only), `onCameraCaptureStateChanged` and `onMicrophoneCaptureStateChanged` (iOS 15+ / macOS 12+), `onRenderProcessGone`, `onRenderProcessResponsive`, `onRenderProcessUnresponsive` (Android 26+/29+), `onSafeBrowsingHit` (Android 27+), `onReceivedIcon`, `onReceivedTouchIconUrl`, `onReceivedLoginRequest`, `onFormResubmission`, `onRequestFocus`, `onWebContentProcessDidTerminate` (iOS/macOS), `onDidReceiveServerRedirectForProvisionalNavigation` (iOS/macOS), and `onEnterFullscreen` / `onExitFullscreen`.

**Network-capture callbacks** are `onNetworkRequest`, `onNetworkResponse`, and `onNetworkLoadingFinished`. The factory wires these through a `NetworkCaptureManager.maybeCreate(...)` call that returns `null` when none of the three is supplied and `useNetworkCapture` is not set; when non-null, the manager is attached in `onWebViewCreated` and drives page-load bookkeeping in `onLoadStart` / `onLoadStop`.

| Callback group | Members | Return type |
|---|---|---|
| Lifecycle | `onWebViewCreated`, `onLoadStart`, `onPageCommitVisible`, `onProgressChanged`, `onLoadStop`, `onReceivedError`, `onReceivedHttpError`, `onTitleChanged`, `onUpdateVisitedHistory` | `void` |
| Navigation control | `shouldOverrideUrlLoading`, `onNavigationResponse`, `onLoadResourceWithCustomScheme`, `shouldInterceptRequest`, `onCreateWindow` | `Future<...Policy/Response>` |
| JS dialogs | `onJsAlert`, `onJsConfirm`, `onJsPrompt`, `onJsBeforeUnload` | `Future<Js...Response>` |
| Authentication | `onReceivedHttpAuthRequest`, `onReceivedServerTrustAuthRequest`, `onReceivedClientCertRequest`, `shouldAllowDeprecatedTLS` | `Future<...Response>` |
| Ajax / fetch | `shouldInterceptAjaxRequest`, `onAjaxReadyStateChange`, `onAjaxProgress`, `shouldInterceptFetchRequest` | `Future<AjaxRequest/FetchRequest>` |
| Render & permission | `onPermissionRequest`, `onRenderProcessGone`, `onSafeBrowsingHit`, `onContentSizeChanged`, `onCameraCaptureStateChanged`, etc. | mixed |
| Network capture | `onNetworkRequest`, `onNetworkResponse`, `onNetworkLoadingFinished` | `void` |

Sources: [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L60-L300), [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L302-L574), [platform_webview.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_webview.dart#L33-L156), [platform_webview.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_webview.dart#L157-L393), [platform_webview.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_webview.dart#L394-L600)

## The Factory's Hidden Work: Network Capture and Dialogue Dismissal

The factory does two things beyond parameter forwarding. First, it calls `NetworkCaptureManager.maybeCreate(...)` with the three network-capture callbacks and the `initialSettings` object. If the manager is created, it merges its own injected user scripts into `initialUserScripts` via `NetworkCaptureManager.mergeUserScripts(...)` before passing the list to the platform params. This is why a caller who supplies `initialUserScripts` and also enables network capture ends up with both sets of scripts active — the merge happens inside the factory, not inside the platform layer. The manager is then attached to the controller in `onWebViewCreated` and notified on every `onLoadStart` / `onLoadStop`.

Second, the factory wraps `onLoadStop` to check `shouldDismissDialogues(initialSettings)`. When the `dismissDialogues` setting is `true`, the wrapper schedules `runLegacyDismissDialogues(controller)` via `unawaited(...)`, so dialogue dismissal runs as fire-and-forget work after every page load without blocking the caller's own `onLoadStop` callback. This is the legacy path; the rule-engine-based [Dialogue Dismisser Rule Engine](29-dialogue-dismisser-rule-engine) is the modern replacement, but the legacy hook remains wired into the widget's load-stop path for backward compatibility.

Sources: [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L302-L342), [network_capture_manager.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L1-L10), [dismiss_dialogues_legacy.dart](zikzak_inappwebview/lib/src/in_app_webview/dismiss_dialogues_legacy.dart#L1-L10)

## InAppWebViewSettings: The Behaviour Contract

`InAppWebViewSettings` is a Zorphy-generated value object (`@Zorphy(kind: ZorphyKind.valueObject, generateJson: true, generateCompareTo: true)`) with roughly one hundred nullable getters. Nullable means "not specified by the caller"; the platform layer then applies per-platform defaults and the `@JsonKey(defaultValue: ...)` annotations that drive wire-format serialisation. The settings object is passed as `initialSettings` at construction and can be mutated later via `InAppWebViewController.setSettings`.

Settings cluster into a handful of themes. **JavaScript and content** covers `javaScriptEnabled` (default `true`), `javaScriptCanOpenWindowsAutomatically` (default `false`), `mediaPlaybackRequiresUserGesture` (default `true`), `minimumFontSize`, `minimumLogicalFontSize`, `defaultFontSize`, `defaultFixedFontSize`, the four font-family slots (`cursiveFontFamily`, `fantasyFontFamily`, `fixedFontFamily`, `sansSerifFontFamily`, `serifFontFamily`, `standardFontFamily`), `defaultTextEncodingName` (default `"UTF-8"`), and `loadsImagesAutomatically` (default `true`).

**Storage and privacy** covers `incognito` (default `false`), `persistentStoreIdentifier` (iOS 17+ / macOS 14+ per-instance `WKWebsiteDataStore` keyed by a UUID, SHA-256 hex, or arbitrary stable string; mutually exclusive with `incognito`, where `incognito` wins), `domStorageEnabled` (default `true`), `databaseEnabled` (default `true`), `cacheEnabled` (default `true`), `cacheMode` (Android `CacheMode` enum), `thirdPartyCookiesEnabled`, `allowFileAccess`, `allowContentAccess`, `allowFileAccessFromFileURLs`, and `allowUniversalAccessFromFileURLs`. The last two carry explicit security warnings in their doc comments: enabling them lets scripts loaded from `file://` URLs read arbitrary local files including WebView cookies and app private data.

**Navigation and interception gates** are the `use*` flags that must be set to `true` (or left `null` so the platform infers `true` when the matching callback is registered) for the corresponding event to fire: `useShouldOverrideUrlLoading`, `useOnLoadResource`, `useOnDownloadStart`, `useShouldInterceptAjaxRequest`, `useShouldInterceptFetchRequest`, `useShouldInterceptRequest`, `useOnRenderProcessGone`, `useOnNavigationResponse`, `useNetworkCapture`. On iOS/macOS, `useOnNavigationResponse` gates the `onNavigationResponse` callback; on Android, the equivalent role is played by `useShouldInterceptRequest` and `useOnRenderProcessGone`.

**UI and layout** covers `supportZoom`, `builtInZoomControls`, `displayZoomControls`, `useWideViewPort`, `loadWithOverviewMode`, `initialScale`, `verticalScrollBarEnabled`, `horizontalScrollBarEnabled`, `overScrollMode`, `scrollBarStyle`, `verticalScrollbarPosition`, `scrollbarFadingEnabled`, `scrollBarFadeDuration`, `scrollBarDefaultDelayBeforeFade`, `verticalScrollbarThumbColor`, `verticalScrollbarTrackColor`, `disableVerticalScroll`, `disableHorizontalScroll`, `transparentBackground`, `underPageBackgroundColor` (iOS), `alwaysBounceVertical`, `alwaysBounceHorizontal`, `bouncesHorizontally`, `bouncesVertically`, `scrollsToTop` (all iOS `UIScrollView` behaviours), `decelerationRate`, `isPagingEnabled`, `maximumZoomScale`, `minimumZoomScale`, `contentInsetAdjustmentBehavior`, `isDirectionalLockEnabled`, `minimumViewportInset`, `maximumViewportInset`, and `isInspectable` (iOS 16.4+ / macOS 13.3+ Web Inspector toggle).

**Platform-specific** settings include Android's `useHybridComposition`, `forceDark`, `forceDarkStrategy`, `disabledActionModeMenuItems`, `mixedContentMode`, `safeBrowsingEnabled`, `geolocationEnabled`, `rendererPriorityPolicy`, `blockNetworkImage`, `blockNetworkLoads`, `loadsImagesAutomatically`, `layoutAlgorithm`, `offscreenPreRaster`, `needInitialFocus`, `supportMultipleWindows`, `regexToCancelSubFramesLoading`, `regexToCancelOverrideUrlLoading`, `hardwareAcceleration`, `saveFormData`, `insetsForWebContentToIgnore` (edge-to-edge), and iOS/macOS's `preferredContentMode`, `limitsNavigationsToAppBoundDomains`, `upgradeKnownHostsToHTTPS`, `allowingReadAccessTo`, `disableLongPressContextMenuOnLinks`, `disableInputAccessoryView`, `isTextInteractionEnabled`, `isSiteSpecificQuirksModeEnabled`, `isElementFullscreenEnabled`, `isFindInteractionEnabled`, `applePayAPIEnabled`, `shouldPrintBackgrounds`, `allowBackgroundAudioPlaying`, `suppressIncrementalRendering`, `selectionGranularity`, `ignoresViewportScaleLimits`, `allowsAirPlayForMediaPlayback`, `allowsPictureInPictureMediaPlayback`, `isFraudulentWebsiteWarningEnabled`, `allowsInlineMediaPlayback`, `mediaType`, `pageZoom`, `webViewAssetLoader`, and the iframe attribute slots `iframeAllow`, `iframeAllowFullscreen`, `iframeSandbox`, `iframeReferrerPolicy`, `iframeName`, `iframeCsp`.

**Feature toggles** that gate Dart-side subsystems are `dismissDialogues` (legacy dialogue dismisser), `consoleLogEnabled`, `passkeyBridgeEnabled`, and the network-capture block `useNetworkCapture`, `networkCaptureMaxBodySize`, `networkCaptureBodies`, `networkCaptureBinaryBodies`, `networkCaptureUrlPatterns`, `networkCaptureUrlPatternType`, `networkCaptureResourceTypes`, `networkCaptureMimeTypes`, `networkCapture`.

| Theme | Representative settings | Default / notes |
|---|---|---|
| JavaScript | `javaScriptEnabled`, `javaScriptCanOpenWindowsAutomatically`, `mediaPlaybackRequiresUserGesture` | `true`, `false`, `true` |
| Storage | `incognito`, `persistentStoreIdentifier`, `domStorageEnabled`, `cacheEnabled` | `incognito` wins over `persistentStoreIdentifier` |
| File access | `allowFileAccess`, `allowFileAccessFromFileURLs`, `allowUniversalAccessFromFileURLs` | security-sensitive; see doc warnings |
| Interception gates | `useShouldOverrideUrlLoading`, `useOnLoadResource`, `useOnDownloadStart`, `useShouldInterceptAjaxRequest`, `useShouldInterceptFetchRequest` | inferred `true` when matching callback is registered |
| iOS scroll | `alwaysBounceVertical`, `bouncesHorizontally`, `scrollsToTop`, `contentInsetAdjustmentBehavior` | iOS/macOS only |
| Android dark mode | `forceDark`, `forceDarkStrategy` | Android 29+ |
| Feature toggles | `dismissDialogues`, `consoleLogEnabled`, `passkeyBridgeEnabled`, `useNetworkCapture` | gate Dart-side subsystems |

Sources: [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L62-L199), [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L200-L420), [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L717-L1000), [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L1026-L1150)

## Keep-Alive and Headless Reuse

`InAppWebViewKeepAlive` is a tiny class holding a generated string id. When a caller passes a `keepAlive` instance to `InAppWebView` and later calls `controller.disposeKeepAlive()`, the native WebView is preserved rather than destroyed, so a subsequent `InAppWebView` widget with the same `keepAlive` instance reattaches to the warm native object. The platform layer saves and restores controller-side state through `InAppWebViewControllerKeepAliveProps`, which carries the JavaScript handler map, user scripts, web message listeners, injected scripts, web message channels, and DevTools protocol listeners across the keep-alive boundary. This is distinct from the [Headless WebView Lifecycle, Registry Caps, and Eviction Policy](17-headless-webview-lifecycle-registry-caps-and-eviction-policy) path: keep-alive preserves a widget-bound WebView across widget rebuilds, while the headless path pre-warms a WebView with no widget at all and later adopts it via the `headlessWebView` creation parameter.

Sources: [in_app_webview_keep_alive.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/in_app_webview_keep_alive.dart#L8-L42), [platform_inappwebview_widget.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_widget.dart#L124-L139)

## Gesture Recognizers and Layout Direction

`gestureRecognizers` is the standard Flutter mechanism for arbitrating between the WebView's native gesture handling and an ancestor scrollable. When the set is empty (the default), the WebView only handles pointer events that no other recognizer has claimed. When a recognizer such as `VerticalDragGestureRecognizer` is included, the WebView yields vertical drags to the parent (for example, a `NestedScrollView` or `ListView`): the parent scrolls and the WebView does not steal the gesture. On iOS, `preventGestureDelay: true` removes the platform-view gesture-arena delay that otherwise makes taps feel sluggish; it is a no-op on other platforms.

`layoutDirection` overrides the ambient `Directionality` for the embedded WebView. This matters when the host app's text direction differs from the page's own `<html dir="...">` attribute — the WebView uses the supplied `TextDirection` for its own layout while the page content continues to follow its own directionality. `windowId` is not a public-facing layout parameter; it is populated internally when `onCreateWindow` returns `true` and the platform spins up a child WebView to host the popup.

Sources: [platform_inappwebview_widget.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_widget.dart#L108-L122), [platform_webview.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_webview.dart#L23-L31)

## Pull-to-Refresh and Find Interaction Controllers

`PullToRefreshController` is constructed with an `onRefresh` callback and a `PullToRefreshSettings` object (colour, background colour, size, distance-to-trigger, slingshot distance, attributed title). The controller is passed to `InAppWebView(pullToRefreshController: ...)`; the factory unwraps it to `pullToRefreshController.platform` when building the platform params. On Android, `useHybridComposition` must be `true` in settings for pull-to-refresh to work. The controller exposes `setEnabled`, `isEnabled`, `beginRefreshing`, `endRefreshing`, `isRefreshing`, `setColor`, `setBackgroundColor`, `setDistanceToTriggerSync`, `setSlingshotDistance`, `getDefaultSlingshotDistance`, `setIndicatorSize`, and `setStyledTitle` — all delegating to the platform implementation.

`FindInteractionController` is constructed with an optional `onFindResultReceived` callback (delivering `activeMatchOrdinal`, `numberOfMatches`, `isDoneCounting`). It exposes `findAll`, `findNext`, `clearMatches`, `setSearchText`, `getSearchText`, `isFindNavigatorVisible`, `updateResultCount`, `presentFindNavigator`, `dismissFindNavigator`, and `getActiveFindSession`. On iOS, the controller drives the native `UIFindInteraction`; on Android and macOS, the platform implementation provides equivalent behaviour. Both controllers are disposed through their own `dispose({bool isKeepAlive = false})` methods and should be disposed by the caller when no longer needed.

Sources: [pull_to_refresh_controller.dart](zikzak_inappwebview/lib/src/pull_to_refresh/pull_to_refresh_controller.dart#L7-L84), [find_interaction_controller.dart](zikzak_inappwebview/lib/src/find_interaction/find_interaction_controller.dart#L4-L78), [platform_webview.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_webview.dart#L1070-L1089)

## A Minimal, Correct Usage

The following example shows the canonical construction pattern: a `GlobalKey` for the widget, a saved `InAppWebViewController` reference captured in `onWebViewCreated`, an `InAppWebViewSettings` instance with the minimum viable toggles, and the three lifecycle callbacks most applications need (`onLoadStart`, `onProgressChanged`, `onLoadStop`). It mirrors the structure used by the example app and is sufficient for a working WebView on all six platforms.

```dart
final webViewKey = GlobalKey();
InAppWebViewController? controller;

InAppWebView(
  key: webViewKey,
  initialUrlRequest: URLRequest(url: WebUri('https://flutter.dev')),
  initialSettings: InAppWebViewSettings(
    javaScriptEnabled: true,
    domStorageEnabled: true,
  ),
  onWebViewCreated: (c) => controller = c,
  onLoadStart: (c, url) => setState(() => currentUrl = url.toString()),
  onProgressChanged: (c, progress) =>
      setState(() => loadProgress = progress / 100),
  onLoadStop: (c, url) => setState(() => currentUrl = url.toString()),
)
```

For callers who need `shouldOverrideUrlLoading` to intercept custom schemes (for example, `myapp://` deep links), the callback returns `NavigationActionPolicy.CANCEL` after launching the URL via `url_launcher`, and `NavigationActionPolicy.ALLOW` otherwise. For callers who need downloads, `onDownloadStartRequest` fires with a `DownloadStartRequest` and requires `useOnDownloadStart: true` in settings. For callers who need JavaScript dialogs, `onJsAlert` / `onJsConfirm` / `onJsPrompt` return the appropriate response with `handledByClient: true` to suppress the native dialog.

Sources: [in_app_webiew_example.screen.dart](zikzak_inappwebview/example/lib/in_app_webiew_example.screen.dart#L19-L98), [in_app_webiew_example.screen.dart](zikzak_inappwebview/example/lib/in_app_webiew_example.screen.dart#L354-L453)

## Where to Go Next

The widget is only half the story. Once `onWebViewCreated` fires, the `InAppWebViewController` is the handle for all imperative operations — `loadUrl`, `loadFile`, `loadData`, `evaluateJavascript`, `callAsyncJavaScript`, `getUrl`, `getTitle`, `goBack`, `goForward`, `reload`, `stopLoading`, `setSettings`, `addUserScript`, `removeUserScript`, and the domain-facade methods for cookies, navigation, JavaScript, and settings. Read [InAppWebViewController and the Domain Facade Split](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings) next to learn how the controller's surface is partitioned across those facades.

For pre-warming a WebView before any widget exists, and for the registry caps and eviction policy that bound how many warm instances the process holds, see [Headless WebView Lifecycle, Registry Caps, and Eviction Policy](17-headless-webview-lifecycle-registry-caps-and-eviction-policy). For the bridge that lets JavaScript call into Dart and vice versa — `callHandler`, user scripts, and web message channels — see [JavaScript Bridge: callHandler Round-Trip, User Scripts, and Web Message Channels](19-javascript-bridge-callhandler-round-trip-user-scripts-and-web-message-channels). For the manager objects that govern cookies, storage, proxy, tracing, and service workers, see [Cookie, Storage, Proxy, Tracing, and Service Worker Managers](20-cookie-storage-proxy-tracing-and-service-worker-managers). For the rule engine that supersedes the legacy `dismissDialogues` setting, see [Dialogue Dismisser Rule Engine](29-dialogue-dismisser-rule-engine). And for the network-capture subsystem whose callbacks are wired inside the factory, see [Network Capture, Interception, and Secret Redaction](27-network-capture-interception-and-secret-redaction).