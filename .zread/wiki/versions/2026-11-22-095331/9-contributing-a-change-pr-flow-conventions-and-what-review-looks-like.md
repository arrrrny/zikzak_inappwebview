This page is the operational contract for landing a change in `zikzak_inappwebview`: how a change gets classified, how its branch and commits are named, which gate you must run locally before pushing (because hosted CI is not the real gate here), how the pull request must be shaped so the automated pipeline can carry it, and what the review round actually does to your branch. It deliberately stops at the merge line — release mechanics belong to [Release Pipeline: Version Constants, Publish Ordering, and the Windows Fork Exception](34-release-pipeline-version-constants-publish-ordering-and-the-windows-fork-exception), and the workflow tooling itself is covered in [Spec-Kit Workflow: Specs, Plans, Tasks, TDD Logs, and Bug Folders](35-spec-kit-workflow-specs-plans-tasks-tdd-logs-and-bug-folders).

## The Four Rules That Override Everything Else

Before any mechanical detail: this repository is operated by an agent fleet, and three blocks at the top of `AGENTS.md` are marked non-negotiable in a way that changes what "done" means for a contributor.

**Never merge or close a PR yourself.** Every pull request is reviewed by the **forklift pool** (`arrrrny/forklift`, the local PR-review pipeline), which mints exactly three tasks in order — `PR review <repo>#<n>`, then `Apply review fixes <repo>#<n>`, then `Merge PR <repo>#<n>`. That chain is the only sanctioned path from "PR opened" to "PR merged". A hand merge is not merely discouraged: the pool's fixes task is killed by its closed-PR guard (`…#<n> is closed — cancelled, no agent started`), and every finding the review posted is dropped with nobody to own it. The pool's board is the source of truth for state, not the PR page.

**Work in a `/tmp` clone, never in `~/Developer`.** Every piece of work on a PR or an issue happens in its own clone under `/tmp` that dies with the task, because a clone left behind in `~/Developer` is indistinguishable from the primary checkout.

**English only, everywhere.** Chat, commit messages, PR descriptions and docs are English only, regardless of locale.

The fourth rule is scoped and easy to misapply: `env -u HTTPS_PROXY` is an *opencode-only* workaround for a proxy alias that injects credentials into pub-touching commands. If `echo "${HTTPS_PROXY:-unset}"` prints `unset`, that section does not apply to you, and baking the unset into scripts, docs or commits is cargo-culting a defect you do not have. `scripts/local_ci.sh` and `scripts/publish.sh` must stay proxy-agnostic.

Sources: [AGENTS.md](AGENTS.md#L39-L107), [AGENTS.md](AGENTS.md#L142-L184)

## Classifying the Change: Bug, Chore, or Feature

Classification is not bureaucratic here — it decides which workflow directory your change is recorded in, which branch prefix it gets, and whether the constitution's TDD gate applies. The `gh-triage` extension fetches open GitHub issues, classifies each one as **bug**, **feature**, or **chore**, labels it, and routes it: bugs to the bug workflow (`bug.fetch` → `bug.assess` → `bug.fix` → `bug.pr`), chores to the chore workflow (`chore.fetch` → `chore.assess` → `chore.implement` → `chore.pr`), and features to the core `speckit.specify` command. A **chore** is explicitly defined as maintenance work that is neither a bug nor a feature: refactors, dependency bumps, asset swaps, config cleanups, tooling changes.

The routing table, with the record directory and branch prefix each route produces:

| Class | Definition | Record directory | Branch prefix | Config source |
| --- | --- | --- | --- | --- |
| **Bug** | Something broken; needs reproduction and a fix | `.specify/bugs/<slug>/` | `fix/` | `branch_prefix: "fix"` |
| **Chore** | Maintenance: refactors, dependency bumps, tooling, config | `.specify/chores/<slug>/` | `chore/` | `branch_prefix: "chore"` |
| **Feature** | New user-facing capability | `specs/<NNN>-<slug>/` | spec-kit generated (`<NNN>-<slug>` or configured prefix) | `git-config.yml` |

Two configuration details are worth knowing before you assume the tooling did something. `auto_create_issue` is `false` for bugs but `true` for chores — and the chore config carries the warning that this must be kept `false` when driving chores through `gh-triage`, because `chore.fetch` loads issues that already exist on GitHub and an extra one would be a duplicate. The bug workflow's TDD path is the interesting one: `bug.fix` pins the bug directory as the active TDD feature by writing `.specify/feature.json`, plans tests, drives red→green through `tdd.run`, and logs evidence in `BUG_DIR/tdd/cycle-log.md`.

Sources: [gh-triage triage skill](.agents/skills/speckit-gh-triage-triage/SKILL.md#L10-L40), [bug-config.yml](.specify/extensions/bug/bug-config.yml#L1-L12), [chore-config.yml](.specify/extensions/chore/chore-config.yml#L1-L14), [bug-fix skill](.agents/skills/speckit-bug-fix/SKILL.md#L55-L78)

## The End-to-End Path of a Change

The flow below is what the tooling encodes. Note where the human decision points are versus where the automation takes over — the boundary sits at "PR opened", after which the pool drives review, fixes and merge without further contributor action.

```mermaid
flowchart TD
    A[Issue on GitHub] --> B{gh-triage classifies}
    B -->|bug| C[bug.assess<br/>.specify/bugs/SLUG/assessment.md]
    B -->|chore| D[chore.assess<br/>.specify/chores/SLUG/assessment.md]
    B -->|feature| E[speckit.specify<br/>specs/NNN-slug/]
    C --> F[bug.fix --branch<br/>TDD red then green]
    D --> G[chore.implement --branch]
    E --> H[speckit.plan + tasks + implement]
    F --> I[bug.pr]
    G --> J[chore.pr]
    H --> K[manual PR]
    I --> L[PR opened<br/>Closes #N, allow edits ON]
    J --> L
    K --> L
    L --> M[Pool task 1: PR review]
    M --> N[Pool task 2: Apply review fixes<br/>pushed onto YOUR branch]
    N --> O[Pool task 3: Merge PR<br/>refuses while findings open]
    O --> P[Merge commit on master]
```

The three artifacts you produce as a contributor are the **assessment** (what is wrong and why), the **implement/fix report** (what you changed, in a table, with verification), and the **PR record** (`pr.md`). All three are generated by the workflow commands, not hand-written, and each has a fixed shape: the fix report carries `Slug`, `Fixed`, `Assessment`, `Status: applied | partial | not-applied`, then `Summary`, a `Changes` table, `Verification`, and `Deviations from Assessment`.

Sources: [chore-pr command](.specify/extensions/chore/commands/speckit.chore.pr.md#L49-L97), [bug-pr skill](.agents/skills/speckit-bug-pr/SKILL.md#L50-L99), [bug-fix skill](.agents/skills/speckit-bug-fix/SKILL.md#L100-L140)

## Branch and Commit Conventions

Branch naming is mechanical and visible in the remote's branch list: `fix/<slug>`, `chore/<slug>`, `feat/issue-<N>` or `feat/<NNN>-<slug>`, `docs/<slug>`, `ci/<slug>`. The prefixes come from the extension configs, not from habit — `fix` from `bug-config.yml`, `chore` from `chore-config.yml`, and features from the `branch_prefix` / `branch_numbering: sequential` settings in `git-config.yml`.

Commits follow **Conventional Commits** with a scope that is either package-based or spec-based: `fix(macos)`, `fix(windows)`, `fix(ios)`, `test(macos)`, `chore(release)`, `docs(007)`, `style(headless)`, `ci(linux)`, `fix(#425)`, `fix(438)`. Measured across the last 200 commits, `fix` and its scoped variants dominate (32 bare `fix` plus 16 `fix(macos)`, 6 `fix(windows)`, 6 `fix(ios)`, 4 `fix(linux)`), which reflects the project's actual centre of gravity: most merged work is a scoped platform fix, not a feature.

| Element | Convention | Real examples from history |
| --- | --- | --- |
| Type | `feat`, `fix`, `test`, `refactor`, `docs`, `style`, `chore`, `ci` | `fix(macos): dispatch the GUI initial load through makeInitialLoad` |
| Scope | Package name, platform, spec number, or issue number | `fix(#425)`, `test(001): …`, `docs(specs)` |
| Subject | Imperative, lowercase, no trailing period | `chore: ignore .swiftpm xcuserdata repo-wide` |
| Review-fix commit | `fix: address review comments on #N` | 20+ occurrences; `fix(windows): address review comments on #445` |
| Merge | GitHub merge commit, never squash | `Merge pull request #459 from arrrrny/fix/ios-kvo-idempotent-dispose` |

The review-fix commit message is a convention in its own right, and the good ones are structured rather than one line. The fixes round on #457 wrote a subject plus a bulleted body where each bullet names the finding number it closes and the mechanism it used — for example canonicalizing the passkey JS shim through `scripts/generate_passkeys_shim.sh` (the generated-file contract) and noting that the PR had hand-edited only the macOS copy, which broke the iOS drift test and left iOS without the fix.

Sources: [AGENTS.md](AGENTS.md#L400-L409), [git-config.yml](.specify/extensions/git/git-config.yml#L1-L8), git history `dbc8d4a2`, `13b75a76`

## The Local Gate: What You Must Run Before You Push

This is the section that most changes how a first-time contributor works. **Hosted CI is not the real gate on the private repos**: GitHub Actions is billing-blocked there, so every workflow run ends in roughly three seconds with zero steps executed, and the red check is noise rather than signal. The real gate is `scripts/local_ci.sh`, which does not duplicate the workflow — it parses `.github/workflows/*` at run time, picks the workflow matching the simulated event (default `pull_request`), and executes its jobs and steps in order. Edit the workflow and the local run changes with it; there is no second copy to drift from.

```bash
./scripts/local_ci.sh              # every job of the pull_request workflow
./scripts/local_ci.sh --plan       # print every step that would run, run nothing
./scripts/local_ci.sh --list       # workflows, triggers and jobs in this repo
./scripts/local_ci.sh --job <id>   # one job only
./scripts/local_ci.sh --keep-going # do not stop at the first failure
```

The script is unusually honest about its own limits, printing each one at startup rather than guessing: Linux steps run on the host platform (the step *set* is identical, the platform is not, and `sudo apt-get install` becomes a local presence probe); any step needing `${{ secrets.* }}`, `${{ inputs.* }}`, `${{ vars.* }}`, `${{ steps.* }}` or `${{ github.event.* }}` is **skipped with the reason printed** and never run against a guessed value; `uses:` actions are not executed but toolchain setups become a version assertion against the local tool; `container:` jobs run on the host; and `matrix` is expanded as a cross product with `include`/`exclude` applied the way GitHub does. Local-only checkout state (gitignored or untracked paths that whole-tree commands like `dart analyze .` see) is reported as a LOCAL-ONLY failure unless you pass `--strict`.

Alongside it, three narrower commands cover things the workflow does not:

| Check | Command | What it proves |
| --- | --- | --- |
| Per-package compile + tests | `cd <package> && flutter analyze --no-fatal-infos && flutter test --concurrency=2` | The authoritative gate; run in every package you touched |
| Two-tier boundary | `bash scripts/grep_gate.sh` | No intelligence-layer identifiers remain in the plugin core, and the module never imports `platform_interface` |
| Swift compile | `cd zikzak_inappwebview/example && flutter build ios --release --no-codesign` | The macOS/iOS Dart tests cannot type-check Swift; only a real build does |

Sources: [scripts/local_ci.sh](scripts/local_ci.sh#L1-L51), [AGENTS.md](AGENTS.md#L491-L545), [scripts/grep_gate.sh](scripts/grep_gate.sh#L1-L74), [AGENTS.md](AGENTS.md#L387-L397)

### Why the CI Matrix Is Shaped the Way It Is

Knowing what each job is *for* tells you which local command substitutes for it — and which jobs are quietly covering a gap you cannot see.

| Job | Legs | What it exists to catch |
| --- | --- | --- |
| `analyze` | 8 packages | Errors and warnings fail; style infos are tolerated via `--no-fatal-infos` |
| `test` | 7 packages | Dart behaviour per package |
| `test-web` | 1 (`--platform chrome`) | The web package passes **only** with the Chrome platform |
| `build-ios` | `macos-15` | Compiles iOS Swift, with a toolchain assertion that the runner really is Swift 6 |
| `build-macos` | `macos-15` | The only thing that type-checks the macOS package's Swift sources |
| `build-linux` | `ubuntu-24.04`, `-arm` | Compiles the WPE C++ plugin and runs its native navigation integration test |
| `resolve-floor` | 1 (Flutter 3.50.0) | A minimal consumer actually resolves on the declared Flutter floor |

Three consequences for a contributor. First, **`zikzak_inappwebview_android` and `zikzak_inappwebview_module` are absent from both matrices**, so an Android-only break passes CI silently — verify it locally. Second, the macOS package's tests are **source-contract scans that read the `.swift` files as text**, so they pass on Swift that does not compile; a green macOS test run is evidence about code *shape*, never about compilability. Third, the Swift builds work by generating a `pubspec_overrides.yaml` that points the example app at *this checkout*, and both `build-ios` and `build-macos` then assert from `pubspec.lock` that each package resolved from `source: path` — without that assertion, a typo'd override would leave the job compiling the published package and passing forever.

Sources: [ci.yml](.github/workflows/ci.yml#L91-L159), [ci.yml](.github/workflows/ci.yml#L256-L402), [AGENTS.md](AGENTS.md#L352-L371)

## Writing the Test That Proves It

Only one constitution principle is filled in — the rest of that file is unfilled template — and it is the one marked NON-NEGOTIABLE. Every behaviour change is driven by a test observed failing first, for the right reason, with the failure output recorded in `specs/<feature>/tdd/cycle-log.md`. Test tasks are not optional and are placed before their implementation task. Tests are never weakened, skipped, deleted or filtered out to reach green; when a test and the code disagree, `spec.md` decides which is wrong. Refactoring happens only on a green suite and never changes a test in the same commit as a behaviour change. Test strength is verified rather than assumed, by mutation testing where a tool exists and a deliberate-mutant spot check where it does not.

The conventions that follow from this, and that review will apply:

- Test files are `<name>_test.dart` under the package's `test/`, mirroring `src/`; use `package:flutter_test/flutter_test.dart` and `expect(...)` with matchers.
- **No mocking library.** Use real objects or small hand-written inline fakes (`_InMemoryPort implements SessionPort`). There is no shared test-helper package — each test builds its own miniature.
- Assert observable output from the real class. Many existing tests are compile-time signature probes; new tests should be behavioural, with `zikzak_inappwebview/test/webview_sessions_test.dart` as the active exemplar.
- Never call `DateTime.now()` in production code under test without injecting a clock.
- Cap concurrency at **2** locally (`flutter test --concurrency=2`). `flutter test` has no config-file knob for this — it ignores `dart_test.yaml` entirely — so the flag is the only lever.

Sources: [constitution.md](.specify/memory/constitution.md#L16-L33), [AGENTS.md](AGENTS.md#L387-L397), [AGENTS.md](AGENTS.md#L547-L567)

## Opening the PR: The Template Is the Contract

The pull request template is short, and every line in it is load-bearing:

```markdown
## Summary
<!-- What does this PR change, and why? Link the issue it closes, e.g. Closes #123 -->

## How it was tested
<!-- Commands you ran, CI results, screenshots if relevant -->

## Checklist
- [ ] This PR's Summary carries a `Closes #N` line for every issue it closes
- [ ] "Allow edits by maintainers" is enabled on this PR
- [ ] CI is green on the head branch
```

**"Allow edits by maintainers" is the single most consequential checkbox in this repository.** It sits under the comment box on the PR creation form and is on by default — keep it on. With it, maintainers (and the pool's fixes round) push review fixes directly onto your branch, so the accepted fixes land on your PR and **yours is the PR that ships**. Without it, fixes cannot land on your branch: the PR has to be closed and the change ships through a superseding branch instead. That happened once already, `#434 → #435`, and the rule exists so it does not happen again.

The `Closes #N` line matters for the same automation-shaped reason: the merge stage closes linked issues automatically, and the workflow commands are explicit that you must never claim an issue is closed unless `Closes #<number>` was included *and* the PR was actually opened. Keep one logical change per PR — review precision depends on it — and fix reds on the same branch rather than opening a follow-up.

Sources: [pull_request_template.md](.github/pull_request_template.md#L1-L21), [CONTRIBUTING.md](CONTRIBUTING.md#L5-L19), [bug-pr skill](.agents/skills/speckit-bug-pr/SKILL.md#L94-L99)

## What Review Actually Looks Like

Review here is automated first and human second. Every PR gets an automated review round that posts **inline findings** on the PR, numbered — the fixes-round commit on #457 answers "finding #2" through "finding #5" by number, which tells you findings arrive as an enumerable list attached to specific lines rather than as prose. Because your PR allows maintainer edits, the fixes round then pushes the accepted fixes straight onto your branch and you do not need to do anything. The pipeline (review → fixes → merge) runs automatically once the review round completes, and the merge task **refuses while reviewer findings are still unaddressed**.

The consequence for you is a waiting posture, not a coding one: poll the pool's board until the `Merge PR <repo>#<n>` row reads `done`. A fixes row reading `failed` or `cancelled` means the PR was *not* reviewed-and-fixed — read the row's `errorMessage`, fix the cause, and let the pipeline requeue it.

What the automated review reliably flags, based on what the fixes rounds across `#411`, `#417`, `#418`, `#420`, `#429`, `#432`, `#434`, `#436`, `#439`, `#443`, `#445`, `#448`, `#455` and `#457` actually changed:

| Finding class | What it looks like | What review asked for |
| --- | --- | --- |
| **Silent no-op** | A method answers success while doing nothing, or a print fires and the operation is skipped | Make the failure observable, or make the capability answer honestly |
| **Stale or cached fallback masking a real answer** | `getUrl` returned a cached URL when the native side answered `null` | Return `null`; document the cache as best-effort |
| **Generated file hand-edited** | One of two Swift shim copies edited, breaking the drift test and leaving the other platform without the fix | Edit the generator input and re-render both copies |
| **Capability hint disagreeing with the probe** | `userVerifyingPlatformAuthenticator` hardcoded `true` | Derive it from the live probe |
| **Inverted or approximated wire semantics** | `isForMainFrame` hardcoded `true`, or approximated from an absent `frameId` | Derive from `Page.getFrameTree` |
| **Operation matching nothing** | Cookie deleted under `url.host` while stored dotted, still answering `true` | Read it back, delete under the stored domain |
| **Leftover scaffolding** | A comment framing the PR's own commit as pre-existing drift; stray `.gitignore` and xcuserdata committed | Remove it |
| **Missing changelog** | No `CHANGELOG.md` entry for a shipped behaviour change | Add entries to the affected packages |

Sources: [AGENTS.md](AGENTS.md#L39-L81), [CONTRIBUTING.md](CONTRIBUTING.md#L15-L19), git history `dbc8d4a2`, `f1467b9d`, `13b75a76`, [CHANGELOG.md](CHANGELOG.md#L1-L40)

## Files You Touch Alongside the Code

A behaviour change in this repo is rarely one file. Three obligations sit next to the source edit:

**Changelog, in two places.** `prepare_for_publish.sh` reads the new version's entry from `zikzak_inappwebview/CHANGELOG.md` (the umbrella's) and propagates it into the other package changelogs; the **repo-root `CHANGELOG.md` is a separate hand-curated log the script never reads**. Write the entry into both, and into the affected platform package's `CHANGELOG.md` under `## Unreleased` if the change is not shipping in a release yet. If the umbrella's entry is missing, the script falls back to dumping raw commit subjects into every package changelog — which is how the `6.3.4` entry became the one-line `* fix: address review comments on #406`.

**Generated code, regenerated rather than edited.** The entity and model layer is Zorphy/`json_serializable` output; regenerate with `flutter pub run build_runner build --delete-conflicting-outputs` inside `zikzak_inappwebview_platform_interface`. The passkey JS shim is generated by `scripts/generate_passkeys_shim.sh` into two Swift copies, and editing one copy by hand is exactly the finding class the review caught on #457.

**Platform-appropriate native style.** Dart style comes from each package's `analysis_options.yaml` (`include: package:flutter_lints/flutter.yaml`, with `deprecated_member_use` ignored repo-wide and native platform directories excluded from Dart analysis). Native style follows each platform's norm — Java for Android, Swift with `#if !os(macOS)` guards where an API is iOS-only, C++ for Linux. Dart sources carry **no** per-file Apache headers; do not add them.

Sources: [AGENTS.md](AGENTS.md#L400-L409), [AGENTS.md](AGENTS.md#L444-L451), [analysis_options.yaml](zikzak_inappwebview/analysis_options.yaml#L1-L21), [AGENTS.md](AGENTS.md#L188-L197)

## Where to Draw the Line on Scope

Two structural rules bound what belongs in a given PR, and both are enforced mechanically or architecturally rather than by taste.

The **two-tier split** puts intelligence — pool, VCR/cassettes, capture, recipes, dialogue — in `zikzak_inappwebview_module` behind a port interface. Intelligence-layer identifiers (`WebViewPool`, `CaptureSource`, `CassetteEngine`, `DialogueDismissPort`, `RecipePort`, `NavigationTrackerPort`, `VCRWrapper`, and their snake_case module spellings) must not appear in the plugin core at `zikzak_inappwebview/lib/src`, with a single carve-out for `network_capture_interceptor_js`. The module must never import `zikzak_inappwebview_platform_interface` directly. `bash scripts/grep_gate.sh` must stay green after any core↔module refactor.

The **federated boundary** puts platform-specific code inside its platform package. Adding a setting means touching the entity in `platform_interface`, regenerating, then wiring Android, iOS/macOS and the umbrella controller; adding a platform method means extending the `PlatformXxx` facade, implementing it in each platform package's `dartPluginClass`, and exposing it on the app-facing controller. A new method that only some platforms implement belongs as an `UnimplementedError` default on the others — which is precisely the pattern that let the macOS user-script gap hide in plain sight until review.

Sources: [scripts/grep_gate.sh](scripts/grep_gate.sh#L12-L64), [AGENTS.md](AGENTS.md#L413-L418), [AGENTS.md](AGENTS.md#L465-L473), [CONTRIBUTING.md](CONTRIBUTING.md#L21-L26)

## Pre-Submit Checklist

| Step | Command / action | Fails how |
| --- | --- | --- |
| Test written first and observed red | `flutter test test/<file>_test.dart --plain-name "Behavior name"` | Constitution violation; `cycle-log.md` has no red entry |
| Per-package gate | `cd <package> && flutter analyze --no-fatal-infos && flutter test --concurrency=2` | New **warning** = red build; infos are tolerated |
| Full workflow gate | `./scripts/local_ci.sh` | Exit 1; read the printed skip reasons before blaming the repo |
| Two-tier boundary (if applicable) | `bash scripts/grep_gate.sh` | `FAIL: '<pattern>' found in core` |
| Swift compile (if you touched iOS/macOS) | `flutter build ios --release --no-codesign` in `zikzak_inappwebview/example` | Dart tests would have passed anyway |
| Generated files | Re-run the generator, do not hand-edit | Drift test breaks the other platform |
| Changelog | Entry in umbrella + root + affected package | Silent fallback to raw commit subjects at publish time |
| PR shape | `Closes #N`, allow-edits **on**, one logical change | Fix cannot land on your branch; issue stays open |
| Then wait | Poll the pool board for `Merge PR <repo>#<n>` = `done` | A `failed`/`cancelled` fixes row means it was never reviewed |

Sources: [AGENTS.md](AGENTS.md#L309-L341), [CONTRIBUTING.md](CONTRIBUTING.md#L21-L26), [pull_request_template.md](.github/pull_request_template.md#L16-L21), [AGENTS.md](AGENTS.md#L61-L80)

## Where to Go Next

You now know how a change travels. The natural next reads depend on what your change touches. If it adds or modifies API surface, read [The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration) and [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings) before you edit a facade. If your change is native, read the matching platform page — [Apple Platforms in Swift: WKWebView Divergence Between iOS and macOS](22-apple-platforms-in-swift-wkwebview-divergence-between-ios-and-macos), [Android Implementation: androidx.webkit, ProGuard, and Edge-to-Edge Insets](23-android-implementation-androidx-webkit-proguard-and-edge-to-edge-insets), [Linux over WPE WebKit: Native C++ Layer and Headless WPEPlatform Backend](24-linux-over-wpe-webkit-native-c-layer-and-headless-wpeplatform-backend), or [Windows via the zikzak_webview_windows Fork: WebView2 and the DevTools Protocol](25-windows-via-the-zikzak_webview_windows-fork-webview2-and-the-devtools-protocol) — since each carries divergences that review will check against. To understand the tooling that generated your branch, records and PR body, read [Spec-Kit Workflow: Specs, Plans, Tasks, TDD Logs, and Bug Folders](35-spec-kit-workflow-specs-plans-tasks-tdd-logs-and-bug-folders); for why the local gate matters and how the GYM exercises fit, read [Local CI, Grep Gate, and GYM Exercises](33-local-ci-grep-gate-and-gym-exercises); and for the test conventions in depth, read [Testing Strategy: Behavioral Tests, Hand-Written Fakes, and Concurrency Caps](32-testing-strategy-behavioral-tests-hand-written-fakes-and-concurrency-caps). Before your first PR in a fresh environment, [Bootstrapping a Local Dev Checkout with dependency_overrides](5-bootstrapping-a-local-dev-checkout-with-dependency_overrides) covers the `dependency_overrides` setup that makes the gate meaningful — use overrides rather than `path:` dependencies, since a plain path dependency makes `flutter analyze` emit `invalid_dependency`, a warning, and therefore fatal under the gate.