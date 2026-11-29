`zikzak_inappwebview_module` is the second tier of the monorepo's two-tier rewrite: a `publish_to: none` Dart package that owns every piece of policy, state, and agent-facing intelligence while the plugin core keeps only raw platform plumbing. This page covers the three surfaces that actually exist in code today — the `WebViewPool` session manager, the VCR cassette model and engine, and the port set that constitutes the agent tool substrate — and states plainly which parts of the documented agent tool suite (`webview.*` MCP tools) are implemented versus specified only. The package's own self-description is honest about its maturity: "port interfaces and service stubs," with codegen blocked on zuraffa#389, and 27 tests that live outside the CI matrix. Sources: [zikzak_inappwebview_module.dart](zikzak_inappwebview_module/lib/zikzak_inappwebview_module.dart#L1-L26), [README.md](zikzak_inappwebview_module/README.md#L1-L21), [pubspec.yaml](zikzak_inappwebview_module/pubspec.yaml#L1-L31)

## Package Shape and the Seam It Is Allowed to Cross

The library file is the entire public surface, and it is organized into four buckets: **ports** (abstract interfaces), **services** (concrete implementations), **models** (shared data types), and **VCR**. That ordering is not cosmetic — it encodes the dependency direction. Ports are declared by the module and implemented by whoever bridges to the plugin; services depend on ports; models depend on nothing but `dart:convert`/`dart:io`. Sources: [zikzak_inappwebview_module.dart](zikzak_inappwebview_module/lib/zikzak_inappwebview_module.dart#L8-L25)

The seam contract is mechanically enforced, not merely documented. The module may import only `zikzak_inappwebview`'s public API (`InAppWebView`, `InAppWebViewController`, `HeadlessInAppWebView`, `CookieManager`, the raw capture-event types), and `scripts/grep_gate.sh` fails the build if it imports `zikzak_inappwebview_platform_interface` directly. The same gate enforces the converse direction: ten module-tier identifiers — `WebViewPool`, `CaptureSource`, `CassetteEngine`, `DialogueDismissPort`, `RecipePort`, `NavigationTrackerPort`, `VCRWrapper`, `webview_pool`, `capture_service`, `cassette_engine` — must not appear anywhere under `zikzak_inappwebview/lib/src`, with a single carve-out for the raw capture-injection JS. Sources: [SPLIT_MAP.md](SPLIT_MAP.md#L15-L27), [grep_gate.sh](scripts/grep_gate.sh#L12-L64)

```mermaid
graph LR
  subgraph Core["Core tier — zikzak_inappwebview"]
    HW["HeadlessInAppWebView"]
    CT["InAppWebViewController"]
    CM["CookieManager"]
    NCM["NetworkCaptureManager<br/>(raw capture plumbing)"]
  end
  subgraph Module["Module tier — zikzak_inappwebview_module"]
    P["Ports<br/>WebViewSessionFactory · CaptureSource<br/>CassetteEngine · RecipePort<br/>DialogueDismissPort · NavigationTrackerPort"]
    S["Services<br/>WebViewPool · CaptureService"]
    V["VCR<br/>CassetteEngineImpl"]
    M["Models<br/>PoolSession · Cassette"]
  end
  AG["Agent surface<br/>webview.* tools (specified)"]
  P --> S
  P --> V
  S --> M
  V --> M
  S -.->|"public API only"| HW
  V -.-> HW
  AG -.->|"generates from usecases<br/>blocked on zuraffa#389"| P
  NCM -.->|"adapter feeds"| P
```

The graph above is drawn from the export list, the port declarations, and the services' own imports; the dashed edges are the two directions the grep gate polices.

## WebViewPool: Session Handles as the Unit of Reuse

The design premise comes from the consumer, not the platform: an agent loop drives `HeadlessInAppWebView` instances through stateful sequences (browse → intercept → execute_js → cookies), webviews cost 10–50 MB each, and iOS tolerates only a handful live. Keying instances by URL leaks them; keying by a caller-supplied `sessionId` string makes a mission the unit of reuse. Sources: [007-webview-pool-sessions/spec.md](specs/007-webview-pool-sessions/spec.md#L9-L19)

### State Model

The pool maintains three collections and one lock. `_active` maps `sessionId → PoolSession` for live work; `_idle` maps eTLD+1 → a most-recently-released-first list of warm instances; `_genericIdle` holds instances released without a domain hint. A single `Future<void> _lock` serializes `acquire`, `release`, and `disposeAll`. Sources: [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L91-L122)

`PoolSession` is a thin handle over the underlying webview plus acquisition metadata — `sessionId`, `domainHint`, `etldPlusOne`, `acquiredAt`, a mutable `releasedAt`, and the `InAppWebViewSettings` composed at acquisition. `isActive` is defined as `releasedAt == null`, and `controller` is a passthrough to `webview.webViewController`; that passthrough plus `dispose()` are the only members the pool and its fakes ever touch. `PoolSessionInfo` exists so introspection can report state without leaking instances to callers. Sources: [pool_session.dart](zikzak_inappwebview_module/lib/src/models/pool_session.dart#L10-L68), [webview_pool_test.dart](zikzak_inappwebview_module/test/webview_pool_test.dart#L5-L23)

### The Acquire Pipeline

`acquire` runs entirely inside the mutex and resolves in a fixed order: return an already-active session for the same id; try a domain-affine idle instance (popping the most recently released); fall back to any generic idle instance; otherwise create. Creation is where the caps bite. Sources: [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L136-L165)

Two details in that pipeline are non-obvious and were both deliberate fixes:

**Per-domain check precedes max-live eviction.** The per-domain test is pure — it only reads state and needs no room — so it runs *before* any eviction attempt. Ordering it the other way would let a doomed acquisition destroy a warm idle instance first. The counter spans active plus idle entries for the eTLD+1 so the invariant holds independently of the affinity-drain ordering. Sources: [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L284-L322)

**A reused idle session is re-issued as a new handle.** When the popped instance's `sessionId` or eTLD+1 differs from what the caller asked for, the pool constructs a fresh `PoolSession` over the *same* `HeadlessInAppWebView` and clears `releasedAt`. The reason is the split between the handle's metadata and the native instance: `sessions()` must report the current id and current domain association, and a stale `releasedAt` would make `_active` hold a session that reads as not-active — which caused a third `acquire` to build a duplicate behind the first instance. The settings field carries a subtler asymmetry: the handle reports the settings *this* acquisition asked for, while the native instance keeps the ones it was created with, because `initialSettings` is never retroactive. Sources: [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L167-L189), [webview_pool_test.dart](zikzak_inappwebview_module/test/webview_pool_test.dart#L178-L207), [webview_pool_test.dart](zikzak_inappwebview_module/test/webview_pool_test.dart#L320-L348)

### Caps, Eviction, and Lifecycle

`WebViewPoolConfig` ships platform-aware defaults: mobile gets 3 live / 1 per domain / 180 s idle TTL, macOS 5 / 2 / 300 s, and Web/Linux/Windows 8 / 3 / 300 s. All three values are constructor-overridable, which is exactly what the tests exploit by building small-cap pools instead of mutating the group pool. Sources: [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L19-L64), [webview_pool_test.dart](zikzak_inappwebview_module/test/webview_pool_test.dart#L75-L92)

When `liveCount >= maxLiveInstances`, the pool calls `_evictOldestIdle`, which scans every idle list plus the generic list for the session with the earliest `releasedAt`, disposes it, and returns whether it succeeded. If nothing is evictable, `acquire` throws `WebViewPoolExhaustedException` rather than exceeding the cap — the pool never silently oversubscribes. Sources: [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L312-L370)

| Mechanism | Trigger | What it touches | Code |
|---|---|---|---|
| Max-live enforcement | `liveCount >= maxLiveInstances` at creation | oldest idle instance, else throws | [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L312-L322) |
| Max-per-domain enforcement | affine acquisition at/over `maxPerDomain` | throws before any eviction | [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L300-L310) |
| Idle TTL sweep | `Timer.periodic` every 30 s | idle entries with `releasedAt` older than TTL | [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L372-L402) |
| Memory pressure | `AppLifecycleListener.onInactive` | every idle instance; active untouched | [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L404-L428) |
| Full teardown | `dispose()` | cancels timer, disposes listener, `disposeAll()` | [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L259-L264) |

The lifecycle hook is wrapped in a bare `try/catch` so it degrades to a no-op outside a Flutter binding — the documented behavior for Web/Windows/Linux where caps and TTL remain the only safety net. Sources: [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L404-L412), [007-webview-pool-sessions/spec.md](specs/007-webview-pool-sessions/spec.md#L103-L104)

### Concurrency and the Test Seam

Because Dart is single-threaded, "thread safety" here means interleaving safety across `await` points. The `_synchronized` helper implements a future-chain mutex: each caller captures the current tail as `previous`, installs its own completer as the new tail, awaits `previous`, and completes in a `finally`. Dropping that `await previous` was one of four deliberate mutants tried against the suite, and the 10-way concurrent `acquire` for one session caught it (10 creates instead of 1). Sources: [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L266-L282), [007-webview-pool-sessions/tdd/verification.md](specs/007-webview-pool-sessions/tdd/verification.md#L75-L88)

Testability comes from a single injection seam: `HeadlessWebViewInstanceFactory`, a typedef taking `InAppWebViewSettings?` and returning `Future<HeadlessInAppWebView>`. The default implementation builds a `HeadlessInAppWebView` on `about:blank`, applies the settings, and `run()`s it; tests pass a recorder that counts creations, captures the settings each instance received, and hands out fakes whose `dispose()` increments a counter and whose every other member fails loudly through `noSuchMethod`. Sources: [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L10-L17), [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L124-L134), [webview_pool_test.dart](zikzak_inappwebview_module/test/webview_pool_test.dart#L10-L40)

One dependency deserves explicit flagging: eTLD+1 extraction is a **last-two-labels heuristic**, with an exact-match escape for IPv4 literals and `localhost`. `shop.example.co.uk` therefore resolves to `co.uk`. The code says so, and the spec permits it as a degradation path, but a public-suffix list swap-in changes affinity behavior for every multi-part registry. Sources: [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L430-L450), [007-webview-pool-sessions/spec.md](specs/007-webview-pool-sessions/spec.md#L148)

## VCR Cassettes: Deterministic Record/Replay

The VCR exists so agent-driven scraping can be regression-tested without live network or real webviews — the LLM-side eval replay covers only the model, not the page. Sources: [008-vcr-record-replay/spec.md](specs/008-vcr-record-replay/spec.md#L9)

### Cassette Model

Three types carry the format. `Cassette` is the versioned artifact (`formatVersion`, `name`, `recordedAt`, `entries`); `CassetteEntry` is one recorded navigation keyed by `(url, normalizedRequest)` and carrying `servedHtml`, `networkEvents`, and a `cookieSnapshot`; `CassetteNetworkEvent` is a request/response pair with headers and optional bodies. `cassetteFormatVersion` is a top-level `const int` at 1, and `Cassette.fromJson` **rejects newer versions with a `FormatException` naming both the found and maximum version** rather than attempting best-effort parsing. Sources: [cassette.dart](zikzak_inappwebview_module/lib/src/models/cassette.dart#L1-L61), [cassette.dart](zikzak_inappwebview_module/lib/src/models/cassette.dart#L112-L162), [cassette_model_test.dart](zikzak_inappwebview_module/test/cassette_model_test.dart#L51-L69)

Serialization is `gzip(utf8(jsonEncode(cassette.toJson())))` with static `serializeCassette` / `deserializeCassette` / `saveCassetteToFile` / `loadCassetteFromFile` helpers. The format is plain Dart with no platform types, which is what makes a cassette recorded on one platform replay on another. Sources: [cassette_engine_impl.dart](zikzak_inappwebview_module/lib/src/vcr/cassette_engine_impl.dart#L122-L149), [008-vcr-record-replay/spec.md](specs/008-vcr-record-replay/spec.md#L118)

### Engine Behavior

`CassetteEngineImpl` holds a `_mode`, an `_unmatchedPolicy`, a loaded cassette, and an in-memory list of recorded entries. `loadCassette` flips the engine into replay; `saveCassette` snapshots then clears the recording buffer, and the comment there records a real trap: `List.unmodifiable()` is a live view, so snapshotting via `List.from` is required or the returned cassette would empty itself. Sources: [cassette_engine_impl.dart](zikzak_inappwebview_module/lib/src/vcr/cassette_engine_impl.dart#L16-L60)

Replay resolution is two-pass: exact `entry.url == url`, then a `url.startsWith(entry.url)` prefix best-match. If both miss, `UnmatchedPolicy.hard` throws a `StateError` naming the unmatched URL; `soft` returns `null`. Sources: [cassette_engine_impl.dart](zikzak_inappwebview_module/lib/src/vcr/cassette_engine_impl.dart#L91-L120), [cassette_engine.dart](zikzak_inappwebview_module/lib/src/ports/cassette_engine.dart#L3-L12)

| Spec requirement (008) | Status in `CassetteEngineImpl` |
|---|---|
| Record navigations, HTML, network events, cookie snapshot (FR-002) | `recordNavigation` captures URL/HTML/cookies + one synthesized `GET` event — [L62-L89](zikzak_inappwebview_module/lib/src/vcr/cassette_engine_impl.dart#L62-L89) |
| Gzipped JSON with declared format version (FR-003) | Implemented — [L122-L134](zikzak_inappwebview_module/lib/src/vcr/cassette_engine_impl.dart#L122-L134) |
| Redaction at record time (FR-008) | Always-on: five header substrings and **all** cookie values → `[REDACTED]` — [L26-L32](zikzak_inappwebview_module/lib/src/vcr/cassette_engine_impl.dart#L26-L32), [L151-L167](zikzak_inappwebview_module/lib/src/vcr/cassette_engine_impl.dart#L151-L167) |
| Versioned format, loader rejects unsupported (FR-009) | Implemented in `Cassette.fromJson` |
| Replay intercepts `loadUrl` → `loadData`, zero network (FR-004/005) | Not wired to a webview; only `replayUrl(url) → String?` exists |
| Key by `(URL, normalized request)` (FR-006) | Partial: `normalizedRequest` is a nullable field on the model, never populated or matched |
| Custom redaction hook (US4-AS3) | Not present — the pattern list is a `static const` |

Redaction is unconditional rather than opt-in, which satisfies the "cassettes are committable" criterion structurally. The absence of a custom-hook parameter means the spec's third acceptance scenario for US4 has no implementation surface yet. Sources: [cassette_engine_impl.dart](zikzak_inappwebview_module/lib/src/vcr/cassette_engine_impl.dart#L23-L32), [008-vcr-record-replay/spec.md](specs/008-vcr-record-replay/spec.md#L70-L74)

The test file exercises the model, not the engine: round-trips, version rejection, empty cassettes, network-event round-trip, and an enum-values existence check. There is no test for redaction, replay matching, or the unmatched policy. Sources: [cassette_model_test.dart](zikzak_inappwebview_module/test/cassette_model_test.dart#L94-L127)

## Agent Tool Surfaces: Specified in Depth, Present as Ports

This is the section where the documentation must be blunt. The `webview.*` tool suite — `webview.browse`, `webview.intercept_browse`, `webview.search`, `webview.execute_js`, `webview.cookies.get/set`, `webview.dialogue_dismiss`, `webview.screenshot`, `webview.pdf`, `webview.recipe.record/replay` — is fully specified across two features and **exists in zero lines of source**. The TDD audit for spec 009 greps for `McpToolProvider` and the tool surface in `lib/src` and returns zero hits: 30 behaviors, 0 proven, verdict BLOCKED. Spec 006's audit is the same shape, and spec 008's audit reports 16 behaviors with no tests. Sources: [009-webview-mcp-tool-provider/tdd/verification.md](specs/009-webview-mcp-tool-provider/tdd/verification.md#L25-L32), [008-vcr-record-replay/tdd/verification.md](specs/008-vcr-record-replay/tdd/verification.md#L25-L32), [006-rewrite-webview-agent-tools/spec.md](specs/006-rewrite-webview-agent-tools/spec.md#L106-L124)

What *does* exist is the substrate the tools are specified to sit on. `WebViewPool` supplies the `sessionId` continuation token that spec 009's FR-003 requires; `CaptureSource` supplies the bounded, streaming capture with a budget and an early-stop predicate; `DialogueDismissPort`, `RecipePort`, and `NavigationTrackerPort` cover dismiss, record/replay, and URL-cycle detection. Sources: [009-webview-mcp-tool-provider/spec.md](specs/009-webview-mcp-tool-provider/spec.md#L109-L124), [capture_source.dart](zikzak_inappwebview_module/lib/src/ports/capture_source.dart#L83-L113), [dialogue_dismiss_port.dart](zikzak_inappwebview_module/lib/src/ports/dialogue_dismiss_port.dart#L18-L28), [recipe_port.dart](zikzak_inappwebview_module/lib/src/ports/recipe_port.dart#L50-L78), [navigation_tracker_port.dart](zikzak_inappwebview_module/lib/src/ports/navigation_tracker_port.dart#L18-L37)

Two of those ports deserve closer reading because they encode policy in their contracts rather than their code.

`CaptureService` implements `CaptureSource` as a bookkeeping layer over broadcast stream controllers. Its one interesting decision is budget encoding: `maxEvents == 0` ("unlimited") is stored as `-1` so a zero budget is distinguishable from an exhausted one at injection time. `injectEvent` — the method the plugin adapter calls when a raw capture event arrives — returns `false` for inactive sessions and exhausted budgets, and decrements only on successful emit. Note that the concrete `stop()` currently returns an empty event list and the `stopOn` predicate from `CaptureConfig` is not evaluated anywhere in the implementation; the salvage-flush contract in the port doc is a declaration, not a behavior. Sources: [capture_service.dart](zikzak_inappwebview_module/lib/src/services/capture_service.dart#L10-L66), [capture_source.dart](zikzak_inappwebview_module/lib/src/ports/capture_source.dart#L36-L63)

`RecipePort` puts the credential rule in the type signature: `startRecording` takes a required `consentGranted` flag and the doc states that consent gates *recording*, never redaction. Sources: [recipe_port.dart](zikzak_inappwebview_module/lib/src/ports/recipe_port.dart#L52-L65)

```mermaid
sequenceDiagram
  participant Agent
  participant Reg as "Registrar (thin, spec'd)"
  participant UC as "Generated usecases (spec'd)"
  participant Pool as WebViewPool (exists)
  participant Cap as CaptureService (exists)
  participant VCR as CassetteEngineImpl (exists)
  Agent->>Reg: webview.browse(session, url)
  Note over Reg,UC: not implemented — blocked on zuraffa#389 codegen
  UC->>Pool: acquire(sessionId, domainHint)
  Pool-->>UC: PoolSession (warm, affine)
  UC->>Cap: start(sessionId, CaptureConfig)
  Cap-->>UC: Stream[CaptureEvent]
  UC-->>Agent: summary + artifactRef + sessionId
  Agent->>VCR: (CI replay path) replayUrl(url)
  VCR-->>Agent: servedHtml or hard failure
```

The solid participants are code; the `Reg`/`UC` pair is the specified layer. The generation architecture is settled in spec 006: tools are **generated** from module usecases via `zfa make --agent` in package mode, and any hand-written provider is reduced to a thin registrar that registers the generated symbols into the kernel registry through the `McpToolProvider` SPI — zero hand-written tool classes, with a CI surface-equality check asserting the emitted names byte-for-byte equal the 11-tool surface. Sources: [006-rewrite-webview-agent-tools/spec.md](specs/006-rewrite-webview-agent-tools/spec.md#L106-L121), [006-rewrite-webview-agent-tools/tasks.md](specs/006-rewrite-webview-agent-tools/tasks.md#L5-L23), [SPLIT_MAP.md](SPLIT_MAP.md#L138-L147)

Adoption is spec'd as two paths, both documented in the module README: a zuraffa consumer imports the engine module and gets stores and usecases auto-registered with zero manual wiring; a non-zuraffa consumer imports the module directly and uses the pool without any zuraffa runtime. That second path is real today — `pubspec.yaml` has no zuraffa dependency (the lines are commented out pending zuraffa#389) and the only runtime dependency is the plugin core. Sources: [README.md](zikzak_inappwebview_module/README.md#L22-L48), [pubspec.yaml](zikzak_inappwebview_module/pubspec.yaml#L13-L26), [CONSUMER_TRANSITION_PLAN.md](CONSUMER_TRANSITION_PLAN.md#L60-L69)

For a working reference of what a hand-rolled agent tool surface over `InAppWebViewController` looks like — the shape the generated tools are meant to replace — `orders_lab` is the concrete artifact: `WebViewOrdersBrowser` implements a four-method `OrdersBrowser` port (`navigate`, `readPage`, `queryDom`, `click`) by injecting JavaScript through `evaluateJavascript`, with bounded result sizes, `[redacted]` masking for password inputs, and host-locked navigation guards. It is not built on `WebViewPool`; it drives a single visible controller. Sources: [webview_orders_browser.dart](orders_lab/lib/webview_orders_browser.dart#L8-L49), [webview_orders_browser.dart](orders_lab/lib/webview_orders_browser.dart#L95-L142), [webview_orders_browser.dart](orders_lab/lib/webview_orders_browser.dart#L219-L229)

## Verification Status — What You Can Rely On

| Feature | Package code | Tests | Audit verdict | Proven / total |
|---|---|---|---|---|
| 007 WebViewPool | `webview_pool.dart`, `pool_session.dart` | 23 in package (2 files) | **FAIL** — partial by design | 13 / 18 |
| 008 VCR | `cassette.dart`, `cassette_engine_impl.dart` | model only | **BLOCKED** — feature not wired | 0 / 16 |
| 009 MCP tool provider | none | none | **BLOCKED** — greenfield | 0 / 30 |
| 006 Generated tools + parity gate | none | none | Not implemented | 0 / 14 |

Sources: [007-webview-pool-sessions/tdd/verification.md](specs/007-webview-pool-sessions/tdd/verification.md#L1-L30), [008-vcr-record-replay/tdd/verification.md](specs/008-vcr-record-replay/tdd/verification.md#L1-L28), [009-webview-mcp-tool-provider/tdd/verification.md](specs/009-webview-mcp-tool-provider/tdd/verification.md#L1-L28)

Reading the 007 audit rather than the green suite is the only way to size the risk. Five of 18 behaviors have no test at all: warm-state preservation across an affine re-acquire (A6), TTL eviction (A9 — the sweep runs on a hardcoded 30 s periodic timer with no clock injection seam), memory-pressure disposal (A11 — needs Flutter binding emulation), platform defaults (A12 — needs per-platform lanes), and high-contention burst (A15). One HIGH finding is a tautological assertion: A18 checks `isA<InAppWebViewSettings>()`, a type the static system already guarantees. And one deliberate mutant survived — `evict-arbitrary-not-oldest` — because the max-live eviction test uses a single idle candidate, leaving US3's oldest-first ordering unpinned. A regression that evicts the wrong idle instance would ship green. Sources: [007-webview-pool-sessions/tdd/verification.md](specs/007-webview-pool-sessions/tdd/verification.md#L56-L88)

Two operational facts complete the picture. The module package is absent from both CI matrices — `analyze` covers 8 packages, `test` covers 7 plus the web job — so its 27 passing tests are green locally and unverified in CI, and any regression in `WebViewPool` or the cassette model merges without a red build. It is also `publish_to: none`: the pool and VCR are consumable in-repo but are not a published API surface, which is why the CHANGELOG describes `WebViewPool` changes as dev-only. Sources: [AGENTS.md](AGENTS.md#L367-L369), [AGENTS.md](AGENTS.md#L325-L325), [pubspec.yaml](zikzak_inappwebview_module/pubspec.yaml#L1-L7)

## Where to Go Next

The pool and cassette code is best understood against the surrounding capabilities: [Headless WebView Lifecycle, Registry Caps, and Eviction Policy](17-headless-webview-lifecycle-registry-caps-and-eviction-policy) covers the core-side `HeadlessInAppWebView` the pool wraps, and [Network Capture, Interception, and Secret Redaction](27-network-capture-interception-and-secret-redaction) covers the core capture plumbing that `CaptureService.injectEvent` is designed to be fed by. [Navigation Tracking and Session Recipe Record/Replay](28-navigation-tracking-and-session-recipe-record-replay) covers the core implementations behind `NavigationTrackerPort` and `RecipePort`, and [Portable Sessions and the WebAuthn/Passkey Bridge](31-portable-sessions-and-the-webauthn-passkey-bridge) covers the adjacent `WebViewSessions` persistence surface that still lives in the core. For the tier boundary itself, read [Two-Tier Split: Core Plugin vs. Module Intelligence Layer](12-two-tier-split-core-plugin-vs-module-intelligence-layer) and [Consuming the Value-Add Tier Without Zuraffa (Non-Zuraffa Consumer Paths)](8-consuming-the-value-add-tier-without-zuraffa-non-zuraffa-consumer-paths). For how the verification evidence above is produced, see [Testing Strategy: Behavioral Tests, Hand-Written Fakes, and Concurrency Caps](32-testing-strategy-behavioral-tests-hand-written-fakes-and-concurrency-caps) and [Spec-Kit Workflow: Specs, Plans, Tasks, TDD Logs, and Bug Folders](35-spec-kit-workflow-specs-plans-tasks-tdd-logs-and-bug-folders).