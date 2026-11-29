This page takes you from an empty Flutter app to a working WebView in under five minutes, then shows the three other things you will reach for immediately: evaluating JavaScript, wiring a two-way JS bridge, and running a WebView with no UI at all. Everything here is verified against the repository at version 6.5.0 — the install constraint, the platform floors, the callback names, and the one genuinely surprising lifecycle rule (a headless WebView does nothing until you call `run()`). Platform-by-platform SDK requirements and toolchain setup are covered separately in [Platform Requirements and SDK Floor (Android, iOS, macOS, Windows, Linux, Web)](4-platform-requirements-and-sdk-floor-android-ios-macos-windows-linux-web); this page assumes you already have a working Flutter install.

Sources: [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L1-L16), [README.md](README.md#L52-L71)

## Step 1 — Add the dependency

One line in `pubspec.yaml` pulls the umbrella package, and the umbrella package pulls every platform implementation through Flutter's federated plugin mechanism. You do not choose a platform package; you write `zikzak_inappwebview` and the correct native backend is selected for you.

```yaml
dependencies:
  zikzak_inappwebview: ^6.5.0
```

```bash
flutter pub get
```

What actually happens on `pub get` is worth understanding once, because it explains why there is only one import to remember. The umbrella declares six `default_package` entries — one per platform — and each of those platform packages declares a `pluginClass` (native registration) plus a `dartPluginClass` (the Dart-side platform object). Android and iOS/macOS use a native `pluginClass`; Windows and Linux are Dart-only facades with `dartPluginClass` and no native plugin class of their own; Web registers a `pluginClass` that is itself Dart. This split is documented in depth in [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass).

Sources: [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L18-L28), [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L56-L70), [zikzak_inappwebview_web/pubspec.yaml](zikzak_inappwebview_web/pubspec.yaml#L9-L16), [zikzak_inappwebview_linux/pubspec.yaml](zikzak_inappwebview_linux/pubspec.yaml#L28-L35), [zikzak_inappwebview_windows/pubspec.yaml](zikzak_inappwebview_windows/pubspec.yaml#L10-L16)

## Step 2 — Import once, get everything

```dart
import 'package:zikzak_inappwebview/zikzak_inappwebview.dart';
```

That single barrel re-exports the platform interface (minus nine internal symbols such as `ChannelController`, `IdGenerator`, and `Color_`, which are explicitly hidden) plus the umbrella's own feature-grouped `src/main.dart`, which in turn exports the in-app WebView, in-app browser, Chrome Safari browser, cookie manager, web storage, proxy and tracing controllers, localhost server, navigation tracker, session recipes, and dialogue dismisser. Portable webview sessions are exported as a separate line. If you are migrating from `flutter_inappwebview`, this import swap is the whole migration for the common case — see [Migrating from flutter_inappwebview: Import Swap and the Bridge Global Rename](7-migrating-from-flutter_inappwebview-import-swap-and-the-bridge-global-rename).

Sources: [zikzak_inappwebview.dart](zikzak_inappwebview/lib/zikzak_inappwebview.dart#L22-L40), [main.dart](zikzak_inappwebview/lib/src/main.dart#L1-L22)

## Step 3 — Put a WebView in the widget tree

The canonical first WebView is four named parameters: an initial request, a controller callback, settings, and the load callbacks you need for a progress bar. Here is the shape, reduced to its essentials from the repository's own example screen:

```dart
InAppWebView(
  initialUrlRequest: URLRequest(url: WebUri('https://flutter.dev')),
  initialSettings: InAppWebViewSettings(
    javaScriptEnabled: true,
    domStorageEnabled: true,
  ),
  onWebViewCreated: (controller) {
    // Your handle to the WebView. Save it.
  },
  onLoadStop: (controller, url) {
    // Page finished loading.
  },
  onProgressChanged: (controller, progress) {
    // 0..100
  },
)
```

Two details in that snippet trip up almost every newcomer. First, **the URL is a `WebUri`, not a `String`, and it is wrapped in a `URLRequest`** — there is no `initialUrl: 'https://...'` parameter. `URLRequest` accepts `url`, `method`, `headers`, `body`, `cachePolicy`, `timeoutInterval`, and several Apple-flavoured network hints, all optional except the URL. Second, **JavaScript and DOM storage are already on by default**: `InAppWebViewSettings` defaults `javaScriptEnabled` to `true`, `domStorageEnabled` to `true`, `databaseEnabled` to `true`, and `cacheEnabled` to `true`. You only pass settings to change something, not to enable the basics.

If you would rather start from a bundled asset or an inline HTML string, the same widget takes `initialFile: 'assets/index.html'` or `initialData: InAppWebViewInitialData(data: '<html>...</html>')` instead of `initialUrlRequest`. `InAppWebViewInitialData` defaults `mimeType` to `text/html` and `encoding` to `utf8`, so the single-argument form is all you normally need.

Sources: [README.md](README.md#L77-L87), [in_app_webiew_example.screen.dart](zikzak_inappwebview/example/lib/in_app_webiew_example.screen.dart#L354-L370), [url_request.zorphy.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/url_request/url_request.zorphy.dart#L12-L29), [in_app_webview_settings.zorphy.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.zorphy.dart#L167-L196), [in_app_webview_initial_data.zorphy.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_initial_data/in_app_webview_initial_data.zorphy.dart#L13-L20)

### The parameters you will actually use in week one

| Parameter | Takes | Why you reach for it |
| --- | --- | --- |
| `initialUrlRequest` | `URLRequest` | Load a remote page. Wrap a `WebUri` in it. |
| `initialFile` | `String` | Load an asset bundled in your app. |
| `initialData` | `InAppWebViewInitialData` | Load an inline HTML string with no network. |
| `initialSettings` | `InAppWebViewSettings` | Toggle JS, DOM storage, inspection, media, insets. |
| `initialUserScripts` | `UnmodifiableListView<UserScript>` | Inject JS at document start on every page. |
| `onWebViewCreated` | callback | Your only chance to capture the controller. |
| `onLoadStart` / `onLoadStop` | callback | Navigation lifecycle, URL bar, progress reset. |
| `onProgressChanged` | callback | `LinearProgressIndicator` value, `progress / 100`. |
| `shouldOverrideUrlLoading` | callback returning `NavigationActionPolicy` | Intercept navigation, hand custom schemes to the OS. |
| `onReceivedError` / `onReceivedHttpError` | callback | Network failure vs. HTTP 4xx/5xx, separately. |
| `onConsoleMessage` | callback | Pipe page `console.log` into `debugPrint`. |
| `onPermissionRequest` | callback returning `PermissionResponse` | Grant or deny camera, mic, geolocation, notifications. |
| `findInteractionController` | `FindInteractionController` | In-page find bar. |
| `pullToRefreshController` | `PullToRefreshController` | iOS/Android only; guard it with a platform check. |
| `webViewEnvironment` | `WebViewEnvironment` | Required on Windows to pick the WebView2 runtime. |
| `contextMenu` | `ContextMenu` | Custom long-press menu items. |

Sources: [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L43-L300), [in_app_webiew_example.screen.dart](zikzak_inappwebview/example/lib/in_app_webiew_example.screen.dart#L23-L98)

## Step 4 — Drive the page from Dart

The controller handed to `onWebViewCreated` is not one enormous object — it is a small root with **four lazily-created domain facades** plus a set of flat delegate methods kept for source compatibility. Learn the four neighborhoods and you can find anything.

| Accessor | Facade | Owns |
| --- | --- | --- |
| `controller.navigation` | `NavigationController` | `loadUrl`, `reload`, `goBack`, `goForward`, `stopLoading`, `getUrl`, `getTitle` |
| `controller.javaScript` | `JavaScriptController` | `evaluateJavascript`, `callAsyncJavaScript`, `addJavaScriptHandler`, user-script injection |
| `controller.cookies` | `CookieController` | Per-WebView cookie read and write |
| `controller.settings` | `SettingsController` | Read and update settings at runtime |

The flat methods (`controller.loadUrl(...)`, `controller.evaluateJavascript(...)`, `controller.reload()`, `controller.goBack()`) still work and simply forward into the matching facade, so both styles compile. `setSettings` is the runtime counterpart to `initialSettings` — no widget rebuild required, as the Android edge-to-edge example demonstrates.

```dart
await controller.loadUrl(urlRequest: URLRequest(url: WebUri('https://example.com')));
final title = await controller.getTitle();
final html  = await controller.getHtml();
final result = await controller.evaluateJavascript(source: 'document.title');
await controller.setSettings(settings: InAppWebViewSettings(javaScriptEnabled: false));
```

Sources: [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L47-L95), [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L96-L160), [in_app_webview_edge_to_edge.screen.dart](zikzak_inappwebview/example/lib/in_app_webview_edge_to_edge.screen.dart#L44-L50)

## How the pieces fit

Before adding the JS bridge, it helps to see the layering. The widget you place is a thin `StatefulWidget`; it delegates `build` to a platform object; that platform object renders a real native view — `UiKitView` on iOS, `PlatformViewLink` + `AndroidViewSurface` on Android, an `<iframe>` on Web. Your controller talks across a method channel to that native view. Nothing in your app code changes when the platform changes.

```mermaid
flowchart TD
    A["Your app widget"] --> B["InAppWebView (StatefulWidget)"]
    B --> C["PlatformInAppWebViewWidget"]
    C --> D["UiKitView / iOS"]
    C --> E["PlatformViewLink / Android"]
    C --> F["HTMLIFrameElement / Web"]
    C --> G["Texture / Linux WPE"]
    C --> H["WebView2 / Windows"]
    B --> I["InAppWebViewController"]
    I --> J["navigation"]
    I --> K["javaScript"]
    I --> L["cookies"]
    I --> M["settings"]
    J --> N["Method channel to native WebView"]
    K --> N
    L --> N
    M --> N
```

The umbrella knows none of the boxes on the right-hand row. It knows only the platform-interface contract, which is why one `InAppWebView(...)` call site works unchanged on all six platforms. That contract is the subject of [The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration), and the facade split is detailed in [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings).

Sources: [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L23-L45), [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L570-L598), [in_app_webview_ios.dart](zikzak_inappwebview_ios/lib/src/in_app_webview/in_app_webview.dart#L210-L258), [in_app_webview_android.dart](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview.dart#L238-L252), [in_app_webview_web_element.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web/in_app_webview_web_element.dart#L9-L60)

## Step 5 — Talk to the page in both directions

### Dart to JavaScript

`evaluateJavascript` returns whatever the expression evaluates to; `callAsyncJavaScript` wraps a function body and awaits its returned `Promise`, delivering a typed `CallAsyncJavaScriptResult` rather than a bare dynamic. Prefer `callAsyncJavaScript` for anything that awaits.

```dart
final title = await controller.evaluateJavascript(source: 'document.title');
final data  = await controller.callAsyncJavaScript(
  functionBody: 'return await fetch("/api/items").then(r => r.json());',
);
```

### JavaScript to Dart — and the global rename

This is the one place where migrating from upstream bites people. Register a handler in Dart, then call it from the page through **`window.zikzak_inappwebview.callHandler(...)`** — *not* `window.flutter_inappwebview`. The readiness event name is unchanged and is still spelled `flutterInAppWebViewPlatformReady`. Until that event fires, the bridge is not installed and `callHandler` will fail; always wrap your page-side calls in the listener.

```dart
controller.addJavaScriptHandler(
  handlerName: 'myHandler',
  callback: (args) async {
    // args is the decoded JSON array of JS arguments.
    return {'ok': true};
  },
);
```

```javascript
window.addEventListener("flutterInAppWebViewPlatformReady", function (event) {
  window.zikzak_inappwebview.callHandler('myHandler', 1, true, ['bar', 5])
    .then(function (result) { console.log(result); });
});
```

Under the hood, Android uses `addJavascriptInterface` and iOS uses `addScriptMessageHandler`; arguments are `JSON.stringify`-ed on the JS side and decoded in Dart, and your Dart return value is JSON-encoded back into the resolved `Promise`. The full round-trip, plus user scripts and web message channels, is in [JavaScript Bridge: callHandler Round-Trip, User Scripts, and Web Message Channels](19-javascript-bridge-callhandler-round-trip-user-scripts-and-web-message-channels).

Sources: [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L152-L158), [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L349-L359), [javascript_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/javascript_controller.dart#L54-L70), [platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L730-L762), [README.md](README.md#L103-L106)

## Step 6 — Run a WebView with no UI (the `run()` rule)

`HeadlessInAppWebView` is constructed with the same parameter vocabulary as the widget — `initialUrlRequest`, `initialData`, `initialSettings`, `initialUserScripts`, the load callbacks — but with one critical difference: **the constructor only stores parameters. Nothing exists natively until you call `run()`.** Before that call, `webViewController` is `null`, `isRunning()` is `false`, and any `evaluateJavascript` or `getHtml` silently returns nothing. The example screen guards every operation with `isRunning()` for exactly this reason, and the project records it as a known beginner trap.

```dart
final headless = HeadlessInAppWebView(
  initialUrlRequest: URLRequest(url: WebUri('https://flutter.dev')),
  initialSettings: InAppWebViewSettings(isInspectable: kDebugMode),
  onWebViewCreated: (controller) { /* fires only after run() */ },
);

await headless.run();                 // creates the native WebView and loads
if (headless.isRunning()) {
  final html = await headless.webViewController?.getHtml();
}
await headless.dispose();             // in State.dispose(), always
```

Two more things to internalize. Disposal is **idempotent and never throws** — repeated `dispose()` calls are no-ops, and a real teardown failure is reported through `headless.lastDisposeError` rather than an exception. And if you create many headless WebViews, there is an explicit instance ceiling: the native managers cap live instances at **3 on iOS/Android** and **5 on macOS**, and since 6.5.0 a create at the cap recycles the least-recently-used live instance instead of failing with `headless_cap_exceeded`. The Dart-side `HeadlessWebViewRegistry` mirrors those numbers via `HeadlessWebViewRegistryConfig.platformDefaults()` and adds FIFO queuing and idle-TTL eviction; its config deliberately has no universal default so it cannot promise capacity the platform then refuses. Details in [Headless WebView Lifecycle, Registry Caps, and Eviction Policy](17-headless-webview-lifecycle-registry-caps-and-eviction-policy).

Sources: [INSIGHTS.md](INSIGHTS.md#L34-L40), [headless_in_app_webview.screen.dart](zikzak_inappwebview/example/lib/headless_in_app_webview.screen.dart#L22-L64), [headless_in_app_webview.screen.dart](zikzak_inappwebview/example/lib/headless_in_app_webview.screen.dart#L80-L116), [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L58-L78), [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L669-L700), [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L8-L56), [HeadlessInAppWebViewManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/HeadlessInAppWebView/HeadlessInAppWebViewManager.swift#L18-L26)

## Three other ways to show web content

| API | What you get | Use it when |
| --- | --- | --- |
| `InAppWebView` | Inline widget in your tree | The page is part of your UI; you need full controller access. |
| `HeadlessInAppWebView` | No UI; controller via `webViewController` | Scraping, pre-rendering, E2E setup, background fetches. |
| `InAppBrowser` | Native browser window with toolbar | You want a browser experience without leaving the app. Subclass it and override callbacks. |
| `ChromeSafariBrowser` | OS-level Chrome Custom Tabs / SFSafariViewController | You want the user's real browser, with your app resumed on return. |
| `InAppLocalhostServer` | Local HTTP server for your assets | Web fonts, service workers, or anything needing a real origin. |

`InAppBrowser` is used by subclassing and calling `openUrlRequest(urlRequest:, settings:)`, where `settings` is an `InAppBrowserClassSettings` carrying both `browserSettings` (toolbar colour, presentation style) and `webViewSettings` (the same `InAppWebViewSettings` you already know). `InAppBrowser.openWithSystemBrowser(url:)` is the one-liner escape hatch. Browser types are compared in depth in [In-App Browser, Chrome Custom Tabs, and Render-Wait Coordination](18-in-app-browser-chrome-custom-tabs-and-render-wait-coordination).

Sources: [in_app_browser.dart](zikzak_inappwebview/lib/src/in_app_browser/in_app_browser.dart#L17-L47), [in_app_browser.dart](zikzak_inappwebview/lib/src/in_app_browser/in_app_browser.dart#L101-L123), [in_app_browser_example.screen.dart](zikzak_inappwebview/example/lib/in_app_browser_example.screen.dart#L123-L152), [in_app_localhost_server.dart](zikzak_inappwebview/lib/src/in_app_localhost_server.dart#L8-L22)

## Platform notes that will otherwise cost you an hour

**Android needs `android.permission.INTERNET` in your release manifest.** The plugin's own manifest declares activities only — no permissions. In the example app, `INTERNET` lives in `debug/AndroidManifest.xml` and `profile/AndroidManifest.xml` but *not* in `main/AndroidManifest.xml`, which means a debug run works and a release build cannot reach the network until you add it to your app's main manifest. This is the single most common "works in debug, blank in release" report.

**Windows requires a `WebViewEnvironment`.** Before creating any WebView on Windows, call `WebViewEnvironment.getAvailableVersion()` to confirm a WebView2 runtime exists, then `WebViewEnvironment.create(settings: WebViewEnvironmentSettings(userDataFolder: ...))` and pass the result as the `webViewEnvironment:` parameter. The example `main()` does this before `runApp`.

**Android enables WebView debugging in debug mode only.** `InAppWebViewController.setWebContentsDebuggingEnabled(kDebugMode)` is a static call the example makes at startup on Android; combined with `isInspectable: true` in settings on Apple platforms, this is what makes `chrome://inspect` and Safari Web Inspector work.

**Web is deliberately incomplete.** The web implementation is a real `<iframe>` wrapper written with `dart:js_interop` and `package:web`, not a stub — but capabilities the browser cannot honestly provide (screenshot, PDF) return `null` instead of faking success. Cross-origin pages also limit what the iframe can report about their own URL. Treat Web as a supported target with a narrower surface, catalogued in [Web Implementation and Deliberate Capability Stubs](26-web-implementation-and-deliberate-capability-stubs).

Sources: [zikzak_inappwebview_android/android/src/main/AndroidManifest.xml](zikzak_inappwebview_android/android/src/main/AndroidManifest.xml#L1-L12), [example debug manifest](zikzak_inappwebview/example/android/app/src/debug/AndroidManifest.xml#L1-L7), [example main.dart](zikzak_inappwebview/example/lib/main.dart#L22-L45), [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L539-L543), [AGENTS.md](AGENTS.md#L296-L302), [in_app_webview_web_element.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web/in_app_webview_web_element.dart#L1-L60)

## Verifying your first WebView

You do not need a test suite to confirm the basics. Work down this list in order; each step isolates one layer.

| Check | How | What it proves |
| --- | --- | --- |
| Page renders | Load `https://flutter.dev` | Native view created, network reachable, manifest correct. |
| Progress reaches 100 | `onProgressChanged` hits 100, bar disappears | Callback wiring and load lifecycle. |
| Console flows | `onConsoleMessage` prints page `console.log` | JS→Dart event channel. |
| JS evaluates | `evaluateJavascript(source: 'document.title')` returns a string | Dart→JS channel and DOM access. |
| Bridge round-trip | `callHandler` from `flutterInAppWebViewPlatformReady` | Bidirectional bridge and handler registration. |
| Navigation intercept | `shouldOverrideUrlLoading` returns `CANCEL` for a scheme | URL policy hook. |
| Headless works | `run()` then `getHtml()` returns markup | Headless lifecycle, including the `run()` gate. |
| Clean teardown | Hot-restart, navigate away, `dispose()` with no crash | Disposal idempotency. |

If you want to see all of this working before writing your own, the repository ships a runnable example app with per-feature screens — inline WebView with URL bar and context menu, edge-to-edge Android, in-app browser, Chrome Safari browser, headless WebView, a first-load race stress harness, and a passkey demo. `cd zikzak_inappwebview/example && flutter run` gets you there; how to pick targets and what each screen demonstrates is in [Running the Example App Across Desktop and Mobile Targets](6-running-the-example-app-across-desktop-and-mobile-targets).

Sources: [main.dart](zikzak_inappwebview/example/lib/main.dart#L47-L186), [in_app_webiew_example.screen.dart](zikzak_inappwebview/example/lib/in_app_webiew_example.screen.dart#L337-L470), [first_load_race.screen.dart](zikzak_inappwebview/example/lib/first_load_race.screen.dart#L1-L20)

## Where to go next

You now have a WebView on screen and a controller in hand. The natural progression from here, following the catalog:

1. **[Monorepo Layout: Ten Packages, One Federated Plugin](3-monorepo-layout-ten-packages-one-federated-plugin)** — understand what you just depended on, and why there are ten packages behind one import.
2. **[InAppWebView Widget: Creation Params, Callbacks, and Settings](16-inappwebview-widget-creation-params-callbacks-and-settings)** — the complete parameter and callback reference for the widget you just used.
3. **[JavaScript Bridge: callHandler Round-Trip, User Scripts, and Web Message Channels](19-javascript-bridge-callhandler-round-trip-user-scripts-and-web-message-channels)** — go deeper on the bridge you wired in Step 5.
4. **[Headless WebView Lifecycle, Registry Caps, and Eviction Policy](17-headless-webview-lifecycle-registry-caps-and-eviction-policy)** — if background or scraping work is why you are here, this is the page that saves you a debugging afternoon.
5. **[Platform Requirements and SDK Floor (Android, iOS, macOS, Windows, Linux, Web)](4-platform-requirements-and-sdk-floor-android-ios-macos-windows-linux-web)** — pin the exact minimums before you ship, especially the Flutter 3.50.0 floor and Linux WPE WebKit 2.50+ requirement.

And if you arrived from `flutter_inappwebview`, do one thing now: search your web assets for `window.flutter_inappwebview` and rename every occurrence to `window.zikzak_inappwebview`. Leave the `flutterInAppWebViewPlatformReady` event name alone — that one did not change.