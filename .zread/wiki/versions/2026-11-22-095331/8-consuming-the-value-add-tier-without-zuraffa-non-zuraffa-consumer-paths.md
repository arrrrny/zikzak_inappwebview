The ZikZak monorepo carries an **intelligence tier** — a webview pool, network capture, VCR cassettes, dialogue dismissal, navigation tracking, and session recipes — that is *architecturally* separable from the Zuraffa agent runtime it was designed for. This page documents the two supported ways to consume that tier without adopting Zuraffa: the thin-core path (plugin package only) and the standalone module path (plugin package plus `zikzak_inappwebview_module` consumed as a plain Dart library). It also states precisely what you give up, which parts are still scaffold, and which guardrails keep the separation honest.

Sources: [CONSUMER_TRANSITION_PLAN.md](CONSUMER_TRANSITION_PLAN.md#L60-L69), [README.md](zikzak_inappwebview_module/README.md#L33-L48)

## Where the Zuraffa Coupling Actually Lives

"Non-Zuraffa" is a statement about *call sites and wiring*, not about the dependency graph. The plugin core declares `zuraffa_session: ^7.5.0` as a direct dependency, and `WebViewSessions` imports it unconditionally, so the Zuraffa family packages appear in every consumer's resolved graph even when the consumer never imports a Zuraffa type. What a non-Zuraffa consumer avoids is the **agent runtime surface**: the package registrar / DI engine module, generated `ZuraffaUseCase` operations, `McpToolProvider` tool registration, and the mission cancellation/budget model. Those are the pieces the specs explicitly place behind Zuraffa assumptions — spec 005 even lists "the consuming app uses the Zuraffa framework's package registrar/DI and mission runtime" as a stated precondition rather than a deliverable.

Sources: [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L19-L42), [zikzak_inappwebview.dart](zikzak_inappwebview/lib/zikzak_inappwebview.dart#L37-L40), [webview_sessions.dart](zikzak_inappwebview/lib/src/webview_sessions/webview_sessions.dart#L1-L12), [spec.md](specs/005-rewrite-module-wiring/spec.md#L133-L134)

```mermaid
graph TD
    subgraph Consumer["Your app (no Zuraffa imports)"]
        APP["Application code"]
    end

    subgraph Module["zikzak_inappwebview_module (value-add tier)"]
        POOL["WebViewPool"]
        CAP["CaptureService"]
        VCR["CassetteEngineImpl"]
        PORTS["Ports: SessionFactory / CaptureSource / CassetteEngine / DialogueDismiss / Recipe / NavTracker"]
    end

    subgraph Core["zikzak_inappwebview (thin core)"]
        WIDGET["InAppWebView / InAppBrowser"]
        HEADLESS["HeadlessInAppWebView"]
        CTRL["InAppWebViewController facades"]
        COREVA["Core value-add: DialogueDismisser, NavigationTracker, RecipeRecorder, NetworkCaptureManager"]
    end

    subgraph Zuraffa["Zuraffa tier — NOT used on this path"]
        REG["Registrar / engine module"]
        UC["Generated ZuraffaUseCases + MCP tools"]
        MISSION["Mission budgets + salvage protocol"]
    end

    APP -->|Path B| POOL
    APP -->|Path A| WIDGET
    APP --> COREVA
    POOL --> HEADLESS
    CAP --> CTRL
    VCR --> HEADLESS
    PORTS -.->|interfaces only| MODULE_UNIMPL["3 ports still unimplemented"]
    Zuraffa -.->|wired via spec 005 / 009| Module
```

The dashed edge is the important one: the Zuraffa-native wiring exists only as specification and pending upstream work (the module README marks codegen integration as blocked on zuraffa#389), so nothing on the non-Zuraffa path is a degraded mode of a working feature — it is a separate, narrower surface.

Sources: [README.md](zikzak_inappwebview_module/README.md#L6-L20), [spec.md](specs/009-webview-mcp-tool-provider/spec.md#L129-L132)

## The Seam That Makes This Legal

The module tier is only consumable standalone because of a **unidirectional dependency rule**: `zikzak_inappwebview_module` depends on the plugin core's public API and must never import `zikzak_inappwebview_platform_interface` internals. The seam is enumerated as exactly five surfaces — `InAppWebView`, `InAppWebViewController`, `HeadlessInAppWebView`, `CookieManager`, and the raw capture-event stream — which is why every module service can be constructed from a consumer's own code with no platform registration beyond what the core plugin already performs.

This rule is machine-enforced. `scripts/grep_gate.sh` fails if module-tier identifiers (`WebViewPool`, `CaptureSource`, `CassetteEngine`, `DialogueDismissPort`, `RecipePort`, `NavigationTrackerPort`, and the corresponding file names) appear anywhere under `zikzak_inappwebview/lib/src`, and fails again if the module imports the platform interface directly. The only carve-out is raw capture plumbing (`network_capture_interceptor_js`), which is deliberately allowed to remain in core. If you are planning a fork or a vendored copy, run the gate before and after: it is the cheapest available proof that your split still matches the documented contract.

Sources: [README.md](zikzak_inappwebview_module/README.md#L22-L31), [grep_gate.sh](scripts/grep_gate.sh#L12-L56), [spec.md](specs/004-rewrite-extract-module/spec.md#L75-L85)

## Capability Map: Which Package Owns What

The single most common source of confusion is expecting the module tier to be a superset of the core's value-add. It is not. Several "intelligence" features live in the plugin core and are fully usable without Zuraffa today; the module owns a different set, three of whose six ports have no implementation yet.

| Capability | Lives in | Zuraffa runtime needed? | Implementation status |
| --- | --- | --- | --- |
| Inline / headless / in-app browser, controllers | `zikzak_inappwebview` | No | Complete |
| Cookie, storage, proxy, tracing, service workers | `zikzak_inappwebview` | No | Complete |
| Dialogue dismisser (content-aware) | `zikzak_inappwebview` | No | Complete |
| Navigation tracker (URL cycles) | `zikzak_inappwebview` | No | Complete |
| Session recipes (record / replay) | `zikzak_inappwebview` | No | Complete |
| Network capture + secret redaction | `zikzak_inappwebview` | No | Complete (raw capture is the module's input) |
| Portable sessions (`WebViewSessions`) | `zikzak_inappwebview` | No — but imports `zuraffa_session` | Complete |
| `WebViewPool` | `zikzak_inappwebview_module` | No | Complete |
| `CaptureService` | `zikzak_inappwebview_module` | No | Scaffold — no plugin adapter yet |
| `CassetteEngineImpl` (VCR) | `zikzak_inappwebview_module` | No | Partial — record/replay/serialize, no network interception |
| `DialogueDismissPort`, `RecipePort`, `NavigationTrackerPort` | `zikzak_inappwebview_module` | No | Port only, no service |
| `webview.*` MCP tools / `ZuraffaUseCase`s | module (planned) | **Yes** | Blocked on zuraffa#389 |

Sources: [main.dart](zikzak_inappwebview/lib/src/main.dart#L1-L22), [dialogue_dismisser.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismisser.dart#L13-L28), [navigation_tracker.dart](zikzak_inappwebview/lib/src/navigation_tracker/navigation_tracker.dart#L29-L47), [capture_service.dart](zikzak_inappwebview_module/lib/src/services/capture_service.dart#L9-L13), [zikzak_inappwebview_module.dart](zikzak_inappwebview_module/lib/zikzak_inappwebview_module.dart#L7-L23)

## Path A: Plugin Core Only

The thin-core path is a single dependency and zero extra wiring. Everything in the table above marked "Lives in `zikzak_inappwebview`" is available from one barrel import, and the value-add classes are plain Dart objects that you construct, attach, and dispose yourself.

```dart
import 'package:zikzak_inappwebview/zikzak_inappwebview.dart';

// 1. Headless instance — no widget tree, no Zuraffa.
final webview = HeadlessInAppWebView(
  initialUrlRequest: URLRequest(url: WebUri('https://example.com')),
  initialSettings: InAppWebViewSettings(),
);
await webview.run();

// 2. Work through the controller facades.
final controller = webview.webViewController;
final html = await controller?.getHtml();
final bytes = await controller?.createPdf();

// 3. Attach value-add helpers directly.
final tracker = NavigationTracker(onUrlCycleEntry: (entry) { /* ... */ })
  ..attach(controller);
final dismisser = DialogueDismisser();

// 4. Release. Disposal is serialized and never throws.
await webview.dispose();
```

Two properties of this path are worth internalising. First, `HeadlessInAppWebView.dispose` is KeepAlive-aware and idempotent — the lifecycle state is flipped synchronously before the platform call is awaited, so concurrent disposal is safe, which is what makes a hand-rolled pool viable in the first place. Second, the value-add helpers are *attachable*: `NavigationTracker` and `DialogueDismisser` are documented as usable without a WebView and are wired from `onWebViewCreated` or an explicit `attach` call, so they add no framework requirement of their own.

Sources: [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L680-L699), [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L75-L81), [navigation_tracker.dart](zikzak_inappwebview/lib/src/navigation_tracker/navigation_tracker.dart#L42-L47)

## Path B: Core Plus the Standalone Module

The module path exists for one concrete reason: **instance reuse**. The transition plan names the motivating consumer explicitly — `dart_web_scraper` created its own headless instances and is expected to move to `WebViewPool.acquire` / `release` so a single mission never double-renders a page. Spec 007 formalises this as FR-010: a pure plugin-level public API with *no dependency on MCP or Zuraffa types*, usable from an external consumer through a session handle.

Consumption is a path dependency, not a pub.dev dependency. The module package sets `publish_to: none` and pins `version: 0.0.1-dev`, and the project's own guidance states plainly that it is never published. A consumer therefore vendors it via `path:` (or a git reference in a real deployment) and must also point the core packages at compatible sources — the same `dependency_overrides` pattern the repo uses internally.

```yaml
dependencies:
  zikzak_inappwebview: ^6.5.0
  zikzak_inappwebview_module:
    path: ../zikzak_inappwebview_module
```

Once resolved, the pool is used directly. Note that `WebViewPool` accepts an injected `instanceFactory`, which is the seam the module's own acceptance tests drive with a hand-written fake — the same seam lets you supply your own instance construction in production if you need custom settings or instrumentation.

```dart
import 'package:zikzak_inappwebview/zikzak_inappwebview.dart';
import 'package:zikzak_inappwebview_module/zikzak_inappwebview_module.dart';

final pool = WebViewPool(); // platform defaults, or pass WebViewPoolConfig(...)
final session = await pool.acquire(
  sessionId: 'mission-1',
  domainHint: 'app.example.com', // eTLD+1 affinity for warm reuse
);

final controller = session.controller;
// ... work ...
await pool.release('mission-1'); // back to idle, warm state preserved

// Introspection without touching the instances:
print(pool.liveCount);           // active + idle
print(pool.sessions());          // active handles only

await pool.dispose();            // cancels timers, disposes everything
```

### Pool configuration and platform defaults

`WebViewPoolConfig.platformDefaults()` is what you get when you pass no config. The values differ per platform because mobile memory ceilings are the binding constraint, not CPU.

| Platform | `maxLiveInstances` | `maxPerDomain` | `idleTtlSeconds` |
| --- | --- | --- | --- |
| iOS / Android | 3 | 1 | 180 |
| macOS | 5 | 2 | 300 |
| Web / Linux / Windows | 8 | 3 | 300 |
| Explicit `WebViewPoolConfig` (library defaults) | 5 | 2 | 300 |

Sources: [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L22-L66), [pubspec.yaml](zikzak_inappwebview_module/pubspec.yaml#L1-L17), [CONSUMER_TRANSITION_PLAN.md](CONSUMER_TRANSITION_PLAN.md#L53-L58), [spec.md](specs/007-webview-pool-sessions/spec.md#L120-L120), [webview_pool_test.dart](zikzak_inappwebview_module/test/webview_pool_test.dart#L1-L8)

### Behaviour you inherit (and must respect)

Three pool behaviours are contractual rather than incidental, and each has a direct consequence for consumer code. **Caps are never exceeded.** When `maxLiveInstances` is reached the pool evicts the globally oldest *idle* instance to make room; if nothing is idle, `acquire` throws `WebViewPoolExhaustedException` instead of over-committing. The per-domain check runs *before* the live-cap eviction, so a refused acquisition never destroys a warm instance as a side effect. **Serialisation is real.** A future-chain mutex wraps `acquire`/`release`/`disposeAll`, so a multi-threaded agent loop cannot race-create duplicates. **Release is not disposal.** `release` moves the handle into the idle pool with a `releasedAt` stamp; an `AppLifecycleListener` clears idle instances on `onInactive`, and a periodic timer evicts anything past the TTL — active sessions are never touched by either.

| Behaviour | Trigger | Consumer obligation |
| --- | --- | --- |
| Eviction to make room | live cap reached, idle present | None — oldest idle is disposed |
| Refusal | live or per-domain cap reached, nothing evictable | Handle `WebViewPoolExhaustedException` |
| TTL eviction | idle longer than `idleTtlSeconds` (30 s sweep) | Do not assume a released handle stays warm |
| Lifecycle purge | app goes inactive | Re-acquire rather than cache handles long-term |
| Handle reissue | idle session reused for a new `sessionId` | Read `session.sessionId` / `sessions()`, not your original string |

Sources: [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L137-L193), [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L265-L340), [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L375-L430)

## What the Zuraffa Tier Adds That You Must Build Yourself

Choosing the non-Zuraffa path is a trade, not a limitation. The following table is the honest ledger: every row on the right is something the specs assign to the Zuraffa-native wiring and that a standalone consumer either implements locally or does without.

| Zuraffa-tier capability | What you do instead |
| --- | --- |
| Registrar + engine module: import once, every store/usecase resolvable | Instantiate `WebViewPool`, `CaptureService`, `CassetteEngineImpl` yourself and inject them |
| DDA stores (session, cookie, artifact, cassette) scoped to a mission | Scope by your own keys; the pool's `sessionId` is the natural anchor |
| Generated `webview.*` `ZuraffaUseCase`s with risk annotations | Call controller facades and module services directly |
| MCP tool provider exposing webview tools to an agent | Not available; wrap your own calls |
| Mission cancellation with salvage protocol | `CaptureService.stop()` returns whatever budget remains; salvage-on-teardown is spec-level, not shipped |
| Budget accounting in webview-seconds | None — `CaptureConfig.maxEvents` / `maxPayloadSize` are the only caps implemented |
| Streaming kernel events for a mission UI | `CaptureService.start()` returns a broadcast `Stream<CaptureEvent>` you listen to yourself |

Sources: [spec.md](specs/005-rewrite-module-wiring/spec.md#L92-L102), [spec.md](specs/009-webview-mcp-tool-provider/spec.md#L129-L132), [capture_source.dart](zikzak_inappwebview_module/lib/src/ports/capture_source.dart#L88-L112)

## Guardrails, Drift, and Known Limits

Five facts determine whether this path will work for your specific case, and all five are verifiable from the repository rather than from documentation intent.

**The module is a scaffold.** Its own README says so, and the code agrees: `CaptureService` is documented as a stub awaiting a plugin adapter that bridges raw capture events into `CaptureEvent` streams, `CassetteEngineImpl` records and replays only what you feed it through `recordNavigation`, and three of the six ports have no implementation at all. Treat the module as a stable *contract* plus one production-grade service (`WebViewPool`).

**The module is not web-safe.** `webview_pool.dart` imports `dart:io` for `Platform` in `platformDefaults()`, and `cassette_engine_impl.dart` imports `dart:io` for file I/O. Any consumer that includes the module barrel cannot compile to a browser target, even though the plugin core itself supports web.

**The module is outside CI.** Neither the `analyze` nor the `test` job matrix in `.github/workflows/ci.yml` includes `zikzak_inappwebview_module`; the project's own notes record it as green when measured locally but "unverified-in-CI". If you vendor it, its 27 tests become your responsibility to run.

**The README import path is wrong.** The module README shows `package:zikzak_inappwebview_module/services/webview_pool.dart`, but no such public path exists — the file lives at `lib/src/services/webview_pool.dart` and is exposed through the package barrel. Use `package:zikzak_inappwebview_module/zikzak_inappwebview_module.dart`.

**The deprecation window has not started.** `CONSUMER_TRANSITION_PLAN.md` describes a two-phase migration where the core re-exports module symbols under `@Deprecated`. Phase 1 is not implemented: the core neither exports nor references the module, so there is no compatibility shim to rely on and no dual-import window to plan around. Migration is a clean import swap in whichever direction you choose.

Sources: [README.md](zikzak_inappwebview_module/README.md#L6-L9), [capture_service.dart](zikzak_inappwebview_module/lib/src/services/capture_service.dart#L1-L13), [cassette_engine_impl.dart](zikzak_inappwebview_module/lib/src/vcr/cassette_engine_impl.dart#L66-L93), [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L1-L3), [ci.yml](.github/workflows/ci.yml#L92-L146), [CONSUMER_TRANSITION_PLAN.md](CONSUMER_TRANSITION_PLAN.md#L12-L31)

## Choosing a Path, and Verifying It

```mermaid
flowchart TD
    START["I want the value-add tier"] --> Q1{Need pooled<br/>instance reuse?}
    Q1 -->|No| A["Path A: core only<br/>single pub.dev dependency"]
    Q1 -->|Yes| Q2{Targeting web?}
    Q2 -->|Yes| A
    Q2 -->|No| Q3{Can you take a<br/>path dependency?}
    Q3 -->|No| A
    Q3 -->|Yes| B["Path B: core + module<br/>WebViewPool via barrel import"]
    A --> Q4{Need agent tools,<br/>MCP, missions?}
    B --> Q4
    Q4 -->|Yes| Z["Zuraffa tier required<br/>see spec 005 / 009"]
    Q4 -->|No| DONE["Done — no Zuraffa imports"]
```

Verification is deliberately cheap. Inside the module package, `flutter analyze --no-fatal-infos` and `flutter test` exercise the pool's acceptance behaviours against fakes; from the repository root, `bash scripts/grep_gate.sh` must exit zero to confirm you have not accidentally pulled intelligence-layer code back into core. For a real consumer app, the strongest available signal is that the plugin core's own `resolve-floor` CI job already builds a minimal external consumer against this checkout — mirror that shape with your module path dependency added.

Sources: [grep_gate.sh](scripts/grep_gate.sh#L1-L10), [webview_pool_test.dart](zikzak_inappwebview_module/test/webview_pool_test.dart#L41-L70), [ci.yml](.github/workflows/ci.yml#L173-L228)

## Where to Go Next

Now that the non-Zuraffa consumption paths are clear, the natural next reads are the pages that explain *why* the tiers are shaped this way and how the pieces you are consuming are implemented: [Two-Tier Split: Core Plugin vs. Module Intelligence Layer](12-two-tier-split-core-plugin-vs-module-intelligence-layer) for the architectural rationale, [WebView Pool, VCR Cassettes, and Agent Tool Surfaces in the Module Package](30-webview-pool-vcr-cassettes-and-agent-tool-surfaces-in-the-module-package) for the module internals, and [Headless WebView Lifecycle, Registry Caps, and Eviction Policy](17-headless-webview-lifecycle-registry-caps-and-eviction-policy) for the headless behaviour the pool depends on. If you arrived here from upstream, pair this page with [Migrating from flutter_inappwebview: Import Swap and the Bridge Global Rename](7-migrating-from-flutter_inappwebview-import-swap-and-the-bridge-global-rename), and for local development against these packages see [Bootstrapping a Local Dev Checkout with dependency_overrides](5-bootstrapping-a-local-dev-checkout-with-dependency_overrides) and [Package Dependency Graph and Local Version Management](14-package-dependency-graph-and-local-version-management).