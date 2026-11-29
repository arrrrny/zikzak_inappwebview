The release of `zikzak_inappwebview` is not a CI job. It is a **laptop-driven sequence of six shell scripts** over a ten-package monorepo, held together by a handful of version invariants, one dependency-ordered publish loop, and one deliberate exception to the versioning scheme. `.github/workflows/ci.yml` is the only workflow in the repository and it contains no publish step, no pub.dev credential and no release trigger — CI's job stops at proving the tree is releasable, and a human then runs `prepare_for_publish.sh` → `publish.sh` → `push_to_master.sh` by hand with a ≥20-minute timeout. Understanding the pipeline therefore means understanding *what each script assumes about the others*, because none of them verify those assumptions at runtime; they encode them in ordering, in `sed` patterns, and in one refusal gate. This page documents those assumptions, the version-artifact topology they depend on, and why `zikzak_webview_windows` sits outside the lockstep entirely.

Sources: [ci.yml](.github/workflows/ci.yml#L1-L12), [PUBLISH.md](PUBLISH.md#L59-L73), [AGENTS.md](AGENTS.md#L422-L441)

## The Pipeline as a Dependency-Ordered State Machine

Every package in the fleet publishes with the *same* version number, and every package that depends on a sibling depends on it by **caret constraint at that same number**. That single design decision is what turns publishing into an ordering problem: a dependent cannot resolve until its dependency is not merely uploaded but *resolvable* on pub.dev, and pub.dev's propagation delay is minutes, not seconds. The scripts treat this as a first-class constraint — the publish loop is literally an array whose order is the topological order of the internal dependency graph, and each iteration blocks until the previous package is provably resolvable.

```mermaid
graph TD
    A["Manual: edit tool/versions.dart"] --> B["dart run tool/update_readmes.dart"]
    B --> C["Write CHANGELOG entry<br/>(umbrella AND repo root)"]
    C --> D["scripts/prepare_for_publish.sh X.Y.Z"]
    D --> E{"git-sourced<br/>dependency_overrides?"}
    E -- "found" --> F["REFUSE — exit 1"]
    E -- "none" --> G["branch publish-X.Y.Z<br/>bump 8 pubspecs<br/>path → caret<br/>strip overrides<br/>propagate changelog<br/>commit"]
    G --> H["scripts/publish.sh<br/>(optional pre-step)"]
    Z["scripts/publish_windows_fork.sh"] -.->|"must run FIRST<br/>when 0.5.x changed"| H
    H --> I["loop: platform_interface → android → ios<br/>→ web → macos → windows → linux → umbrella"]
    I --> J["tag X.Y.Z + push"]
    J --> K["scripts/push_to_master.sh -f<br/>merge → tag → push → delete branch"]
    K --> L["Restore dev state BY HAND<br/>(dependency_overrides, not path deps)"]
```

The fork pre-step is drawn as a separate entry point because it is genuinely separate: it has its own version line, its own script, and its own semver rules. Everything downstream of it assumes it already exists on pub.dev.

Sources: [publish.sh](scripts/publish.sh#L14-L24), [publish_windows_fork.sh](scripts/publish_windows_fork.sh#L1-L11), [PUBLISH.md](PUBLISH.md#L29-L47)

## Version Constants: What `tool/versions.dart` Actually Controls

`tool/versions.dart` is documented as the "single source of truth" for all published-package versions and key dependency versions, and its doc comment is emphatic: *never hand-edit a version string in a README; update it here and re-run `dart run tool/update_readmes.dart`*. Reading the consumer of that file is instructive, because the truth is narrower than the doc comment implies. `update_readmes.dart` imports `versions.dart` and uses **exactly one** of its five constants — `packageVersion` — to rewrite the `zikzak_inappwebview: ^X.Y.Z` install snippet in the root README and the umbrella README, plus one sentence in `AGENTS.md` that asserts what version the fleet sits at. `zorphyVersion`, `zorphyAnnotationVersion`, `zuraffaVersion`, `zuraffaFlutterVersion` and `zuraffaSessionVersion` are declared and referenced by nothing in the tooling; they are documentation-by-constant, maintained by hand, with no script that propagates them.

| Constant | Current value | Consumed by tooling? | Where the value is *actually* enforced |
| --- | --- | --- | --- |
| `packageVersion` | `6.5.0` | Yes — `update_readmes.dart` | README snippets + `AGENTS.md` sentence |
| `zorphyVersion` / `zorphyAnnotationVersion` | `2.4.6` | No | Nothing — documentation only |
| `zuraffaVersion` / `zuraffaFlutterVersion` / `zuraffaSessionVersion` | `7.5.0` | No | `zikzak_inappwebview/pubspec.yaml` constraint `zuraffa_session: ^7.5.0` |

The consequence is that `versions.dart` is **downstream** of the pubspecs, not upstream of them, despite the "single source of truth" framing. The scripts never read it. `prepare_for_publish.sh` detects the version by grepping `zikzak_inappwebview/pubspec.yaml`, and `publish.sh` reads each package's version from its own `pubspec.yaml` at publish time. If the two disagree, the pipeline silently publishes whatever the pubspec says and the READMEs keep advertising the constant's value — a drift with no gate behind it.

Sources: [versions.dart](tool/versions.dart#L1-L24), [update_readmes.dart](tool/update_readmes.dart#L1-L57), [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L11-L28), [publish.sh](scripts/publish.sh#L110-L111)

## The Three-Way Version Sync — and Its Documented Drift

A release touches three independent representations of "the version", and each has a different owner:

| Artifact | Written by | Read by | Failure mode if stale |
| --- | --- | --- | --- |
| `pubspec.yaml` `version:` in 8 packages | `prepare_for_publish.sh` (`sed`) | `publish.sh`, `prepare_for_publish.sh`, pub.dev | Packages publish under the wrong number; consumers cannot resolve siblings |
| `tool/versions.dart` → README snippets | Hand edit + `update_readmes.dart` | Humans, `AGENTS.md` self-description | Install snippet recommends a version that does not exist |
| `CHANGELOG.md` headers | Hand-written; umbrella's entry propagated by script | Humans, pub.dev package page | Changelog shows fabricated or missing content |

The drift is not hypothetical — it is visible in the tree today. `PUBLISH.md`, the file that documents this whole process, embeds a copy of `versions.dart` showing `packageVersion = '6.2.1'`, `zuraffaVersion = '6.3.0'` and `zuraffaSessionVersion = '1.1.0'`, while the real file reads `6.5.0`, `7.5.0` and `7.5.0`. A second, subtler drift exists between the two changelogs: the umbrella `zikzak_inappwebview/CHANGELOG.md` jumps from `6.3.3` straight to `6.3.1` — it has no `6.3.2` heading — whereas the repo-root `CHANGELOG.md` carries `## 6.3.2 - 2026-10-29`. Both files are hand-curated; the script only ever reads the umbrella one.

Sources: [PUBLISH.md](PUBLISH.md#L5-L27), [versions.dart](tool/versions.dart#L11-L23), [zikzak_inappwebview/CHANGELOG.md](zikzak_inappwebview/CHANGELOG.md#L66-L88), [CHANGELOG.md](CHANGELOG.md#L92-L96)

## `prepare_for_publish.sh`: The Transformation Step

This script is where the development tree becomes a publishable tree, and it does so irreversibly on a dedicated branch (`publish-X.Y.Z`). It accepts the version as an argument or detects it from the umbrella pubspec, validates it against a strict `^\d+\.\d+\.\d+$` semver pattern (no prerelease forms — a constraint the fork script deliberately relaxes), then performs four transformations across the eight lockstep packages.

**Version rewrite.** A `sed` substitution of the `version:` line in each of the eight `pubspec.yaml` files, with an immediate read-back assertion that the new value landed. **Path-to-caret conversion.** The `convert_path_to_versioned` function is the most intricate piece of the pipeline: four overlapping strategies (single-line caret, single-line bare version, multi-line path block with deletion of the `path:`/`version:` children, and an `awk` pass for malformed deps where version and path ended up on separate lines) all collapse intra-repo dependencies into `dep_pkg: ^X.Y.Z`. Examples are processed too, with the parent package passed as `exclude_pkg` so an example keeps its `path:` dependency on the package it demonstrates. **Override stripping.** An `awk` pass deletes the entire `dependency_overrides:` section from every processed pubspec, because overrides are a dev-only construct that must never reach a published artifact. **Changelog propagation**, covered below.

The single most important thing this script does, though, is the thing it *refuses* to do. Before touching anything, it scans the `dependency_overrides:` block of each of the eight pubspecs for a `git:`-sourced entry and aborts the entire release if it finds one. The reasoning is written directly into the script: the publish flow deletes `dependency_overrides` wholesale, so a fork a package compiles against would be silently swapped for whatever its plain constraint resolves to — typically a hosted release predating the fork's API, which breaks every consumer build. That gate is the hinge on which the whole Windows exception turns, and it is the reason `zikzak_webview_windows` had to exist at all.

Sources: [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L11-L50), [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L52-L83), [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L117-L197), [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L185-L192)

## Changelog Propagation: One Source, Eight Destinations

Changelog handling is the least glamorous and most quietly load-bearing part of the release. `prepare_for_publish.sh` defines `ROOT_CHANGELOG` as the **umbrella's** `zikzak_inappwebview/CHANGELOG.md` — not the repo-root file — and attempts to extract the section whose heading matches `## <version> - `. If that entry exists, it is reused verbatim and prepended into the other seven packages' changelogs, skipping the umbrella itself since it already has it. If it does *not* exist, the script falls back to generating content from `git log` since the last tag, classifying commit subjects by prefix (`Feature:`, `Changed:`/`Change:`, `Fixed:`/`Fix:`) and, failing that, dumping **raw commit subjects** as bullet lines into all eight changelogs.

That fallback is the failure mode the project has already hit. The umbrella's `6.3.4` entry is the one-line `* fix: address review comments on #406` — a raw commit subject, not a curated changelog — because the curated text was written to the repo-root file that the script never opens. The operating rule that follows is: write the new version's entry into **both** changelogs, and write it into the umbrella's first, because only that one is machine-read.

```mermaid
graph LR
    A["zikzak_inappwebview/CHANGELOG.md<br/>(ROOT_CHANGELOG — the only one read)"] --> B{"`## X.Y.Z - ` heading found?"}
    B -- "yes" --> C["reuse verbatim"]
    B -- "no" --> D["git log since last tag"]
    D --> E["classify Feature:/Changed:/Fixed:"]
    E --> F["fallback: raw commit subjects"]
    C --> G["prepend into 7 platform packages"]
    F --> G
    H["repo-root CHANGELOG.md<br/>(hand-curated project log)"] -.->|"never read by any script"| I["humans only"]
```

Sources: [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L219-L272), [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L284-L306), [zikzak_inappwebview/CHANGELOG.md](zikzak_inappwebview/CHANGELOG.md#L66-L68), [AGENTS.md](AGENTS.md#L445-L451)

## Publish Ordering: Lockstep Packages and the Propagation Gate

`publish.sh` walks an eight-element array in strict dependency order: `platform_interface` first because every platform package depends on it, then the six platform implementations, then the umbrella, which depends on all seven. For each package the script runs a gauntlet before uploading anything. It extracts the package's own version from its pubspec, asks the pub.dev API whether that exact version already exists (idempotency: already-published means skip), then verifies every internal dependency is *both* listed and actually resolvable.

The resolution check is deliberately paranoid because pub.dev's API and pub.dev's solver are not the same system. `check_package_on_pubdev` queries `https://pub.dev/api/packages/<name>` and greps for `"version":"<v>"`. `verify_dependency_resolution` then builds a throwaway package in a `mktemp -d`, writes a minimal pubspec pinning the dependency at `^<v>`, and runs a real `flutter pub get` against it. Only when both succeed does the dependency count as satisfied — and when the API says yes but the solver says no, the script sleeps 30 seconds and retries, up to **30 times per dependency (15 minutes)**, on the documented grounds that API availability precedes resolvability. Finally the script re-runs `flutter pub get` in the real package directory, formats `lib/`, analyzes with `--no-fatal-infos` (matching the CI gate exactly — errors and warnings fail, style infos do not, because bare `flutter analyze` exits 1 on the tolerated info baseline and would abort the release before the first package shipped), dry-runs, and publishes with `-f`.

One structural detail deserves emphasis: `check_dependencies` extracts the dependency's expected version from **the version of the package currently being published**, then checks each internal dep at that same number. That is only correct because of lockstep. It is also why the Windows fork cannot be a member of this list — its version is `0.5.0` while the list's packages are at `6.x`, so the version-comparison logic would be checking the wrong number for it. A second, related blind spot: the dependency-extraction grep pattern is `zikzak_inappwebview_`, which does not match `zikzak_webview_windows`. The publish gate therefore **cannot see the fork dependency at all** — the facade's `zikzak_webview_windows: ^0.5.0` constraint is invisible to `check_dependencies`.

Sources: [publish.sh](scripts/publish.sh#L14-L24), [publish.sh](scripts/publish.sh#L26-L102), [publish.sh](scripts/publish.sh#L104-L159), [publish.sh](scripts/publish.sh#L163-L220), [PUBLISH.md](PUBLISH.md#L134-L134)

## The Windows Fork Exception

`zikzak_inappwebview_windows` is a Dart facade with no native code of its own; the WebView2 implementation lives in `zikzak_webview_windows`, a **BSD-3 fork of `webview_windows` 0.4.0** (Niklas Schulze, `jnschulze/flutter-webview-windows` at `ba0940e`). The fork exists for one reason: it carries the WebView2 DevTools protocol API — `callDevToolsProtocolMethod`, `devToolsProtocolEvent`, and DevTools listener add/remove — from upstream PR #334, which **no hosted `webview_windows` release has**. The facade compiles against that API, so a hosted 0.4.0 would not compile.

Before the fork existed, the facade carried a **git-sourced `dependency_overrides`** entry pointing at the PR branch. That is precisely the state the `prepare_for_publish.sh` refusal gate was built to catch: publishing would have stripped the override, shipped a facade whose plain constraint resolved to a `webview_windows` release without the DevTools API, and produced a package that could not compile for any consumer. Rather than weaken the gate, the project vendored the fork in-tree and published it as a real package. The three consequences of the exception:

| Dimension | Lockstep packages (8) | `zikzak_webview_windows` |
| --- | --- | --- |
| Version line | One shared number, currently `6.5.0` | Own line, `0.5.0` (mirrors upstream numbering + fork delta) |
| Version bump tool | `prepare_for_publish.sh` rewrites it | **Must never be pointed at it** — the `sed` would stamp `6.x` onto it |
| Publish script | `publish.sh` array member | `publish_windows_fork.sh`, run separately and **first** |
| Semver validation | Strict `X.Y.Z` (no prerelease) | `X.Y.Z` **or** `X.Y.Z-prerelease` |
| Ordering constraint | Dependency-ordered by pubspec graph | Must precede `zikzak_inappwebview_windows` on pub.dev |
| Enforcement of ordering | `check_dependencies` + retry loop | **Documentation only** — invisible to the grep pattern |

The rename is load-bearing rather than cosmetic: Flutter's Windows plugin registrant derives the include path and registration symbol from the package name, so the native plugin class (`ZikzakWebviewWindowsPlugin`), its CMake target and the exported header all follow the package name. The `io.jns.webview.win` method-channel prefix and the `flutter_webview_windows` data directory deliberately do **not** — they are internal strings shared with the native side, and renaming them would orphan existing native state.

Sources: [AGENTS.md](AGENTS.md#L240-L259), [CHANGELOG.md](CHANGELOG.md#L53-L55), [zikzak_webview_windows/pubspec.yaml](zikzak_webview_windows/pubspec.yaml#L1-L25), [zikzak_inappwebview_windows/pubspec.yaml](zikzak_inappwebview_windows/pubspec.yaml#L18-L26), [publish_windows_fork.sh](scripts/publish_windows_fork.sh#L27-L52)

## Finalization: Tags, Merge, and a Branch-Name Discrepancy

Tagging happens **twice**, by two different scripts, and the duplication is intentional and tolerated. `publish.sh` creates and pushes `<version>` itself immediately after the last package ships, reading the version from the umbrella pubspec. `push_to_master.sh` then derives the version from the *branch name* via the regex `^publish-([0-9]+\.[0-9]+\.[0-9]+)$`, attempts `git tag` again, catches the "already exists" case, merges the publish branch into `master`, pushes, pushes the tag, and deletes the branch under `-f`. The project documents this as expected behaviour, not an error.

One inconsistency is worth knowing before you script around this pipeline: `revert_publish_changes.sh` asks which branch to return to and **defaults to `main`**, then verifies that branch exists. This repository's default branch is `master` — `push_to_master.sh` hard-fails with `'master' branch does not exist` if it is absent, and CI triggers on `branches: [master]`. Running the revert script non-interactively therefore either lands on a branch that does not exist or, worse, on a stale local `main`. Pass the target explicitly.

Sources: [publish.sh](scripts/publish.sh#L240-L254), [push_to_master.sh](scripts/push_to_master.sh#L19-L28), [push_to_master.sh](scripts/push_to_master.sh#L97-L130), [revert_publish_changes.sh](scripts/revert_publish_changes.sh#L30-L41), [ci.yml](.github/workflows/ci.yml#L3-L7)

## Restoring the Dev State: The Script You Are Told Not to Run

After the release the tree is in a publishable state — caret constraints, no overrides — and it has to go back to a locally-resolvable state. `restore_dev_setup.sh` does this by rewriting intra-repo dependencies as `path:` entries, and it is a trap: a `path:` dependency under `dependencies:` in a publishable package makes `flutter analyze` emit `invalid_dependency` ("Publishable packages can't have 'path' dependencies"), which is a **warning**, which is fatal under the CI gate's `--no-fatal-infos`-with-warnings-failing contract. `revert_publish_changes.sh` calls this script as its last step, so both automated routes to the dev state produce a red build.

The convention the repository actually follows is therefore **manual**: keep the caret constraints in `dependencies:` and express local resolution through a `dependency_overrides:` block, which `flutter analyze` accepts and which `prepare_for_publish.sh` strips before publishing anyway. The current tree confirms the convention, and shows exactly what each package needs.

| Package | `dependency_overrides` in `pubspec.yaml` | Notes |
| --- | --- | --- |
| `zikzak_inappwebview_platform_interface` | **None** | No intra-repo dependencies; needs no override |
| `_android`, `_ios`, `_macos`, `_web`, `_linux` | `platform_interface` → `path: ../…` | One entry each |
| `_windows` | `platform_interface` → path | Fork override lives in `pubspec_overrides.yaml` |
| `zikzak_inappwebview` (umbrella) | All 7 platform packages → path | Largest block |
| `zikzak_inappwebview_module` | n/a — `publish_to: none` | Consumes the umbrella by `path:` under `dependencies:`; never published |

Note that `pubspec_overrides.yaml` files exist alongside the in-pubspec blocks and are tracked in git, which is why `flutter pub get` inside a package resolves locally while `flutter pub publish` ships the hosted graph. The verification target for a hand-restored tree is simply `flutter analyze --no-fatal-infos` reporting zero `invalid_dependency` diagnostics.

Sources: [AGENTS.md](AGENTS.md#L376-L383), [PUBLISH.md](PUBLISH.md#L114-L122), [restore_dev_setup.sh](scripts/restore_dev_setup.sh#L18-L115), [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L111-L126), [zikzak_inappwebview_module/pubspec.yaml](zikzak_inappwebview_module/pubspec.yaml#L1-L12)

## What CI Does and Does Not Guarantee About a Release

CI is a correctness gate, not a delivery mechanism. Its analyze and test matrices enumerate eight and seven packages respectively — including `zikzak_webview_windows`, the fork, which means the fork's Dart surface *is* gated even though no job compiles its C++ — and each leg runs `flutter pub get` followed by `flutter analyze --no-fatal-infos` or `flutter test` at the package root. The `resolve-floor` job is the release-adjacent one: it spins up Flutter `3.50.0`, the exact floor declared in every pubspec, builds a minimal consumer whose only third-party dependency is `equatable ^3.0.0`, wires the checkout in through root-level `dependency_overrides`, and asserts from `pubspec.lock` that the packages resolved from `path` and that `zuraffa` resolved inside `7.x`. Its comment states the coupling plainly: the pinned Flutter version and the `flutter:` floor in the pubspecs must move together, and the job name carries the version so a stale pairing is visible on the checks list.

What CI cannot tell you: whether the Windows native code compiles (no Windows runner, macOS host), whether `zikzak_webview_windows` 0.5.0 is on pub.dev, whether the umbrella's changelog has an entry for the version you are about to ship, or whether `tool/versions.dart` agrees with the pubspecs. Those are all human-verified preconditions.

Sources: [ci.yml](.github/workflows/ci.yml#L91-L144), [ci.yml](.github/workflows/ci.yml#L161-L254), [AGENTS.md](AGENTS.md#L260-L262), [PUBLISH.md](PUBLISH.md#L123-L126)

## Operational Checklist and Known Failure Modes

| Risk | Detection | Mitigation |
| --- | --- | --- |
| Publishing a git override as a hosted dep | `prepare_for_publish.sh` refuses, exit 1 | Land the fork upstream, then replace the override with a hosted constraint |
| Fork published after the facade | None — `check_dependencies` cannot see `zikzak_webview_windows` | Run `publish_windows_fork.sh` **first**, always |
| Umbrella changelog entry missing | Silent: raw commit subjects in 8 changelogs | Write the entry into the umbrella changelog *and* the root one |
| `versions.dart` / pubspec drift | None | Treat `versions.dart` as documentation; verify against `zikzak_inappwebview/pubspec.yaml` |
| `dart format lib/` rewriting files mid-release | Silent — `publish.sh` formats each package | Pre-check `dart format --output=none --set-exit-if-changed lib/` per package |
| Dependency present in API but not resolvable | Handled: 30 × 30 s retry per dep | Budget ≥20 minutes for `publish.sh` |
| Dev state restored with `path:` deps | `flutter analyze` → `invalid_dependency` warning | Restore by hand with `dependency_overrides` |
| Fork version accidentally bumped to 6.x | None — the script would happily do it | Never add the fork to `prepare_for_publish.sh`'s list |

Sources: [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L52-L83), [publish.sh](scripts/publish.sh#L104-L159), [PUBLISH.md](PUBLISH.md#L123-L136), [AGENTS.md](AGENTS.md#L443-L452)

## Where to Go Next

The release pipeline is the last mile of an architecture whose earlier stages are documented elsewhere. For how the ten packages are wired into one federated plugin — the `default_package` / `pluginClass` / `dartPluginClass` declarations that make the publish order meaningful — read [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass). For the local-development counterpart of the version story, including how `dependency_overrides` and `pubspec_overrides.yaml` interact with the solver, read [Bootstrapping a Local Dev Checkout with dependency_overrides](5-bootstrapping-a-local-dev-checkout-with-dependency_overrides) and [Package Dependency Graph and Local Version Management](14-package-dependency-graph-and-local-version-management). The fork's native and protocol surface — WebView2, the DevTools domain, the texture bridge — is covered in [Windows via the zikzak_webview_windows Fork: WebView2 and the DevTools Protocol](25-windows-via-the-zikzak_webview_windows-fork-webview2-and-the-devtools-protocol). Finally, for the conventions a release commit must satisfy and what review looks like before you cut one, see [Contributing a Change: PR Flow, Conventions, and What Review Looks Like](9-contributing-a-change-pr-flow-conventions-and-what-review-looks-like).