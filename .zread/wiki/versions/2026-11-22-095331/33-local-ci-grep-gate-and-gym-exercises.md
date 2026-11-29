Hosted CI is not the gate in this repository. GitHub Actions is billing-blocked on the private repos, so every workflow run ends in roughly three seconds with **zero steps executed** — the red check carries no signal. Three local mechanisms replace it: `scripts/local_ci.sh`, which *interprets* the GitHub workflow rather than duplicating it; `scripts/grep_gate.sh`, which mechanically enforces the two-tier core↔module architecture; and the `.gym/` exercise harness, which turns "can this operator actually drive the plugin" into a graded, exit-code-based check. Each answers a different question — *would CI pass*, *is the architecture intact*, and *can the API be wielded* — and all three are runnable on a laptop with no device, no emulator, and no network.

Sources: [local_ci.sh](scripts/local_ci.sh#L1-L12), [grep_gate.sh](scripts/grep_gate.sh#L1-L10), [gym.yaml](zikzak_inappwebview/.gym/gym.yaml#L1-L12)

## The Three Gates and What Each One Proves

The gates are layered by cost and by what a failure implies. A grep-gate failure is an architectural regression. A local-CI failure is a build or test regression. A GYM failure is a *usability* regression — the public API stopped round-tripping the way an operator codes against it.

| Gate | Invocation | Question answered | Failure means | Runtime |
| --- | --- | --- | --- | --- |
| Local CI | `./scripts/local_ci.sh` | Would the GitHub workflow pass? | A job or step in `.github/workflows/*` fails | minutes (full matrix) |
| Grep gate | `bash scripts/grep_gate.sh` | Is the two-tier split intact? | Intelligence-layer code leaked into core, or module touched the platform interface | < 1 s |
| GYM | `dart run .gym/warmup/*.dart`, `flutter test .gym/exercises/*.dart` | Can the plugin be driven through its public API? | The plugin no longer behaves the way its own docs say | seconds |

Sources: [local_ci.sh](scripts/local_ci.sh#L14-L24), [grep_gate.sh](scripts/grep_gate.sh#L1-L12), [AGENTS.md](AGENTS.md#L387-L397)

## Local CI: Interpreting the Workflow Instead of Copying It

The defining design decision in `scripts/local_ci.sh` is that **it does not contain a second copy of the CI gate**. It ships a small YAML subset parser, an expression evaluator, and a step runner, then reads `.github/workflows/*` at run time, selects the workflow whose triggers match the simulated event (default `pull_request`), expands the matrix, and executes the resulting steps in order. Edit the workflow and the local run changes with it; there is nothing to keep in sync. Sources: [local_ci.sh](scripts/local_ci.sh#L8-L12), [local_ci.sh](scripts/local_ci.sh#L1866-L1919)

```mermaid
flowchart TD
    A["./scripts/local_ci.sh --job test"] --> B["workflow_files(): glob .github/workflows/*.yml"]
    B --> C["pick_workflow(files, event=pull_request)"]
    C --> D["parse_workflow(): hand-rolled YAML subset reader"]
    D --> E["expand_matrix(): cross product + include/exclude"]
    E --> F["job_order(): topological sort on needs:"]
    F --> G{"For each step"}
    G --> H{"uses: or run:?"}
    H -->|uses:| I["run_uses(): checkout symlink, no-op note, or TOOLCHAIN ASSERTION"]
    H -->|run:| J["expand ${{ }} against local context"]
    J --> K{"needs GitHub context?"}
    K -->|yes| L["SKIP with the reason printed"]
    K -->|no| M["stream_command(): bash -e -o pipefail -c"]
    M --> N{"exit code"}
    N -->|0| O["✓ ran"]
    N -->|nonzero| P{"all named paths gitignored/untracked?"}
    P -->|yes| Q["LOCAL-ONLY (not a CI failure)"]
    P -->|no| R["✗ FAIL — exit 1"]
```

Sources: [local_ci.sh](scripts/local_ci.sh#L1036-L1078), [local_ci.sh](scripts/local_ci.sh#L1639-L1687), [local_ci.sh](scripts/local_ci.sh#L1701-L1718)

### The CI matrix it reproduces

The workflow declares seven jobs, several with matrices, which is what produces the "21-job" figure used throughout the project's own notes. Only `build-ios` and `build-macos` compile Swift; everything else is pure Dart, which is why a Swift-only break can pass the whole matrix.

| Job | Runner / matrix | What it actually gates |
| --- | --- | --- |
| `build-linux` | `ubuntu-24.04`, `ubuntu-24.04-arm` in a pinned `debian:sid` container | Compiles the WPE plugin, runs native navigation integration test + `ctest` |
| `analyze` | 8 packages | `flutter analyze --no-fatal-infos` — warnings fail, infos do not |
| `test` | 7 packages | `flutter test` per package |
| `test-web` | `ubuntu-latest` | `flutter test --platform chrome` (the web package's only honest run) |
| `resolve-floor` | Flutter 3.50.0 | A minimal external consumer resolves on the **declared** SDK floor |
| `build-ios` | `macos-15` | `flutter build ios --release --no-codesign` — the only iOS Swift type-check |
| `build-macos` | `macos-15` | `flutter build macos --debug` — the only macOS Swift type-check |

Sources: [ci.yml](.github/workflows/ci.yml#L14-L160), [ci.yml](.github/workflows/ci.yml#L289-L337), [ci.yml](.github/workflows/ci.yml#L360-L402)

The two Apple build jobs carry an assertion step that is worth understanding, because it is the repo's answer to a real coverage gap. `InAppWebView.swift` has a two-arm `#if compiler(>=6.0)` override; `macos-14` used to compile the pre-Swift-6 arm until `actions/runner-images` retired every macOS 14 image in November 2026. Rather than silently dropping the arm, CI keeps the code and narrows the matrix to one runner, with a toolchain assertion that fails loudly if a future runner stops compiling the arm it exists for. Sources: [ci.yml](.github/workflows/ci.yml#L268-L318)

### What it refuses to fake

The script's honesty is its most load-bearing property. Anything it cannot reproduce is **printed on startup and at the step**, never guessed:

- **Linux vs. macOS host.** The step *set* is identical, the platform is not. `sudo apt-get install` steps are mapped through `APT_EQUIVALENTS` to a local presence probe — `libsecret-1-dev` becomes a `pkg-config` probe, `build-essential` becomes `cc` — and an unmapped package is a warning, never a silent pass. Sources: [local_ci.sh](scripts/local_ci.sh#L546-L559), [local_ci.sh](scripts/local_ci.sh#L1363-L1389)
- **GitHub context.** Any step referencing `secrets.*`, `inputs.*`, `vars.*`, `steps.*`, `needs.*`, or `github.event.*` is skipped with the reason, because `NO_LOCAL_CONTEXT` names exactly those prefixes. Sources: [local_ci.sh](scripts/local_ci.sh#L361-L365), [local_ci.sh](scripts/local_ci.sh#L1059-L1069)
- **`uses:` actions.** These become a *version assertion against the local tool* via `TOOLCHAIN_ACTIONS` — `subosito/flutter-action@v2` asserts `flutter --version` against the pinned `flutter-version`; a `stable` channel is a pass with a note. Checkout/cache/artifact actions are no-ops; anything else is skipped by name. Sources: [local_ci.sh](scripts/local_ci.sh#L877-L898), [local_ci.sh](scripts/local_ci.sh#L1313-L1359)
- **`container:` jobs** run on the host toolchain with a printed note; **Windows runners** are skipped outright. Sources: [local_ci.sh](scripts/local_ci.sh#L970-L988)
- **Cargo cross targets.** A `cargo … --target <triple>` step is answered against the host: a rustup toolchain carrying *every* target is used through the rustup proxy so `cargo +<toolchain>` keeps working; no carrier means SKIP with `rustup target add <target>` printed; no rust at all is a genuine failure. Sources: [local_ci.sh](scripts/local_ci.sh#L1093-L1159), [local_ci.sh](scripts/local_ci.sh#L1393-L1421)

### LOCAL-ONLY: the failure classifier

The subtlest piece of the runner is its refusal to report a failure that CI could not have. A CI checkout contains only committed files; a dev checkout also contains gitignored and untracked paths that whole-tree commands like `dart analyze .` do see. So on a non-zero exit, `ci_absent_prefixes()` lists those paths (excluding regenerated noise such as `build/`, `.dart_tool/`, `node_modules/`), `failure_paths()` extracts only the paths named on *failure* lines, and `ci_absent_hits()` returns a verdict only when **every** named path lives under such a prefix. One path CI would have, and it is a real failure. `--strict` counts them anyway. Sources: [local_ci.sh](scripts/local_ci.sh#L1486-L1575), [local_ci.sh](scripts/local_ci.sh#L1198-L1209)

### Flag reference

| Flag | Effect |
| --- | --- |
| *(none)* | Run every job of the `pull_request` workflow, in dependency order |
| `--plan` / `--dry-run` | Print every step that would run; execute nothing |
| `--list` | List workflows, triggers, and job ids |
| `--job <id>` | Run one job only (`--job resolve-floor` is the common one) |
| `--event push` | Simulate the push-triggered workflow |
| `--workflow <path>` | Force a specific workflow file |
| `--keep-going` | Do not stop at the first failure |
| `--strict` | Count LOCAL-ONLY failures as failures |
| `--allow-outside-clone` | Permit a step to clone over an existing sibling checkout |
| `-v` | Echo each command before running it |

Sources: [local_ci.sh](scripts/local_ci.sh#L14-L24), [local_ci.sh](scripts/local_ci.sh#L1801-L1835)

Two `--plan` caveats are recorded in the project's own chore logs and are worth expecting rather than debugging: `--plan` does not execute the step that creates `.consumer-probe`, so `resolve-floor` reports `working-directory does not exist` under `--plan` while the real run passes. And a local Flutter that differs from the pinned version is **advisory**, not a failure — the pin lives in the job name so a stale pairing is visible on the checks list. Sources: [implement.md](.specify/chores/454-dependency-upgrades/implement.md#L84-L94), [ci.yml](.github/workflows/ci.yml#L161-L171)

## The Grep Gate: Architecture as a Deterministic Check

`scripts/grep_gate.sh` is 74 lines of bash that make the two-tier split a contract rather than a convention. It runs two independent checks and exits non-zero if either fails. The plugin core at `zikzak_inappwebview/lib/src` must contain none of ten module-tier identifiers, and `zikzak_inappwebview_module/lib` must not name `zikzak_inappwebview_platform_interface` at all.

| Check | Patterns | Carve-out |
| --- | --- | --- |
| Core must not contain intelligence-layer identifiers | `WebViewPool`, `CaptureSource`, `CassetteEngine`, `DialogueDismissPort`, `RecipePort`, `NavigationTrackerPort`, `VCRWrapper`, `webview_pool`, `capture_service`, `cassette_engine` | `network_capture_interceptor_js` — raw capture plumbing is allowed near the WebView |
| Module must not import the platform interface directly | `zikzak_inappwebview_platform_interface` (ripgrep over `zikzak_inappwebview_module/lib`) | none |

Sources: [grep_gate.sh](scripts/grep_gate.sh#L12-L64), [SPLIT_MAP.md](SPLIT_MAP.md#L128-L134)

```mermaid
flowchart LR
    subgraph CORE["zikzak_inappwebview/lib/src — CORE TIER"]
        C1["Widgets, controller facades"]
        C2["Headless API, CookieManager"]
        C3["network_capture_interceptor_js (carve-out)"]
    end
    subgraph MODULE["zikzak_inappwebview_module/lib — MODULE TIER"]
        M1["WebViewPool"]
        M2["CassetteEngine / VCR"]
        M3["DialogueDismissPort, RecipePort"]
    end
    subgraph PI["zikzak_inappwebview_platform_interface"]
        P1["PlatformXxx abstract facades"]
    end
    MODULE -->|"public core API only"| CORE
    MODULE -.->|"GATE FAILS"| PI
    CORE -.->|"GATE FAILS if identifiers appear"| MODULE
```

Sources: [grep_gate.sh](scripts/grep_gate.sh#L29-L33), [grep_gate.sh](scripts/grep_gate.sh#L55-L64), [AGENTS.md](AGENTS.md#L268-L275)

The gate is wired into the contributor contract in three places: it must stay green after any core↔module refactor, it is listed alongside `flutter analyze` and `flutter test` as the verification step for boundary-touching changes, and every chore's `implement.md` records its output as evidence. A sibling of the same class exists inside the Linux package: `zikzak_inappwebview_linux/tool/check_upstream_names.sh` fails if upstream `flutter_inappwebview` identifiers survive in `lib/` or `linux/`, minus an explicit allow-list. Sources: [AGENTS.md](AGENTS.md#L413-L418), [AGENTS.md](AGENTS.md#L465-L471), [implement.md](.specify/chores/454-dependency-upgrades/implement.md#L72-L73), [check_upstream_names.sh](zikzak_inappwebview_linux/tool/check_upstream_names.sh#L1-L14)

## GYM: Warmup Reps, Graded Exercises, and the Gate

The GYM concept arrives in two distinct forms in this repository, and conflating them is the most common source of confusion.

**The spec-kit extension** (`.specify/extensions/gym/`) is a Node-based *operator forging* harness. It defines a two-phase protocol: mandatory warmup reps that "grow reflexes", then graded exercises that prove skill under load, with a gate file that opens only when every rep is grown and every exercise passed. Its runner loads `.mjs` modules exporting `verify(ctx)` and `evaluate(sandbox)`, waits for a `.submitted` marker in the sandbox, and writes `open` or `closed` to `gym/.gate`. It degrades gracefully in three specific ways: no curriculum means the gate is treated as open, a missing Node prints a requirement and exits non-zero, and a thrown `verify`/`evaluate` is recorded as a failure rather than crashing the runner. Sources: [README.md](.specify/extensions/gym/README.md#L1-L56), [README.md](.specify/extensions/gym/README.md#L93-L98), [gym-runner.mjs](.specify/extensions/gym/scripts/gym-runner.mjs#L142-L215)

```mermaid
flowchart TD
    A["gym.sh run"] --> B["loadModules(gym/) → reps with verify()"]
    A --> C["loadModules(exercises/) → exercises with evaluate()"]
    B --> D{"any reps?"}
    D -->|no reps and no exercises| E["write gate=open (graceful)"]
    D -->|yes| F["PHASE 1 — run each verify(ctx)"]
    F --> G{"grown == reps.length?"}
    G -->|no| H["NOT READY — exercises skipped, gate stays closed"]
    G -->|yes| I["PHASE 2 — for each exercise: wait for .submitted (≤ timeout)"]
    I --> J["evaluate(sandbox) → pass?"]
    J --> K{"repsOk AND exOk?"}
    K -->|yes| L["write gym/.gate = open, exit 0"]
    K -->|no| M["write gym/.gate = closed, exit 1"]
```

Sources: [gym-runner.mjs](.specify/extensions/gym/scripts/gym-runner.mjs#L104-L152), [gym-runner.mjs](.specify/extensions/gym/scripts/gym-runner.mjs#L175-L215), [gym.sh](.specify/extensions/gym/scripts/bash/gym.sh#L13-L25)

**The package-level gym** (`zikzak_inappwebview/.gym/`) is what this repo actually runs. It is a `gym.yaml` manifest consumed by the external **miki** GYM runner, deliberately shaped to mirror `zuraffa`'s `.gym/gym.yaml` so the same runner consumes both without code changes. Grading here is plain **exit-code based** — a rep or exercise is a Dart script or a `flutter test` file, and exit 0 means pass. Sources: [gym.yaml](zikzak_inappwebview/.gym/gym.yaml#L1-L13), [analysis_options.yaml](zikzak_inappwebview/.gym/analysis_options.yaml#L1-L9)

| ID | Phase | Command | What it proves |
| --- | --- | --- | --- |
| `01-deps` | warmup | `dart run .gym/warmup/01-deps.dart` | `flutter pub get` resolved a federated graph containing the root package **and** a platform implementation package in `.dart_tool/package_config.json` |
| `02-build` | warmup | `dart run .gym/warmup/02-build.dart` | `dart analyze lib/` reports zero errors (lint-level infos tolerated, errors are not) |
| `03-bridge-smoke` | warmup | `flutter test .gym/warmup/03-bridge-smoke_test.dart` | One JS evaluation round-trips through the public `JavaScriptController` facade |
| `js-bridge-round-trip` | exercise | `flutter test .gym/exercises/js_bridge_round_trip_test.dart` | Full bridge contract: handler registration, argument marshalling, JSON-encoded return, removal |

Sources: [gym.yaml](zikzak_inappwebview/.gym/gym.yaml#L15-L50), [AGENTS.md](AGENTS.md#L349-L350)

### Anatomy of the graded exercise

The exercise is the clearest available statement of what "the bridge works" means in this plugin. It boots an `InAppWebViewController` on a hand-written platform fake — the repo's established no-mockito fake pattern — registers a Dart handler through the public facade, then evaluates the *real JS-side calling convention*, `window.zikzak_inappwebview.callHandler('gymBridge', ["ping", 42])`, and has the fake dispatch it the way the native Android/iOS bridge does: regex-extract the handler name, `jsonDecode` the argument array, invoke the callback, `jsonEncode` the response. The assertions cover the whole contract: arguments cross unchanged, the return value arrives JSON-encoded, `hasJavaScriptHandler` agrees with registration, the platform recorded exactly one evaluation containing `callHandler`, and removal completes the lifecycle. Sources: [js_bridge_round_trip_test.dart](zikzak_inappwebview/.gym/exercises/js_bridge_round_trip_test.dart#L38-L96), [js_bridge_round_trip_test.dart](zikzak_inappwebview/.gym/exercises/js_bridge_round_trip_test.dart#L98-L164)

Two discipline details in the warmup reps generalize. First, **a missing toolchain is a setup error, not a grade** — `01-deps` catches `ProcessException` on `flutter` and says so explicitly rather than reporting a failure. Second, **an unexpected outcome is a mis-fire and warrants a drop card**, a convention inherited from the GYM paradigm: the rep prints the `github.com/arrrrny/drop-card` pointer at the exact point where the outcome was neither a clean pass nor a clean failure. Sources: [01-deps.dart](zikzak_inappwebview/.gym/warmup/01-deps.dart#L31-L42), [01-deps.dart](zikzak_inappwebview/.gym/warmup/01-deps.dart#L53-L79), [02-build.dart](zikzak_inappwebview/.gym/warmup/02-build.dart#L27-L46)

The extension's drop recorder writes to redundant stores — a per-agent dated file under `<project>/drops/` and an append-only ledger inside the extension — and can optionally open a GitHub issue through `gh`. Missing fields are flagged in the output, never silently dropped. Sources: [drop.mjs](.specify/extensions/gym/scripts/drop.mjs#L81-L124)

## How the Three Gates Compose in Practice

A boundary-touching change is verified by running all three, in this order, because each is cheaper than the next and each catches a different class of defect. The chore logs in `.specify/chores/` show the pattern applied consistently: grep gate for the split, `local_ci.sh --job <id>` for the affected job, `--plan` to confirm an edited workflow still parses, and a per-package `flutter analyze --no-fatal-infos` + `flutter test --concurrency=2` sweep for the full matrix. Sources: [implement.md](.specify/chores/454-dependency-upgrades/implement.md#L56-L94), [AGENTS.md](AGENTS.md#L547-L567)

Note the concurrency cap of **2** — an un-capped `flutter test` fan once starved the shared host (load 260), and there is no config-file knob for `flutter test`, so the flag must be passed every time. GYM reps are not subject to that cap: they are one script or one test file at a time. Sources: [AGENTS.md](AGENTS.md#L547-L567)

| When you touch… | Run these | Expected output |
| --- | --- | --- |
| Only Dart in one package | `flutter analyze && flutter test --concurrency=2` in that package | green |
| Core↔module boundary | `bash scripts/grep_gate.sh` | `PASS: no intelligence-layer code in plugin core.` |
| A workflow file | `./scripts/local_ci.sh --plan`, then `--job <id>` | job parses; runnable steps pass |
| The public controller/bridge surface | the `.gym/` warmup reps + `js-bridge-round-trip` | all exit 0 |
| Anything, before review | `./scripts/local_ci.sh` | `N step(s) ran, 0 failed` |

Sources: [AGENTS.md](AGENTS.md#L465-L471), [grep_gate.sh](scripts/grep_gate.sh#L66-L73), [gym.yaml](zikzak_inappwebview/.gym/gym.yaml#L15-L50)

## Reading Next

The gates only make sense against the architecture they protect and the workflow they serve. For the layer boundary the grep gate enforces, read [Two-Tier Split: Core Plugin vs. Module Intelligence Layer](12-two-tier-split-core-plugin-vs-module-intelligence-layer). For the test conventions the GYM reps imitate — hand-written fakes, behavioral assertions, no mocking library — read [Testing Strategy: Behavioral Tests, Hand-Written Fakes, and Concurrency Caps](32-testing-strategy-behavioral-tests-hand-written-fakes-and-concurrency-caps). For the contributor-facing sequence these gates sit inside, read [Contributing a Change: PR Flow, Conventions, and What Review Looks Like](9-contributing-a-change-pr-flow-conventions-and-what-review-looks-like). For what happens after the gates pass, continue to [Release Pipeline: Version Constants, Publish Ordering, and the Windows Fork Exception](34-release-pipeline-version-constants-publish-ordering-and-the-windows-fork-exception).