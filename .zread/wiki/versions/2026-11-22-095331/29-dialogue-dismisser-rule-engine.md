The Dialogue Dismisser is a **content-aware overlay removal engine** that lives in the plugin core as a self-contained, dependency-injected feature module. Its contract is deliberately narrow: remove a `position: fixed`/`sticky` element **only when that element's own visible text matches the keyword patterns of an enabled preset**. Everything else on the page — price banners, sticky nav bars, chat widgets, campaign strips — is left untouched. That single constraint is what separates it from the brute-force `dismissDialogues` setting, and it is the reason the two coexist rather than one replacing the other.

This page documents the rule engine at the implementation level: the Dart-side classification rules, the JavaScript mirror that actually runs in the page, the candidate-gathering and safety gates that decide *what* may be removed, the `maybeCreate → mergeUserScripts → attach` wiring convention it shares with the other optional feature modules, and — critically — the fact that it is **implemented, tested, and intentionally not wired to any setting**.

Sources: [dialogue_dismisser.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismisser.dart#L13-L28), [dialogue_dismiss_rules.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismiss_rules.dart#L19-L23), [adr-001-dismiss-dialogues-vs-dialogue-dismisser.md](specs/002-dismiss-dialogues/adr-001-dismiss-dialogues-vs-dialogue-dismisser.md#L34-L46)

## Two Engines, One Word: Where the Dismisser Sits

"Dialogue dismissal" in this repository means two different things, and conflating them is the single most common misreading of the codebase. The shipped, spec-traceable behavior is an **inline brute-force removal**: when `InAppWebViewSettings.dismissDialogues` is `true`, both `InAppWebView` and `HeadlessInAppWebView` inject a JS snippet on `onLoadStop` that walks `document.querySelectorAll('*')`, deletes every element whose computed `position` is `fixed` or `sticky`, resets `overflow`/`margin` on `html` and `body`, and retries three times with an 800 ms gap. The second thing is the **Dialogue Dismisser** — the subject of this page — which is content-aware, preset-driven, shadow-DOM aware, MutationObserver-driven, and reports each dismissal back to Dart. ADR-001 records the decision to keep both and to *not* wire the dismisser behind the existing boolean, because doing so would violate the spec's "removes all fixed/sticky overlays" acceptance criterion SC-002.

```mermaid
flowchart TB
  subgraph Spec002["Spec 002 — shipped contract"]
    SET["InAppWebViewSettings.dismissDialogues<br/>default false"]
    LEG["legacyDismissDialoguesJs()<br/>remove EVERY fixed/sticky el"]
    SET -->|onLoadStop, 3x @ 800ms| LEG
  end
  subgraph Dismisser["Dialogue Dismisser — this page"]
    PRE["DialogueDismissPreset set"]
    MC["DialogueDismisser.maybeCreate"]
    US["UserScript @ AT_DOCUMENT_START<br/>forMainFrameOnly: true"]
    JS["dialogue_dismisser_js.dart<br/>scan + classify + remove"]
    H["__zikzakDialogueDismissed__<br/>JS handler"]
    D["DialogueDismissal records"]
    PRE --> MC --> US --> JS --> H --> D
  end
  MC -.->|"never called from<br/>InAppWebView / Headless"| W["Intentionally unwired<br/>(ADR-001)"]
```

The wiring surface is intentionally identical to `NetworkCaptureManager` and `NavigationTracker`, so promoting the dismisser to a first-class feature later requires no architectural change — only a call site and a new acceptance criterion. The legacy seam, by contrast, was extracted into a testable function (`legacyDismissDialoguesJs`, `shouldDismissDialogues`, `runLegacyDismissDialogues`) precisely so its brute-force behavior can be characterized and cannot drift silently.

Sources: [dismiss_dialogues_legacy.dart](zikzak_inappwebview/lib/src/in_app_webview/dismiss_dialogues_legacy.dart#L7-L66), [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L336-L342), [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L402-L437), [adr-001-dismiss-dialogues-vs-dialogue-dismisser.md](specs/002-dismiss-dialogues/adr-001-dismiss-dialogues-vs-dialogue-dismisser.md#L15-L46)

## The Rule Engine: Four Presets, One Classifier

`DialogueDismissRules` is a pure-Dart, static-only class that holds the keyword patterns and the classification logic. Keeping it in Dart rather than only in JavaScript is a testability decision: the rules are unit-tested directly, and the JS template is generated *from* them so the two implementations cannot diverge in intent. Five enum values exist, but only four are concrete — `all` is a **meta-preset** meaning the union of the four, explicitly not the legacy brute-force behavior.

| Preset | Matches (normalized text) | Representative keywords |
|---|---|---|
| `cookieConsent` | Cookie / çerez banners | `cookie`, `çerez`, `cerez` |
| `gdpr` | Consent, KVKK, privacy dialogs | `consent`, `gdpr`, `kvkk`, `privacy`, `gizlilik`, `kişisel veri`, `accept all`, `kabul et`, `tercihler` |
| `inAppDownload` | "Get the app" nudges | `download.{0,20}app`, `app store`, `google play`, `uygulama`, `\bindir\b`, `open in.{0,20}app`, `uygulamada aç` |
| `newsletter` | Subscribe prompts | `newsletter`, `subscribe`, `e-bülten`, `bülten` |
| `all` | Meta — expands to all four | — |

Classification order is fixed and significant: `concretePresets` is `[cookieConsent, gdpr, inAppDownload, newsletter]`, and `classify` returns the **first** matching enabled preset. A candidate whose text matches no enabled preset returns `null`, which the caller must interpret as "leave this element alone" — that `null` is the entire safety mechanism. `expandPresets` is what turns `{all}` into the concrete set, and it is applied consistently in Dart (`classify`), in the builder (`buildDialogueDismisserJs`), and implicitly in JS via the serialized pattern map.

Normalization is **Turkish-aware**, which is not cosmetic: Dart's default lowercasing maps `I` to `ı`-less `i` in ways that break keyword matching for Turkish consent text. `normalizeText` pre-maps `İ → i` and `I → ı` before calling `toLowerCase()`, then collapses whitespace and trims. The JS side mirrors this exactly with two `replace` calls before `toLowerCase()`. The practical payoff is visible in the test suite: `Uygulamayı İndir` normalizes to `uygulamayı indir` and matches `inAppDownload`, while `IZIN` becomes `ızın` rather than a false `izin`.

Sources: [dialogue_dismiss_rules.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismiss_rules.dart#L7-L128), [dialogue_dismisser_js.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismisser_js.dart#L132-L171), [dialogue_dismisser_test.dart](zikzak_inappwebview/test/dialogue_dismisser/dialogue_dismisser_test.dart#L5-L22)

## Script Generation: One Template, Injected Patterns

`buildDialogueDismisserJs(presets)` is a thin serializer. It expands the preset set, builds a `Map<String, List<String>>` of only the **enabled** concrete presets, `jsonEncode`s it, and substitutes it into the single `__PRESET_PATTERNS__` placeholder in `dialogueDismisserJsTemplate`. Disabled presets never appear in the emitted source — a property the tests assert directly (`isNot(contains('"gdpr"'))`). There are no other placeholders left: earlier revisions carried `__REJECT_PATTERNS__` and `__CLOSE_PATTERNS__` for click-based dismissal, and the test suite now guards that those are gone, because dismissal is removal-only.

The template itself is a single IIFE guarded by `window.__zikzakDialogueDismisserInstalled__`, so re-injection is idempotent. Its tunable constants encode hard-won operational limits:

| Constant | Value | Purpose |
|---|---|---|
| `MAX_QUEUE_SIZE` | 100 | Cap on in-page pre-registration event buffer |
| `MAX_DISMISSALS` | 25 | Total removals per page load; SPA re-mounts burn budget, hence headroom |
| `MAX_SNIPPET_LENGTH` | 120 | Reported snippet truncation |
| `MAX_TEXT_LENGTH` | 4000 | Per-candidate text budget |
| `MIN_Z_INDEX` | 10 | Reject clearly in-page z-index; missing/auto is accepted |
| `MIN_AREA_RATIO` | 0.08 | Overlay-positioned candidates must cover ≥8% of viewport |
| `MAX_REMOVE_AREA_RATIO` | 0.95 | App-shell guard: non-strong main-DOM elements ≥95% viewport are never removed |
| `MIN_DESCEND_VIEWPORT_RATIO` | 0.015 | Floor for surgical descent, measured against the **viewport**, not the parent |

Sources: [dialogue_dismisser_js.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismisser_js.dart#L22-L53), [dialogue_dismisser_test.dart](zikzak_inappwebview/test/dialogue_dismisser/dialogue_dismisser_test.dart#L214-L257)

## Candidate Detection: Three Tiers and a Dedupe Pass

`gatherCandidates()` builds a list of `{ el, strong, overlay }` records from three sources, then dedupes. The two booleans are not redundant — they gate different downstream decisions, and `canRemove` treats them as an always-removable pair while subjecting everything else to a size cap.

1. **Strong selectors** — 20 hardcoded matches including `#onetrust-consent-sdk`, `#onetrust-banner-sdk`, `.qc-cmp2-container`, `#cookiebot`, `#CybotCookiebotDialog`, plus attribute-contains selectors for `cookie-consent`, `smart-banner`, `gizlilik`, `privacy`, `popup`, `banner`, `modal`. Every `querySelectorAll` hit is pushed with `strong: true`.
2. **ARIA dialog roles** — `[role="dialog"], [aria-modal="true"]`, also `strong: true`.
3. **Full-body sweep** — every element is tested for `hasConsentName(el)` (id/class against `CONSENT_NAME_RE`, or a tag name matching `efilli|onetrust|cookiebot|didomi|consentmanager`) and `isOverlayPositioned(el)` (computed `position` of `fixed`/`sticky`, area ≥ 8% of viewport, z-index not clearly in-page).

The **nested-candidate dedupe** is an O(n²) pass that keeps only the deepest candidates: if candidate A contains candidate B, A is dropped. This exists because a sticky header containing an app-download nudge would otherwise be removed wholesale, taking the search bar and nav with it.

Text collection is shadow-inclusive and budget-bounded. `collectText` recurses to depth 10, caps output at 200 fragments, and **skips `SCRIPT`/`STYLE`/`NOSCRIPT` subtrees entirely** — a documented fix for two real failures: CMP web components (Efilli) placing 60K+ of CSS at the top of their shadow root, and a script-source string (`uygulamayıIndir` inside a searchbox JS object) false-matching `inAppDownload` and removing a header. Only `nodeType === 3` (text) is collected; traversal accepts `1` (element) and `11` (shadow root).

Sources: [dialogue_dismisser_js.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismisser_js.dart#L55-L78), [dialogue_dismisser_js.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_disser_js.dart#L182-L205), [dialogue_dismisser_js.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismisser_js.dart#L214-L325)

## Removal: Descent, Shell Guard, and Scroll Restoration

`dismissCandidate(candidate, preset, text)` is where the "surgical vs. wholesale" distinction becomes concrete. For a **strong** candidate (a named CMP container or ARIA dialog), the element is removed **as a whole** — descending into a consent host's shadow root only guts inner fragments and leaves the banner shell behind. For a regular overlay, `descendToMatched` walks *down* up to 10 levels, crossing shadow roots, choosing the first child that still classifies as a dialogue **and** covers ≥1.5% of the **viewport**. The viewport-relative floor (rather than a parent-relative one) is what prevents a full-app fixed shell from swallowing the whole page: a consent banner occupying ~20% of a 100%-height shell still descends correctly, but a bare text span does not. Descent stops early when the next node is itself consent-named, because that node *is* the popup.

Two guards follow. The **app-shell guard** refuses to remove a non-strong main-DOM element covering ≥95% of the viewport — checking `getRootNode() !== document` to exempt shadow-internal backdrops, which live inside an already-strong host. Then `canRemove` applies the size cap only to candidates that are neither `strong` nor `overlay`. If both pass, `removeElement` calls `parentNode.removeChild`, explicitly refusing `document.body` and `document.documentElement`, and `restoreScroll` clears `overflow` and `margin` on both `html` and `body` — the same reset the legacy path performs.

Dismissal is **removal-only by design**. The source comment is explicit: accept/close/reject buttons are not clicked because sites vary too much in event handling, and direct removal is the reliable way to keep the page usable for the record/replay flow. The one place this leaks into an adjacent subsystem is the recipe tap listener, which guards `event.isTrusted === false` precisely so synthetic dispatches from the dismisser (or the replayer) are not recorded as user taps. Note that `DialogueDismissal.method` still documents a `clicked` value that the current script never emits — a residual from the click-based design.

Sources: [dialogue_dismisser_js.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismisser_js.dart#L329-L451), [dialogue_dismissal.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismissal.dart#L6-L11), [tap_listener_js.dart](zikzak_inappwebview/lib/src/session_recipe/tap_listener_js.dart#L301-L305)

## Scheduling, Late Content, and the Ready Handshake

Consent banners are frequently injected *after* DOMContentLoaded, so the script runs a multi-phase schedule rather than a single pass. `kickoff` scans immediately, then at 500 ms, 1500 ms, and 3000 ms, installs a `MutationObserver`, and — mirroring the legacy `onLoadStop` timing — adds a further `400/1600/3200` ms triple either immediately (if `readyState === 'complete'`) or on the `load` event. The observer watches `document.documentElement` with `childList` and `subtree`, schedules on **any** element insertion (the CMP wrapper div usually has no consent name; the named nodes are deeper), and disconnects once `MAX_DISMISSALS` is hit. `scheduleScan` debounces all of this to one scan per 300 ms, so a chatty DOM costs one extra pass rather than N.

The `processed` list is an array of element references with two deliberate properties. Elements with **no extractable text** are never marked processed, so late shadow content and CMP hydration get re-evaluated. Unmatched elements are likewise left unmarked, so asynchronously-rendered consent text is classified once it appears. Detached nodes are purged at the top of every `scan` via an `isConnected` filter, which handles SPA frameworks that re-append the *same* node reference — otherwise such a node would be skipped forever.

The **ready handshake** solves the registration race. The script may fire before Dart has registered its handler, so `report` optimistically sends *and* always queues (up to 100), and `window.__zikzakDialogueDismisser__.ready()` sets `dartReady`, drains the queue, and returns the flushed count. Dart triggers this from `DialogueDismisser.attach`, which registers the handler and then evaluates that exact expression, swallowing failures because the page may not exist yet or navigation may have aborted. The JS bridge is located defensively through `window.zikzak_inappwebview.callHandler` inside a `try/catch` — the renamed fork global documented in the migration notes.

Sources: [dialogue_dismisser_js.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismisser_js.dart#L80-L130), [dialogue_dismisser_js.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismisser_js.dart#L453-L552), [dialogue_dismisser.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismisser.dart#L85-L132)

## The Dart-Side Lifecycle and Wiring Convention

`DialogueDismisser` is a small class with a private constructor and four static entry points. Its doc comment names the architectural template it follows — `NavigationTracker` — and the parallel is exact: `maybeCreate` builds the object (returning `null` when there is nothing to do), `mergeUserScripts` composes caller scripts with the feature script, `buildUserScript` produces the injectable unit, and `attach` wires the JS bridge.

| Member | Contract |
|---|---|
| `maybeCreate({presets, onDismissal})` | Returns `null` when `presets.isEmpty`; otherwise wraps the set in `UnmodifiableListView` |
| `mergeUserScripts(userScripts, dismisser)` | `null`-safe passthrough; appends the dismisser script **last**, preserving caller identity |
| `buildUserScript()` | `groupName: 'zikzakDialogueDismisser'`, `AT_DOCUMENT_START`, `forMainFrameOnly: true` |
| `attach(controller)` | Registers `__zikzakDialogueDismissed__`, then flushes the in-page queue |
| `detach()` | Removes the handler, clears the controller reference |
| `handleJsPayload(payload)` | Public — parses a `DialogueDismissal`, appends it, invokes the callback. Testable with no WebView |
| `dismissals` | Unmodifiable view of everything reported so far |

`forMainFrameOnly: true` is a correctness decision rather than a convention: consent popups live in the main frame, so sub-frame injection would only add risk. `handleJsPayload` being public is what allows the entire Dart half of the engine to be tested without a platform view — the tests construct a dismisser, feed it a literal payload map, and assert both the callback fan-out and the `toJson`/`fromJson` round-trip.

Because nothing in the widget constructors calls `maybeCreate`, a developer who wants this behavior today must drive the three steps manually — build the dismisser, pass `DialogueDismisser.mergeUserScripts(yourScripts, dismisser)` as `initialUserScripts`, and call `dismisser.attach(controller)` from `onWebViewCreated`. That is the same shape `NetworkCaptureManager` uses internally, which is why the promotion path is cheap. The module-tier port `DialogueDismissPort` already declares the abstract contract (`dismiss(controller) → Future<DismissResult>`) and is exported from `zikzak_inappwebview_module`; the grep gate actively enforces that `DialogueDismissPort` never appears in the plugin core, so the boundary is machine-checked rather than aspirational.

Sources: [dialogue_dismisser.dart](zikzak_inappwebview/lib/src/dialogue_dismisser/dialogue_dismisser.dart#L28-L133), [navigation_tracker.dart](zikzak_inappwebview/lib/src/navigation_tracker/navigation_tracker.dart#L49-L101), [dialogue_dismiss_port.dart](zikzak_inappwebview_module/lib/src/ports/dialogue_dismiss_port.dart#L1-L28), [grep_gate.sh](scripts/grep_gate.sh#L14-L27)

## Test Coverage and the Honest Caveat

The dismisser's tests are **characterization tests, not acceptance tests**, and the repository says so in three separate places. The TDD test list records behaviors `U1`–`U7` as `BASELINE`, explicitly out of the spec-002 acceptance trace, with a "Critical finding" section explaining that `DialogueDismisser` is unwired and its tests therefore cannot cover SC-001..SC-005. The verification audit grades all twelve behaviors `NOT_APPLICABLE` for test-first evidence and records the divergence as an INFO-severity finding. ADR-001 exists specifically so a future audit does not mistake U1–U7 for coverage of the shipped setting.

| ID | What is locked | Mechanism |
|---|---|---|
| U1 | Turkish-aware normalization + whitespace collapse | Direct assertions on `normalizeText` (`İ→i`, `I→ı`, `IZIN → ızın`) |
| U2 | Classification honours the enabled preset set | `classify` returns `null` for disabled presets and non-dialogue text |
| U3 | Only enabled presets are serialized into the JS | String assertions on the emitted source, incl. absence of removed placeholders |
| U4 | `maybeCreate` returns `null` for empty presets | Direct null check |
| U5 | Script is main-frame-only at document start | Asserts `groupName`, `injectionTime`, `forMainFrameOnly` |
| U6 | `mergeUserScripts` composes correctly | Null-caller and non-empty-caller cases, caller identity via `same()` |
| U7 | `handleJsPayload` fans out to the callback | Payload map in, `DialogueDismissal` out, JSON round-trip |

The negative cases are the valuable ones: `Sepette %20 indirim` and `Kargo Bedava` must match **no** preset, which is asserted both per-preset and through `all`. The word-boundary detail matters — `\bindir\b` must not fire inside `indirim`, or every Turkish e-commerce campaign banner would be classified as an app-download nudge and removed. Adjacent coverage includes the legacy seam's own characterization suite (three injections, 800 ms default gap, error swallowing, top-document-only scope with explicit `isNot(contains('iframe'))` assertions) and the integration suite `dismiss_dialogues_test.dart`, which verifies SC-002..SC-005 on iOS Simulator, macOS desktop, and an Android API-26 emulator — all against the *legacy* path, not this engine.

Sources: [dialogue_dismisser_test.dart](zikzak_inappwebview/test/dialogue_dismisser/dialogue_dismisser_test.dart#L24-L351), [test-list.md](specs/002-dismiss-dialogues/tdd/test-list.md#L13-L63), [verification.md](specs/002-dismiss-dialogues/tdd/verification.md#L40-L61), [dismiss_dialogues_legacy_test.dart](zikzak_inappwebview/test/in_app_webview/dismiss_dialogues_legacy_test.dart#L34-L157)

## Where to Go Next

The dismisser is best understood as one of three sibling intelligence modules that share the `maybeCreate → mergeUserScripts → attach` convention; reading its siblings makes the convention obvious. [Navigation Tracking and Session Recipe Record/Replay](28-navigation-tracking-and-session-recipe-record-replay) covers `NavigationTracker` and `RecipeRecorder`, the latter of which must defend against synthetic taps from this engine. [JavaScript Bridge: callHandler Round-Trip, User Scripts, and Web Message Channels](19-javascript-bridge-callhandler-round-trip-user-scripts-and-web-message-channels) documents the `__zikzakDialogueDismissed__` transport and the `window.zikzak_inappwebview` global the dismisser depends on. [WebView Pool, VCR Cassettes, and Agent Tool Surfaces in the Module Package](30-webview-pool-vcr-cassettes-and-agent-tool-surfaces-in-the-module-package) covers `DialogueDismissPort`'s intended home and the planned `webview.dialogue_dismiss` agent tool. For the contrast case, [Content Blockers, Disposable Lifecycle, and Navigation Guards](21-content-blockers-disposable-lifecycle-and-navigation-guards) covers the shipped `dismissDialogues` setting and the spec-002 acceptance trace.