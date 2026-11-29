A fresh clone of this repository looks like a normal Flutter plugin checkout, but it is wired to behave in a way that surprises almost every newcomer: `flutter pub get` inside `zikzak_inappwebview` does **not** download the six sibling platform packages from pub.dev. It resolves them from the directories sitting next to it on disk. That single fact is what lets you edit Swift, Java, C++ and Dart in one sitting and see the change in a running app, and it is why the CI matrix genuinely exercises monorepo source rather than last month's published artifacts. This page explains where that wiring lives, why it is expressed as `dependency_overrides` and never as `path:` under `dependencies:`, how it differs per package, and how the release scripts temporarily switch it off.

Sources: [AGENTS.md](AGENTS.md#L375-L379), [zikzak_inappwebview/pubspec_overrides.yaml](zikzak_inappwebview/pubspec_overrides.yaml#L1-L15)

## The mental model: declared constraints vs. resolved sources

Every package in the monorepo declares **hosted caret constraints** on its siblings — that is the shape that gets published, and it is the shape a real consumer on pub.dev sees. For the umbrella package those constraints are `zikzak_inappwebview_platform_interface: ^6.5.0` plus one `^6.5.0` entry for each of the six platform implementations. Layered on top is a separate `dependency_overrides:` block that re-points those same names at relative paths. Pub treats an override as authoritative for the **whole resolution graph**, so the moment you run `flutter pub get` the sibling names stop being downloads and become filesystem packages.

```mermaid
graph TD
    subgraph PUB["What a pub.dev consumer gets"]
        App1["Consumer app"]
        Root1["zikzak_inappwebview 6.5.0 (hosted)"]
        Plat1["platform_interface 6.5.0 (hosted)"]
        And1["android 6.5.0 (hosted)"]
        App1 --> Root1
        Root1 --> Plat1
        Root1 --> And1
    end

    subgraph LOCAL["What this checkout resolves"]
        App2["example app<br/>(zikzak_inappwebview/example)"]
        Root2["zikzak_inappwebview<br/>path: .."]
        Plat2["platform_interface<br/>path: ../../zikzak_inappwebview_platform_interface"]
        And2["android 6.5.0<br/>source: hosted"]
        Root2 -.->|"dependency_overrides"| Plat2
        Root2 -.->|"dependency_overrides"| And2
        App2 -.->|"dependency_overrides"| Plat2
    end
```

The right-hand cluster is not a sketch — it is the actual state of `zikzak_inappwebview/example/pubspec.lock`, where `zikzak_inappwebview` resolves as `source: path` with `path: ".."` and `zikzak_inappwebview_platform_interface` resolves as `source: path` with `path: "../../zikzak_inappwebview_platform_interface"`, while `zikzak_inappwebview_android`, `_ios`, `_macos` and `_web` still resolve `source: hosted` at `6.5.0`. **An override applies only to the names you list.** That asymmetry is the single most important thing to internalise on this page: the example app builds this checkout's umbrella Dart code and this checkout's platform interface, but it builds the *published* Android, iOS, macOS and Web implementations unless you add overrides for them too. For deep platform work see [Running the Example App Across Desktop and Mobile Targets](6-running-the-example-app-across-desktop-and-mobile-targets).

Sources: [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L18-L28), [zikzak_inappwebview/example/pubspec.yaml](zikzak_inappwebview/example/pubspec.yaml#L30-L42), [zikzak_inappwebview/example/pubspec.lock](zikzak_inappwebview/example/pubspec.lock#L788-L833)

## Where the wiring lives: seven tracked override files

The override wiring is **committed to the repository**, not generated on demand. Seven `pubspec_overrides.yaml` files are tracked in `HEAD`, one per package that has intra-repo dependencies. `zikzak_inappwebview_platform_interface` has none, because it is the root of the dependency graph and depends on nothing inside the repo. `zikzak_webview_windows`, the Windows fork, also has none — it is the leaf that `zikzak_inappwebview_windows` points *at*.

| File | Overrides declared | Path prefix |
| :--- | :--- | :--- |
| `zikzak_inappwebview/pubspec_overrides.yaml` | platform_interface, android, ios, macos, web, windows, linux (7) | `../` |
| `zikzak_inappwebview_android/pubspec_overrides.yaml` | platform_interface | `../` |
| `zikzak_inappwebview_ios/pubspec_overrides.yaml` | platform_interface | `../` |
| `zikzak_inappwebview_macos/pubspec_overrides.yaml` | platform_interface | `../` |
| `zikzak_inappwebview_web/pubspec_overrides.yaml` | platform_interface | `../` |
| `zikzak_inappwebview_windows/pubspec_overrides.yaml` | platform_interface, `zikzak_webview_windows` (2) | `../` |
| `zikzak_inappwebview_linux/pubspec_overrides.yaml` | platform_interface | `../` |

Sources: [zikzak_inappwebview/pubspec_overrides.yaml](zikzak_inappwebview/pubspec_overrides.yaml#L1-L15), [zikzak_inappwebview_windows/pubspec_overrides.yaml](zikzak_inappwebview_windows/pubspec_overrides.yaml#L1-L5), [zikzak_inappwebview_android/pubspec_overrides.yaml](zikzak_inappwebview_android/pubspec_overrides.yaml#L1-L3)

Two packages deliberately use a different mechanism. `zikzak_inappwebview_module`, the unpublished intelligence tier, is `publish_to: none` and therefore carries a plain `path:` dependency on `../zikzak_inappwebview` under `dependencies:` — legal precisely because nothing about it will ever be published. The Linux example app does the same for its own parent (`zikzak_inappwebview_linux: path: ../`, with the comment explaining that the example is bundled with the plugin) and then adds overrides for the umbrella, the platform interface and itself. Both patterns would be errors in a publishable package.

Sources: [zikzak_inappwebview_module/pubspec.yaml](zikzak_inappwebview_module/pubspec.yaml#L6-L17), [zikzak_inappwebview_linux/example/pubspec.yaml](zikzak_inappwebview_linux/example/pubspec.yaml#L20-L26), [zikzak_inappwebview_linux/example/pubspec.yaml](zikzak_inappwebview_linux/example/pubspec.yaml#L92-L98)

## Why `dependency_overrides` and never `path:` under `dependencies:`

This is the rule newcomers break most often, and the reason is a specific analyzer diagnostic. A `path:` entry under `dependencies:` in a **publishable** package triggers `invalid_dependency` — "Publishable packages can't have 'path' dependencies" — and because CI runs `flutter analyze --no-fatal-infos`, warnings still fail the job. Errors and warnings are fatal; only style-level infos are tolerated. So a well-meaning edit that converts a sibling constraint into a path dependency turns every affected package red.

The two repository scripts encode opposite philosophies, and the documentation is explicit about which one to trust. `scripts/restore_dev_setup.sh` rewrites intra-repo dependencies as `path:` entries under `dependencies:` via `awk` and `sed` passes; that is the legacy path and it drives `invalid_dependency`. `scripts/prepare_for_publish.sh`, by contrast, deletes the entire `dependency_overrides:` section (its inline comment calls it "dev-only, must not be in published packages") and also deletes bare `path:` lines. The practical guidance is therefore: **edit the overrides by hand**, and after any publish, re-append the `dependency_overrides:` block rather than reaching for the restore script.

| Approach | Where it lives | `flutter analyze` result | Survives publish? |
| :--- | :--- | :--- | :--- |
| `dependency_overrides:` + `path:` | own section, any position | clean | No — stripped by `prepare_for_publish.sh` |
| `path:` under `dependencies:` | inside the dependency block | `invalid_dependency` **warning** | Only legal when `publish_to: none` |
| Hosted caret `^6.5.0` | inside `dependencies:` | clean | Yes — this is the published form |

Sources: [AGENTS.md](AGENTS.md#L379-L379), [PUBLISH.md](PUBLISH.md#L85-L89), [scripts/prepare_for_publish.sh](scripts/prepare_for_publish.sh#L185-L192), [scripts/restore_dev_setup.sh](scripts/restore_dev_setup.sh#L39-L81)

## Bootstrapping: the four-step sequence

Getting from a clone to a working local build is short, and every step is verifiable.

```mermaid
flowchart TD
    A["git clone the repository"] --> B["cd into the package you will edit"]
    B --> C{"Does it need an override<br/>you do not have?"}
    C -->|"umbrella / platform pkg"| D["No — the tracked<br/>pubspec_overrides.yaml applies"]
    C -->|"example app on iOS/macOS/Linux"| E["Add or extend<br/>pubspec_overrides.yaml<br/>for the platform package"]
    C -->|"Windows facade"| F["Check zikzak_webview_windows<br/>is overridden"]
    D --> G["flutter pub get"]
    E --> G
    F --> G
    G --> H["flutter analyze --no-fatal-infos<br/>flutter test"]
    H --> I{"Touching Swift / Java / C++?"}
    I -->|"yes"| J["Build the example app<br/>for that platform"]
    I -->|"no"| K["Done — commit the change"]
    J --> K
```

Step one is to confirm the wiring is actually present after a clone or a release, because the release scripts remove it. `git ls-files | grep pubspec_overrides` should list seven files. Step two is `flutter pub get` inside the package you intend to touch — running it at the repository root does nothing, because **there is no root `pubspec.yaml`**; each package resolves independently and there is no shared lockfile. Step three is `flutter analyze --no-fatal-infos` plus `flutter test` in that same package, which is the authoritative gate the project asks you to reproduce locally before pushing. Step four applies only when you touched native code: the Dart test suites for macOS and iOS are source-contract scans that read `.swift` files as text, so they pass on Swift that does not compile, and only a real `flutter build ios` / `flutter build macos` type-checks it.

Sources: [AGENTS.md](AGENTS.md#L406-L409), [CONTRIBUTING.md](CONTRIBUTING.md#L21-L26), [zikzak_inappwebview/.gym/warmup/01-deps.dart](zikzak_inappwebview/.gym/warmup/01-deps.dart#L1-L31)

## Verifying that your override actually took effect

A typo'd path or a silently-ignored override does not fail loudly — pub either resolves the hosted package instead or errors in a way that points at the wrong package. CI therefore treats "did this resolve from path?" as an assertion worth a dedicated workflow step. The `build-macos` job builds the example app for macOS and then reads `pubspec.lock`, extracting the `source:` field for `zikzak_inappwebview_macos` and `zikzak_inappwebview_platform_interface` with `awk`, failing the job with `must resolve from path (this checkout), got '…'` if either says `hosted`. Its comment states the stakes plainly: without this, a typo would leave the job compiling the published macOS package and passing forever. The same guard appears in the `resolve-floor` job for the umbrella and platform interface, and the Linux job writes an override for the platform interface into the Linux example before running native integration tests.

You can run that check yourself, and it is the fastest way to answer "am I really building local code?":

```bash
cd zikzak_inappwebview/example
flutter pub get
awk '/^  zikzak_inappwebview_macos:/,/^  zikzak_inappwebview_platform/' pubspec.lock
# expect:  source: path   (not  source: hosted)
```

The equivalent reading of a healthy committed lockfile is visible right now in the example: the umbrella and the platform interface are `source: path`, everything else is `source: hosted` with a `sha256` and a `url`.

Sources: [.github/workflows/ci.yml](.github/workflows/ci.yml#L368-L399), [.github/workflows/ci.yml](.github/workflows/ci.yml#L228-L254), [.github/workflows/ci.yml](.github/workflows/ci.yml#L65-L81)

## Why the override must be at the root, not in each dependency

There is a subtlety that cost this project a failed CI draft, recorded in a comment inside the `resolve-floor` job. Pub rejects a graph that **mixes sources** for one package: when a minimal consumer probe declared `zikzak_inappwebview: path: ../zikzak_inappwebview` under `dependencies:`, resolution failed with "zikzak_inappwebview_linux from path depends on zikzak_inappwebview_platform_interface from hosted — one package may not mix sources". Root-level `dependency_overrides` avoid this entirely, because an override applies transitively to the whole graph: the path packages' own hosted `^6.5.0` constraints on each other are redirected to the checkout as well.

This is also why the umbrella carries all seven overrides rather than only the ones it imports directly. Each platform package independently constrains `zikzak_inappwebview_platform_interface: ^6.5.0`; without a root-level override for the interface, adding a single `zikzak_inappwebview_ios` path override would produce exactly the mixed-source failure above.

Sources: [.github/workflows/ci.yml](.github/workflows/ci.yml#L199-L224), [zikzak_inappwebview/pubspec_overrides.yaml](zikzak_inappwebview/pubspec_overrides.yaml#L1-L15), [zikzak_inappwebview_android/pubspec.yaml](zikzak_inappwebview_android/pubspec.yaml#L22-L22)

## Windows: the one override with a version-line trap

`zikzak_inappwebview_windows` is the only platform package that overrides two names, and the second one matters. The Windows facade has no native C++ of its own; it is a Dart wrapper over `zikzak_webview_windows`, this repository's BSD-3 fork of Niklas Schulze's `webview_windows`. The fork is versioned **independently at `0.5.0`**, not in lockstep with the `6.x` line, and it must exist on pub.dev before the facade can resolve. Its override entry is what makes a local checkout compile against the fork's DevTools-protocol API surface rather than the published `^0.5.0`.

Because a git- or path-sourced fork cannot be published, `prepare_for_publish.sh` refuses to run at all when it finds a `git:` entry inside a `dependency_overrides:` block: the publish flow deletes the whole section, so a fork the package compiles against would be silently swapped for a hosted release that predates the fork's API, breaking every consumer build. The script's remedy is to land the fork upstream first, then replace the override with a plain hosted constraint. The fork itself is published separately and earlier by `scripts/publish_windows_fork.sh`, and must never be added to the main package list, which would rewrite its `version:` to the `6.x` value.

Sources: [zikzak_inappwebview_windows/pubspec_overrides.yaml](zikzak_inappwebview_windows/pubspec_overrides.yaml#L1-L5), [zikzak_inappwebview_windows/pubspec.yaml](zikzak_inappwebview_windows/pubspec.yaml#L17-L24), [scripts/prepare_for_publish.sh](scripts/prepare_for_publish.sh#L52-L83), [PUBLISH.md](PUBLISH.md#L33-L47)

## The publish round-trip: overrides off, then on again

Understanding the dev setup means understanding what happens to it twice a release. The table below traces the lifecycle, and the commands are safe to read in order even though you will rarely run them yourself.

| Phase | Script | Effect on `dependency_overrides` |
| :--- | :--- | :--- |
| Prepare | `prepare_for_publish.sh <version>` | Creates `publish-<version>`, bumps versions, converts paths to `^version`, **deletes every `dependency_overrides:` block**, updates changelogs, commits |
| Publish | `publish.sh` | Runs `flutter pub get` + `dart format` + `flutter pub publish --dry-run` per package, in dependency order |
| Merge | `push_to_master.sh -f` | Merges the publish branch to `master` and tags |
| Restore (manual) | hand-edit each pubspec | Re-append a `dependency_overrides:` block: 7 platform packages for the umbrella, `platform_interface` for each platform package, plus the fork for Windows |
| Escape hatch | `revert_publish_changes.sh` | Discards the publish branch, then **calls `restore_dev_setup.sh`** |

The last row is the trap. `revert_publish_changes.sh` ends by invoking `scripts/restore_dev_setup.sh`, which writes `path:` under `dependencies:` — the form that emits `invalid_dependency`. Both `PUBLISH.md` ("Do NOT finish with `restore_dev_setup.sh`") and `AGENTS.md` warn about this in identical terms, and the verification instruction is the same in both places: after restoring, confirm `flutter analyze --no-fatal-infos` reports zero `invalid_dependency`.

There is also a measurement consequence worth knowing even if you never publish. In dev mode `flutter pub outdated` inside the repo sees the local packages as path dependencies and never reports them as upgradable, so any upgrade audit must be run in the publish state — after `prepare_for_publish.sh` has stripped the overrides, or in a scratch clone of that branch — because that is the resolution consumers actually get.

Sources: [scripts/prepare_for_publish.sh](scripts/prepare_for_publish.sh#L40-L50), [scripts/revert_publish_changes.sh](scripts/revert_publish_changes.sh#L78-L83), [PUBLISH.md](PUBLISH.md#L114-L122), [AGENTS.md](AGENTS.md#L601-L609)

## CI's three uses of the same mechanism

Reading the workflow, `pubspec_overrides.yaml` appears in three distinct roles, and recognising them makes the file far less mysterious.

The **`build-ios`** and **`build-macos`** jobs write it into `zikzak_inappwebview/example` with the platform package plus the platform interface, then assert path resolution before building. Their comments explain why the job earns its keep: the iOS job's first run caught an `evaluateJavaScript` override that failed to compile, a class of break that no Dart-only job in the matrix can see. The **`build-linux`** job writes it into `zikzak_inappwebview_linux/example`, pointing only at the platform interface, before running native navigation integration tests and the compiled `ctest` suite. The **`resolve-floor`** job writes a synthetic consumer probe with all eight names overridden, to prove the declared Flutter floor resolves without pub rejecting a mixed-source graph.

Note what none of these jobs do: none of them run a repository script to set the wiring up. Each one writes the YAML inline with a heredoc, which keeps the workflow self-contained and independent of `restore_dev_setup.sh`'s behaviour.

Sources: [.github/workflows/ci.yml](.github/workflows/ci.yml#L322-L337), [.github/workflows/ci.yml](.github/workflows/ci.yml#L65-L74), [.github/workflows/ci.yml](.github/workflows/ci.yml#L181-L224)

## What to check when the resolution misbehaves

| Symptom | Most likely cause | Check |
| :--- | :--- | :--- |
| `invalid_dependency` warning in `flutter analyze` | a `path:` under `dependencies:` in a publishable package (often left by `restore_dev_setup.sh`) | `grep -n "path:" <pkg>/pubspec.yaml` |
| Changes to a platform package have no effect on the build | that package is not in your override list; it is resolving from pub.dev | `grep -A1 "source:" pubspec.lock` for the package |
| `pub get` fails with "one package may not mix sources" | override declared in a dependency instead of at the resolution root | confirm the block is in the package you run `pub get` in |
| iOS/macOS Dart tests pass but the Swift build fails | source-contract tests only read `.swift` as text | `flutter build macos --debug` / `flutter build ios --release --no-codesign` |
| Every pub command dies with `Invalid proxy configuration` | `HTTPS_PROXY` carrying credentials, injected only inside an opencode session | `echo "${HTTPS_PROXY:-unset}"` — if unset, this is not your problem |
| Overrides vanished after a release | `prepare_for_publish.sh` deletes them by design | re-append the blocks by hand, then verify analyze is clean |

Sources: [AGENTS.md](AGENTS.md#L379-L379), [AGENTS.md](AGENTS.md#L160-L184), [AGENTS.md](AGENTS.md#L406-L409)

## Where to go next

The wiring is now in place, so the natural next move is to convert it into a running application: [Running the Example App Across Desktop and Mobile Targets](6-running-the-example-app-across-desktop-and-mobile-targets) covers which targets work today and how to run the integration suite. If you want the surrounding context for why ten directories behave as one plugin, read [Monorepo Layout: Ten Packages, One Federated Plugin](3-monorepo-layout-ten-packages-one-federated-plugin) and [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass); for the full local and remote dependency graph including version-management rules, see [Package Dependency Graph and Local Version Management](14-package-dependency-graph-and-local-version-management). The release-side view of everything on this page lives in [Release Pipeline: Version Constants, Publish Ordering, and the Windows Fork Exception](34-release-pipeline-version-constants-publish-ordering-and-the-windows-fork-exception), and the pre-push checklist in [Contributing a Change: PR Flow, Conventions, and What Review Looks Like](9-contributing-a-change-pr-flow-conventions-and-what-review-looks-like).