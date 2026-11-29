The Android backend (`zikzak_inappwebview_android`) is a **Java** Flutter plugin that exposes Android's native `WebView` to Dart through a federated package. Its implementation is shaped by three forces: **androidx.webkit feature-gating**, **Hybrid Composition platform-view rendering**, and **window-inset (edge-to-edge) handling**. Understanding how these three interact is the key to reasoning about the Android platform — it explains why some settings silently no-op, why the WebView input connection is proxied, and why edge-to-edge content can render behind system bars.

Sources: [build.gradle](zikzak_inappwebview_android/android/build.gradle#L1-L66), [AndroidManifest.xml](zikzak_inappwebview_android/android/src/main/AndroidManifest.xml#L1-L48)

## Plugin Architecture: Registration, Managers, and Method Channels

The plugin entry point implements `FlutterPlugin` and `ActivityAware`, registering a single platform-view factory and constructing a set of **manager** objects — one per capability domain. Each manager owns a `MethodChannel` (named under the `wtf.zikzak/zikzak_inappwebview_*` namespace) and dispatches method calls to native Android APIs. This manager pattern is the Android-specific counterpart of the platform-interface facades described in [The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration).

The following diagram illustrates the plugin's construction and teardown lifecycle, plus the platform-view creation path:

```mermaid
graph TD
    subgraph Engine
        A[onAttachedToEngine] --> B[Register FlutterWebViewFactory]
        A --> C[Construct Managers]
        C --> C1[InAppWebViewManager]
        C --> C2[MyCookieManager]
        C --> C3[ServiceWorkerManager]
        C --> C4[ProxyManager]
        C --> C5[TracingControllerManager]
        C --> C6[WebViewFeatureManager]
        C --> C7[ProcessGlobalConfigManager]
    end

    subgraph Activity
        D[onAttachedToActivity] --> E[Store activity ref]
    end

    subgraph PlatformView
        B --> F[FlutterWebViewFactory.create]
        F --> G[FlutterWebView]
        G --> H[InAppWebView.prepare]
        H --> I[Apply WebSettings]
    end

    C --> J[onDetachedFromEngine]
    J --> K[Dispose all managers]
```

The manager set is conditionally constructed based on `Build.VERSION.SDK_INT` — `ServiceWorkerManager` requires N (API 24), `CredentialDatabaseHandler` requires O (API 26), `PrintJobManager` requires KITKAT (API 19). Each manager is also `Disposable` and is torn down in `onDetachedFromEngine` in reverse order, preventing leaked method channels or static references.

Sources: [InAppWebViewFlutterPlugin.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/InAppWebViewFlutterPlugin.java#L75-L181)

## androidx.webkit: Feature-Gating and Compatibility Layers

The plugin's defining architectural pattern is the **`WebViewFeature.isFeatureSupported(...)` guard**. Rather than calling androidx.webkit compatibility APIs unconditionally, every call site that depends on a specific WebView feature first checks whether the installed **Android System WebView** (or OEM wrapper) supports it. If unsupported, the code either falls back to a direct `WebSettings` framework call (guarded by `Build.VERSION.SDK_INT`) or silently degrades — logging a warning and continuing.

The central feature-query surface is `WebViewFeatureManager`, which exposes two method-channel methods: `isFeatureSupported` (delegating to `WebViewFeature.isFeatureSupported`) and `isStartupFeatureSupported` (delegating to `WebViewFeature.isStartupFeatureSupported`). This lets Dart code probe WebView capabilities at runtime before configuring settings.

The table below summarizes the major androidx.webkit features used across the Android implementation, their guard constants, and the call sites that depend on them:

| Feature Constant | androidx.webkit API | Guard / Fallback Pattern | Primary Call Sites |
|---|---|---|---|
| `DOCUMENT_START_SCRIPT` | `WebViewCompat.addDocumentStartJavaScript` | Guarded; falls back to `evaluateJavascript` at document-end | `UserContentController`, `InAppWebView`, `FlutterWebView` |
| `WEB_MESSAGE_LISTENER` | `WebViewCompat.addWebMessageListener` | Guarded; skipped if unsupported | `InAppWebView.addWebMessageListener` |
| `WEB_RESOURCE_REQUEST_IS_REDIRECT` | `WebResourceRequestCompat.isRedirect` | Guarded; falls back to `request.isRedirect()` on N+ | `InAppWebViewClientCompat`, `WebResourceRequestExt` |
| `WEB_RESOURCE_ERROR_GET_CODE` / `_DESCRIPTION` | `WebResourceErrorCompat.getErrorCode` / `getDescription` | Guarded; uses error int/string overload | `InAppWebViewClientCompat`, `WebResourceErrorExt` |
| `SAFE_BROWSING_ENABLE` | `WebSettingsCompat.setSafeBrowsingEnabled` | Guarded; falls back to `settings.setSafeBrowsingEnabled` on O+ | `InAppWebView.prepare` |
| `SAFE_BROWSING_ALLOWLIST` / `_WHITELIST` | `WebViewCompat.setSafeBrowsingAllowlist` | Guarded; tries allowlist then legacy whitelist | `InAppWebViewManager` |
| `FORCE_DARK` / `FORCE_DARK_STRATEGY` | `WebSettingsCompat.setForceDark` / `setForceDarkStrategy` | Guarded; falls back to framework on Q+ | `InAppWebView.prepare` |
| `ALGORITHMIC_DARKENING` | `WebSettingsCompat.setAlgorithmicDarkeningAllowed` | Guarded + `SDK_INT >= Q` | `InAppWebView` |
| `OFF_SCREEN_PRERASTER` | `WebSettingsCompat.setOffscreenPreRaster` | Guarded; falls back to framework on M+ | `InAppWebView.prepare` |
| `DISABLED_ACTION_MODE_MENU_ITEMS` | `WebSettingsCompat.setDisabledActionModeMenuItems` | Guarded; falls back to framework on N+ | `InAppWebView.prepare` |
| `WEB_AUTHENTICATION` | `WebSettingsCompat.setWebAuthenticationSupport` | Guarded; logs warning if unsupported | `InAppWebView.prepare` |
| `PROXY_OVERRIDE` | `ProxyController.getInstance` | Guarded; returns `false` from channel if unsupported | `ProxyManager` |
| `SERVICE_WORKER_BASIC_USAGE` | `ServiceWorkerControllerCompat.getInstance` | Guarded; requires N+ | `ServiceWorkerManager` |
| `TRACING_CONTROLLER_BASIC_USAGE` | `TracingController.getInstance` | Guarded | `TracingControllerManager` |
| `WEB_VIEW_RENDERER_CLIENT_BASIC_USAGE` | `WebViewCompat.setWebViewRenderProcessClient` | Guarded + `SDK_INT >= Q` | `InAppWebView` |
| `GET_COOKIE_INFO` | `CookieManagerCompat.getCookieInfo` | Guarded | `MyCookieManager` |
| `MULTI_PROCESS` / `GET_VARIATIONS_HEADER` | `WebViewCompat.isMultiProcessEnabled` / `getVariationsHeader` | Guarded; returns `false`/`null` if unsupported | `InAppWebViewManager` |

The **`WebViewAssetLoader`** is a notable feature that is *not* guarded — it is used unconditionally whenever `customSettings.webViewAssetLoader` is non-null. The loader supports three built-in path handler types (`AssetsPathHandler`, `InternalStoragePathHandler`, `ResourcesPathHandler`) plus a custom `PathHandlerExt` that delegates to Dart via a dedicated method channel (`wtf.zikzak/zikzak_inappwebview_custompathhandler_<id>`). The loader is consulted in `shouldInterceptRequest` before any Dart-side interception, giving it priority in the resource-resolution chain.

Sources: [WebViewFeatureManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/WebViewFeatureManager.java#L1-L47), [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L335-L385), [InAppWebViewClientCompat.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebViewClientCompat.java#L960-L1030), [WebViewAssetLoaderExt.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/types/WebViewAssetLoaderExt.java#L36-L91)

## Hybrid Composition and the Platform-View Rendering Path

The Dart side decides at widget-build time whether to use **Hybrid Composition** or **Virtual Display** (surface) mode. The `useHybridComposition` setting defaults to `true`. When true, the widget uses `PlatformViewsService.initExpensiveAndroidView` (Hybrid Composition); when false, it uses `PlatformViewsService.initSurfaceAndroidView` (Virtual Display). The native side receives this through `InputAwareWebView`, which branches its `checkInputConnectionProxy` and `clearFocus` logic on `useHybridComposition`.

```mermaid
graph LR
    subgraph Dart["Dart: InAppWebView (Android)"]
        A[build] --> B{useHybridComposition?}
        B -->|true / default| C[initExpensiveAndroidView]
        B -->|false| D[initSurfaceAndroidView]
    end

    subgraph Native["Android: FlutterWebViewFactory"]
        C --> E[FlutterWebView]
        D --> E
        E --> F[InAppWebView]
        F --> G[InputAwareWebView]
        G --> H{useHybridComposition?}
        H -->|true| I[super.checkInputConnectionProxy]
        H -->|false| J[ThreadedInputConnectionProxyAdapterView]
    end
```

The `InputAwareWebView` is a critical component for virtual-display mode. It mirrors the same `ThreadedInputConnectionProxyAdapterView` hack that the system WebView uses to create an `InputConnection` on the WebView's dedicated IME thread — a workaround necessary for Android versions below N. In Hybrid Composition mode, this proxying is bypassed entirely because the WebView is a real platform view in the view hierarchy, so the system handles input correctly. The `containerView` passed to `InputAwareWebView` is always `null` in the current `FlutterWebView` construction, which means virtual-display input relies on the `setContainerView` path being wired by the platform-view machinery rather than the initial constructor.

Sources: [in_app_webview.dart](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview.dart#L236-L310), [InputAwareWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InputAwareWebView.java#L25-L139), [FlutterWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/FlutterWebView.java#L31-L83)

## Edge-to-Edge Insets: The `insetsForWebContentToIgnore` Setting

The Android implementation provides an edge-to-edge API equivalent to `webview_flutter_android`'s `setInsetsForWebContentToIgnore`. The setting is exposed on the Dart side as `InAppWebViewSettings.insetsForWebContentToIgnore`, accepting a `List<AndroidWebViewInsets>` where each value maps to a `WindowInsetsCompat.Type` mask.

The inset types and their wire values are:

| `AndroidWebViewInsets` (Dart) | Wire Value | `WindowInsetsCompat.Type` Mask | Description |
|---|---|---|---|
| `ime` | `"ime"` | `Type.ime()` | On-screen keyboard |
| `systemBars` | `"systemBars"` | `Type.systemBars()` | Status bar + navigation bar |
| `systemGestures` | `"systemGestures"` | `Type.systemGestures()` | System gestures (e.g. swipe-from-edge back) |
| `mandatorySystemGestures` | `"mandatorySystemGestures"` | `Type.mandatorySystemGestures()` | Reserved system gestures |
| `tappableElement` | `"tappableElement"` | `Type.tappableElement()` | Tappable element area |
| `displayCutout` | `"displayCutout"` | `Type.displayCutout()` | Notch / punch-hole cutout |

The native counterpart is the `WebViewInsets` enum, which holds the stable wire value and the corresponding `WindowInsetsCompat.Type` mask. The Dart-to-native serialization uses `fromNativeValue`/`toJson` to convert between `AndroidWebViewInsets` objects and their string wire values across the method channel.

The application mechanism is `InAppWebView.applyInsetsForWebContentToIgnore()`. It installs a `ViewCompat.setOnApplyWindowInsetsListener` on the WebView that **zeroes out** the configured inset types before they reach the WebView, so the WebView does not pad or shrink its content for those insets. When the setting is `null` or empty, the listener is cleared and `requestApplyInsets()` is called to force a fresh dispatch with the real (unfiltered) insets.

The following sequence diagram shows the initial-settings and runtime-update paths for the inset setting:

```mermaid
sequenceDiagram
    participant Dart
    participant Factory as FlutterWebViewFactory
    participant WV as InAppWebView
    participant View as ViewCompat

    Dart->>Factory: create(creationParams)
    Factory->>WV: new InAppWebView(settings)
    WV->>WV: prepare()
    WV->>WV: applyInsetsForWebContentToIgnore()
    alt insetsForWebContentToIgnore is empty/null
        WV->>View: setOnApplyWindowInsetsListener(this, null)
        WV->>WV: requestApplyInsets()
    else insets non-empty
        WV->>View: setOnApplyWindowInsetsListener(this, listener)
        WV->>WV: requestApplyInsets()
        Note over View: On next insets dispatch,<br/>listener zeroes configured types
    end

    Dart->>WV: setSettings(newSettings)
    WV->>WV: insetsForWebContentToIgnore changed?
    WV->>WV: applyInsetsForWebContentToIgnore()
```

A **critical caveat** applies: window insets are only dispatched to platform views that use **Hybrid Composition**. With virtual-display (non-hybrid) mode, the system never dispatches real window insets to the WebView, so this setting has **no effect** there. This is documented directly in the `applyInsetsForWebContentToIgnore` Javadoc and is a fundamental constraint of the Flutter platform-view architecture.

The runtime update path in `setSettings` uses `containsKey` (not `get(...) != null`) to detect a reset to `null`, ensuring the listener is cleared when the setting is removed. After assigning the new settings, `applyInsetsForWebContentToIgnore()` is called and the method returns early to avoid the remaining `setSettings` logic running with stale state.

Sources: [android_webview_insets.dart](zikzak_inappwebview_platform_interface/lib/src/types/android_webview_insets.dart#L1-L97), [WebViewInsets.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/types/WebViewInsets.java#L1-L76), [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L2405-L2499), [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L1051-L1073)

## ProGuard and Consumer Rules

The plugin ships a `proguard-rules.pro` file that is both applied to its own release build (`minifyEnabled true`) and **consumed** by downstream apps (`consumerProguardFiles 'proguard-rules.pro'`). This dual role means the rules must protect every class and member that is accessed reflectively or via JNI from the Dart side or the Android framework.

The rules follow a layered strategy:

1. **JavaScript bridge protection** — `@android.webkit.JavascriptInterface` annotated methods are kept, and `*JavascriptInterface*` attributes are preserved. This ensures the `@JavascriptInterface` methods on `JavaScriptBridgeInterface` survive obfuscation, since they are invoked from JavaScript via `addJavascriptInterface`.

2. **WebViewClient callback protection** — The `WebViewClient` subclass methods (`shouldOverrideUrlLoading`, `onPageStarted`, `onPageFinished`, etc.) are kept. This protects against R8 removing or renaming methods that the Android framework calls via reflection on the WebView's callback path.

3. **Package-wide keep** — `keep class wtf.zikzak.zikzak_inappwebview_android.** { *; }` keeps all classes and members in the plugin's package. This is the broadest rule and ensures that every `MethodChannel` handler, every `ChannelDelegate` implementation, and every type class (`URLRequest`, `NavigationAction`, `UserScript`, etc.) survives obfuscation. Because the Dart side deserializes method-channel arguments into these classes by name, any obfuscation would break the wire protocol.

The `InAppWebViewManager` method channel includes methods like `getCurrentWebViewPackage` (returns `PackageInfo` via `WebViewCompat.getCurrentWebViewPackage`), `setWebContentsDebuggingEnabled` (calls `WebView.setWebContentsDebuggingEnabled`), `getVariationsHeader`, and `isMultiProcessEnabled` — all of which rely on androidx.webkit compatibility APIs that may use reflection internally, reinforcing the need for the broad keep rule.

Sources: [proguard-rules.pro](zikzak_inappwebview_android/android/proguard-rules.pro#L1-L18), [build.gradle](zikzak_inappwebview_android/android/build.gradle#L40-L59), [InAppWebViewManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/InAppWebViewManager.java#L50-L168)

## Build Configuration, SDK Floor, and Manifest

The Android build targets `compileSdkVersion 36` with `minSdkVersion 24` (Android 7.0 Nougat), Java 17 source/target compatibility, and AGP 8.13.1. The AGP version is significant because it enables **16 KB page-size alignment** automatically (requires AGP >= 8.5.1), ensuring compatibility with Android 15+ devices that use 16 KB memory pages.

The manifest declares several activities and components that are part of the plugin's Android surface:

| Component | Type | Purpose |
|---|---|---|
| `InAppBrowserActivity` | Activity | In-app browser UI (with `configChanges` to handle orientation/keyboard/locale changes without recreation) |
| `ChromeCustomTabsActivity` | Activity | Chrome Custom Tabs (transparent theme) |
| `TrustedWebActivity` | Activity | Trusted Web Activity (transparent theme) |
| `ChromeCustomTabsActivitySingleInstance` | Activity | Single-instance Custom Tabs (`launchMode="singleInstance"`) |
| `TrustedWebActivitySingleInstance` | Activity | Single-instance TWA (`launchMode="singleInstance"`) |
| `ActionBroadcastReceiver` | BroadcastReceiver | Handles Custom Tabs action broadcasts |
| `DropDataProvider` | ContentProvider | `androidx.webkit.DropDataContentProvider` for drag-and-drop (`${applicationId}.DropDataProvider`) |
| `io.flutter.embedded_views_preview` | meta-data | Enables platform-view preview (Hybrid Composition support) |

The manifest also declares a `<queries>` element for `android.support.customtabs.action.CustomTabsService`, which is required for Custom Tabs service discovery on Android 11+ (API 30+).

Sources: [build.gradle](zikzak_inappwebview_android/android/build.gradle#L1-L66), [AndroidManifest.xml](zikzak_inappwebview_android/android/src/main/AndroidManifest.xml#L1-L48)

## Security Managers and WebView Client Selection

The plugin includes a `ZikZakSecurityManager` (in the `security` package) that uses androidx.webkit features including `WebViewCompat` and `WebViewFeature`. It manages **certificate pinning**, **HTTPS-only** enforcement, and **URL validation** — capabilities that are part of the value-add tier described in [Consuming the Value-Add Tier Without Zuraffa (Non-Zuraffa Consumer Paths)](8-consuming-the-value-add-tier-without-zuraffa-non-zuraffa-consumer-paths). The security manager also references `REQUESTED_WITH_HEADER_ALLOW_LIST` to control which origins can set the `X-Requested-With` header, a WebView-based CSRF mitigation.

WebView client selection is another androidx.webkit-aware decision. The `createWebViewClient` method in `InAppWebView` checks the current WebView package via `WebViewCompat.getCurrentWebViewPackage`. If the package is a known Chromium WebView (`com.android.webview`, `com.google.android.webview`, or `com.android.chrome`) with major version >= 73, it uses `InAppWebViewClientCompat` (the androidx.webkit-aware client with `WebResourceRequestCompat`/`WebResourceErrorCompat` overloads). Otherwise, it falls back to the legacy `InAppWebViewClient` to work around Chromium bug 925887. The compat client also handles Safe Browsing hits via `onSafeBrowsingHit` with `SafeBrowsingResponseCompat`, routing the response action (back to safety, proceed, show interstitial) through the method channel to Dart.

Sources: [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L264-L300), [InAppWebViewClientCompat.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebViewClientCompat.java#L70-L126), [ZikZakSecurityManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/security/ZikZakSecurityManager.java#L253-L314)

## JavaScript Bridge and Document-Start Scripts

The JavaScript bridge is registered via `addJavascriptInterface` on the `JavaScriptBridgeInterface` class, and the `@JavascriptInterface` annotation is preserved by ProGuard. The bridge's global name (`window.zikzak_inappwebview`) is the renamed successor to the upstream `window.flutter_inappwebview` global — the migration path is documented in [Migrating from flutter_inappwebview: Import Swap and the Bridge Global Rename](7-migrating-from-flutter_inappwebview-import-swap-and-the-bridge-global-rename) and the cross-platform bridge round-trip is covered in [JavaScript Bridge: callHandler Round-Trip, User Scripts, and Web Message Channels](19-javascript-bridge-callhandler-round-trip-user-scripts-and-web-message-channels).

Document-start scripts use `WebViewCompat.addDocumentStartJavaScript` when `WebViewFeature.DOCUMENT_START_SCRIPT` is supported. The `UserContentController` manages a `Map<UserScript, ScriptHandler>` to track and later remove document-start scripts. If the feature is unsupported, the controller falls back to injecting scripts at document-end via `evaluateJavascript` — a path that generates wrapped code for both `AT_DOCUMENT_START` and `AT_DOCUMENT_END` injection times.

A notable robustness pattern is the **`RuntimeException` guard around `addDocumentStartJavaScript`**: on release cold starts, Chromium's browser process may not have finished starting, causing `addDocumentStartJavaScript` to throw `"Must be started before we block!"`. The controller catches this, logs an error, and leaves the script out of `scriptHandlerMap` — the script stays unregistered until explicitly removed and re-added. The content-worlds-creator script is similarly guarded, and `updateContentWorldsCreatorScript` sets `contentWorldsCreatorScript = null` on failure so a later `addUserOnlyScript` call can retry.

Sources: [UserContentController.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/types/UserContentController.java#L181-L320), [FlutterWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/FlutterWebView.java#L117-L145), [JavaScriptBridgeJS.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/plugin_scripts_js/JavaScriptBridgeJS.java#L1-L30)

## DOM Storage and the JavaScript Bridge Registration Guard

The Android test suite includes a `js_bridge_registration_guard_contract_test.dart` that enforces the ordering contract: the JavaScript bridge global must be defined before any page load executes. The native side supports this via `FlutterWebView.makeInitialLoad`, which defers the initial URL load to `webView.post(...)` — ensuring the JS bridge is registered on the main Looper before the renderer receives the page load. This prevents a race where pages served from cache or sleeping-tab wake-ups could execute `@document-start` userscripts before `window.zikzak_inappwebview` is defined.

Sources: [js_bridge_registration_guard_contract_test.dart](zikzak_inappwebview_android/test/js_bridge_registration_guard_contract_test.dart#L1-L60), [FlutterWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/FlutterWebView.java#L148-L180)

## Where to Go Next

- For the Apple-platform counterpart (WKWebView divergence between iOS and macOS), see [Apple Platforms in Swift: WKWebView Divergence Between iOS and macOS](22-apple-platforms-in-swift-wkwebview-divergence-between-ios-and-macos).
- For the Linux WPE WebKit backend and its headless `WPEPlatform` implementation, see [Linux over WPE WebKit: Native C++ Layer and Headless WPEPlatform Backend](24-linux-over-wpe-webkit-native-c-layer-and-headless-wpeplatform-backend).
- For the Windows WebView2 fork and DevTools protocol, see [Windows via the zikzak_webview_windows Fork: WebView2 and the DevTools Protocol](25-windows-via-the-zikzak-webview-windows-fork-webview2-and-the-devtools-protocol).
- For the Dart-side controller domain facade split that drives these Android method channels, see [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings).
- For how the federated plugin wiring routes platform calls to this Android package, see [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass).