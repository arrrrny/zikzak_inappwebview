Windows is the only platform in this monorepo whose native engine is **not maintained by this project**. Everywhere else the repository owns its Swift, Java, C++ or Dart-over-JS implementation; on Windows the native layer is `zikzak_webview_windows`, a BSD-3 fork of Niklas Schulze's `webview_windows` 0.4.0, taken at upstream commit `ba0940e` and extended with exactly one thing the hosted package lacks: the WebView2 Chrome DevTools Protocol API. Everything above it — `zikzak_inappwebview_windows` — is a pure Dart facade with no native code of its own, which makes the Windows platform the clearest example in the repository of a federated plugin stacked on a third-party engine. This page documents that stack from the C++ object graph and the channel wire format up through Fetch-domain request interception, navigation-state mirroring, user-script narrowing, CDP cookie management, and the capability gaps that remain.

Sources: [zikzak_webview_windows/pubspec.yaml](zikzak_webview_windows/pubspec.yaml#L1-L25), [zikzak_inappwebview_windows/pubspec.yaml](zikzak_inappwebview_windows/pubspec.yaml#L1-L26), [AGENTS.md](AGENTS.md#L240-L266)

## Two Packages, One Platform: Why Windows Is Different

The federation declares Windows twice, at two different layers, for two different reasons. `zikzak_inappwebview_windows` is the endorsed implementation of the umbrella plugin and registers as a **Dart plugin** — `dartPluginClass: ZikzakInAppWebViewWindows` — so Flutter never looks for a native binary from it. `zikzak_webview_windows` is a conventional **native Windows plugin** (`pluginClass: ZikzakWebviewWindowsPlugin`) that knows nothing about `InAppWebView`, `PlatformInAppWebViewController`, or any other concept in this repository. The dependency runs one way only, and `zikzak_inappwebview/pubspec.yaml` endorses `windows: default_package: zikzak_inappwebview_windows`, never the fork.

Sources: [zikzak_inappwebview_windows/pubspec.yaml](zikzak_inappwebview_windows/pubspec.yaml#L10-L25), [zikzak_webview_windows/pubspec.yaml](zikzak_webview_windows/pubspec.yaml#L21-L25), [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L67-L71)

```mermaid
graph TD
    App["Flutter application"] --> Umbrella["zikzak_inappwebview<br/>app-facing API"]
    Umbrella -->|default_package| Facade["zikzak_inappwebview_windows<br/>Dart only · dartPluginClass"]
    Umbrella --> PI["zikzak_inappwebview_platform_interface<br/>PlatformInAppWebViewController"]
    Facade --> PI
    Facade -->|hosted ^0.5.0| Fork["zikzak_webview_windows<br/>BSD-3 fork of webview_windows 0.4.0"]
    Fork -->|pluginClass| Native["ZikzakWebviewWindowsPlugin<br/>C++ · CMake target zikzak_webview_windows_plugin"]
    Native --> WV2["Microsoft Edge WebView2 Runtime<br/>ICoreWebView2 · CDP"]
```

The fork's version line is deliberately **out of lockstep**. Every other publishable package in the repository is `6.x`; the fork is `0.5.0` because it mirrors upstream's numbering plus the fork delta, and `scripts/publish_windows_fork.sh` exists as a separate publish step that must run *before* `scripts/publish.sh` — otherwise `zikzak_inappwebview_windows` cannot resolve its dependency. `prepare_for_publish.sh` must never be pointed at it.

Sources: [scripts/publish_windows_fork.sh](scripts/publish_windows_fork.sh#L1-L12), [CHANGELOG.md](CHANGELOG.md#L50-L50)

## The Fork: What Changed and What Deliberately Did Not

Four changes separate `zikzak_webview_windows` 0.5.0 from `webview_windows` 0.4.0, and the distinction between them is the most important thing to internalize before touching the package.

| Change | Renamed? | Why |
| --- | --- | --- |
| Dart package `webview_windows` → `zikzak_webview_windows` | Yes | Namespace ownership; the facade imports it by hosted constraint instead of a git override |
| Native plugin `ZikzakWebviewWindowsPlugin`, CMake target `zikzak_webview_windows_plugin`, header `include/zikzak_webview_windows/…` | Yes | Flutter's Windows plugin registrant derives the include path and registration symbol from the package name, so the C++ side *must* follow |
| SDK constraint `>=2.13.0 <3.0.0` → `>=3.8.0 <4.0.0`, `flutter: >=3.50.0` declared | No | The upstream upper bound excludes Dart 3; a hosted package carrying it cannot be resolved by any Dart 3 consumer |
| Method-channel prefix `io.jns.webview.win`, WebView2 data directory `flutter_webview_windows` | **No — deliberately** | Internal wire strings shared with the native side; renaming them would orphan existing on-disk WebView2 profiles |
| DevTools protocol API (`callDevToolsProtocolMethod`, `devToolsProtocolEvent`, listener add/remove) | New | Back-ported from TsinbeiLabs' branch for upstream PR #334, which remains unmerged and unreleased |

The consequence of the rename being non-cosmetic is worth stating plainly: a plain upstream merge conflicts on every renamed path, so syncing means **re-taking the diff** — re-applying upstream's `lib/` and `windows/` changes on top and re-running the rename steps.

Sources: [zikzak_webview_windows/CHANGELOG.md](zikzak_webview_windows/CHANGELOG.md#L1-L18), [zikzak_webview_windows/README.md](zikzak_webview_windows/README.md#L5-L24), [AGENTS.md](AGENTS.md#L240-L266)

## The Native Object Graph

The C++ half is a five-object hierarchy with strictly single-owner semantics, and every layer maps onto one WebView2 COM interface or one WinRT/D3D11 concept. `ZikzakWebviewWindowsPlugin` owns one `WebviewPlatform` (process-wide WinRT/D3D11 setup) and one `WebviewHost` (the `ICoreWebView2Environment3` singleton), plus a map of `WebviewBridge` instances keyed by texture id. Each bridge owns one `Webview` and one `TextureBridgeGpu`.

```mermaid
graph TD
    Plugin["ZikzakWebviewWindowsPlugin<br/>method channel io.jns.webview.win"] --> Platform["WebviewPlatform<br/>RoHelper · ID3D11Device · GraphicsContext"]
    Plugin --> Host["WebviewHost<br/>ICoreWebView2Environment3 · ICompositor"]
    Plugin --> Bridges["instances_: map&lt;textureId, WebviewBridge&gt;"]
    Platform --> Gfx["GraphicsContext<br/>IDirect3DDevice · capture frame pool factory"]
    Host --> Gfx
    Bridges --> Bridge["WebviewBridge<br/>io.jns.webview.win/&lt;id&gt; + /events"]
    Bridge --> Webview["Webview<br/>ICoreWebView2CompositionController · ICoreWebView2"]
    Bridge --> Tex["TextureBridgeGpu<br/>Windows.Graphics.Capture"]
    Webview --> Visual["Composition visual tree<br/>root ContainerVisual → webview_visual"]
    Tex --> Gfx
```

The environment is created once per process and the second attempt is a hard error, not a silent reuse: `initializeEnvironment` on the plugin channel returns `environment_already_initialized` when `webview_host_` is already set. `WebviewHost::Create` wraps `CreateCoreWebView2EnvironmentWithOptions` in a `std::promise` and tolerates `RPC_E_CHANGED_MODE` — the documented outcome when another component created the environment first — before querying for `ICoreWebView2Environment3`, which is what enables composition-controller creation. The default user-data directory is `%LOCALAPPDATA%\flutter_webview_windows\<exe-stem>`, which is precisely the upstream string the fork does not rename.

Sources: [zikzak_webview_windows/windows/zikzak_webview_windows_plugin.cc](zikzak_webview_windows/windows/zikzak_webview_windows_plugin.cc#L20-L150), [zikzak_webview_windows/windows/webview_host.cc](zikzak_webview_windows/windows/webview_host.cc#L13-L56), [zikzak_webview_windows/windows/webview_platform.cc](zikzak_webview_windows/windows/webview_platform.cc#L62-L77), [zikzak_webview_windows/windows/webview_platform.h](zikzak_webview_windows/windows/webview_platform.h#L12-L30)

Each `Webview` is constructed with `offscreen_only = true` and `owns_window = true`: the plugin creates a `HWND_MESSAGE` window purely as the composition host, and `Webview::CreateSurface` builds a `ContainerVisual` root with a child `webview_visual` set as the composition controller's `RootVisualTarget`. The constructor also pins raw-pixel bounds (`COREWEBVIEW2_BOUNDS_MODE_USE_RAW_PIXELS`), disables monitor-scale detection, forces `RasterizationScale(1.0)`, turns off the status bar and default context menus, then calls `EnableSecurityUpdates()` and `RegisterEventHandlers()`. DPI handling is therefore Flutter's job, not WebView2's.

Sources: [zikzak_webview_windows/windows/webview.cc](zikzak_webview_windows/windows/webview.cc#L61-L143), [zikzak_webview_windows/windows/zikzak_webview_windows_plugin.cc](zikzak_webview_windows/windows/zikzak_webview_windows_plugin.cc#L182-L232)

## Channels: Three Scopes and One Event Envelope

There is no single method channel on Windows. The wire format has three distinct scopes, and confusing them is the most common source of confusion when reading test doubles.

| Scope | Name | Carries |
| --- | --- | --- |
| Plugin channel | `io.jns.webview.win` | `initializeEnvironment`, `getWebViewVersion`, `initialize` (returns `textureId`), `dispose` (takes `textureId`) |
| Per-texture method channel | `io.jns.webview.win/<textureId>` | All webview commands: `loadUrl`, `executeScript`, `callDevToolsProtocolMethod`, `add`/`removeDevToolsProtocolEventListener`, `addScriptToExecuteOnDocumentCreated`, pointer/cursor/scroll, `setPopupWindowPolicy`, `setFpsLimit` |
| Per-texture event channel | `io.jns.webview.win/<textureId>/events` | `urlChanged`, `loadingStateChanged`, `historyChanged`, `titleChanged`, `cursorChanged`, `webMessageReceived`, `onLoadError`, `downloadEvent`, `securityStateChanged`, `devToolsProtocolEvent` |

The channel names are constructed in Dart from the `textureId` returned by `initialize`, so a test double must mock all three plus `plugins.flutter.io/path_provider` to drive the widget end to end. On the event channel, CDP events travel as a JSON *string* inside `{"eventName": ..., "data": ...}`, decoded in Dart before reaching the controller; `Security.securityStateChanged` is the one event that is split out into its own `securityStateChanged` type rather than the generic envelope, because the native constructor registers it eagerly and separately from the caller-driven listeners.

Sources: [zikzak_webview_windows/lib/src/webview.dart](zikzak_webview_windows/lib/src/webview.dart#L58-L59), [zikzak_webview_windows/lib/src/webview.dart](zikzak_webview_windows/lib/src/webview.dart#L190-L260), [zikzak_webview_windows/windows/webview_bridge.cc](zikzak_webview_windows/windows/webview_bridge.cc#L167-L175), [zikzak_webview_windows/windows/webview_bridge.cc](zikzak_webview_windows/windows/webview_bridge.cc#L276-L289), [zikzak_inappwebview_windows/test/in_app_webview_windows_widget_wiring_test.dart](zikzak_inappwebview_windows/test/in_app_webview_windows_widget_wiring_test.dart#L14-L30)

## Rendering Path: Offscreen Composition to Flutter Texture

WebView2 has no offscreen rendering API, so the fork reconstructs one out of `Windows.Graphics.Capture`. `TextureBridgeGpu` captures the composition visual through an `IDirect3D11CaptureFramePool` and hands Flutter a `FlutterDesktopGpuSurfaceDescriptor` of type `kFlutterDesktopGpuSurfaceTypeDxgiSharedHandle` — a shared DXGI handle, not a pixel copy. The Dart side sees nothing but a `Texture` widget, and `MarkTextureFrameAvailable` is driven by the bridge's frame callback.

This has three practical consequences. First, `Windows.Graphics.Capture` requires Windows 10 1809+, which sets the real floor below the Flutter SDK floor. Second, all pointer input is synthetic: `_WebviewState` translates Flutter `PointerEvent`s into `setPointerUpdate` / `setPointerButtonState` / `setScrollDelta` / `setCursorPos` calls, with a separate touch path because `ev.kind` is unreliable for touch on hover. Third, surface size is reported *from* Flutter *to* native via `_reportSurfaceSize`, using `window.devicePixelRatio` unless a `scaleFactor` override is supplied.

Sources: [zikzak_webview_windows/windows/webview_bridge.cc](zikzak_webview_windows/windows/webview_bridge.cc#L144-L175), [zikzak_webview_windows/windows/texture_bridge_gpu.h](zikzak_webview_windows/windows/texture_bridge_gpu.h#L7-L26), [zikzak_webview_windows/windows/texture_bridge.h](zikzak_webview_windows/windows/texture_bridge.h#L19-L74), [zikzak_webview_windows/lib/src/webview.dart](zikzak_webview_windows/lib/src/webview.dart#L756-L867), [zikzak_webview_windows/README.md](zikzak_webview_windows/README.md#L26-L53)

## The DevTools Protocol Bridge

The CDP bridge is the reason the fork exists, and its shape is a straightforward four-hop relay with one asymmetry: **parameters cross the channel as a JSON string, results cross back as a JSON string, and listeners are registered natively one event name at a time**.

```mermaid
sequenceDiagram
    participant App
    participant Facade as InAppWebViewWindowsController
    participant DK as zikzak_webview_windows (Dart)
    participant Bridge as WebviewBridge (C++)
    participant WV as ICoreWebView2

    App->>Facade: callDevToolsProtocolMethod(methodName, parameters)
    Facade->>DK: callDevToolsProtocolMethod(method, params)
    DK->>DK: jsonEncode(parameters ?? {})
    DK->>Bridge: method channel "callDevToolsProtocolMethod"<br/>{method, parameters: String}
    Bridge->>WV: CallDevToolsProtocolMethod(method, jsonParams, completion)
    WV-->>Bridge: HRESULT + JSON result
    Bridge-->>DK: Success(json) or Error(method_failed)
    DK-->>Facade: jsonDecode(result)
    Facade-->>App: dynamic

    App->>Facade: addDevToolsProtocolEventListener(eventName)
    Facade->>DK: addDevToolsProtocolEventListener(eventName)
    DK->>Bridge: method channel, arg = event name
    Bridge->>WV: GetDevToolsProtocolEventReceiver + add_DevToolsProtocolEventReceived
    WV-->>Bridge: event JSON
    Bridge-->>DK: event channel "devToolsProtocolEvent"<br/>{eventName, data}
    DK-->>Facade: Map<String, dynamic>
    Facade-->>App: callback(data)
```

Three properties of this bridge drive most of the Dart-side complexity. **A duplicate listener registration is an error, not a no-op**: `Webview::AddDevToolsProtocolEventListener` returns `false` when `devtools_protocol_event_listeners_` already contains the name, and `WebviewBridge` turns that `false` into `PlatformException(method_failed)`. **`CallDevToolsProtocolMethod` returns `false` when the webview is not valid**, which surfaces as the same `method_failed` error rather than a distinguishable state. **There is exactly one native CDP event callback** (`devtools_protocol_event_callback_`), fanned out to Dart by event name, so every consumer of every event shares one stream.

Sources: [zikzak_webview_windows/lib/src/webview.dart](zikzak_webview_windows/lib/src/webview.dart#L334-L367), [zikzak_webview_windows/windows/webview_bridge.cc](zikzak_webview_windows/windows/webview_bridge.cc#L373-L409), [zikzak_webview_windows/windows/webview.cc](zikzak_webview_windows/windows/webview.cc#L915-L968), [zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L2221-L2274)

The facade absorbs the duplicate-registration error with a shared idempotence set. Every listener registration in `InAppWebViewWindowsController` — the interceptor's own `Fetch.requestPaused` and any application request — goes through `_ensureDevToolsListener`, which adds to `_registeredDevToolsEvents` *first* and rolls the entry back if the platform channel throws. This is not defensive polish: without it, an application asking for an event the controller already owns would receive a `PlatformException`.

Sources: [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L68-L78), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L440-L455)

## Fetch Interception: The Navigation Policy Engine

`shouldOverrideUrlLoading`, request-header injection, and `loadData(baseUrl:)` do not exist in the WebView2 API. All three are synthesized on top of the CDP `Fetch` domain, which makes this the single most intricate piece of the Windows implementation. The core problem is that `Fetch.enable` **pauses** document requests until Dart settles each one; a navigation that needs neither headers nor a policy callback must never pay that round-trip, and a paused request that Dart fails to settle hangs the navigation permanently with no timeout and no recovery.

The controller therefore treats Fetch as a resource that is armed and disarmed around each navigation, serialized through a promise chain:

```mermaid
stateDiagram-v2
    [*] --> Disarmed
    Disarmed --> Resolving: loadUrl(headers?) or shouldOverrideUrlLoading
    Resolving --> Armed: Page.getFrameTree (once)<br/>then Fetch.enable<br/>patterns=[Document@Request]
    Resolving --> Disarmed: neither needed
    Armed --> Settling: Fetch.requestPaused
    Settling --> Settled: Fetch.fulfillRequest (loadData HTML)
    Settling --> Settled: Fetch.failRequest Aborted (policy CANCEL)
    Settling --> Settled: Fetch.continueRequest (+ merged headers)
    Settled --> Armed: pending work remains
    Settled --> Disarmed: Fetch.disable (no callback, no pending headers/HTML)
    Armed --> Disarmed: loadUrl throws
```

Several details are load-bearing and non-obvious. `_withFetch` chains operations so two navigations cannot interleave their pause/resume bookkeeping, while still surfacing the failure to the original caller. `Page.getFrameTree` is resolved **before** `Fetch.enable` is called, because querying the frame tree from inside a paused navigation can deadlock WebView2 (#449) — and it is resolved at most once, cached in `_mainFrameId`, so an unusable answer is not re-requested per navigation. `isForMainFrame` compares the paused request's `frameId` against that cached main-frame id, falling back to `true` when resolution failed, which is the historical behaviour. Request headers are keyed by a **canonicalized URL** (empty path → `/`, fragment stripped) because WebView2 reports URLs in Chromium's canonical form while `Uri.toString()` preserves whatever the caller wrote.

Sources: [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L80-L94), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L262-L383), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L385-L485), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L554-L596), [CHANGELOG.md](CHANGELOG.md#L20-L21)

The failure ladder in `_continueRequest` is ordered by how recoverable the situation is. A missing `requestId` returns immediately — there is nothing to resume. Every other malformed shape degrades to `Fetch.continueRequest` with the original request, because a white screen with no timeout is worse than a slightly wrong navigation. If `continueRequest` itself fails, the controller escalates to `Fetch.failRequest` rather than retrying without headers; if even that is unaddressable, it calls `WebviewController.stop()` at the WebView2 boundary. On the application side, a `CANCEL` policy removes the pending headers for that URL before failing the request, so a later navigation to the same URL cannot inherit the credentials of a navigation the application rejected.

Sources: [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L277-L383)

`loadData(baseUrl:)` is implemented as the same machinery with a different payload: the HTML is stashed in `_pendingHtmlDocuments` keyed by canonical base URL, and the paused document request is answered with `Fetch.fulfillRequest` (`responseCode: 200`, `Content-Type: text/html; charset=utf-8`, `Cache-Control: no-store`, base64 body). Both pending maps are cleared on every new navigation, which is what prevents an abandoned `loadData` from fulfilling a later navigation to the same URL with stale HTML. The documentation on that method is unusually blunt about the security implication, and it should be read before use: with a `baseUrl`, the injected markup runs **as that origin**, so it can read the origin's non-`HttpOnly` cookies, its `localStorage` and IndexedDB, and issue credentialed `fetch` calls to it.

Sources: [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L629-L684)

Listener teardown respects the same ownership split. `removeDevToolsProtocolEventListener` drops the application's callback but keeps `Fetch.requestPaused` registered natively while `_fetchEnabled` is true, because the interceptor still owns it. Conversely, `_finishFetchIfIdle` only disables Fetch when there is no navigation callback *and* both pending maps are empty — retaining interception while a `shouldOverrideUrlLoading` callback is registered is what stops later page-initiated navigations from bypassing the policy.

Sources: [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L377-L383), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L613-L627)

## Navigation State Without Getters

`webview_windows` publishes the current URL, loading state, and history depth **only as events** — there is no synchronous getter for any of them. The platform interface asks for all four on demand. The controller resolves this by being the single long-lived listener: `WebviewController.url` and `historyChanged` are single-subscription streams, so the controller subscribes once in its constructor and caches into `_currentUrl`, `_canGoBack`, `_canGoForward`, and a `_progress` derived from `loadingState` (`loading` → 0, `navigationCompleted` → 100, `none` → unchanged). `getUrl()`, `getProgress()`, `canGoBack()`, and `canGoForward()` all answer from that cache. `loadingState` is a broadcast stream, so the widget keeps its own subscription for dispatching load callbacks — and reads `controller.currentUrl` rather than opening a second subscription to `url`, which is what keeps the URL handed to `onLoadStop` from drifting away from the one `getUrl()` returns.

Sources: [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L101-L152), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L844-L889), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_platform.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_platform.dart#L200-L222), [CHANGELOG.md](CHANGELOG.md#L161-L161)

## The JavaScript Bridge Over postMessage

The JS bridge is injected as a document-created script and rides WebView2's `postMessage` / `WebMessageReceived` pair rather than any native handler registry. `window.zikzak_inappwebview.callHandler(name, ...args)` allocates a monotonic `callId`, stores the `resolve`/`reject` pair in a `pending` map, and posts a JSON envelope tagged `_zikzakHandlerCall: true` through `window.chrome.webview.postMessage`. The Dart side decodes the envelope, invokes the registered handler, and replies by *executing* `window._zikzakInAppWebViewResolveHandler(callId, success, jsonResult)`. The injected script guards on `window.zikzak_inappwebview._isZikzakBridge` so re-injection is a no-op, and it dispatches `flutterInAppWebViewPlatformReady` once installed. The handler-name blacklist (`onLoadResource`, `shouldInterceptAjaxRequest`, `onAjaxReadyStateChange`, `onAjaxProgress`, `shouldInterceptFetchRequest`, `onPrintRequest`, `onWindowFocus`, `onWindowBlur`, `callAsyncJavaScript`, `evaluateJavaScriptWithContentWorld`) mirrors the other platforms so a name reserved elsewhere is reserved here too.

Delivery is best-effort at every hop by design. Bridge installation swallows injection failures, incoming messages that are neither maps nor decodable JSON are dropped, and reply delivery ignores `executeScript` failures — `addJavaScriptHandler` must never throw because the controller was disposed mid-flight.

Sources: [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L12-L26), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L179-L260), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L487-L552)

## User Scripts Under WebView2's Constraints

`ICoreWebView2.AddScriptToExecuteOnDocumentCreated` has **no injection-time option, no frame filter, and no origin filter**. It always runs after the global object is created and before the document is parsed, in every frame and every origin. The controller bridges that gap in two directions: it refuses what it cannot express, and it emulates what it can.

`AT_DOCUMENT_END` throws `UnsupportedError` — loudly, because silently injecting at the wrong time would be worse. `addUserScripts` validates the whole batch *before* registering anything, since `NetworkCaptureManager.mergeUserScripts` feeds that path and a partially-registered batch would leave scripts injected with no Dart-side handle to undo them. For the two narrowing fields, the source is wrapped in a guard expression: `forMainFrameOnly` becomes `window === window.top`, and `allowedOriginRules` becomes an anchored regex alternation tested against both `location.href` and `location.origin`, with `*` as the only wildcard and regex metacharacters escaped. When neither field narrows anything the source is passed through byte-for-byte. `contentWorld` has no WebView2 equivalent and is not honoured.

Registration bookkeeping is a `Map<UserScript, List<ScriptID>>`, not a single id per script: `UserScript` has value equality, so registering the same script twice creates two native scripts, and removing one id would leave the other injected and unaddressable.

Sources: [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L61-L67), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L686-L828), [zikzak_webview_windows/lib/src/webview.dart](zikzak_webview_windows/lib/src/webview.dart#L414-L444)

## Cookies Through CDP and the Shared Process Environment

`WindowsCookieManager` implements every operation against CDP `Network.*` / `Storage.*` methods rather than reproducing cookie selection logic in Dart — which is what makes `HttpOnly` and session cookies work at all. Expiry is converted between CDP's seconds and the plugin's milliseconds, and `sameSite` maps to and from the `'Strict' | 'Lax' | 'None'` strings.

Two subtleties matter. `deleteCookie` **reads the cookie back before deleting it**, because a cookie set for `domain: '.example.com'` is stored with the leading dot while the URL host is `example.com`, and CDP `Network.deleteCookies` matches the domain it is handed exactly — a delete built from the bare host removes nothing and still answers `true`. And `_call` has two paths: with a `webViewController` it routes through that controller's CDP method, and without one it uses a **process-wide, non-navigating `WebviewController`** created solely to provide CDP access before any visible webview exists.

That shared controller is why `WindowsWebViewEnvironment` is process-singleton. `_initialization` caches the resolved `_EnvironmentOptions`; `initializeShared` awaits it and then compares any explicitly requested `userDataFolder` / `browserExecutableFolder` / `additionalBrowserArguments` against what is already in use, throwing a `StateError` that names **both** sides. The reason for naming both is that the throw happens far from its cause: a cookie operation with no explicit environment claims the DEFAULT profile, and a later `create` or webview passing `--disable-web-security` is where that surfaces. Path comparison is null-safe and separator-tolerant (`p.equals`), and on failure `_initialization` is reset to `null` so a retry can succeed. Disposing the environment releases the cookie controller but leaves the native environment alive for the process lifetime.

Sources: [zikzak_inappwebview_windows/lib/src/cookie_manager.dart](zikzak_inappwebview_windows/lib/src/cookie_manager.dart#L5-L48), [zikzak_inappwebview_windows/lib/src/cookie_manager.dart](zikzak_inappwebview_windows/lib/src/cookie_manager.dart#L118-L166), [zikzak_inappwebview_windows/lib/src/webview_environment.dart](zikzak_inappwebview_windows/lib/src/webview_environment.dart#L9-L130), [zikzak_inappwebview_windows/README.md](zikzak_inappwebview_windows/README.md#L9-L25)

## Load Events and the `callbackController` Contract

Two Dart-level contracts on Windows are subtle enough to be worth calling out because both were once silently broken.

`dispatchLoadingStateChange` types its `controller` parameter as **`Object`, not `PlatformInAppWebViewController`**. The value forwarded to `params.onLoadStart` / `onLoadStop` / `onProgressChanged` is whatever `params.controllerFromPlatform` returned, and in the federated plugin that is the app-facing `InAppWebViewController`, which *wraps* a platform controller rather than implementing one. Declaring the narrower type inserts an implicit downcast inside a `Stream.listen` callback, where the resulting `TypeError` escapes as an unhandled zone error and every load event is dropped — the webview renders fine while the host waits forever for an `onLoadStop` that never arrives. The `void Function(T, ...)` callback contract with `T = dynamic` makes passing the wrapper correct, not a hole in the typing.

`callbackController` is resolved lazily and cached on first access rather than being a constructor parameter or a post-construction assignment, because `controllerFromPlatform` needs the controller instance to exist before it can be called with it. This mirrors the Android implementation and means a controller built by any path has a value to hand to the creation callbacks.

Sources: [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_platform.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_platform.dart#L18-L58), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L32-L51), [CHANGELOG.md](CHANGELOG.md#L165-L165)

Initialisation ordering in `_InAppWebViewWindowsWidgetStateImpl.initPlatformState` follows the same discipline as every other platform: resolve environment settings → `initializeShared` → `WebviewController.initialize()` → construct the platform controller → check `mounted` (disposing the controller if the state was torn down mid-await) → fire `onWebViewCreated` **before** any listener is attached → apply virtual-host mappings → attach the `loadingState` listener → `setState(_isInitialized = true)` → load `initialUrlRequest`. Teardown lives in the `State`, not in `InAppWebViewWindowsWidget.dispose`, because the platform controller is created asynchronously and `WebviewController.dispose()` never closes its stream controllers.

Sources: [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_platform.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_platform.dart#L99-L253), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L927-L964)

## Capability Matrix

| Capability | Windows behaviour | Mechanism |
| --- | --- | --- |
| `loadUrl` with headers | Supported | `Fetch.enable` + `Fetch.continueRequest` with merged headers |
| `shouldOverrideUrlLoading` | Supported | `Fetch.requestPaused` at `Document`/`Request` stage, `frameId` → `isForMainFrame` |
| `loadData` | `data:` URL without `baseUrl`; origin-scoped document with `baseUrl` | `loadUrl` or `Fetch.fulfillRequest` |
| `loadFile` | Asset path resolved under `<exe>/data/flutter_assets/` | `Uri.file` + `loadUrl` |
| User scripts | `AT_DOCUMENT_START` only; `forMainFrameOnly` / `allowedOriginRules` emulated in-source | `AddScriptToExecuteOnDocumentCreated` + guard expression |
| `contentWorld` | Ignored | No WebView2 equivalent |
| Cookies (incl. `HttpOnly`) | Full CRUD | CDP `Network.*` / `Storage.*` |
| `getUrl` / `getProgress` / `canGoBack` / `canGoForward` | Real values from an event-fed cache | Single controller-owned subscriptions |
| Virtual host name mapping | Supported, with duplicate-host conflict detection | `SetVirtualHostNameMapping` |
| `openDevTools` | Available on `WebviewController`, **not** on the platform facade | Upstream method channel |
| `takeScreenshot` | Returns `null` (stub) | Spec 001 declared Windows out of scope |
| `createPdf` / `printCurrentPage` | Return `null` (`TODO`) | Not implemented |
| CDP (`callDevToolsProtocolMethod`, listeners) | Supported | The fork's raison d'être |

Sources: [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L554-L596), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L751-L842), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L896-L925), [zikzak_inappwebview_windows/lib/src/in_app_webview_windows_platform.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_platform.dart#L165-L199), [zikzak_webview_windows/lib/src/webview.dart](zikzak_webview_windows/lib/src/webview.dart#L506-L512)

## Verification Without a Windows Host

The native half of this platform is **compiled by nothing in this repository's CI**. Development happens on macOS, the CI matrix has no Windows runner, and `flutter analyze` / `flutter test` do not touch `windows/*.cc`. A green monorepo run therefore says nothing about whether the C++ builds; only `flutter build windows` on a Windows host proves that. The build itself is nontrivial — CMake downloads `nuget.exe` with a pinned SHA256, pulls `Microsoft.Web.WebView2` 1.0.1210.39 and `Microsoft.Windows.ImplementationLibrary` 1.0.220914.1, compiles with `/await` (MSVC coroutines) and `cxx_std_20` for `std::format`.

What *is* verifiable on any host is the Dart half, and it is verified extensively: ~2,100 lines across seven test files, plus two integration scenarios that require a real Windows consumer. The pattern throughout is a hand-written fake that extends the *real* `WebviewController` — it is a plain extendable class with virtual methods — so the controller can be driven end-to-end over the actual channel names without a platform.

| File | Lines | What it locks |
| --- | --- | --- |
| `in_app_webview_windows_devtools_test.dart` | 1115 | Fetch interception, listener idempotence, main-frame resolution, header merging, cancellation, user-script guards |
| `windows_cookie_profile_test.dart` | 324 | CDP cookie routing, environment sharing, domain-dot deletion |
| `in_app_webview_windows_load_events_test.dart` | 188 | `dispatchLoadingStateChange` with a *wrapping* (non-implementing) controller double |
| `in_app_webview_windows_navigation_state_test.dart` | 183 | Event-to-getter wiring driven through a real EventChannel |
| `in_app_webview_windows_widget_wiring_test.dart` | 174 | Full widget over mocked plugin/texture/event/path_provider channels |
| `in_app_webview_windows_controller_test.dart` | 117 | Handler-map operations, `#177` `UnimplementedError` regression |
| `screenshot_pdf_delegation_test.dart` | 32 | Screenshot/PDF stubs return `null` without throwing |

The fork's own test is a compile-time probe: a function that calls `callDevToolsProtocolMethod` and listens to `devToolsProtocolEvent` is enough to fail the build if the DevTools surface the fork exists to provide ever disappears.

Sources: [AGENTS.md](AGENTS.md#L260-L266), [zikzak_webview_windows/windows/CMakeLists.txt](zikzak_webview_windows/windows/CMakeLists.txt#L1-L104), [zikzak_inappwebview_windows/README.md](zikzak_inappwebview_windows/README.md#L27-L43), [zikzak_webview_windows/test/zikzak_webview_windows_test.dart](zikzak_webview_windows/test/zikzak_webview_windows_test.dart#L1-L14)

## Version Line and Publish Ordering

Windows is the documented exception to the repository's lockstep release. `zikzak_inappwebview_windows` is `6.5.0` and moves with the fleet; `zikzak_webview_windows` is `0.5.0` and moves only when upstream is re-synced or the fork delta changes. The ordering constraint is hard: `scripts/publish_windows_fork.sh` must complete (including pub.dev's ~10-minute propagation) before `scripts/publish.sh` runs, and the script refuses to republish a version pub.dev already has, since pub.dev versions are immutable. Local development sidesteps the whole question with a `dependency_overrides` entry pointing at `../zikzak_webview_windows`.

Sources: [scripts/publish_windows_fork.sh](scripts/publish_windows_fork.sh#L13-L55), [zikzak_inappwebview_windows/pubspec_overrides.yaml](zikzak_inappwebview_windows/pubspec_overrides.yaml#L1-L5), [AGENTS.md](AGENTS.md#L251-L253)

## Where to Go Next

Having read the Windows stack, the natural next stops are the platform that provides the closest architectural contrast — a native C++ layer this project *does* own, with a headless backend — and the release machinery that treats the fork as its documented exception:

- [Linux over WPE WebKit: Native C++ Layer and Headless WPEPlatform Backend](24-linux-over-wpe-webkit-native-c-layer-and-headless-wpeplatform-backend) — same "Dart facade over C++" shape, but first-party and with a `wire_parity` harness pinning the Dart↔native enum format that Windows lacks.
- [Apple Platforms in Swift: WKWebView Divergence Between iOS and macOS](22-apple-platforms-in-swift-wkwebview-divergence-between-ios-and-macos) — where `shouldOverrideUrlLoading` and user-script injection times are native API rather than CDP emulation.
- [Release Pipeline: Version Constants, Publish Ordering, and the Windows Fork Exception](34-release-pipeline-version-constants-publish-ordering-and-the-windows-fork-exception) — the full publish ordering and why `prepare_for_publish.sh` must skip the fork.
- [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass) — why Windows needs *both* plugin declaration styles.
- [Network Capture, Interception, and Secret Redaction](27-network-capture-interception-and-secret-redaction) — a consumer of the CDP surface documented here, and of the user-script batching path.