The repository ships one federated Flutter plugin, but it is organized around two *architectural* tiers that cut across the ten-package layout. The **core tier** is a thin platform plugin — widget, controller facades, platform interface, native packages — exposing raw capability only. The **module tier** is a separate, unpublished package, `zikzak_inappwebview_module`, that owns every piece of policy, state, and agent-facing intelligence and is permitted to consume the core through exactly one door: its public Dart API. This page documents what lands in each tier, why the boundary is drawn where it is, how the boundary is mechanically enforced, and — importantly for anyone reading the tree today — which parts of the migration are complete and which are still declared-but-pending.

Sources: [SPLIT_MAP.md](../SPLIT_MAP.md#L7-L28), [AGENTS.md](../AGENTS.md#L268-L276)

## The Architectural Hypothesis: Capability vs. Policy

The organizing principle is not "widgets here, logic there." It is **raw platform capability versus policy over that capability**. A class belongs in the core if it forwards a call to a platform implementation and adds no decisions; it belongs in the module if it makes a decision — how long to keep a webview alive, which requests to capture, when to stop capturing, whether a replay miss is fatal, whether a consent banner is dismissible. `InAppWebViewController.loadUrl()` is core: it constructs a `URLRequest` call and delegates. `WebViewPool.acquire()` is module: it consults domain affinity, per-domain caps, a live-instance cap, and an eviction policy before it ever decides to construct a `HeadlessInAppWebView`.

The two tiers therefore have different dependency shapes, and that is the point. The core depends on `flutter`, `material_ui`, `synchronized`, the six platform packages, and the platform interface. The module depends on `flutter` and — by path — on the core, and nothing else. In the module's own manifest the zuraffa-family dependencies exist only as commented-out stubs awaiting an upstream release, which keeps the module's dependency cone to exactly two entries while the extraction is in flight.

Sources: [zikzak_inappwebview/pubspec.yaml](../zikzak_inappwebview/pubspec.yaml#L18-L29), [zikzak_inappwebview_module/pubspec.yaml](../zikzak_inappwebview_module/pubspec.yaml#L13-L25)

```mermaid
graph TD
    subgraph Consumers["Consumers"]
        APP["Application / agent host<br/>orders_lab, zik_zak, dws_playground"]
    end

    subgraph Module["Module tier — zikzak_inappwebview_module (publish_to: none)"]
        PORTS["Ports (abstract)<br/>WebViewSessionFactory · CaptureSource<br/>CassetteEngine · DialogueDismissPort<br/>RecipePort · NavigationTrackerPort"]
        SVCS["Services<br/>WebViewPool · CaptureService"]
        VCR["CassetteEngineImpl"]
        MODELS["Models<br/>PoolSession · Cassette"]
    end

    subgraph Core["Core tier — zikzak_inappwebview (published 6.x)"]
        WIDGET["InAppWebView · InAppBrowser<br/>ChromeSafariBrowser"]
        CTRL["InAppWebViewController<br/>+ domain facades"]
        HEADLESS["HeadlessInAppWebView"]
        COOKIES["CookieManager"]
        CAPRAW["Raw capture plumbing<br/>NetworkCaptureManager · interceptor JS"]
    end

    subgraph Platform["Platform packages"]
        PI["zikzak_inappwebview_platform_interface"]
        NAT["android · ios · macos · web · windows · linux"]
    end

    APP --> Core
    APP -.-> Module

    PORTS -.->|"implements"| SVCS
    PORTS -.->|"implements"| VCR
    SVCS --> MODELS
    VCR --> MODELS

    Module ==>|"ONLY permitted edge"| Core

    WIDGET --> CTRL
    HEADLESS --> CTRL
    WIDGET --> CAPRAW
    CTRL --> PI
    NAT --> PI

    style Module fill:#1b3a5c,stroke:#4a90d9,color:#ffffff
    style Core fill:#2d3436,stroke:#00b894,color:#ffffff
    style Platform fill:#3d3d3d,stroke:#a29bfe,color:#ffffff
```

The double line is the seam. It is deliberately the only arrow that leaves the module, and it is enforced mechanically rather than by convention.

## The Seam Contract

The seam is not "the core's source tree" — it is a short, enumerated list of six public surfaces: the `InAppWebView` widget, the `InAppWebViewController` facades, `HeadlessInAppWebView`, `CookieManager`, the raw capture-event types, and the `InAppBrowser`/`ChromeSafariBrowser` widgets. Anything outside that list is off-limits, with one specific prohibition stated in both the split map and the module README: the module **MUST NOT** import `zikzak_inappwebview_platform_interface`, directly or transitively through internals. It may only see platform-interface *types* because the core's barrel re-exports them.

That last detail is real and worth internalizing: `zikzak_inappwebview.dart` re-exports the entire platform-interface library with a `hide` list of nine internal names (`ChannelController`, `InternalChannelController`, `InternalInAppWebViewKeepAlive`, `IdGenerator`, `Color_`, `Util`, `UtilColor`, `HexColor`, `MapSize`, `MapEdgeInsets`). So the module writes `InAppWebViewSettings`, `WebUri`, and `URLRequest` freely — those arrive via the core barrel — while the hidden names are exactly the internal plumbing that would let module code reach past the seam.

Sources: [SPLIT_MAP.md](../SPLIT_MAP.md#L15-L28), [zikzak_inappwebview_module/README.md](../zikzak_inappwebview_module/README.md#L22-L31), [zikzak_inappwebview/lib/zikzak_inappwebview.dart](../zikzak_inappwebview/lib/zikzak_inappwebview.dart#L22-L41)

## Inventory: What Is Core

The core tier is not "whatever is left over" — it is a curated set of ~44 classes, each of which forwards to a platform implementation. The controller facades are the clearest illustration: `NavigationController` is 114 lines of one-line delegations to `_controller.platform`, `CookieController` is 134 lines that resolve a URL and forward to a shared `CookieManager`, and the main controller composes four such facades as lazy getters. None of these classes make a policy decision; they group and default.

| Group | Representative types | Why it is core |
|---|---|---|
| Widgets | `InAppWebView`, `InAppBrowser`, `ChromeSafariBrowser` | Render a platform view; no policy |
| Controller | `InAppWebViewController` + `navigation` / `javaScript` / `cookies` / `settings` facades | Pure delegation to `platform` |
| Headless | `HeadlessInAppWebView` | Lifecycle primitive the module pools on top of |
| Cookies | `CookieManager`, `CookieController`, `HttpAuthCredentialDatabase` | Public cookie facade named in the seam |
| Native-shaped facades | `ProxyController`, `TracingController`, `ServiceWorkerController`, `WebStorageManager`, `PrintJobController`, `PullToRefreshController`, `FindInteractionController` | 1:1 with platform capability |
| Asset/environment | `WebViewEnvironment`, `InAppLocalhostServer`, `PathHandler` family | Platform bootstrap |
| Messaging | `WebMessageChannel`, `WebMessageListener`, `WebMessagePort`, `JavaScriptReplyProxy` | Raw message-passing primitives |
| Capture *source* | `NetworkCaptureManager`, `network_capture_interceptor_js.dart`, capture event types | The explicit carve-out (below) |

Sources: [SPLIT_MAP.md](../SPLIT_MAP.md#L35-L78), [zikzak_inappwebview/lib/src/in_app_webview/controllers/navigation_controller.dart](../zikzak_inappwebview/lib/src/in_app_webview/controllers/navigation_controller.dart#L1-L114), [zikzak_inappwebview/lib/src/in_app_webview/controllers/cookie_controller.dart](../zikzak_inappwebview/lib/src/in_app_webview/controllers/cookie_controller.dart#L1-L134), [zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart](../zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L44-L70)

## Inventory: What Is Module

The module tier is small, typed, and organized as a ports-and-adapters package with four directories: `ports/` (six abstract interfaces), `services/` (two implementations), `vcr/` (one implementation), and `models/` (two data families). The barrel exports all six ports, both services, both models, and the VCR engine.

| Artifact | Kind | Spec | Backing |
|---|---|---|---|
| `WebViewSessionFactory` | Port | 004, 007 | `acquire` / `release` / `disposeAll` / `liveCount` / `sessions()` |
| `WebViewPool` | Service impl | 007 | Real; 452 lines of pooling policy over `HeadlessInAppWebView` |
| `PoolSession`, `PoolSessionInfo` | Model | 007 | Handle wrapper + introspection snapshot |
| `CaptureSource` | Port | 004, 008 | `start()` stream, `stop()`, `budgetRemaining()` |
| `CaptureService` | Service impl | 004 | Partial; budget bookkeeping + `injectEvent` seam |
| `CaptureEvent`, `CaptureConfig`, `CaptureResult` | Model | 004, 008, 009 | Budget, payload cap, `stopOn`, content-type/URL filters |
| `CassetteEngine` + `UnmatchedPolicy` | Port | 008 | `record` / `replay`, `hard` / `soft` miss policy |
| `CassetteEngineImpl` | Service impl | 008 | Real; gzip+JSON, header/cookie redaction, file I/O |
| `Cassette`, `CassetteEntry`, `CassetteNetworkEvent` | Model | 008 | Versioned (`cassetteFormatVersion = 1`) serialization |
| `DialogueDismissPort`, `DismissResult` | Port | 004, 009 | No implementation in the module yet |
| `RecipePort`, `RecipeStep`, `Recipe`, `ReplayStatus` | Port + models | 004, 008, 009 | No implementation in the module yet |
| `NavigationTrackerPort`, `NavigationEntry` | Port | 004 | No implementation in the module yet |

Sources: [zikzak_inappwebview_module/lib/zikzak_inappwebview_module.dart](../zikzak_inappwebview_module/lib/zikzak_inappwebview_module.dart#L1-L26), [zikzak_inappwebview_module/lib/src/ports/capture_source.dart](../zikzak_inappwebview_module/lib/src/ports/capture_source.dart#L83-L113), [zikzak_inappwebview_module/lib/src/ports/cassette_engine.dart](../zikzak_inappwebview_module/lib/src/ports/cassette_engine.dart#L1-L40)

## The Capture Carve-Out

Network capture is the one place where the split does not follow the capability/policy rule cleanly, and the reasoning is worth understanding because it generalizes. The raw event **source** — the JavaScript interceptor injected at document start in all frames, the `__zikzakNetworkCapture__` handler registration, the pre-ready flush queue, the `pageId:seq` dedup set, and the `NetworkRequest`/`NetworkResponse`/`NetworkResponseBody` event types — stays in the core. Only the **management and distillation policy** moves to the module.

The justification is mechanical rather than aesthetic: the interceptor must be injected as a `UserScript` merged into `initialUserScripts` *before* the platform view is created, and events arrive through the controller's JavaScript-handler channel. Both of those are core primitives. Forcing the source into the module would either duplicate the injection logic per consumer or open a second door across the seam. So `NetworkCaptureManager` stays in the core as plumbing — it builds the script, attaches the handler, routes each event through the secret redactor, and feeds the collector — while `CaptureSource` in the module defines the policy surface: per-session budgets, `stopOn` early termination, salvage-on-teardown, and at-source redaction as a single point.

| Concern | Tier | Type |
|---|---|---|
| Interceptor JS injection | Core | `network_capture_interceptor_js.dart` |
| Handler registration + pre-ready flush | Core | `NetworkCaptureManager.attach` / `_flushPageQueue` |
| Event dedup (`pageId:seq`, 2000-entry window) | Core | `NetworkCaptureManager._seenEvents` |
| Secret redaction at event arrival | Core | `redactRequest` / `redactResponse` / `redactBody` |
| Capture event types | Core (re-exported) | `NetworkRequest`, `NetworkResponse`, `NetworkResponseBody` |
| Budget enforcement | Module | `CaptureService._budgets`, `injectEvent` |
| `stopOn` / filters / salvage | Module | `CaptureConfig`, `CaptureSource.start` |
| Distiller slot (`Sighting` contract) | Module | `CaptureSource` post-processor |

Sources: [SPLIT_MAP.md](../SPLIT_MAP.md#L115-L126), [zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart](../zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L30-L46), [zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart](../zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L128-L167), [zikzak_inappwebview_module/lib/src/services/capture_service.dart](../zikzak_inappwebview_module/lib/src/services/capture_service.dart#L46-L66)

## Enforcement: The Grep Gate

The seam is enforced by `scripts/grep_gate.sh`, a 74-line bash script that runs two independent checks and exits non-zero if either fails. This is what makes the architecture a contract instead of a suggestion: a PR that adds intelligence to the core fails a deterministic check, not a reviewer's judgement.

The first check greps `zikzak_inappwebview/lib/src` for nine forbidden identifiers and fails on any match. The second asserts the *inverse* property — that `zikzak_inappwebview_module/lib` contains no occurrence of the string `zikzak_inappwebview_platform_interface` anywhere. A carve-out list exempts `network_capture_interceptor_js` from the first check, which is how the raw capture plumbing is permitted to stay while its manager is not.

| Direction | Check | Failing patterns |
|---|---|---|
| Core must not contain module intelligence | `rg` over `zikzak_inappwebview/lib/src` | `WebViewPool`, `CaptureSource`, `CassetteEngine`, `DialogueDismissPort`, `RecipePort`, `NavigationTrackerPort`, `VCRWrapper`, `webview_pool`, `capture_service`, `cassette_engine` |
| Module must not reach past the seam | `rg` over `zikzak_inappwebview_module/lib` | any `zikzak_inappwebview_platform_interface` reference |
| Carve-out | skip-list | `network_capture_interceptor_js` |

Run as of this reading, the gate passes. It is also wired into the contributor workflow: any change touching the core↔module boundary is expected to run `bash scripts/grep_gate.sh` alongside `flutter analyze` and `flutter test` for the affected package.

Sources: [scripts/grep_gate.sh](../scripts/grep_gate.sh#L12-L64), [AGENTS.md](../AGENTS.md#L275-L275), [AGENTS.md](../AGENTS.md#L465-L471)

## Migration Status: Declared vs. Delivered

Here the documentation must be precise, because the split map is written in the language of intent and the tree has not fully caught up. The split map assigns every value-add class to a tier and lists a "Current File" column for module-tier classes — meaning those files, at the time of writing, still lived in the core. Verifying the current tree confirms the split is **partially landed**.

**Landed in the module.** `WebViewPool` is complete and is the highest-quality artifact across the boundary: 452 lines implementing domain affinity via an eTLD+1 heuristic, a per-domain cap checked *before* the live cap so a refused acquisition cannot destroy a warm idle instance, oldest-idle eviction, a 30-second TTL sweep, an `AppLifecycleListener` that disposes idle instances on backgrounding, and a future-chain mutex serializing `acquire`/`release`/`disposeAll` so concurrent callers cannot exceed `maxLiveInstances`. `CassetteEngineImpl` is likewise real — record/replay modes, gzipped JSON serialization, version-gated deserialization, header and cookie redaction at record time, and a hard/soft unmatched-request policy.

**Declared in the module, still implemented in the core.** `DialogueDismisser`, `NavigationTracker`, `RecipeRecorder`, and `RecipeReplayer` are all assigned to the module tier by the split map, but their implementations remain in the core and are still exported through `src/main.dart`. Their module-side counterparts exist only as ports (`DialogueDismissPort`, `NavigationTrackerPort`, `RecipePort`) with no adapters. The gate does not catch this, because it greps for the *port* names — `DialogueDismissPort`, `RecipePort` — not the concrete class names `DialogueDismisser`, `RecipeRecorder`, `NavigationTracker`. So the gate is currently a narrower guarantee than the split map's inventory.

**Partially stubbed.** `CaptureService` compiles and holds correct budget bookkeeping (encoding "unlimited" as `-1` so a zero budget is distinguishable from an exhausted one) but its `stop()` returns an empty event list and its class doc states plainly that the full implementation requires a plugin-side adapter bridging raw core events into the module's `CaptureEvent` stream.

| Item | Split map says | Tree today | Gate coverage |
|---|---|---|---|
| `WebViewPool` | Module (007) | Module, complete, tested | Pattern-guarded |
| `CassetteEngineImpl` | Module (008) | Module, complete, tested | Pattern-guarded |
| `CaptureService` | Module (004, 008) | Module, partial stub | Pattern-guarded |
| `DialogueDismisser` | Module (004) | **Core** (`dialogue_dismisser/`) | Not covered (name not in pattern list) |
| `NavigationTracker` | Module (004) | **Core** (`navigation_tracker/`) | Not covered |
| `RecipeRecorder` / `RecipeReplayer` | Module (004, 008) | **Core** (`session_recipe/`) | Not covered |
| `WebViewSessions` | Module (005, `SessionStore`) | **Core**, and exported from the core barrel | Not covered |
| Raw capture plumbing | Core (carve-out) | Core | Explicitly exempted |

Sources: [SPLIT_MAP.md](../SPLIT_MAP.md#L80-L126), [zikzak_inappwebview/lib/src/main.dart](../zikzak_inappwebview/lib/src/main.dart#L1-L23), [zikzak_inappwebview_module/lib/src/services/webview_pool.dart](../zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L284-L333), [zikzak_inappwebview_module/lib/src/services/capture_service.dart](../zikzak_inappwebview_module/lib/src/services/capture_service.dart#L1-L11), [zikzak_inappwebview_module/README.md](../zikzak_inappwebview_module/README.md#L6-L9)

## One Anomaly Worth Flagging

The core's `pubspec.yaml` declares `zuraffa_session: ^7.5.0` as a direct dependency, and `webview_sessions.dart` imports it to implement portable sessions over a `SessionPort`. Meanwhile the *module* — the tier that is supposed to own zuraffa integration — has its zuraffa dependencies commented out pending an upstream release. The net effect inverts the intended layering: the thin core carries a runtime dependency on the zuraffa family while the intelligence layer carries none. The accompanying comment documents the history (an earlier `<1.2.0` cap caused by 64-bit integer literals breaking `dart2js` in Flutter Web builds, fixed in zuraffa 7.2.0), so this is a known, reasoned state rather than an oversight — but it is a real dependency-direction question for anyone reasoning about the seam.

Sources: [zikzak_inappwebview/pubspec.yaml](../zikzak_inappwebview/pubspec.yaml#L29-L42), [zikzak_inappwebview_module/pubspec.yaml](../zikzak_inappwebview_module/pubspec.yaml#L19-L25), [zikzak_inappwebview/lib/src/webview_sessions/webview_sessions.dart](../zikzak_inappwebview/lib/src/webview_sessions/webview_sessions.dart#L1-L9)

## Consuming Each Tier

The practical consequence of the split is that consumers choose their dependency, and the module is designed to work with or without the zuraffa runtime. The module README names two paths explicitly: a zuraffa-based consumer imports the module barrel and gets stores and usecases auto-registered; a standalone consumer imports the core for the widget/controller/headless/cookie surface and the module for pool/capture/VCR, with no zuraffa dependency at all.

`orders_lab/` in this repository is a working example of the core-only path: it depends on `zikzak_inappwebview` by path plus `zuraffa_agent`/`zuraffa_ui`, overrides the macOS and platform-interface packages to local paths, and never touches `zikzak_inappwebview_module`.

| Consumer | Current import | Target | Migration |
|---|---|---|---|
| `zik_zak` (`webview.*` agent tools) | Value-add classes from the core | Module + generated tools via zuraffa registrar | Swap imports; registration moves to module |
| `dws_playground` (GM-2/4/5) | Core capture, pool, recipe classes | Module | Update imports; re-point golden missions |
| `dart_web_scraper` | Own `HeadlessInAppWebView` instances | `WebViewPool.acquire` / `release` | Eliminates double-rendering |
| `orders_lab` (in-repo) | Core only | Core only | None — no value-add usage |

During the transition the core is meant to keep re-exporting the module surface behind `@Deprecated` annotations so existing imports keep compiling, then drop them once consumers move. That re-export block is documented in the transition plan but does not yet exist in `src/main.dart` — consistent with the extraction being mid-flight.

Sources: [zikzak_inappwebview_module/README.md](../zikzak_inappwebview_module/README.md#L33-L48), [CONSUMER_TRANSITION_PLAN.md](../CONSUMER_TRANSITION_PLAN.md#L14-L34), [CONSUMER_TRANSITION_PLAN.md](../CONSUMER_TRANSITION_PLAN.md#L36-L70), [orders_lab/pubspec.yaml](../orders_lab/pubspec.yaml#L10-L32)

## Design Rules for Changes at the Boundary

Four rules follow from everything above, and each is verifiable rather than advisory.

**Add intelligence to the module, never to the core.** Pool, VCR, capture policy, recipe, dialogue, tracker — if the code makes a decision, it belongs behind a port in `zikzak_inappwebview_module`. The core takes only 1:1 platform facades.

**Reach the platform only through the seam.** Module code imports `package:zikzak_inappwebview/zikzak_inappwebview.dart` and nothing else from the plugin family. If a required capability is not on the six-item seam list, the correct fix is to expose a stable facade on the core — inverting the dependency — not to reach into internals.

**Adapters, not imports.** Spec 004 requires that plugin-side adapter implementations be the *only* code permitted to import core internals, and that every port define an adapter-boundary contract so module tests run against plain Dart fakes. The pool's own test demonstrates the payoff: it injects a `HeadlessWebViewInstanceFactory` returning a hand-written `_FakeHeadlessWebView` that implements only `dispose()` and `webViewController` and fails loudly through `noSuchMethod` for everything else.

**Keep the gate green.** `bash scripts/grep_gate.sh` after any core↔module refactor. Consider also widening its pattern list to the concrete class names still in the core — that is the cheapest way to close the gap between the split map's inventory and what the gate actually proves.

Sources: [specs/004-rewrite-extract-module/spec.md](../specs/004-rewrite-extract-module/spec.md#L75-L89), [zikzak_inappwebview_module/test/webview_pool_test.dart](../zikzak_inappwebview_module/test/webview_pool_test.dart#L1-L40), [specs/003-rewrite-umbrella-platform-core/spec.md](../specs/003-rewrite-umbrella-platform-core/spec.md#L74-L79), [AGENTS.md](../AGENTS.md#L469-L469)

## Reading Next

To understand the mechanism that the seam sits on top of, read **[The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration)** — it covers the `PlatformXxx` facades and the four domain delegates that the core's controller facades forward into. For how the ten packages are wired into one plugin, see **[Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass)**, and for how versions move across those packages, **[Package Dependency Graph and Local Version Management](14-package-dependency-graph-and-local-version-management)**.

For the module's actual capabilities in depth, **[WebView Pool, VCR Cassettes, and Agent Tool Surfaces in the Module Package](30-webview-pool-vcr-cassettes-and-agent-tool-surfaces-in-the-module-package)** covers pooling policy and cassette record/replay, while **[Network Capture, Interception, and Secret Redaction](27-network-capture-interception-and-secret-redaction)** traces the capture carve-out end to end. The non-zuraffa consumption path is spelled out in **[Consuming the Value-Add Tier Without Zuraffa (Non-Zuraffa Consumer Paths)](8-consuming-the-value-add-tier-without-zuraffa-non-zuraffa-consumer-paths)**, and the automated checks that guard the boundary are described in **[Local CI, Grep Gate, and GYM Exercises](33-local-ci-grep-gate-and-gym-exercises)**.