This page documents the **Dart-side intelligence layer** for observing URL cycles and recording/replaying guided web flows. It focuses on `NavigationTracker`, the `session_recipe` engine (`RecipeRecorder`, `RecipeReplayer`, models, injected JS), and their relationship to the module package ports. It is not about the native `PlatformNavigationDelegate` or WebViewPool/VCR cassette internals; those belong to [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings), [WebView Pool, VCR Cassettes, and Agent Tool Surfaces in the Module Package](30-webview-pool-vcr-cassettes-and-agent-tool-surfaces-in-the-module-package), and [Network Capture, Interception, and Secret Redaction](27-network-capture-interception-and-secret-redaction).

The design splits into two layers:

- **Observation**: `NavigationTracker` unifies platform widget callbacks and injected JavaScript into one ordered, deduplicated `UrlCycleEntry` stream.
- **Flow capture/replay**: `RecipeRecorder` layers tap capture, network signal matching, step confirmation, and cookie snapshot on top of `NavigationTracker`; `RecipeReplayer` executes a `RecipeRecording` against a `SessionRecipe` through a `ReplayDriver` seam.

At the module boundary, `NavigationTrackerPort` and `RecipePort` declare higher-level, consent-gated contracts (with redaction always applied) that are separate from the core `session_recipe` models.

Sources: [navigation_tracker.dart](zikzak_inappwebview/lib/src/navigation_tracker/navigation_tracker.dart#L12-L55), [recipe_recorder.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_recorder.dart#L61-L142), [recipe_port.dart](zikzak_inappwebview_module/lib/src/ports/recipe_port.dart#L50-L78), [navigation_tracker_port.dart](zikzak_inappwebview_module/lib/src/ports/navigation_tracker_port.dart#L18-L37)

## Architecture and Data Flow

```mermaid
flowchart LR
  subgraph Observation
    W[WebView callbacks] --> NT[NavigationTracker]
    JS[Injected JS history tracker] -->|__zikzakNavigationTracker__| NT
    NT --> UCE[UrlCycleEntry stream]
  end
  subgraph Recording
    UCE --> RR[RecipeRecorder]
    TAP[Tap listener JS] -->|__zikzakRecipeTap__| RR
    NET[Network request/response] --> RR
    RR --> SNAP[Cookie snapshot + HTML]
    SNAP --> REC[RecipeRecording]
  end
  subgraph Replay
    REC --> RPL[RecipeReplayer]
    DEF[SessionRecipe definition] --> RPL
    RPL -->|ReplayDriver| WEB[InAppWebViewController]
    RPL --> RES[ReplayResult]
  end
```

The tracker is intentionally usable without a WebView: `handleJsPayload` and forwarder methods operate on a plain instance; `attach` only wires the JS bridge. `RecipeRecorder` mirrors `NetworkCaptureManager`: `maybeCreate` builds the recorder, `mergeUserScripts` composes caller scripts with tap + tracker scripts, and `attach` registers handlers and flushes pre-registration queues. `RecipeReplayer` never throws for expected failures; every outcome is a `ReplayResult` and every wait is bounded by `stepTimeout`.

Sources: [navigation_tracker.dart](zikzak_inappwebview/lib/src/navigation_tracker/navigation_tracker.dart#L24-L55), [recipe_recorder.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_recorder.dart#L61-L72), [recipe_replayer.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_replayer.dart#L98-L113)

## NavigationTracker: Unified URL-Cycle Stream

`NavigationTracker` merges every URL-change source the package exposes into one ordered, deduplicated list of `UrlCycleEntry`s: widget callbacks (`onLoadStart`, `onUpdateVisitedHistory`, `onServerRedirect`), `shouldOverrideUrlLoading` observations (`onUserOverride`), and an injected `UserScript` that monkey-patches the history API and listens to `popstate`/`hashchange`/`pageshow`. The injected script reports through the `__zikzakNavigationTracker__` JavaScript handler with trigger `jsHistory`. The dedup rule is strict: the same URL observed within a **500ms window** collapses to one entry, keeping the earliest trigger. The tracker also filters sub-frame URL changes by default (`mainFrameOnly: true`).

Sources: [navigation_tracker.dart](zikzak_inappwebview/lib/src/navigation_tracker/navigation_tracker.dart#L12-L55), [url_cycle_entry.dart](zikzak_inappwebview/lib/src/navigation_tracker/url_cycle_entry.dart#L1-L55), [navigation_tracker_js.dart](zikzak_inappwebview/lib/src/navigation_tracker/navigation_tracker_js.dart#L1-L14)

| Trigger | Source | Notes |
|---|---|---|
| `loadStart` | `onLoadStart` widget callback | Straight `_recordUrl` |
| `visitedHistory` | `onUpdateVisitedHistory` | Straight `_recordUrl` |
| `jsHistory` | Injected history/popstate/hashchange/pageshow | Carries `isMainFrame`, `timestamp` |
| `redirect` | `onServerRedirect` | Reuses last URL; no-op if empty |
| `userOverride` | `shouldOverrideUrlLoading` | Observation only |

Sources: [url_cycle_entry.dart](zikzak_inappwebview/lib/src/navigation_tracker/url_cycle_entry.dart#L1-L16), [navigation_tracker.dart](zikzak_inappwebview/lib/src/navigation_tracker/navigation_tracker.dart#L114-L151)

### Injected JS and Pre-Registration Buffering

The tracker `UserScript` is injected at `AT_DOCUMENT_START` in **all frames** (`forMainFrameOnly: false`). It wraps `history.pushState`/`replaceState`, listens to `popstate`/`hashchange`/`pageshow`, and buffers events in-page (max queue 500) until the Dart side calls `window.__zikzakNavigationTracker__.ready()`. The same pattern as the network capture interceptor: optimistic send before ready, then flush on ready. The Dart side deduplicates by URL + timestamp. `attach` registers the `__zikzakNavigationTracker__` handler and immediately flushes the page queue; `detach` removes the handler.

Sources: [navigation_tracker.dart](zikzak_inappwebview/lib/src/navigation_tracker/navigation_tracker.dart#L72-L112), [navigation_tracker_js.dart](zikzak_inappwebview/lib/src/navigation_tracker/navigation_tracker_js.dart#L4-L14)

### Invariants Verified by Tests

`NavigationTracker` tests lock the contract: JSON round-trip, trigger-name order, null-safe `mergeUserScripts`, forwarder classification/order, 500ms dedup behavior (same URL collapses keeping earliest; different URLs kept; same URL after 500ms is new), `handleJsPayload` main-frame filtering, and `onServerRedirect` no-op on an empty tracker. These tests run without a WebView.

Sources: [navigation_tracker_test.dart](zikzak_inappwebview/test/navigation_tracker/navigation_tracker_test.dart#L20-L105), [navigation_tracker_test.dart](zikzak_inappwebview/test/navigation_tracker/navigation_tracker_test.dart#L107-L200)

## Session Recipe Model

All entities are plain Dart classes with `toJson`/`fromJson` and are **storage-agnostic**: the consuming app persists them as JSON maps. `SessionRecipe` is the declarative definition (id, entryUrl, ordered `RecipeStepDefinition`s, `loggedOutUrlPatterns`, `loggedOutSelectors`, `version`). `RecipeRecording` is the artifact captured against a recipe (id, recipeId, recipeVersion, siteHost, createdAt, ordered `RecordedStep`s, optional `SessionSnapshot`, `complete`). `RecordedStep` holds `visitedUrls`, optional `TapTarget`, `RecordedSignal`s, `confirmedAt`, and optional `pageHtml` (best-effort snapshot for offline selector validation/ORDER-config generation). `ReplayResult` is the terminal result (`success`, `sessionExpired`, `stepFailed`) with `failedStepId`, `failureReason`, `finalUrl`, `finalHtml`, `completedSteps`. `ReplayProgress` streams `navigating`, `tapping`, `done` per step.

Sources: [models.dart](zikzak_inappwebview/lib/src/session_recipe/models.dart#L7-L128), [models.dart](zikzak_inappwebview/lib/src/session_recipe/models.dart#L130-L197), [models.dart](zikzak_inappwebview/lib/src/session_recipe/models.dart#L199-L380), [models.dart](zikzak_inappwebview/lib/src/session_recipe/models.dart#L432-L535)

| Entity | Role | Key fields |
|---|---|---|
| `SessionRecipe` | Declarative flow definition | `id`, `entryUrl`, `steps`, `loggedOutUrlPatterns`, `loggedOutSelectors`, `version` |
| `RecipeStepDefinition` | Per-step settings | `id`, `instruction`, `captureTap`, `signalPatterns`, `waitForNetworkIdle` |
| `RecipeRecording` | Recorded trace | `recipeId`, `recipeVersion`, `siteHost`, `steps`, `session`, `complete` |
| `RecordedStep` | One captured step | `stepId`, `visitedUrls`, `tapTarget`, `signals`, `confirmedAt`, `pageHtml` |
| `SessionSnapshot` / `CookieEntry` | Cookie capture | filtered cookies, `capturedAt` |
| `ReplayResult` / `ReplayProgress` | Terminal + streamed outcome | `status`, `failureReason`, `completedSteps`, `finalUrl`, `finalHtml` |

Sources: [models.dart](zikzak_inappwebview/lib/src/session_recipe/models.dart#L7-L128), [models.dart](zikzak_inappwebview/lib/src/session_recipe/models.dart#L130-L197), [models.dart](zikzak_inappwebview/lib/src/session_recipe/models.dart#L199-L380)

## RecipeRecorder: Step Machine and Capture

`RecipeRecorder` drives recording of one `SessionRecipe` against one WebView. It owns an internal `NavigationTracker` and slices its entries per step. Taps are only captured when `currentStep.captureTap` is true; identical tap payloads within **1500ms** are suppressed (double-click or touchend/click double-fire). Each step keeps the **latest tap** (`latest wins`). Network signals are matched against the current step's `signalPatterns` via case-insensitive substring; the first match is recorded and `statusCode` is backfilled on the matching response. `confirmCurrentStep` stamps `confirmedAt`, snapshots page HTML (best-effort), advances, and auto-finishes on the last step. `redoCurrentStep` discards the current step and resets the dedup timer. `finish` snapshots cookies via `CookieManager`, filtered to the site host's domain tree, and marks the recording complete.

Sources: [recipe_recorder.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_recorder.dart#L73-L169), [recipe_recorder.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_recorder.dart#L207-L320), [recipe_recorder.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_recorder.dart#L322-L393)

| Capture path | Gate | Behavior |
|---|---|---|
| Tap | `currentStep.captureTap` | Builds `TapTarget`; dedups identical taps within 1500ms |
| Network signal | `signalPatterns` | First case-insensitive substring match recorded |
| URL cycle | Internal `NavigationTracker` | Appended to `visitedUrls` when changed |
| Page HTML | `confirmCurrentStep` | `controller.getHtml()` best-effort |
| Cookies | `finish` | Filtered by `cookieAppliesToHost` |

Sources: [recipe_recorder.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_recorder.dart#L207-L287), [recipe_recorder.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_recorder.dart#L322-L384)

### Tap Listener and Selector Ranking

The tap listener `UserScript` is injected at `AT_DOCUMENT_START` in all frames while recording. It installs a capture-phase `click` listener, resolves the actionable ancestor (`a`, `button`, `[role=button]`, `input`, else the target itself), builds a ranked selector-candidate list, and reports `{ selectorCandidates, xpath, textContent, tagName, pageUrl }` through `__zikzakRecipeTap__`. **Synthetic events** (`event.isTrusted === false`) are ignored, so dialogue-dismisser or replayer `.click()` calls are not recorded. Events before Dart registration are buffered (max 200) and flushed on `window.__zikzakRecipeTap__.ready()`.

Sources: [tap_listener_js.dart](zikzak_inappwebview/lib/src/session_recipe/tap_listener_js.dart#L1-L30), [tap_listener_js.dart](zikzak_inappwebview/lib/src/session_recipe/tap_listener_js.dart#L32-L72)

Selector candidates are ordered **most-stable first**: stable `#id` → anchor `href` variants → `data-testid`/`data-test`/other `data-*` → `tag.cls1.cls2` with hashed/utility classes filtered → positional `nth-of-type` path (max 3 levels). `SelectorCandidateRules` in Dart mirrors the JS rules and is unit-testable. In-page `validateAndOrder` keeps only selectors that resolve, promotes unique matches, and demotes broken ones.

Sources: [selector_candidate_rules.dart](zikzak_inappwebview/lib/src/session_recipe/selector_candidate_rules.dart#L1-L35), [tap_listener_js.dart](zikzak_inappwebview/lib/src/session_recipe/tap_listener_js.dart#L74-L220)

| Rank | Candidate | Filter |
|---|---|---|
| 1 | `#id` | skipped if `looksAutoGeneratedId` (UUID, long digits, long hex) |
| 2 | `a[href=...]`, `a[href^=...]` | anchors only |
| 3 | `[data-testid=...]`, `[data-test=...]`, `[data-*=...]` | `data-testid`/`data-test` first |
| 4 | `tag.cls1.cls2` | utility/hashed classes removed |
| 5 | positional `nth-of-type` path | limited to `kMaxPositionalPathLevels` (3) |

Sources: [selector_candidate_rules.dart](zikzak_inappwebview/lib/src/session_recipe/selector_candidate_rules.dart#L21-L140), [tap_listener_js.dart](zikzak_inappwebview/lib/src/session_recipe/tap_listener_js.dart#L120-L220)

## RecipeReplayer: Bounded, Non-Throw Replay

`RecipeReplayer` restores recorded cookies **before** the first `loadUrl`, then executes each recorded step in order. It follows the **recording's** steps, not the recipe definition, so recordings against older recipe versions still replay; the recipe definition only contributes per-step settings (`captureTap`, `waitForNetworkIdle`) looked up by step id. Entry URL selection is deliberate:

- Step 0 always starts from `recipe.entryUrl`.
- Tap steps navigate to `tapTarget.pageUrl` (the page the tap happened on), not the post-tap destination.
- Non-tap steps use the first recorded `visitedUrls`, else current URL / recipe entry.

Each step waits for load bounded by `stepTimeout`, optionally waits `networkIdleQuiet` when `waitForNetworkIdle`, checks session expiry after navigation, dispatches the recorded tap (polling up to `stepTimeout`), then re-checks session expiry. Expected failures are returned as `ReplayResult`, never thrown. `untilStepId` stops replay after that step completes; unknown ids fail fast with `unknown-step` before any WebView interaction.

Sources: [recipe_replayer.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_replayer.dart#L35-L96), [recipe_replayer.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_replayer.dart#L115-L285)

| Outcome | Trigger | Result fields |
|---|---|---|
| `success` | All steps (or `untilStepId`) completed | `finalUrl`, `finalHtml`, `completedSteps` |
| `sessionExpired` | Logged-out URL pattern or selector matched | `failedStepId`, `failureReason: 'session-expired'` |
| `stepFailed` | Navigation timeout, tap no-match, unknown stop step | `failedStepId`, `failureReason` (`navigation-timeout`, `no-selector-matched`, `unknown-step`) |

Sources: [recipe_replayer.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_replayer.dart#L159-L286), [models.dart](zikzak_inappwebview/lib/src/session_recipe/models.dart#L432-L488)

### ReplayDriver Seam and Testability

Every WebView/cookie interaction goes through `ReplayDriver`, so replay logic is unit-testable without a WebView. The default `InAppWebViewReplayDriver` wraps a real `InAppWebViewController`: `restoreCookies` is best-effort per cookie, `waitForLoad` polls `isLoading()` every 100ms after a 150ms grace period, and `getHtml`/`getUrl` are safe. `RecipeReplayer.replayWithDriver` is the driver-only entry point used by tests. The test fake `FakeReplayDriver` records an ordered call log and is fully configurable (URLs after Nth load, failure injection, JS evaluator), which is how the replayer contract is verified without a native runtime.

Sources: [recipe_replayer.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_replayer.dart#L14-L96), [recipe_replayer_test.dart](zikzak_inappwebview/test/session_recipe/recipe_replayer_test.dart#L7-L125)

### Tap Dispatch and Session-Expiry Detection

Tap dispatch is **wait-for-selector** via bounded polling: `resolveAndClickJs` only clicks when it finds the target, so polling is side-effect free until the element appears. Resolution is text-aware:

1. For each candidate selector in order, prefer candidates whose resolved element contains the recorded text.
2. Fall back to the first candidate that matches anything.
3. Fall back to XPath if provided.
4. Fall back to a normalized `textContent` match among actionable elements (`a, button, [role=button], input`).
5. Otherwise return `matched: false`.

Session expiry is checked after navigation and after taps via URL glob patterns (`*`, `?`) and/or selector presence. `matchesAnySelectorJs` returns `true` when any selector matches.

Sources: [recipe_replayer.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_replayer.dart#L302-L354), [replay_click_js.dart](zikzak_inappwebview/lib/src/session_recipe/replay_click_js.dart#L1-L108), [recipe_replayer.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_replayer.dart#L372-L391)

| Resolution order | Strategy |
|---|---|
| 1 | Candidate selector + recorded text contains match |
| 2 | First candidate that matches anything |
| 3 | XPath (if present) |
| 4 | Normalized `textContent` among actionable elements |
| 5 | `matched: false` |

Sources: [replay_click_js.dart](zikzak_inappwebview/lib/src/session_recipe/replay_click_js.dart#L1-L80)

## Module Ports and Consent/Redaction Boundary

The module package declares higher-level ports that are distinct from the core `session_recipe` models. `NavigationTrackerPort` exposes `recordNavigation`, `entries`, `hasCycle`, `reset` with `NavigationEntry` (url, timestamp, title, isRedirect). `RecipePort` exposes `startRecording({name, consentGranted})`, `stopRecording`, `replay(recipe)` as a `Stream<ReplayStatus>`, and `isRecording`. The port contract states recording requires **explicit consent** and replay executes the captured flow headlessly; recorded traces **never contain user credentials** (redaction is always applied, regardless of consent state). Credential-bearing steps require explicit confirmation (risk annotation).

Sources: [navigation_tracker_port.dart](zikzak_inappwebview_module/lib/src/ports/navigation_tracker_port.dart#L1-L38), [recipe_port.dart](zikzak_inappwebview_module/lib/src/ports/recipe_port.dart#L50-L78)

| Concern | Core `session_recipe` | Module port |
|---|---|---|
| Model | `SessionRecipe`, `RecipeRecording`, `ReplayResult` | `Recipe`, `RecipeStep`, `ReplayStatus` |
| Recording gate | Caller-driven `RecipeRecorder` | `consentGranted` required |
| Redaction | Not in core recipe models | Always applied by contract |
| Replay output | `ReplayResult` + `ReplayProgress` callback | `Stream<ReplayStatus>` |

Sources: [models.dart](zikzak_inappwebview/lib/src/session_recipe/models.dart#L7-L128), [recipe_port.dart](zikzak_inappwebview_module/lib/src/ports/recipe_port.dart#L50-L78)

## Testing and Verification Map

The feature is verified at two levels:

- **Pure-Dart unit tests** (no WebView): `NavigationTracker` (dedup, triggers, frame filtering, JS payload), `RecipeRecorder` (tap dedup, `captureTap` gating, step advance, HTML snapshot), `RecipeReplayer` (cookie restore order, navigation URL selection, progress events, timeout/no-selector/session-expiry, `untilStepId`), and model JSON round-trips.
- **Fake-driven replay**: `FakeReplayDriver` logs `restoreCookies`, `loadUrl:<url>`, `waitForLoad`, `evaluateJavascript` so assertions can pin exact order and URLs without native calls.

Sources: [navigation_tracker_test.dart](zikzak_inappwebview/test/navigation_tracker/navigation_tracker_test.dart#L20-L200), [recipe_recorder_test.dart](zikzak_inappwebview/test/session_recipe/recipe_recorder_test.dart#L33-L101), [recipe_replayer_test.dart](zikzak_inappwebview/test/session_recipe/recipe_replayer_test.dart#L7-L125), [models_test.dart](zikzak_inappwebview/test/session_recipe/models_test.dart#L7-L376)

| Test file | Focus |
|---|---|
| `navigation_tracker_test.dart` | Dedup, triggers, frame filter, JS payload |
| `recipe_recorder_test.dart` | Tap dedup, `captureTap` gate, partial recording |
| `recipe_replayer_test.dart` | Cookie order, URL selection, progress, failures, `untilStepId` |
| `models_test.dart` | JSON round-trip for recipes/recordings/results |

Sources: [navigation_tracker_test.dart](zikzak_inappwebview/test/navigation_tracker/navigation_tracker_test.dart#L31-L200), [recipe_recorder_test.dart](zikzak_inappwebview/test/session_recipe/recipe_recorder_test.dart#L33-L101), [recipe_replayer_test.dart](zikzak_inappwebview/test/session_recipe/recipe_replayer_test.dart#L127-L422), [models_test.dart](zikzak_inappwebview/test/session_recipe/models_test.dart#L7-L376)

## Related Pages

- For the controller facade that hosts navigation/JavaScript/cookies/settings used by the tracker and replayer, see [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings).
- For network signal capture and redaction that the recorder taps into, see [Network Capture, Interception, and Secret Redaction](27-network-capture-interception-and-secret-redaction).
- For the module package’s pool/VCR/agent-tool surfaces and the consent/redaction boundary, see [WebView Pool, VCR Cassettes, and Agent Tool Surfaces in the Module Package](30-webview-pool-vcr-cassettes-and-agent-tool-surfaces-in-the-module-package).
- For the rule engine that can drive synthetic clicks (which the tap listener deliberately ignores), see [Dialogue Dismisser Rule Engine](29-dialogue-dismisser-rule-engine).