This page describes the one mechanism that makes a ten-package monorepo behave like a single editable project: **every publishable package declares hosted caret constraints on its siblings, and a parallel `dependency_overrides:` layer re-points those same names at directories on disk**. Everything else follows from that split — the shape of the dependency graph, which packages share the 6.5.0 lockstep version and which do not, where version numbers are authored, and how the release scripts temporarily convert one form into the other. Read this page after [Monorepo Layout: Ten Packages, One Federated Plugin](3-monorepo-layout-ten-packages-one-federated-plugin) and before [Release Pipeline: Version Constants, Publish Ordering, and the Windows Fork Exception](34-release-pipeline-version-constants-publish-ordering-and-the-windows-fork-exception).

## The Two-Layer Model: Declared Constraints vs. Resolved Sources

A pubspec in this repo carries **two independent statements about the same dependency**. Under `dependencies:` the umbrella declares `zikzak_inappwebview_platform_interface: ^6.5.0` plus one `^6.5.0` caret for each of the six platform implementations — that is the *published* form, and it is the form a consumer on pub.dev resolves. Then, at the bottom of the same file, a `dependency_overrides:` block re-points those exact names at relative paths. Pub treats an override as authoritative across the **entire resolution graph**, not just for the package that declares it, so a single override block in a root package re-routes every transitive reference to that name as well.

```mermaid
graph TD
    subgraph PUBLISHED["Published form — what a pub.dev consumer gets"]
        App["consumer app"]
        Umbrella["zikzak_inappwebview 6.5.0<br/>hosted"]
        PI["platform_interface 6.5.0<br/>hosted"]
        And["android / ios / macos<br/>web / windows / linux 6.5.0<br/>hosted"]
        App --> Umbrella
        Umbrella --> PI
        Umbrella --> And
    end

    subgraph DEV["Dev form — what this checkout resolves"]
        Umbrella2["zikzak_inappwebview<br/>dependencies: ^6.5.0 (declared)<br/>dependency_overrides: path (effective)"]
        PI2["platform_interface<br/>source: path"]
        Fork["zikzak_webview_windows 0.5.0<br/>source: path (windows pkg only)"]
        Umbrella2 -.->|"override wins"| PI2
        Umbrella2 -.->|"override wins"| And
        And -.->|"windows only"| Fork
    end
```

The graph is a strict two-level tree with no cycles: `zikzak_inappwebview_platform_interface` is the root and depends on **nothing inside the repo**, which is why it is the only publishable package with no `dependency_overrides.yaml` at all. The six platform packages each depend on that root alone. The umbrella depends on all seven. `zikzak_webview_windows` is a leaf that only the Windows package points at. Sources: [zikzak_inappwebview_platform_interface/pubspec.yaml](zikzak_inappwebview_platform_interface/pubspec.yaml#L18-L28), [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L18-L28), [zikzak_inappwebview_windows/pubspec.yaml](zikzak_inappwebview_windows/pubspec.yaml#L18-L25)

| Package | Intra-repo dependencies (declared as caret) | Override entries | Version |
| :--- | :--- | :--- | :--- |
| `zikzak_inappwebview_platform_interface` | none | none (no override file) | 6.5.0 |
| `zikzak_inappwebview_android` | platform_interface | 1 | 6.5.0 |
| `zikzak_inappwebview_ios` | platform_interface | 1 | 6.5.0 |
| `zikzak_inappwebview_macos` | platform_interface | 1 | 6.5.0 |
| `zikzak_inappwebview_web` | platform_interface | 1 | 6.5.0 |
| `zikzak_inappwebview_windows` | platform_interface, `zikzak_webview_windows: ^0.5.0` | 2 | 6.5.0 |
| `zikzak_inappwebview_linux` | platform_interface | 1 | 6.5.0 |
| `zikzak_inappwebview` | platform_interface + all 6 platform packages | 7 | 6.5.0 |
| `zikzak_webview_windows` | none | none | **0.5.0** |
| `zikzak_inappwebview_module` | `zikzak_inappwebview` (plain `path:`) | none | 0.0.1-dev |

Sources: [zikzak_inappwebview_windows/pubspec_overrides.yaml](zikzak_inappwebview_windows/pubspec_overrides.yaml#L1-L5), [zikzak_inappwebview/pubspec_overrides.yaml](zikzak_inappwebview/pubspec_overrides.yaml#L1-L15), [zikzak_inappwebview_module/pubspec.yaml](zikzak_inappwebview_module/pubspec.yaml#L6-L17)

## Seven Tracked Override Files

The wiring is **committed**, not generated on demand. Seven `pubspec_overrides.yaml` files are tracked in git — one for the umbrella and one for each platform package except `platform_interface`. Two packages use a deliberately different mechanism because they are not publishable: `zikzak_inappwebview_module` is `publish_to: none` and therefore carries a plain `path: ../zikzak_inappwebview` under `dependencies:`, which is legal precisely because nothing about it will ever be uploaded; the Linux example app does the same for its own parent and adds overrides for the umbrella, the platform interface and itself.

Sources: [zikzak_inappwebview/pubspec_overrides.yaml](zikzak_inappwebview/pubspec_overrides.yaml#L1-L15), [zikzak_inappwebview_module/pubspec.yaml](zikzak_inappwebview_module/pubspec.yaml#L13-L17), [zikzak_inappwebview_linux/example/pubspec.yaml](zikzak_inappwebview_linux/example/pubspec.yaml#L92-L98)

Note the redundancy that exists in the current tree: the umbrella and five platform packages declare the **same** override block twice — once inside `pubspec.yaml` and once in `pubspec_overrides.yaml`. That duplication is the residue of the 6.5.0 release cycle, where `prepare_for_publish.sh` stripped the block from every `pubspec.yaml` and the dev setup was then re-appended by hand in a follow-up commit. Both copies say the same thing, so resolution is unaffected, but it means an override can now be added in two places and a reader has to check both.

Sources: [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L111-L125), [zikzak_inappwebview_android/pubspec.yaml](zikzak_inappwebview_android/pubspec.yaml#L85-L87), [zikzak_inappwebview_macos/pubspec.yaml](zikzak_inappwebview_macos/pubspec.yaml#L39-L41)

## Why Overrides and Never `path:` Under `dependencies:`

This is the rule newcomers break most often, and the reason is one analyzer diagnostic. A `path:` entry under `dependencies:` in a **publishable** package triggers `invalid_dependency` — "Publishable packages can't have 'path' dependencies" — and because CI runs `flutter analyze --no-fatal-infos`, warnings still fail the job. Errors and warnings are fatal; only style-level infos are tolerated.

| Approach | Where it lives | `flutter analyze` | Survives publish? | Legal here for |
| :--- | :--- | :--- | :--- | :--- |
| `dependency_overrides:` + `path:` | own section, any position | clean | No — stripped by `prepare_for_publish.sh` | all publishable packages |
| `path:` under `dependencies:` | inside the dependency block | `invalid_dependency` **warning** → red CI | Only legal when `publish_to: none` | `zikzak_inappwebview_module`, example apps |
| Hosted caret `^6.5.0` | inside `dependencies:` | clean | Yes — this is the published form | all publishable packages |

Sources: [AGENTS.md](AGENTS.md#L375-L379), [PUBLISH.md](PUBLISH.md#L85-L89), [.github/workflows/ci.yml](.github/workflows/ci.yml#L114-L118)

The two repository scripts encode opposite philosophies. `scripts/restore_dev_setup.sh` rewrites intra-repo dependencies as `path:` entries under `dependencies:` via `awk`/`sed` passes — the legacy path, and it drives `invalid_dependency`. `scripts/prepare_for_publish.sh`, by contrast, deletes the whole `dependency_overrides:` section with the inline comment "dev-only, must not be in published packages" and separately deletes bare `path:` lines. The practical guidance recorded in the release doc is therefore explicit: **edit the overrides by hand** and re-append the block after a publish rather than reaching for the restore script.

Sources: [scripts/prepare_for_publish.sh](scripts/prepare_for_publish.sh#L185-L192), [scripts/restore_dev_setup.sh](scripts/restore_dev_setup.sh#L39-L81), [PUBLISH.md](PUBLISH.md#L114-L122)

There is a second, subtler rule hiding in the same machinery: **an override applies only to the names it lists**. The umbrella's committed override file lists all seven siblings, but the umbrella's *example app* override file lists only `platform_interface`. Its lockfile proves the asymmetry — `zikzak_inappwebview` and `zikzak_inappwebview_platform_interface` resolve as `source: path`, while `_android`, `_ios`, `_linux`, `_macos`, `_web`, `_windows` and `zikzak_webview_windows` all resolve `source: hosted` at their published versions. An override that is typo'd or silently ignored therefore does not fail loudly; the build quietly compiles last month's published package instead.

Sources: [zikzak_inappwebview/example/pubspec.yaml](zikzak_inappwebview/example/pubspec.yaml#L102-L104), [zikzak_inappwebview/example/pubspec.lock](zikzak_inappwebview/example/pubspec.lock#L788-L857)

## The Lockstep Version Line and the Two Exceptions

Eight packages share one version number, authored once. `zikzak_inappwebview_module` (dev-only, `0.0.1-dev`) and `zikzak_webview_windows` (`0.5.0`) sit outside it. The Windows fork's independence is not cosmetic drift — it mirrors upstream `webview_windows`' numbering plus the fork delta, it must never be added to `prepare_for_publish.sh`'s package list (which would rewrite its `version:` to 6.x), and it must reach pub.dev **before** the rest of the fleet because `zikzak_inappwebview_windows` resolves it by hosted constraint.

Sources: [tool/versions.dart](tool/versions.dart#L11-L15), [PUBLISH.md](PUBLISH.md#L32-L47), [scripts/publish_windows_fork.sh](scripts/publish_windows_fork.sh#L4-L11)

The practical consequence of overrides is that `flutter pub outdated` **inside this checkout is misleading**: it sees path dependencies and never reports them as upgradable. Measuring the tree that actually ships means measuring the publish state — after `prepare_for_publish.sh` has stripped the overrides and converted the carets — because that is the resolution a consumer gets. This is not a hypothetical concern: issue #454 reported 39 upgradable dependencies, and the recorded root cause was a stale local lockfile rather than the declared constraints, since the carets already admitted the named versions.

Sources: [AGENTS.md](AGENTS.md#L570-L587), [AGENTS.md](AGENTS.md#L601-L609)

## Which Lockfiles Are Tracked

There is no root pubspec and no root lockfile; every package is its own pub root. `.gitignore` keeps `pubspec.lock` out of the umbrella, `_android`, `_ios`, `_linux` and `_platform_interface`, per the dart.dev convention that libraries should not ship a lockfile. Exactly seven locks are tracked, and they are the ones whose drift changes what a builder or the example apps get:

| Tracked lockfile | Why it matters |
| :--- | :--- |
| `zikzak_inappwebview/example/pubspec.lock` | the app that CI builds for iOS/macOS; pins the hosted-vs-path split |
| `zikzak_inappwebview_linux/example/pubspec.lock` | Linux example, exercised by `build-linux` |
| `zikzak_inappwebview_linux/tool/wire_parity/pubspec.lock` | dev harness pinning Dart↔native wire encodings |
| `zikzak_inappwebview_macos/pubspec.lock` | pins the macOS package's own resolution |
| `zikzak_inappwebview_web/pubspec.lock` | web package, `dart:js_interop` surface |
| `zikzak_inappwebview_windows/pubspec.lock` | pins the facade's view of the Windows fork |
| `zikzak_inappwebview_module/pubspec.lock` | the intelligence tier's view of the core |

Sources: [AGENTS.md](AGENTS.md#L578-L587), [.gitignore](.gitignore#L28-L34), [zikzak_inappwebview/.gitignore](zikzak_inappwebview/.gitignore#L24-L31)

The module lock is worth a second look because it is the one place where the two-tier seam can silently break. The module depends on the umbrella by `path:`, but it has **no override file of its own**, so its transitive `platform_interface` resolves from **hosted**. When the umbrella started using a member that existed only in the local platform interface, the module's source failed to typecheck against hosted 6.4.1 — and since the module is `publish_to: none` and absent from both CI matrices, master never caught it. Treat "the module resolves its grandparent from pub.dev" as a known sharp edge.

Sources: [zikzak_inappwebview_module/pubspec.yaml](zikzak_inappwebview_module/pubspec.yaml#L13-L17), [zikzak_inappwebview_module/pubspec.lock](zikzak_inappwebview_module/pubspec.lock#L653-L697), [.specify/chores/flutter-floor-bump-350/implement.md](.specify/chores/flutter-floor-bump-350/implement.md#L93-L103)

## The Dev ↔ Publish State Transition

```mermaid
stateDiagram-v2
    [*] --> DevState: fresh clone
    DevState: DEV STATE<br/>dependencies: ^6.5.0<br/>dependency_overrides: ../sibling
    PublishState: PUBLISH STATE (publish-VERSION branch)<br/>dependencies: ^VERSION only<br/>dependency_overrides: stripped
    DevState --> PublishState: prepare_for_publish.sh
    PublishState --> PublishState: publish.sh (8 packages, in order)
    PublishState --> [*]: push_to_master.sh (merge + tag)
    PublishState --> DevState: re-append overrides BY HAND
    DevState --> DevState: restore_dev_setup.sh (writes path: — drives analyze red)
```

`prepare_for_publish.sh` does four mechanical things per package: rewrites `version:` to the argument, converts each sibling entry to `^$VERSION` (four separate `sed`/`awk` strategies, including multi-line and malformed forms), deletes `bare path:` lines, then deletes the entire `dependency_overrides:` block. It also refuses to run if any package's override block contains a `git:` source, because publishing would silently drop the fork and substitute whatever the plain constraint resolves to.

Sources: [scripts/prepare_for_publish.sh](scripts/prepare_for_publish.sh#L117-L197), [scripts/prepare_for_publish.sh](scripts/prepare_for_publish.sh#L52-L83)

The return trip is the manual, error-prone half. Restoring by hand means appending a `dependency_overrides:` block to each pubspec — seven platform packages for the umbrella, `platform_interface` for each platform package, plus `zikzak_webview_windows` for the Windows facade, and nothing at all for `platform_interface` — then verifying with `flutter analyze --no-fatal-infos` that `invalid_dependency` is 0.

Sources: [PUBLISH.md](PUBLISH.md#L75-L89)

## Version Constants: One Authoring Point

Every published version and every key third-party pin is authored in one Dart file. `tool/versions.dart` declares `packageVersion = '6.5.0'` plus the Zorphy and zuraffa constants; `tool/update_readmes.dart` imports it and regex-rewrites the install snippets in the root and umbrella READMEs, and the recorded version sentence in `AGENTS.md`. The rule is absolute: never hand-edit a version string in a pubspec or a README — edit the constant, run the updater, and let `prepare_for_publish.sh` propagate the value into the nine pubspecs and the sub-package changelogs.

| Constant | Current value | Consumed by |
| :--- | :--- | :--- |
| `packageVersion` | 6.5.0 | `update_readmes.dart` → READMEs + AGENTS.md; publish scripts read `version:` from pubspecs |
| `zorphyVersion` / `zorphyAnnotationVersion` | 2.4.6 | documentation only — no script reads these |
| `zuraffaVersion` / `zuraffaFlutterVersion` / `zuraffaSessionVersion` | 7.5.0 | documentation only; the umbrella's real constraint is `zuraffa_session: ^7.5.0` |

Sources: [tool/versions.dart](tool/versions.dart#L1-L24), [tool/update_readmes.dart](tool/update_readmes.dart#L1-L35), [PUBLISH.md](PUBLISH.md#L5-L27), [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L42-L42)

That asymmetry matters for anyone doing dependency maintenance: bumping a constant in `versions.dart` does **not** change what resolves. Only the caret in the pubspec does. The zuraffa entry in the umbrella pubspec also carries a long inline comment recording *why* the constraint rides the unified 7.x family line instead of pinning a patch line, including the closed dart2js/BigInt defect that once forced a `<1.2.0` cap — that comment is the audit trail, and it should be re-verified rather than deleted when Web builds are next touched.

Sources: [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L30-L42)

## How CI Pins the Resolution

Three jobs depend on override behaviour rather than on package source. `resolve-floor` writes a throwaway consumer app whose only real dependency is `equatable: ^3.0.0` plus this checkout, wiring the checkout in through **root-level** `dependency_overrides:` — not direct `path:` dependencies, because pub rejects a graph where one path package depends on a hosted sibling of the same name. It then asserts each watched package resolves `source: path` and that `zuraffa` lands in the 7.x line. `build-ios` and `build-macos` write a two-entry override file into the example app and run the same `source: path` assertion on `pubspec.lock` before building, with the comment spelling out the failure mode: without the assertion, a typo'd override leaves the job compiling the published package and passing forever.

Sources: [.github/workflows/ci.yml](.github/workflows/ci.yml#L161-L254), [.github/workflows/ci.yml](.github/workflows/ci.yml#L381-L402)

| Job | Override mechanism | Assertion |
| :--- | :--- | :--- |
| `resolve-floor` | root `dependency_overrides` on 8 checkout packages | watched names are `source: path`; `zuraffa` is 7.x |
| `build-ios` | 2-entry `pubspec_overrides.yaml` in `zikzak_inappwebview/example` | `zikzak_inappwebview_macos`/iOS + `platform_interface` are `source: path` |
| `build-macos` | 2-entry `pubspec_overrides.yaml` in the example | both names `source: path`, else hard error |
| `build-linux` | 1-entry override in `zikzak_inappwebview_linux/example` | resolves and runs native WPE tests |

Sources: [.github/workflows/ci.yml](.github/workflows/ci.yml#L65-L74), [.github/workflows/ci.yml](.github/workflows/ci.yml#L322-L334), [.github/workflows/ci.yml](.github/workflows/ci.yml#L368-L380)

## Next Steps

If you are setting up a checkout for the first time, the mechanical sequence — clone, `flutter pub get` per package, verify the resolved sources — is in [Bootstrapping a Local Dev Checkout with dependency_overrides](5-bootstrapping-a-local-dev-checkout-with-dependency_overrides). For how a version actually leaves the building, including the fork's separate publish step and the 20-minute pub.dev propagation timeout, continue to [Release Pipeline: Version Constants, Publish Ordering, and the Windows Fork Exception](34-release-pipeline-version-constants-publish-ordering-and-the-windows-fork-exception). To understand *why* the graph has this particular shape — `default_package`, `implements`, `pluginClass`, `dartPluginClass` — see [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass), and for the seam that all seven platform packages converge on, see [The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration). The dependency rule that most affects day-to-day contribution — including the CI matrices that do and do not cover each package — is summarised in [Contributing a Change: PR Flow, Conventions, and What Review Looks Like](9-contributing-a-change-pr-flow-conventions-and-what-review-looks-like).