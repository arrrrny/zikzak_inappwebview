**InAppWebViewController** is the primary handle developers use to control a WebView instance—whether it is hosted in an [InAppWebView](16-inappwebview-widget-creation-params-callbacks-and-settings) widget, a [HeadlessInAppWebView](17-headless-webview-lifecycle-registry-caps-and-eviction-policy), or an in-app browser. Historically, this controller exposed a single, monolithic surface of over 100 methods spanning URL loading, history management, JavaScript evaluation, user scripts, cookie manipulation, and settings retrieval/mutation. To improve architectural clarity and maintainability without breaking existing consumer applications, the project introduced a **Domain Facade Split** across both the public consumer API (`InAppWebViewController`) and the federated platform interface (`PlatformInAppWebViewController`).

This page dissects the structure, routing conventions, and behavioral contracts of this domain split across four focused facades: **Navigation**, **JavaScript**, **Cookies**, and **Settings**.

---

## Architectural Overview: The Two-Tier Facade Model

The domain split operates across the two standard layers of the federated plugin architecture: the **app-facing controller** in `zikzak_inappwebview` and the **platform-facing controller** in `zikzak_inappwebview_platform_interface` (and its platform implementations such as Android and iOS). Rather than physically removing methods from the main controller classes—which would break drop-in compatibility—the split introduces **lazy-initialized sub-controllers** at the app layer and **nullable delegate getters** at the platform layer.

When a developer calls `controller.navigation.reload()` or the legacy shorthand `controller.reload()`, the call is intelligently routed down to the native platform implementation while maintaining strict backward compatibility. The diagram below illustrates the class and delegation relationships across both tiers:

```mermaid
classDiagram
    class InAppWebViewController {
        +PlatformInAppWebViewController platform
        +NavigationController navigation
        +JavaScriptController javaScript
        +CookieController cookies
        +SettingsController settings
        +loadUrl()
        +evaluateJavascript()
        +setSettings()
    }

    class NavigationController {
        +getUrl()
        +loadUrl()
        +goBack()
        +reload()
    }

    class JavaScriptController {
        +evaluateJavascript()
        +callAsyncJavaScript()
        +addJavaScriptHandler()
        +addUserScript()
    }

    class CookieController {
        +getCookies()
        +setCookie()
        +deleteCookie()
        +getAllCookies()
    }

    class SettingsController {
        +getSettings()
        +setSettings()
    }

    class PlatformInAppWebViewController {
        +navigationDelegate
        +javaScriptDelegate
        +cookieDelegate
        +settingsDelegate
    }

    InAppWebViewController *-- NavigationController : lazily creates
    InAppWebViewController *-- JavaScriptController : lazily creates
    InAppWebViewController *-- CookieController : lazily creates
    InAppWebViewController *-- SettingsController : lazily creates
    InAppWebViewController --> PlatformInAppWebViewController : delegates to
    NavigationController --> PlatformInAppWebViewController : calls directly
    JavaScriptController --> PlatformInAppWebViewController : calls directly
    CookieController --> PlatformInAppWebViewController : wraps CookieManager
    SettingsController --> PlatformInAppWebViewController : calls directly
```

At the consumer level, `InAppWebViewController` holds private mutable fields (`_navigationController`, `_javaScriptController`, `_cookieController`, `_settingsController`) that are instantiated on first access via their respective getters (`navigation`, `javaScript`, `cookies`, `settings`). Each getter uses the Dart null-coalescing assignment operator (`??=`) to guarantee a single, stable facade instance per parent controller lifecycle. Conversely, at the platform interface level, `PlatformInAppWebViewController` defines four nullable getters (`navigationDelegate`, `javaScriptDelegate`, `cookieDelegate`, `settingsDelegate`) that default to `null` in the base class and are overridden by concrete platform implementations (such as Android and iOS) to return platform-specific delegate objects.

Sources: [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L47-L69), [platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L126-L145)

---

## The Four Domain Facades at the Consumer Tier

While the monolithic methods on `InAppWebViewController` (such as `loadUrl`, `getSettings`, or `addJavaScriptHandler`) remain fully functional and route through the new facades under the hood, developers can explicitly group their code using the four dedicated sub-controllers. Although `NavigationController`, `JavaScriptController`, and `SettingsController` route calls directly to `_controller.platform`, `CookieController` adds an additional layer of convenience by wrapping the global `CookieManager`.

The table below summarizes the responsibility, core methods, and underlying target of each consumer-facing facade:

| Consumer Facade Getter | Class Name | Responsibility & Key Methods | Underlying Delegation Target |
| :--- | :--- | :--- | :--- |
| `controller.navigation` | `NavigationController` | Page loading, URL state, and history traversal (`loadUrl`, `postUrl`, `loadData`, `loadFile`, `reload`, `reloadFromOrigin`, `stopLoading`, `goBack`, `goForward`, `goBackOrForward`, `canGoBack`, `canGoForward`, `clearHistory`, `getCopyBackForwardList`). | Delegates directly to `_controller.platform.*` |
| `controller.javaScript` | `JavaScriptController` | Code evaluation, async calls, handler registration, and script injection (`evaluateJavascript`, `callAsyncJavaScript`, `addJavaScriptHandler`, `removeJavaScriptHandler`, `addUserScript`, `injectJavascriptFileFromUrl`). | Delegates directly to `_controller.platform.*` |
| `controller.cookies` | `CookieController` | Per-WebView scoped cookie operations (`getCookies`, `getCookie`, `setCookie`, `deleteCookie`, `deleteCookies`) plus global operations (`getAllCookies`, `deleteAllCookies`, `removeSessionCookies`). | Resolves URL, then wraps global `CookieManager` singleton |
| `controller.settings` | `SettingsController` | Reading and applying runtime WebView configurations (`getSettings`, `setSettings`). | Delegates directly to `_controller.platform.*` |

Sources: [navigation_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/navigation_controller.dart#L16-L114), [javascript_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/javascript_controller.dart#L12-L99), [cookie_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/cookie_controller.dart#L13-L133), [settings_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/settings_controller.dart#L12-L25)

### Navigation Facade (`controller.navigation`)
The `NavigationController` consolidates page-loading and history traversal methods. Notice that while most navigation methods target `_controller.platform`, `getUrl()` is routed directly through the facade rather than accessing cached state, ensuring accurate URL resolution during active redirects. Similarly, methods like `getTitle()`, `getProgress()`, and `isLoading()` exist both on the main controller (routing directly to `platform`) and inside `NavigationController`, giving developers flexibility in how they structure their asynchronous calls.

### JavaScript Facade (`controller.javaScript`)
The `JavaScriptController` groups JavaScript and user-script evaluation operations. On `InAppWebViewController`, methods routed through `javaScript` include `evaluateJavascript`, `callAsyncJavaScript`, `injectJavascriptFileFromUrl`, `injectJavascriptFileFromAsset`, handler management (`addJavaScriptHandler`, `removeJavaScriptHandler`, `hasJavaScriptHandler`), and user-script management (`addUserScript`, `addUserScripts`, `removeUserScript`, `removeUserScripts`, `removeAllUserScripts`, `hasUserScript`). Notably, CSS injection methods (`injectCSSCode`, `injectCSSFileFromUrl`, `injectCSSFileFromAsset`) and `pressKey` remain on the monolithic `InAppWebViewController` routing directly to `platform`, while `PlatformJavaScriptDelegate` at the platform layer groups both JavaScript and CSS injection methods.

Sources: [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L153-L216), [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L323-L359), [javascript_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/javascript_controller.dart#L18-L98)

---

## Behavioral Deep Dive: URL Resolution and Graceful Degradation in `CookieController`

Unlike the other facades that simply forward method calls to the platform controller, `CookieController` implements domain-specific logic to simplify per-WebView cookie management. In the underlying `PlatformCookieManager` (or `CookieManager` at the app level), every cookie operation requires an explicit `WebUri url` and an optional `webViewController` argument. Requiring consumers to manually fetch the WebView's current URL before every cookie operation introduces unnecessary boilerplate and race conditions during navigation.

`CookieController` solves this by introducing `_resolveUrl(WebUri? url)`:
- If an explicit `url` is passed to a cookie method (e.g., `controller.cookies.getCookies(url: WebUri("https://example.com"))`), that URL is used directly.
- If `url` is omitted, `_resolveUrl` asynchronously fetches the WebView's live target via `_controller.platform.getUrl()`.
- If no URL is available (for example, before the first page load completes or after disposal), cookie operations **degrade gracefully**: read operations return an empty list `[]` or `null`, and write/delete operations return `false` rather than throwing an exception.

Furthermore, `CookieController` accepts an optional `CookieManager` override in its constructor (`CookieController(this._controller, {CookieManager? cookieManager})`), which is primarily leveraged in unit tests via hand-written fakes, while defaulting to `CookieManager.instance()` in production.

```dart
// CookieController URL resolution and safe fallback
Future<WebUri?> _resolveUrl(WebUri? url) async =>
    url ?? await _controller.platform.getUrl();

Future<List<Cookie>> getCookies({WebUri? url}) async {
  final resolved = await _resolveUrl(url);
  if (resolved == null) {
    return [];
  }
  return _cookies.getCookies(url: resolved, webViewController: _controller);
}
```

Sources: [cookie_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/cookie_controller.dart#L22-L50), [spec.md](specs/011-split-controller-domains/spec.md#L67-L74)

---

## Platform Interface Delegates and Backward Compatibility

At the platform interface layer (`zikzak_inappwebview_platform_interface`), the domain split is modeled using four abstract classes extending `PlatformInterface`:
- `PlatformNavigationDelegate`
- `PlatformJavaScriptDelegate`
- `PlatformCookieDelegate`
- `PlatformSettingsDelegate`

To avoid breaking third-party or out-of-tree platform implementations that have not yet migrated their controllers, `PlatformInAppWebViewController` exposes nullable getters (`navigationDelegate`, `javaScriptDelegate`, `cookieDelegate`, and `settingsDelegate`) that return `null` by default. Meanwhile, the main methods on `PlatformInAppWebViewController` remain intact and throw `UnimplementedError` unless overridden by the native platform class. Consequently, `InAppWebViewController`'s consumer facades (`NavigationController`, `JavaScriptController`, `SettingsController`) bypass the platform delegate getters entirely and call the concrete methods on `_controller.platform` directly. This ensures that a consumer app using `controller.navigation.loadUrl(...)` will work seamlessly across all supported platforms (Android, iOS, macOS, Windows, Linux, and Web), even if a specific platform has not yet overridden `navigationDelegate`.

Sources: [platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L126-L145), [platform_navigation_delegate.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/modules/platform_navigation_delegate.dart#L9-L29), [spec.md](specs/011-split-controller-domains/spec.md#L122-L125)

---

## Native Platform Implementation: Android and iOS Delegates

While the consumer-facing API immediately benefits from the domain split, native platform implementations (Android and iOS) also adopted the delegate pattern to provide a structured, platform-specific grouping layer for internal and advanced usage. Both `AndroidInAppWebViewController` and `IOSInAppWebViewController` override the four delegate getters using lazy initialization (`??=`), instantiating `AndroidNavigationDelegate` / `IOSNavigationDelegate`, `AndroidJavaScriptDelegate` / `IOSJavaScriptDelegate`, `AndroidCookieDelegate` / `IOSCookieDelegate`, and `AndroidSettingsDelegate` / `IOSSettingsDelegate`.

Because Dart does not support multiple inheritance, these platform delegates act as **forwarding facades** that hold a reference to their parent platform controller (e.g., `AndroidInAppWebViewController _controller`) and forward each method invocation directly back to the parent controller's implementation. For instance, `AndroidCookieDelegate` forwards cookie calls to the shared `AndroidCookieManager.instance()`, passing `_controller` as the `webViewController` context so per-WebView session cookies are properly isolated.

The sequence diagram below traces a call from consumer code down through the platform layer and across the Method Channel to the native engine:

```mermaid
sequenceDiagram
    participant App as Consumer App
    participant IAWC as InAppWebViewController
    participant Nav as NavigationController
    participant Plat as PlatformInAppWebViewController
    participant ANav as AndroidNavigationDelegate
    participant Native as Native WebView (Kotlin/Swift)

    App->>IAWC: controller.loadUrl(urlRequest: req)
    IAWC->>Nav: navigation.loadUrl(urlRequest: req)
    Nav->>Plat: platform.loadUrl(urlRequest: req)
    Plat->>Native: invokeMethod("loadUrl", args)
    Native-->>App: onLoadStart / onLoadStop callbacks

    Note over App,Native: Direct Platform Delegate Access (Android/iOS)
    App->>Plat: platform.navigationDelegate
    Plat-->>App: AndroidNavigationDelegate instance
    App->>ANav: loadUrl(urlRequest: req)
    ANav->>Plat: _controller.loadUrl(urlRequest: req)
```

Sources: [android_in_app_webview_controller.dart](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview_controller.dart#L118-L141), [android_navigation_delegate.dart](zikzak_inappwebview_android/lib/src/in_app_webview/modules/android_navigation_delegate.dart#L13-L96), [android_cookie_delegate.dart](zikzak_inappwebview_android/lib/src/in_app_webview/modules/android_cookie_delegate.dart#L14-L100), [ios_in_app_webview_controller.dart](zikzak_inappwebview_ios/lib/src/in_app_webview/in_app_webview_controller.dart#L132-L155)

---

## Cross-Domain Scope and Non-Delegated Monolithic Methods

An important architectural boundary to understand is that **not** every method on `InAppWebViewController` belongs to one of the four domains. Methods that do not fit into Navigation, JavaScript, Cookies, or Settings—such as screenshot capture (`takeScreenshot`), PDF generation (`createPdf`), scrolling (`scrollTo`, `scrollBy`), zoom controls (`zoomIn`, `zoomOut`, `zoomBy`), media playback state, DevTools protocol access, and static system-level utilities (`getDefaultUserAgent`, `clearAllCache`, `setWebContentsDebuggingEnabled`)—remain directly on `InAppWebViewController` and forward straight to `_controller.platform` (or `PlatformInAppWebViewController.static()` for static methods).

Additionally, `InAppWebViewController` integrates with specialized feature controllers outside the four core domains, such as `networkCaptureController` (via `NetworkCaptureManager.of(this)?.collector`) and `printCurrentPage` (returning a `PrintJobController`). Recognizing which methods route through the four facades and which remain on the monolithic controller helps developers write cleaner code and makes dependency injection or mocking in unit tests more precise.

| Method Category | Accessible via Facade Getter? | Monolithic Shortcut on `InAppWebViewController`? | Notes |
| :--- | :--- | :--- | :--- |
| Page Loading & History (`loadUrl`, `reload`, `goBack`, `clearHistory`) | `controller.navigation.*` | Yes (`controller.loadUrl(...)`) | `getTitle()` / `getProgress()` on monolith call `platform` directly |
| JS Eval & Handlers (`evaluateJavascript`, `addJavaScriptHandler`) | `controller.javaScript.*` | Yes (`controller.evaluateJavascript(...)`) | Includes user scripts (`addUserScript`, `removeAllUserScripts`) |
| Cookie Operations (`getCookies`, `setCookie`, `deleteCookie`) | `controller.cookies.*` | No (use `CookieManager.instance()`) | Scoped facade wrapping global `CookieManager` |
| Settings (`getSettings`, `setSettings`) | `controller.settings.*` | Yes (`controller.getSettings()`) | Both `InAppWebViewController` and `SettingsController` forward to `platform` |
| Rendering & Media (`takeScreenshot`, `createPdf`, `scrollTo`) | No | Yes (`controller.takeScreenshot(...)`) | Remain on monolithic `InAppWebViewController` |
| Disposal Lifecycle (`dispose`) | No | Yes (`controller.dispose(...)`) | Uses three-state `DisposeLifecycle` guard (bug #295) |

Sources: [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L33-L84), [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L218-L315), [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L517-L614), [spec.md](specs/011-split-controller-domains/spec.md#L154-L156)

---

## Verification and Testing Strategy

The domain facade split is backed by a multi-layered behavioral and compile-time test suite designed to enforce zero behavioral drift and strict backward compatibility. Rather than relying solely on unit mocks, the test suite in `zikzak_inappwebview/test/` uses spy subclasses (such as `_SpyNavigationController` and `_SpyJavaScriptController`) and fake platform controllers to verify that every monolithic method on `InAppWebViewController` correctly routes through its corresponding domain facade with identical arguments and return values. Similarly, compile-time probe tests in `zikzak_inappwebview_platform_interface/test/in_app_webview_controller_delegates_test.dart` and platform delegate tests across Android and iOS verify that all four delegate getters are properly typed, non-null where expected, and conform to the platform interface contracts.

Sources: [domain_controllers_behavioral_test.dart](zikzak_inappwebview/test/domain_controllers_behavioral_test.dart#L24-L98), [domain_controllers_cookie_behavioral_test.dart](zikzak_inappwebview/test/domain_controllers_cookie_behavioral_test.dart#L36-L54), [in_app_webview_controller_delegates_test.dart](zikzak_inappwebview_platform_interface/test/in_app_webview_controller_delegates_test.dart#L6-L15)

---

## Next Steps in the Catalog

Now that you understand how `InAppWebViewController` is structured and how the domain facades route navigation, JavaScript, cookie, and settings operations across the platform boundary, continue exploring the core API surface and intelligence layers:

- **Widget Integration & Callbacks**: Learn how creation parameters, settings, and event callbacks wire into the controller on creation — [InAppWebView Widget: Creation Params, Callbacks, and Settings](16-inappwebview-widget-creation-params-callbacks-and-settings)
- **Headless & Multi-WebView Management**: Explore how headless instances utilize `InAppWebViewController` outside of a widget tree — [Headless WebView Lifecycle, Registry Caps, and Eviction Policy](17-headless-webview-lifecycle-registry-caps-and-eviction-policy)
- **JavaScript Bridge & Web Messages**: Dive deeper into how JavaScript handlers and web message channels interact with the JavaScript facade — [JavaScript Bridge: callHandler Round-Trip, User Scripts, and Web Message Channels](19-javascript-bridge-callhandler-round-trip-user-scripts-and-web-message-channels)
- **Global Managers**: Examine the cross-WebView managers (Cookie, Storage, Proxy, Tracing) that complement per-WebView control — [Cookie, Storage, Proxy, Tracing, and Service Worker Managers](20-cookie-storage-proxy-tracing-and-service-worker-managers)