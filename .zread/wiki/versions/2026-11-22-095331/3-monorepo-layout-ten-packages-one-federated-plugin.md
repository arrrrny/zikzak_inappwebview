This page is the map. The repository root holds ten Flutter/Dart packages, four example apps, and a set of automation scripts — and your app only ever depends on **one** of those ten. Everything else exists so that single dependency can behave like a native plugin on six platforms without any of the platform code leaking into your `pubspec.yaml`. By the end of this page you should be able to look at any file path in this repo and immediately name the package that owns it, and know whether that package ships to pub.dev or only exists for local development.

## Why one plugin needs ten directories

Flutter's plugin system registers exactly one plugin per platform per package. A webview that wants real native implementations — Android's `android.webkit.WebView`, Apple's `WKWebView`, Linux's WPE WebKit, Windows' WebView2 — cannot put all of them in one directory, because each needs its own build system, its own language, and its own Gradle/SPM/CMake wiring. The **federated plugin** pattern solves this by splitting the work: one *app-facing* package that your app imports, plus one *implementation* package per platform. The link between them is declared in `pubspec.yaml`, not in Dart code. The app-facing package lists, for each operating system, which package should be pulled in; each implementation package declares which app-facing plugin it implements. `zikzak_inappwebview` is the app-facing package, and the six platform packages below it all carry the same `implements: zikzak_inappwebview` marker, which is what makes pub treat them as one plugin family rather than six unrelated dependencies.

The consequence for you as a reader is simple: **`zikzak_inappwebview/lib/` never contains Kotlin, Swift, Objective-C, or C++.** It contains Dart that talks to abstract interfaces, and the abstract interfaces live in their own package so that both sides can agree on the contract without depending on each other.

| Term | Where you write it | What it does |
| --- | --- | --- |
| `default_package` | App-facing package's `pubspec.yaml`, under `flutter.plugin.platforms.<os>` | Names the package pub should resolve for that OS. This is the entry point of the whole chain. |
| `implements` | Implementation package's `pubspec.yaml`, under `flutter.plugin` | Declares "I am an implementation of *that* plugin". Keeps the family grouped in pub's solver and tooling. |
| `dartPluginClass` | Implementation package's `pubspec.yaml` | The Dart class the Flutter tool calls `registerWith()` on at startup. This is how the implementation installs itself. |
| `pluginClass` | Implementation package's `pubspec.yaml` | The **native** class (Java/Swift/C++) Flutter's registrant instantiates for method-channel setup. Dart-only packages omit it. |
| `fileName` | Web and pure-Dart plugin packages | The library file the generated registrant imports for the `pluginClass`. |

Sources: [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L56-L70), [pubspec.yaml](zikzak_inappwebview_android/pubspec.yaml#L44-L50), [CONTRIBUTING.md](CONTRIBUTING.md#L31-L33)

## The ten packages at a glance

Eight of the ten packages share a single version number and ship in lockstep. One — the Windows engine fork — sits on its own version line and publishes first. One is not published at all. Understanding which of those three categories a package falls into will save you from a surprising number of wrong assumptions about where a change needs to go.

| # | Directory | Package name | Version | Role | Ships to pub.dev? | Native code? |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | `zikzak_inappwebview/` | `zikzak_inappwebview` | 6.5.0 | App-facing plugin + Dart core (widgets, controller facades) | Yes, last | No |
| 2 | `zikzak_inappwebview_platform_interface/` | `zikzak_inappwebview_platform_interface` | 6.5.0 | The seam: abstract platform interfaces, shared types, Zorphy entities | Yes, first of the 8 | No |
| 3 | `zikzak_inappwebview_android/` | `zikzak_inappwebview_android` | 6.5.0 | Android implementation (`androidx.webkit`) | Yes | 160 Java files |
| 4 | `zikzak_inappwebview_ios/` | `zikzak_inappwebview_ios` | 6.5.0 | iOS implementation (WKWebView, SwiftPM) | Yes | 145 Swift files |
| 5 | `zikzak_inappwebview_macos/` | `zikzak_inappwebview_macos` | 6.5.0 | macOS implementation (WKWebView, SwiftPM) | Yes | 77 Swift files |
| 6 | `zikzak_inappwebview_linux/` | `zikzak_inappwebview_linux` | 6.5.0 | Linux implementation over WPE WebKit | Yes | 71 `.cc` + 96 `.h` |
| 7 | `zikzak_inappwebview_windows/` | `zikzak_inappwebview_windows` | 6.5.0 | Windows facade — **pure Dart**, no native dir | Yes | No |
| 8 | `zikzak_inappwebview_web/` | `zikzak_inappwebview_web` | 6.5.0 | Web implementation (deliberately stubbed capabilities) | Yes | No |
| 9 | `zikzak_webview_windows/` | `zikzak_webview_windows` | **0.5.0** | WebView2 engine fork of `webview_windows`; the only C++ behind package #7 | Yes, separately, **first** | 11 `.cc` + 13 `.h` |
| 10 | `zikzak_inappwebview_module/` | `zikzak_inappwebview_module` | **0.0.1-dev** | Intelligence tier: pool, capture, VCR, ports | **No** (`publish_to: none`) | No |

Sources: [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L3-L3), [pubspec.yaml](zikzak_inappwebview_platform_interface/pubspec.yaml#L3-L29), [pubspec.yaml](zikzak_inappwebview_web/pubspec.yaml#L10-L26), [pubspec.yaml](zikzak_webview_windows/pubspec.yaml#L3-L25), [pubspec.yaml](zikzak_inappwebview_module/pubspec.yaml#L1-L17)

## The annotated repository tree

Read this top-down: packages first, then the four example apps, then the automation surface. The two lines that surprise most newcomers are `zikzak_inappwebview_windows` having no `windows/` directory and `zikzak_webview_windows` being a separate package entirely — the Windows implementation is split in two because the WebView2 engine is an upstream fork on its own release cadence.

```
.
├── zikzak_inappwebview/                  # 1. APP-FACING — what your app imports
│   ├── lib/zikzak_inappwebview.dart      #    the barrel: re-exports platform_interface + src
│   ├── lib/src/                          #    Dart core: widgets, controller facades
│   ├── example/                         #    the main demo app (android/ios/macos/linux/web/windows)
│   ├── pubspec.yaml                     #    declares default_package for all 6 OSes
│   └── test/                            #    29 test files
│
├── zikzak_inappwebview_platform_interface/   # 2. THE SEAM — largest package (450 Dart files)
│   ├── lib/src/inappwebview_platform.dart    #   abstract InAppWebViewPlatform + factories
│   ├── lib/src/platform_*.dart               #   one abstract facade per feature area
│   ├── lib/src/types/                        #   shared wire types (network_*, challenges, …)
│   ├── lib/src/domain/entities/              #   Zorphy-generated entities
│   └── lib/src/x509_certificate/             #   ASN.1 / X.509 parsing
│
├── zikzak_inappwebview_android/          # 3. Android impl
│   ├── lib/src/inappwebview_platform.dart    #   dartPluginClass: AndroidInAppWebViewPlatform
│   └── android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/
│                                            #   pluginClass: InAppWebViewFlutterPlugin.java
│
├── zikzak_inappwebview_ios/              # 4. iOS impl (Swift Package Manager, no podspec)
│   ├── lib/src/inappwebview_platform.dart    #   dartPluginClass: IOSInAppWebViewPlatform
│   └── ios/zikzak_inappwebview_ios/          #   Package.swift + Sources/zikzak_inappwebview_ios/
│
├── zikzak_inappwebview_macos/            # 5. macOS impl (Swift Package Manager)
│   ├── lib/src/inappwebview_platform.dart    #   dartPluginClass: MacOSInAppWebViewPlatform
│   └── macos/zikzak_inappwebview_macos/      #   Package.swift + Sources/zikzak_inappwebview_macos/
│
├── zikzak_inappwebview_linux/            # 6. Linux impl (C++ / WPE WebKit)
│   ├── lib/src/                             #   cookie_manager, proxy_controller, in_app_webview, …
│   ├── linux/                               #   71 .cc + 96 .h + CMakeLists.txt + test/
│   └── example/                            #   its own example app (CI runs native ctest here)
│
├── zikzak_inappwebview_windows/          # 7. Windows facade — DART ONLY, no windows/ dir
│   ├── lib/zikzak_inappwebview_windows.dart #   dartPluginClass: ZikzakInAppWebViewWindows
│   └── lib/src/                            #   talks to zikzak_webview_windows
│
├── zikzak_inappwebview_web/              # 8. Web impl — DART ONLY
│   ├── lib/zikzak_inappwebview_web.dart    #   pluginClass: ZikzakInAppWebViewWeb
│   └── lib/src/
│
├── zikzak_webview_windows/               # 9. Windows WebView2 engine (upstream fork, v0.5.0)
│   ├── windows/                            #   webview.cc / texture_bridge.cc / webview_host.cc …
│   └── example/
│
├── zikzak_inappwebview_module/           # 10. INTELLIGENCE TIER — unpublished
│   └── lib/src/{ports,services,models,vcr}/ #   interfaces + pool/capture/VCR implementations
│
├── orders_lab/                           # scratch app: authenticated-orders agent demo
├── scripts/                              # local_ci.sh, grep_gate.sh, prepare_for_publish.sh, publish.sh, …
├── tool/                                 # versions.dart (single source of truth), update_readmes.dart
├── specs/                                # 001…016 spec folders (spec-kit)
├── .specify/                             # spec-kit config, bugs/, chores/, memory/
├── .github/workflows/ci.yml              # the CI gate every package must pass
└── SPLIT_MAP.md                          # which Dart class belongs to core vs module
```

Sources: [zikzak_inappwebview.dart](zikzak_inappwebview/lib/zikzak_inappwebview.dart#L22-L41), [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L29-L52), [zikzak_inappwebview_windows.dart](zikzak_inappwebview_windows/lib/zikzak_inappwebview_windows.dart#L12-L33), [versions.dart](tool/versions.dart#L1-L15)

## How Flutter picks the right implementation

The federation is resolved entirely by the Flutter tool at build time — there is no `if (Platform.isAndroid)` anywhere in the plumbing. The chain below is what happens when you run your app on a given OS, and it is the single most useful mental model in this repository.

```mermaid
flowchart TD
    APP["Your app<br/>imports package:zikzak_inappwebview"]

    UMB["① zikzak_inappwebview<br/>pubspec: flutter.plugin.platforms.&lt;os&gt;.default_package"]
    PI["② zikzak_inappwebview_platform_interface<br/>abstract InAppWebViewPlatform + shared types"]

    AND["③ zikzak_inappwebview_android<br/>dartPluginClass: AndroidInAppWebViewPlatform<br/>pluginClass: InAppWebViewFlutterPlugin (Java)"]
    IOS["③ zikzak_inappwebview_ios<br/>dartPluginClass: IOSInAppWebViewPlatform<br/>pluginClass: InAppWebViewFlutterPlugin (Swift)"]
    MAC["③ zikzak_inappwebview_macos<br/>dartPluginClass: MacOSInAppWebViewPlatform"]
    LIN["③ zikzak_inappwebview_linux<br/>dartPluginClass: LinuxInAppWebViewPlatform<br/>pluginClass: InAppWebViewFlutterPlugin (C++)"]
    WIN["③ zikzak_inappwebview_windows<br/>dartPluginClass: ZikzakInAppWebViewWindows<br/>(no pluginClass — pure Dart)"]
    WEB["③ zikzak_inappwebview_web<br/>pluginClass: ZikzakInAppWebViewWeb"]
    FORK["④ zikzak_webview_windows<br/>WebView2 native engine"]

    MOD["zikzak_inappwebview_module<br/>optional tier — consumes ①'s public API only"]

    APP --> UMB
    UMB --> PI
    UMB -.->|android| AND
    UMB -.->|ios| IOS
    UMB -.->|macos| MAC
    UMB -.->|linux| LIN
    UMB -.->|windows| WIN
    UMB -.->|web| WEB

    AND --> PI
    IOS --> PI
    MAC --> PI
    LIN --> PI
    WIN --> PI
    WEB --> PI
    WIN --> FORK

    MOD -.->|depends on| UMB
```

Two details are worth internalizing. First, **every arrow into the platform interface points one way**: implementation packages depend on `zikzak_inappwebview_platform_interface`, and the platform interface depends on nothing in this repo. That is what makes it a seam rather than a hub. Second, `registerWith()` is the moment of installation — each `dartPluginClass` exposes a static method that assigns `InAppWebViewPlatform.instance`, and after that assignment the app-facing package's facades can construct real platform objects. The Windows box is the visual proof that a federated implementation does not need native code of its own: it is a Dart class registered exactly like the others, and it delegates down into the fork.

Sources: [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L56-L70), [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L29-L52), [inappwebview_platform.dart](zikzak_inappwebview_android/lib/src/inappwebview_platform.dart#L20-L25), [zikzak_inappwebview_web.dart](zikzak_inappwebview_web/lib/zikzak_inappwebview_web.dart#L7-L12), [zikzak_inappwebview_windows.dart](zikzak_inappwebview_windows/lib/zikzak_inappwebview_windows.dart#L30-L33)

## Inside the core: the two-tier split

The app-facing package is not a single undifferentiated blob — it is deliberately split into a **thin core** and an **intelligence module**. The core keeps raw platform plumbing: the widget, the controller, the headless API, cookies, and every other 1:1 mapping onto a native capability. The module owns policy and state: pooling, network-capture distillation, VCR cassettes, dialogue dismissal, session recipes, navigation tracking, and agent-facing tools. The dividing line is written down class by class in `SPLIT_MAP.md`, and it is enforced mechanically: the module may only touch the core's public API (`InAppWebView`, `InAppWebViewController`, `HeadlessInAppWebView`, `CookieManager`, `InAppBrowser`, `ChromeSafariBrowser`, and the raw capture-event types), and `scripts/grep_gate.sh` fails the build if a module file so much as names `zikzak_inappwebview_platform_interface`.

| | Core (`zikzak_inappwebview`) | Module (`zikzak_inappwebview_module`) |
| --- | --- | --- |
| Contents | Widget, controller facades, headless API, cookie/storage/proxy/tracing managers | `src/ports/` (6 interfaces), `src/services/` (pool, capture), `src/vcr/`, `src/models/` |
| Depends on | Platform interface + 6 platform packages | Only `zikzak_inappwebview` (via path) |
| Published | Yes, 6.5.0 | No — `publish_to: none`, version `0.0.1-dev` |
| Change driver | Native capability parity | Policy, state, agent ergonomics |
| Guard | — | `scripts/grep_gate.sh` |

One nuance that trips people up: the module's *port names* are banned from core, but several intelligence-flavoured concrete classes still live in core and are exported from `zikzak_inappwebview/lib/src/main.dart` (`navigation_tracker`, `session_recipe`, `dialogue_dismisser`). The gate passes today because core does not reference the port identifiers — a state that is true but transitional, and `CONSUMER_TRANSITION_PLAN.md` describes the re-export-then-remove window for consumers.

Sources: [SPLIT_MAP.md](SPLIT_MAP.md#L10-L27), [zikzak_inappwebview_module.dart](zikzak_inappwebview_module/lib/zikzak_inappwebview_module.dart#L8-L26), [grep_gate.sh](scripts/grep_gate.sh#L12-L64), [main.dart](zikzak_inappwebview/lib/src/main.dart#L1-L23), [CONSUMER_TRANSITION_PLAN.md](CONSUMER_TRANSITION_PLAN.md#L1-L35)

## One version line, two exceptions

All eight shipping lockstep packages carry the same version — `6.5.0` at the time of writing — and that number has exactly one source of truth: `tool/versions.dart`. Neither the READMEs nor the individual `pubspec.yaml` files are meant to be hand-edited for a version bump; `dart run tool/update_readmes.dart` rewrites documentation references and `scripts/prepare_for_publish.sh` propagates the number to the packages named in its `PACKAGES` array. That array is the authoritative list of the eight lockstep packages, and `PUBLISH.md` records the dependency-respecting publish order: platform interface first, umbrella last, with the Windows fork handled by a separate script before everything else.

The two exceptions are structural, not accidental. `zikzak_webview_windows` is at `0.5.0` because it is a renamed fork of upstream `webview_windows 0.4.0` carrying one extra patch; it must exist on pub.dev before `zikzak_inappwebview_windows` can resolve it, so it publishes first and independently. `zikzak_inappwebview_module` carries `publish_to: none`, which means pub will refuse to publish it and CI never lists it in any matrix — it is consumed only through a path dependency in this checkout.

| Package group | Version | Count | Notes |
| --- | --- | --- | --- |
| Lockstep `zikzak_inappwebview*` | 6.5.0 | 8 | One `packageVersion` constant drives all of them |
| `zikzak_webview_windows` | 0.5.0 | 1 | Fork; own script `publish_windows_fork.sh`; publishes first |
| `zikzak_inappwebview_module` | 0.0.1-dev | 1 | `publish_to: none`; never in CI matrices |

Sources: [versions.dart](tool/versions.dart#L1-L23), [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L41-L49), [PUBLISH.md](PUBLISH.md#L32-L53), [pubspec.yaml](zikzak_webview_windows/pubspec.yaml#L3-L5)

## Local resolution: no workspace root, just overrides

There is no `melos.yaml` and no root `pubspec.yaml` in this repository — nothing at the top level ties the ten packages together at resolution time. Instead, every package that has siblings carries `dependency_overrides` pointing at relative paths, so a plain `flutter pub get` inside any package resolves its siblings from the working tree instead of pub.dev. The umbrella does this in both `pubspec.yaml` and `pubspec_overrides.yaml`; the platform packages do it in `pubspec_overrides.yaml` only. This is what lets you edit the platform interface and Android implementation together and see the effect immediately, and it is also why the publish script has to actively convert those paths back into version constraints before a release. The mechanics of working with this setup are covered in [Bootstrapping a Local Dev Checkout with dependency_overrides](5-bootstrapping-a-local-dev-checkout-with-dependency_overrides).

Sources: [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L111-L125), [pubspec_overrides.yaml](zikzak_inappwebview_android/pubspec_overrides.yaml#L1-L3), [pubspec_overrides.yaml](zikzak_inappwebview_windows/pubspec_overrides.yaml#L1-L5)

## Tests live with their package

Every package owns its own `test/` directory and runs `flutter test` from inside itself. There is no cross-package integration test harness at the root; the closest things to it are the example apps and `orders_lab`, which exist to exercise the whole federation the way a real consumer would. The distribution is lopsided on purpose — the platform interface is by far the largest package and carries the largest test surface, while the two Dart-only facades (Windows, Web) are thin enough that a handful of files cover them.

| Package | Dart files in `lib/` | Test files in `test/` | In CI analyze matrix | In CI test matrix |
| --- | --- | --- | --- | --- |
| `zikzak_inappwebview_platform_interface` | 450 | 40 | Yes | Yes |
| `zikzak_inappwebview` | 73 | 29 | Yes | Yes |
| `zikzak_inappwebview_android` | 38 | 8 | No | No |
| `zikzak_inappwebview_ios` | 35 | 18 | Yes | Yes |
| `zikzak_inappwebview_linux` | 27 | 11 | Yes | Yes |
| `zikzak_inappwebview_macos` | 11 | 20 | Yes | Yes |
| `zikzak_inappwebview_web` | 6 | 1 | Yes | Separate job, `--platform chrome` |
| `zikzak_inappwebview_windows` | 5 | 7 | Yes | Yes |
| `zikzak_webview_windows` | 4 | 1 | Yes | Yes |
| `zikzak_inappwebview_module` | 12 | 2 | No | No |

The Android gap is worth knowing about before you file a bug: `zikzak_inappwebview_android` appears in neither matrix, only inside the resolution-guard job's `dependency_overrides` block. Android coverage in CI comes from build jobs rather than the analyze/test matrices, so an analyzer warning in the Android Dart layer will not turn the check red the way it would for iOS or macOS.

Sources: [ci.yml](.github/workflows/ci.yml#L91-L159), [ci.yml](.github/workflows/ci.yml#L204-L223)

## Where should I make my change?

Use this as a lookup table. Every row is a real boundary in this repo, and picking the wrong row is the most common cause of a change that compiles but has no effect.

| If you are changing… | Edit here | Do **not** edit |
| --- | --- | --- |
| A public type both native and Dart sides must agree on | `zikzak_inappwebview_platform_interface/lib/src/` | The generated files under `lib/src/domain/entities/` |
| Android behaviour (Java) | `zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/` | The Dart core |
| iOS or macOS behaviour (Swift) | `zikzak_inappwebview_ios/ios/…/Sources/` or `zikzak_inappwebview_macos/macos/…/Sources/` | The other Apple package — they diverge |
| Linux behaviour (C++) | `zikzak_inappwebview_linux/linux/` | `zikzak_webview_windows/` |
| Windows behaviour, Dart side | `zikzak_inappwebview_windows/lib/` | `zikzak_webview_windows/` (unless it is an engine bug) |
| Windows WebView2 engine behaviour | `zikzak_webview_windows/windows/` | The Windows facade |
| A new controller facade or widget | `zikzak_inappwebview/lib/src/` **and** the matching `platform_*` file in the interface package | Directly in a platform package |
| Pooling, capture policy, VCR, agent tools | `zikzak_inappwebview_module/lib/src/` | `zikzak_inappwebview/lib/src/` (the grep gate will fail you) |
| A version number | `tool/versions.dart` | Any README or `pubspec.yaml` |
| Publish ordering | `scripts/prepare_for_publish.sh` + `PUBLISH.md` | Individual changelogs by hand |

Sources: [SPLIT_MAP.md](SPLIT_MAP.md#L128-L134), [CONTRIBUTING.md](CONTRIBUTING.md#L33-L34), [versions.dart](tool/versions.dart#L1-L14)

## Where to go next

Now that the map is in your head, the natural next step is to understand the mechanics of the federation itself: [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass) takes each row of the terminology table above and traces it through Flutter's generated registrants, while [The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration) opens the largest package in the repo and shows how one abstract class fans out into every feature area. If the two-tier split caught your attention, [Two-Tier Split: Core Plugin vs. Module Intelligence Layer](12-two-tier-split-core-plugin-vs-module-intelligence-layer) is the deeper treatment, and [Package Dependency Graph and Local Version Management](14-package-dependency-graph-and-local-version-management) formalizes the resolution behaviour that this page only sketched. To go hands-on before reading further, [Bootstrapping a Local Dev Checkout with dependency_overrides](5-bootstrapping-a-local-dev-checkout-with-dependency_overrides) and [Running the Example App Across Desktop and Mobile Targets](6-running-the-example-app-across-desktop-and-mobile-targets) will get you a working checkout.