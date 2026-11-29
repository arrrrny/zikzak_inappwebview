The zikzak_inappwebview monorepo tests a federated plugin that spans Dart, Swift, Kotlin, C++, and WPE — yet its unit suite runs entirely on the headless `flutter_test` VM with no mocking library, no shared helper package, and no CI gating command. This page documents how that suite achieves behavioral coverage: **hand-written recording fakes** substituted at the platform-interface seam, **compile-time probes** that fail the build when a signature drifts, and **concurrency-cap tests** that drive real registry and pool objects against injected clocks and deterministic platform stubs.

## The Tiered Test Pyramid: Where Coverage Lives

Testing responsibility is distributed across four tiers, each with a distinct runner, device requirement, and confidence boundary. The critical discipline is that `flutter test` must run **inside the package that owns the test file** — there is no root pubspec, so running from the repo root produces a false green because nothing resolves.

```mermaid
graph TD
    A["test/ — unit + behavioral<br/>flutter_test (headless VM)<br/>~36s, 112 tests in umbrella"] --> B["integration_test/ — acceptance<br/>flutter test -d &lt;device&gt;<br/>iOS Simulator only (reliable)"]
    A --> C["linux/example/integration_test<br/>native_navigation_test.dart<br/>xvfb + dbus-run-session (CI)"]
    A --> D["ctest — native C++ tests<br/>Linux plugin compiled binary<br/>(CI build-linux job)"]
    B -.->|"blocked"| E["macOS desktop: loadData never completes<br/>Android emulator: adb install fails"]
```

The umbrella package holds the richest behavioral coverage — ten `*_test.dart` files in its root `test/` plus subdirectories for `acceptance/`, `session_recipe/`, `navigation_tracker/`, and `dialogue_dismisser/`. The platform interface package owns the entity/serialization regression layer (nineteen files under `test/types/`), while each platform package contributes a small number of contract and source-scan tests. Linux and Web have no `test/` directory at all; Linux coverage instead comes from the native `ctest` run wired into CI.

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L28-L61), [ci.yml](.github/workflows/ci.yml#L17-L106)

## Behavioral Tests vs. Compile-Time Probes: Two Complementary Disciplines

A recurring pattern in this codebase is the deliberate pairing of a **compile-time probe** file with a **behavioral** file for the same feature. The probe asserts that interfaces and signatures exist by referencing them — if a facade method is removed or its type drifts, the file stops compiling and both `flutter analyze` and `flutter test` fail. The behavioral twin then drives the real object and asserts its observable output.

| Dimension | Compile-Time Probe | Behavioral Test |
| --- | --- | --- |
| Failure mode | Compilation error | `expect(...)` mismatch |
| Example | `domain_controllers_test.dart` | `domain_controllers_behavioral_test.dart` |
| What it pins | Symbol existence and signature shape | Argument forwarding, return values, state transitions |
| Speed | Instant (no execution) | Milliseconds to seconds |
| Doc marker | "drifts, this file stops compiling" | "asserting observable results" |

The `disposable_pattern_test.dart` exemplar is almost entirely a compile-time probe: `expectDisposable<T extends Disposable>()` only resolves when `T` is assignable to `Disposable`, and tearing `dispose` off through the interface type asserts the canonical `void Function({bool isKeepAlive})` signature. Its behavioral content is minimal — the compile step *is* the assertion.

Sources: [disposable_pattern_test.dart](zikzak_inappwebview/test/disposable_pattern_test.dart#L1-L42), [domain_controllers_test.dart](zikzak_inappwebview/test/domain_controllers_test.dart#L1-L20), [domain_controllers_behavioral_test.dart](zikzak_inappwebview/test/domain_controllers_behavioral_test.dart#L9-L18)

## Hand-Written Fakes: The Recording Double Pattern

There is no mockito, no mocktail, no code generation for doubles. The codebase uses a single, disciplined pattern: a hand-written class that extends the platform-interface base and **records every invocation** into a `calls` list, paired with configurable canned return values (`nextUrl`, `nextBool`, `nextCookies`, …). Assertions are state-based — they inspect the recorded arguments — rather than interaction-verified.

```mermaid
classDiagram
    PlatformInAppWebViewController <|-- FakePlatformInAppWebViewController
    PlatformCookieManager <|-- FakePlatformCookieManager
    PlatformHeadlessInAppWebView <|-- _FakeHeadlessPlatform
    PlatformHeadlessInAppWebView <|-- _FakeHeadlessPlatform2

    FakePlatformInAppWebViewController : +List~_Call~ calls
    FakePlatformInAppWebViewController : +WebUri? nextUrl
    FakePlatformInAppWebViewController : +bool nextBool
    FakePlatformInAppWebViewController : +recorded(String) List
    FakePlatformCookieManager : +List~_CookieCall~ calls
    FakePlatformCookieManager : +List~Cookie~ nextCookies
    FakePlatformHeadlessPlatform : +int disposeCount
    FakePlatformHeadlessPlatform : +bool failDispose
```

Two shared fakes live under `test/src/` — `FakePlatformInAppWebViewController` (307 lines) and `FakePlatformCookieManager` (143 lines) — and are imported by the domain-controller behavioral suites and the acceptance suite. Every other fake is defined inline in its own test file, prefixed with `_` to mark it file-private. The recording idiom is uniform: `_record('methodName', {argName: value})` appends to `calls`, and `recorded('methodName')` filters by name so a test can assert both the count and the exact arguments of a single method's invocations.

Sources: [fake_platform_controller.dart](zikzak_inappwebview/test/src/fake_platform_controller.dart#L1-L44), [fake_cookie_manager.dart](zikzak_inappwebview/test/src/fake_cookie_manager.dart#L1-L36), [domain_controllers_behavioral_test.dart](zikzak_inappwebview/test/domain_controllers_behavioral_test.dart#L101-L117)

## Delegation Testing: Proving the Facade Split Actually Forwards

The domain facade split (spec 011) is verified by a distinctive **spy-on-the-spy** technique. A `_SpyMonolith` subclass overrides the `navigation`, `javaScript`, and `settings` getters to return spy facades that increment counters and then call `super`. If a monolith method reaches into `platform.xxx()` directly, bypassing the facade, the spy counter stays at zero and the test fails. This proves the routing path, not just the endpoint.

The cookie facade suite adds a second seam: a `_TestPlatform extends InAppWebViewPlatform` whose `createPlatformCookieManager` factory returns a controllable fake, so the lazily-resolved `CookieManager.instance()` singleton path (U65) resolves deterministically without a registered platform. Tests that pass an explicit URL assert `fake.recorded('getUrl')` is empty — proving the default-to-current-URL resolution short-circuits when a URL is supplied.

Sources: [domain_controllers_behavioral_test.dart](zikzak_inappwebview/test/domain_controllers_behavioral_test.dart#L20-L98), [domain_controllers_cookie_behavioral_test.dart](zikzak_inappwebview/test/domain_controllers_cookie_behavioral_test.dart#L9-L63), [domain_controllers_cookie_behavioral_test.dart](zikzak_inappwebview/test/domain_controllers_cookie_behavioral_test.dart#L80-L90)

## Injected Clocks and the Platform-Override Pin

Two deterministic-injection techniques recur across the concurrency tests. First, `HeadlessWebViewRegistry` accepts an optional `DateTime Function() clock` in its constructor; tests assign to a mutable `now` variable and advance it explicitly, so idle-TTL eviction is verified without any wall-time dependency. Second, `debugDefaultTargetPlatformOverride` is pinned per-platform inside a test with `addTearDown` restoring it — the test explicitly rejects the looser `inInclusiveRange(3, 8)` matcher it once used, because that matcher accepted the desktop value on iOS, exactly the drift the test exists to prevent.

The registry's slot-acquisition path uses a `Stopwatch` deadline rather than per-park timers, so a spurious wake-up cannot reset the budget. The test for this drives a 50 ms `slotAcquireTimeout` against a fully active registry and asserts `HeadlessWebViewCapExceededException` — proving the bound is per-call, not per-park.

Sources: [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L129-L152), [headless_webview_registry_test.dart](zikzak_inappwebview/test/headless_webview_registry_test.dart#L61-L90), [headless_webview_registry_test.dart](zikzak_inappwebview/test/headless_webview_registry_test.dart#L240-L284), [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L230-L235)

## Concurrency Caps and the Two Lock Disciplines

The codebase enforces concurrency ceilings through **two structurally different mechanisms**, each with its own test strategy. The core-tier `HeadlessWebViewRegistry` uses an explicit FIFO waiter queue with a bounded `slotAcquireTimeout`: when the cap is reached and every instance is active, `acquire` parks a `Completer` at the tail and suspends; `markIdle`, `evict`, `disposeAll`, and `evictIdleExpired` all signal the head. The module-tier `WebViewPool` instead serializes critical sections through a **future-chain mutex** (`_synchronized`), where each caller appends its work after the previous caller's `Completer` completes.

| Mechanism | Tier | Blocking strategy | Cap exception | Test file |
| --- | --- | --- | --- | --- |
| `HeadlessWebViewRegistry` | Core (`zikzak_inappwebview`) | FIFO park + `slotAcquireTimeout` | `HeadlessWebViewCapExceededException` | `headless_webview_registry_test.dart` |
| `WebViewPool` | Module (`zikzak_inappwebview_module`) | Future-chain mutex (`_synchronized`) | `WebViewPoolExhaustedException` | `webview_pool_test.dart` |

Both are tested behaviorally against real objects with injected fakes. The registry test drives a `_FakeHeadlessPlatform` that records `disposeCount` and can simulate a failed native dispose via `lastDisposeError` (never by throwing). The pool test injects a `_FakeHeadlessWebView implements HeadlessInAppWebView` whose `noSuchMethod` fails loudly, plus a `_Recorder` factory that counts creations and captures per-instance settings. Cap tests assert the invariant holds *after* a refused acquisition — `liveCount` unchanged, `created` count unchanged, and for side-effect-free refusals, zero disposals.

Sources: [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L214-L306), [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L104-L107), [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L268-L282), [webview_pool_test.dart](zikzak_inappwebview_module/test/webview_pool_test.dart#L419-L437)

## Platform-Aware Caps: Testing the Ceiling Itself

The registry's `platformDefaults()` factory returns 3 live instances on iOS/Android, 5 on macOS, and 8 elsewhere, mirroring the native managers' hard stops. The test pins each platform *explicitly* rather than using a range matcher — a deliberate hardening described in an inline comment. The module pool's `WebViewPoolConfig.platformDefaults()` uses the same ceilings plus a per-domain cap (1 on mobile, 2 on macOS, 3 elsewhere), tested separately against its own `buildCapPool` helper that sizes caps per test so each boundary is stated independently.

The two tiers also differ in failure philosophy: the core registry's `track` fails loudly when full of *active* instances, while `acquire` parks and waits. The module pool has no parking — `acquire` throws `WebViewPoolExhaustedException` immediately when neither the live cap nor the per-domain cap can be satisfied. The tests pin both behaviors, including the side-effect-free guarantee that a refused per-domain acquire leaves the warm idle instance untouched.

Sources: [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L12-L69), [headless_webview_registry_test.dart](zikzak_inappwebview/test/headless_webview_registry_test.dart#L61-L90), [webview_pool.dart](zikzak_inappwebview_module/lib/src/services/webview_pool.dart#L38-L63), [webview_pool_test.dart](zikzak_inappwebview_module/test/webview_pool_test.dart#L492-L535)

## Disposal Idempotency Under Concurrency

The `HeadlessInAppWebView.dispose` guard (bug #295, spec 013) is the codebase's cleanest example of concurrency-safety testing. The lifecycle field `_lifecycle` is updated **synchronously at the start of `dispose`**, before the platform call is awaited, so concurrent dispose calls serialize without a lock. The test drives this with `Future.wait([dispose(), dispose(), dispose()])` and asserts `platform.disposeCount == 1` — three concurrent calls, exactly one platform invocation.

The three-state lifecycle (`notDisposed` / `keepAliveHeld` / `released`) is pinned by a matrix of guard tests: a plain dispose after a keepAlive dispose must still reach the platform (count 2, `isKeepAlive: false`), a repeated keepAlive dispose while held is a no-op (count 1), and a keepAlive dispose after full release is terminal (count 1). Each test names the FR or bug it closes in the description.

Sources: [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L30-L36), [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L680-L700), [headless_dispose_guard_test.dart](zikzak_inappwebview/test/headless_dispose_guard_test.dart#L61-L75), [headless_dispose_guard_test.dart](zikzak_inappwebview/test/headless_dispose_guard_test.dart#L90-L147)

## Real-Object Testing: Sessions Round-Trip Without a WebView

The behavioral exemplar the project explicitly asks new tests to imitate is `webview_sessions_test.dart` (13 tests, all passing). It drives the real `FileSessionStore` against a temporary directory — created in `setUp`, deleted in `tearDown` — and exercises cookie mapping as pure functions plus a full save → persist → load round-trip through the `SessionPort`. The JavaScript and localStorage paths run through an **injected evaluator closure** (`(source) async => '{"auth":"token-1"}'`), so no live webview is required; a test that throws `StateError('no page')` from the closure verifies error propagation.

This is the pattern the TDD profile names as the target style: real collaborators, injected seams at the boundary, and assertions on round-trip results rather than symbol references. A companion convention forbids calling `DateTime.now()` in production code under test without injecting a clock — the registry's `clock` parameter and the sessions tests' captured `millisecondsSinceEpoch` locals both honor it.

Sources: [webview_sessions_test.dart](zikzak_inappwebview/test/webview_sessions_test.dart#L11-L31), [webview_sessions_test.dart](zikzak_inappwebview/test/webview_sessions_test.dart#L79-L97), [tdd-profile.md](.specify/memory/tdd-profile.md#L74-L91)

## What Is Deliberately Absent — and How to Compensate

The TDD profile is explicit about missing capability: no mutation testing (`mutation_test` absent), no property-based testing (`glados` absent), no snapshot/approval tooling, no contract-test framework, and no shared test-helper package. The instruction to any contributor or automated loop is to **replicate the inline-fake style of the exemplars rather than invent a helpers package**. When an audit needs unmeasured-coverage checks, it falls back to `flutter test --coverage` (which emits a ~21 KB `coverage/lcov.info`) plus deliberate-mutant spot checks.

Two verification safeguards are worth noting because they make red/green readings trustworthy. First, a `--plain-name` that matches nothing prints `No tests ran` and exits 79 (non-zero) — no silent pass. Second, the `resolve-floor` CI job asserts that a minimal consumer actually resolves *this checkout* (not pub.dev) by inspecting `pubspec.lock` `source:` fields, closing the class of bug where a typo'd `dependency_overrides` path leaves a job passing forever against the published package.

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L12-L23), [tdd-profile.md](.specify/memory/tdd-profile.md#L137-L152), [ci.yml](.github/workflows/ci.yml#L160-L232)

## Running the Suite: Commands and Environment Realities

| Command | Scope | Where to run | Verified |
| --- | --- | --- | --- |
| `flutter test` | Full package unit suite | Inside the owning package | Yes (~36s, green, 112 tests) |
| `flutter test {file}` | One file | Inside the owning package | Yes |
| `flutter test {file} --plain-name "{name}"` | One test by name | Inside the owning package | Yes (exit 79 on no match) |
| `flutter test --coverage` | Coverage | Inside the owning package | Yes (~21 KB lcov) |
| `flutter test integration_test/{file} -d {device}` | Acceptance/E2E | `zikzak_inappwebview/example` | iOS Simulator only |
| `flutter test --platform chrome` | Web package | `zikzak_inappwebview_web` | Yes (dedicated CI job) |
| `dbus-run-session -- xvfb-run -a flutter test integration_test/native_navigation_test.dart -d linux` | Linux native | `zikzak_inappwebview_linux/example` | Yes (CI, both amd64 and arm64) |

Integration coverage is platform-partial by nature: of the three mobile/desktop targets, only the iOS Simulator currently runs the acceptance suite end-to-end. macOS desktop loses the native method-channel response in the headless WebView (`loadData` times out at 20s), and the Android emulator fails at `adb install` with an unreachable package-manager service. Both are documented environment limits, not feature regressions. The CI workflow compensates with dedicated `build-ios` and `build-macos` jobs that compile the Swift sources through a consuming example app — the only thing that type-checks 70+ Swift files, since the macOS package's own tests are source-contract scans that read `.swift` files as text.

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L6-L26), [tdd-profile.md](.specify/memory/tdd-profile.md#L104-L135), [ci.yml](.github/workflows/ci.yml#L106-L146), [ci.yml](.github/workflows/ci.yml#L263-L311)

## Where to Go Next

Having read this page, continue into the surrounding quality-and-delivery documentation:

- **[Local CI, Grep Gate, and GYM Exercises](33-local-ci-grep-gate-and-gym-exercises)** — the `scripts/local_ci.sh` runner, the grep-based gate that blocks forbidden patterns, and the `.gym/` exercise harness that keeps the suite honest between CI runs.
- **[Spec-Kit Workflow: Specs, Plans, Tasks, TDD Logs, and Bug Folders](35-spec-kit-workflow-specs-plans-tasks-tdd-logs-and-bug-folders)** — how the `specs/*/tdd/` directories, the TDD profile, and the bug folders under `.specify/bugs/` feed the red-green loop this page's conventions serve.
- **[Release Pipeline: Version Constants, Publish Ordering, and the Windows Fork Exception](34-release-pipeline-version-constants-publish-ordering-and-the-windows-fork-exception)** — the `tool/versions.dart` constants and `scripts/publish.sh` ordering that the CI jobs on this page gate.

For the architectural context behind the seams these tests exploit, see **[The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration)** and **[Headless WebView Lifecycle, Registry Caps, and Eviction Policy](17-headless-webview-lifecycle-registry-caps-and-eviction-policy)**.