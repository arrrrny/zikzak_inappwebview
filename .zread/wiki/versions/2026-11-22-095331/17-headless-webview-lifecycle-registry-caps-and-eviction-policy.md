A headless WebView is a **WebView without an attached visible widget**. It is used for background rendering, JavaScript execution, authenticated browser flows, network work, and multi-session automation. Because each native headless WebView can consume a renderer, memory, navigation state, and platform resources, its lifecycle is not just a Dart `dispose()` detail: it is a process-wide resource-management concern.

This page explains the headless WebView contract across four layers: the public Dart `HeadlessInAppWebView` wrapper, the core-tier `HeadlessWebViewRegistry`, platform-native headless managers, and eviction behavior at the live cap. It focuses on lifecycle correctness, registry capacity, idle eviction, and how Dart and native code cooperate when a native instance is disposed by the platform rather than by its Dart owner.

Sources: [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L1-L23), [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L15-L47), [CHANGELOG.md](zikzak_inappwebview/CHANGELOG.md#L1-L20)

## Headless Lifecycle Model

The headless lifecycle has three observable states on the Dart side: **constructed**, **running**, and **released**. Construction creates the Dart object and its platform delegate, but it does not create the native WebView. Calling `run()` starts the native instance, prepares the platform view, waits for readiness, and creates the `webViewController`. Calling `dispose()` moves the object into a terminal lifecycle state and tears down the native instance, per-instance channel, controller, and auxiliary controllers.

The lifecycle is deliberately split between a synchronous guard and asynchronous native work. `DisposeLifecycle` is updated before the platform disposal call is awaited, so two rapid `dispose()` calls cannot both enter native teardown. The platform implementation also keeps `_disposed` separate from `_running`, because disposal can happen while `run()` is still awaiting native startup. If that occurs, `run()` completes its channel interaction and then performs deferred native teardown instead of leaving a native WebView alive.

Sources: [dispose_lifecycle.dart](zikzak_inappwebview/lib/src/dispose_lifecycle.dart#L1-L32), [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L30-L45), [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L668-L700)

```mermaid
flowchart TD
    A[Construct HeadlessInAppWebView] --> B[run]
    B --> C{Native run started?}
    C --> D[Create native WebView]
    D --> E[Wait for readiness]
    E --> F[Expose webViewController]
    F --> G[markActive]
    G --> H[markIdle]
    H --> I[dispose]
    C --> J[dispose during run]
    J --> K[Wait for run to finish]
    K --> I
    I --> L[Shared manager dispose by id]
    L --> M[Remove native instance]
    M --> N[Dispose Dart channels and controllers]
```

## The Public Dart Wrapper

The public wrapper is `HeadlessInAppWebView` in the umbrella package. It implements `Disposable` and delegates platform behavior through `PlatformHeadlessInAppWebView`. Its constructor accepts the usual initial request, callback handlers, settings, and optional WebView environment, then builds a platform creation-params object and wraps it with `HeadlessInAppWebView.fromPlatformCreationParams`.

The wrapper exposes only the headless lifecycle surface: `run()`, `dispose()`, `setSize()`, `getSize()`, `isRunning()`, `webViewController`, `id`, and `lastDisposeError`. The `lastDisposeError` property is important because disposal is non-throwing by design. If the native platform reports a teardown failure, the Dart wrapper records that failure so callers and registries can inspect it rather than seeing `dispose()` crash after partial cleanup.

Sources: [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L15-L47), [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L372-L700), [headless_in_app_webview.dart](zikzak_inappwebview_android/lib/src/in_app_webview/headless_in_app_webview.dart#L191-L290)

The platform constructors generate or preserve the headless instance `id`, create a shared manager channel named `wtf.zikzak/flutter_headless_inappwebview`, and create a per-instance channel named `wtf.zikzak/flutter_headless_inappwebview_<id>`. The shared channel is the single native manager dispose path; the per-instance channel handles instance operations such as `setSize`, `getSize`, and direct instance disposal. This distinction prevents two teardown paths from racing.

Sources: [headless_in_app_webview.dart](zikzak_inappwebview_android/lib/src/in_app_webview/headless_in_app_webview.dart#L183-L243), [headless_in_app_webview.dart](zikzak_inappwebview_ios/lib/src/in_app_webview/headless_in_app_webview.dart#L181-L238), [headless_in_app_webview.dart](zikzak_inappwebview_macos/lib/src/in_app_webview/headless_in_app_webview.dart#L173-L239)

## Registry Caps and Platform Defaults

`HeadlessWebViewRegistry` is the core-tier primitive for managing multiple headless instances. It does **not** create WebViews. It tracks instances explicitly, enforces a live cap, evicts eligible idle instances, queues acquisition attempts when all live instances are active, and can dispose all registered instances.

The platform-aware defaults are intentionally conservative: iOS and Android default to `3`, macOS to `5`, and other non-web platforms to `8`. These values reflect the fact that mobile and Apple WKWebView implementations maintain heavier native resources per headless instance. The registry also exposes `instance` as a process-wide default registry, while allowing isolated registries for tests or tenant-specific workloads.

| Platform | Default live cap | Default idle TTL | Rationale |
|---|---:|---:|---|
| iOS | 3 | 180 seconds | Tight renderer/navigation budget |
| Android | 3 | 180 seconds | Each instance owns native WebView resources |
| macOS | 5 | 300 seconds | Higher desktop process budget |
| Other non-web | 8 | 300 seconds | Conservative cross-platform fallback |

Sources: [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L7-L70), [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L96-L124)

`HeadlessWebViewRegistryConfig` exposes three controls: `maxLiveInstances`, `idleTtl`, and `slotAcquireTimeout`. `maxLiveInstances` must be at least one. `idleTtl` controls how long an idle instance may remain before `evictIdleExpired()` can release it. `slotAcquireTimeout` bounds FIFO waiting in `acquire()`; a zero duration restores immediate failure behavior.

Sources: [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L12-L43)

## Registration, Active State, and Idle TTL

Registration is explicit through `track()`. If the instance is already tracked, `track()` only updates its activity state. If it is new and the registry is below the cap, the instance is inserted with an `active` flag and `lastUsedAt` timestamp.

When `track()` finds the registry at capacity, it looks for the oldest idle instance and disposes it to free a slot. If no idle instance exists, it throws `HeadlessWebViewCapExceededException`. That exception is intentional: silently exceeding the native cap would create a mismatch between Dart accounting and platform limits, causing a later `run()` to fail with a native `headless_cap_exceeded` error.

Sources: [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L167-L210)

`markActive()` prevents eviction by marking a tracked instance as busy. `markIdle()` makes it eligible for reuse and eviction, and records the idle timestamp. `evictIdleExpired()` scans tracked entries and disposes idle instances whose idle duration is greater than or equal to `idleTtl`. The registry does not own a timer; callers invoke `evictIdleExpired()` from an app lifecycle hook, scheduler tick, or higher-level pool loop.

Sources: [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L308-L355)

```mermaid
flowchart TD
    A[track webView] --> B{Already tracked?}
    B -- Yes --> C[Update active/time state]
    B -- No --> D{At maxLiveInstances?}
    D -- No --> E[Insert entry]
    D -- Yes --> F{oldestIdle exists?}
    F -- No --> G[Throw HeadlessWebViewCapExceededException]
    F -- Yes --> H[dispose oldest idle]
    H --> I{Count below cap?}
    I -- No --> G
    I -- Yes --> E
```

## FIFO Acquisition and Eviction Reservations

`acquire()` is the queueing registration path. If the registry has room, or if an idle instance can be evicted immediately, it behaves like `track()`. If all instances are active, it parks the caller in a FIFO waiter list and waits until `markIdle()`, `evict()`, or `disposeAll()` frees a slot.

The registry uses `_evicting` to reserve instances whose eviction is already in flight. Without this reservation, two concurrent `acquire()` calls could choose the same `oldestIdle` instance and both await `dispose()`. One call would free the slot, while the other would incorrectly observe the registry still full and fail with `HeadlessWebViewCapExceededException`. Reserving the instance makes the second caller choose another candidate or wait again.

Sources: [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L135-L146), [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L214-L305)

| Policy | Method | Behavior at cap | Best use |
|---|---|---|---|
| Fail fast | `track()` | Throws `HeadlessWebViewCapExceededException` | Strict callers that do not want implicit eviction |
| Evict oldest idle | `track()` or `acquire()` | Disposes one idle instance when possible | Multi-session apps with recyclable idle views |
| Wait FIFO | `acquire()` | Parks caller until a slot frees or timeout elapses | Request queues and background workers |
| TTL cleanup | `evictIdleExpired()` | Disposes idle entries after configured age | Periodic maintenance and app lifecycle cleanup |
| Full shutdown | `disposeAll()` | Disposes every tracked instance | Hot restart cleanup, logout, test teardown |

Sources: [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L167-L230), [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L322-L365)

## Native Manager Caps and LRU Eviction

The native managers are the hard enforcement layer. Android and iOS cap live headless WebViews at `3`; macOS also declares a hard cap in its manager. The native managers keep a map or ordered list of live IDs, create a native headless WebView through `run`, and route shared-channel `dispose` calls to `dispose(id:)`.

When a native `run` arrives at the cap with a new `id`, Android and iOS now recycle the least-recently-used live instance instead of immediately returning `headless_cap_exceeded`. The hard error remains only if eviction cannot free a slot. This behavior was introduced because native instances can outlive a Dart hot restart: after the Dart isolate dies, it cannot dispose its native children, so a strict cap could remain saturated for the rest of the process.

Sources: [HeadlessInAppWebViewManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/headless_in_app_webview/HeadlessInAppWebViewManager.java#L41-L126), [HeadlessInAppWebViewManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/HeadlessInAppWebView/HeadlessInAppWebViewManager.swift#L12-L97), [CHANGELOG.md](zikzak_inappwebview_android/CHANGELOG.md#L453-L453)

The native LRU policy differs from the Dart registry's oldest-idle policy. Native managers track **least-recently-used live IDs**, while `HeadlessWebViewRegistry` tracks explicit `active` and `idle` states. This means the Dart registry can protect busy instances intentionally, whereas the native manager provides a last-resort process-level safety valve when Dart-side tracking is absent, stale, or destroyed by a hot restart.

Sources: [HeadlessInAppWebViewManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/headless_in_app_webview/HeadlessInAppWebViewManager.java#L59-L70), [HeadlessInAppWebViewManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/HeadlessInAppWebView/HeadlessInAppWebViewManager.swift#L29-L39), [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L366-L378)

## Disposal Across Dart and Native Boundaries

Dart disposal is coordinated through `_disposeNative()`, which invokes the shared manager channel with the instance `id`. This is the one dispose path because the native manager owns the registry of live instances and can remove the instance, dispose its native WebView, and clear the map entry. If the shared native dispose call fails, the Dart wrapper catches the error, writes it to `lastDisposeError`, logs it, and still disposes local channels and controllers.

Native managers notify Dart when they evicted an instance. The platform headless wrapper has an internal settlement method that mirrors normal teardown without performing another shared-channel dispose round-trip. This is necessary because the native side has already removed and disposed the instance. The Dart side must then mark `_disposed`, dispose the per-instance channel, dispose the controller, and release auxiliary controllers so it stops advertising itself as live.

Sources: [headless_in_app_webview.dart](zikzak_inappwebview_android/lib/src/in_app_webview/headless_in_app_webview.dart#L267-L292), [headless_in_app_webview.dart](zikzak_inappwebview_android/lib/src/in_app_webview/headless_in_app_webview.dart#L417-L465), [HeadlessWebViewChannelDelegate.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/headless_in_app_webview/HeadlessWebViewChannelDelegate.java#L74-L88)

The off-screen host differs by platform. Android uses `HeadlessWebViewContainer` to host headless WebViews away from the visible activity content. iOS uses `HeadlessWebViewContainer.shared` because an off-screen WKWebView still needs a host window to run reliably. macOS uses an off-screen `NSWindow` and marks the embedded WebView with `isHeadlessOffscreen`. These host objects are implementation details, but they are central to lifecycle correctness because a detached WebView can fail JavaScript execution or fail to render its first frame.

Sources: [HeadlessWebViewContainer.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/headless_in_app_webview/HeadlessWebViewContainer.java#L38-L142), [HeadlessWebViewContainer.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/HeadlessInAppWebView/HeadlessWebViewContainer.swift#L3-L57), [HeadlessInAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/HeadlessInAppWebView/HeadlessInAppWebView.swift#L13-L24)

## Relationship to WebViewPool

`HeadlessWebViewRegistry` is the core-tier lifecycle registry. `WebViewPool` is a separate module-tier intelligence layer that builds warm-session reuse, VCR integration, and agent-facing pooling on top of headless instances. The pool enforces max-live and max-per-domain policy for its own sessions, but plugin-core users can use `HeadlessWebViewRegistry` without depending on the module package.

For readers looking for the higher-level pool, see [WebView Pool, VCR Cassettes, and Agent Tool Surfaces in the Module Package](30-webview-pool-vcr-cassettes-and-agent-tool-surfaces-in-the-module-package). For controller-level API behavior after the headless view creates its `webViewController`, see [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings).