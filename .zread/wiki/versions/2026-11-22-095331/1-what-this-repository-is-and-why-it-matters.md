This page answers one question before you write a line of code: **what is `zikzak_inappwebview`, and what problem does it exist to solve?** By the end you should know what the repository produces, which platforms it reaches, how its ten packages relate, and why a *fork* of an existing plugin turned into an actively engineered project rather than a stale copy. Everything here is verified against the tree; deeper mechanics belong to later pages.

## The One-Sentence Version

`zikzak_inappwebview` is a **Flutter plugin that puts a real, system WebView inside your Flutter app** — inline in your widget tree, invisible in the background, or wrapped in a full browser window with a toolbar — and it does so identically on **Android, iOS, macOS, Windows, Linux, and Web**. It is a community-driven fork of `flutter_inappwebview`, API-compatible with upstream 6.x, published as fork version 6.5.0 under the Apache 2.0 license. Sources: [README.md](README.md#L15-L16), [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L1-L10)

The reason it matters is more specific than "a WebView widget." Flutter gives you beautiful native UI but no first-party way to render arbitrary web content with script control, cookie access, and navigation interception. Platform channels can bridge to a WebView, but the surface is enormous: DOM injection, request interception, per-profile cookies, content blockers, file choosers, authentication challenges, downloads, WebAuthn. This repository is the disciplined implementation of that entire surface — and, crucially, the **maintenance response** to the fact that upstream stopped keeping pace. Sources: [AGENTS.md](AGENTS.md#L188-L197), [UPSTREAM_ISSUES_TRIAGE.md](UPSTREAM_ISSUES_TRIAGE.md#L1-L10)

## Why a Fork Exists at All

Upstream `flutter_inappwebview` accumulated **156 open issues**, triaged in this repository by priority and platform: roughly 30 critical (crashes, security vulnerabilities, platform regressions), 40 high, 45 medium, and 30 low. About 95 are defects; Android accounts for ~45 and iOS ~40. Rather than leaving consumers to interpret that backlog, the project triaged every issue and marked which ones are already resolved or structurally inapplicable here — SPM support, the 16 KB page-size problem, `getSerializable()` deserialization (CWE-502), R8/BackEvent minification, and the entire class of "Windows C++ crash" issues that cannot apply to a pure-Dart Windows facade. Sources: [UPSTREAM_ISSUES_TRIAGE.md](UPSTREAM_ISSUES_TRIAGE.md#L12-L45), [UPSTREAM_ISSUES_TRIAGE.md](UPSTREAM_ISSUES_TRIAGE.md#L47-L70)

That triage table is the clearest statement of intent in the repository: this fork does not promise "upstream plus fixes," it promises a **documented, per-issue position**. When you hit a WebView problem, you can look up whether it is a known upstream issue, whether it applies to your platform, and what this fork did about it.

## Three Ways to Embed the Web

Every capability in this repository serves one of three embedding modes. Understanding which mode you need tells you which parts of the codebase you will ever touch.

| Mode | Entry point | Has visible UI? | Typical use |
| --- | --- | --- | --- |
| **Inline WebView** | `InAppWebView` widget | Yes — a composited platform view inside your widget tree | Embedded page, checkout flow, docs viewer, hybrid app screens |
| **Headless WebView** | `HeadlessInAppWebView` | No — runs off-screen | Scraping, pre-rendering, token acquisition, data extraction, HTTP pre-initialization |
| **In-app browser** | `InAppBrowser` / `ChromeSafariBrowser` | Yes — a separate browser window with toolbar and progress bar | OAuth flows, external-link handling that must stay in-app |

The inline widget is the primary API: you give it an `initialUrlRequest` and receive a controller through `onWebViewCreated`, which is your handle for everything else. Sources: [README.md](README.md#L77-L87), [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L23-L23), [main.dart](zikzak_inappwebview/lib/src/main.dart#L1-L22)

Headless mode carries a subtlety beginners trip over immediately: constructing a headless WebView does **not** start it. The native instance is created and the URL loaded only when `run()` is called, so `evaluateJavascript` silently returns nothing beforehand. This is by design, but it surprises people. Sources: [INSIGHTS.md](INSIGHTS.md#L26-L30)

## Platform Coverage and Honest Minimums

The plugin reaches six platforms through genuinely different native technologies, not one abstraction wrapped six times. That difference is the single most important thing to understand before you form expectations about behavior parity.

| Platform | Native engine | Language | Minimum runtime |
| --- | --- | --- | --- |
| Android | `androidx.webkit` 1.15.0 | Java 17 | API 24+ (Android 7.0) |
| iOS | WKWebView via Swift Package Manager | Swift | iOS 15.0+ |
| macOS | WKWebView via Swift Package Manager | Swift | macOS 12.0+ |
| Windows | WebView2 via the `zikzak_webview_windows` fork | Dart facade + C++ fork | Windows 10 + WebView2 Runtime |
| Linux | WPE WebKit, headless `WPEPlatform` backend | C++ | WPE WebKit 2.50+ |
| Web | Browser DOM via `dart:js_interop` | Pure Dart | Any modern browser |

Flutter's floor is **3.50.0** across all packages, raised because the iOS platform-view "rendering layer confusion" regression is only fixed from that release. Sources: [README.md](README.md#L61-L71), [CHANGELOG.md](CHANGELOG.md#L1-L13), [build.gradle](zikzak_inappwebview_android/android/build.gradle#L33-L62)

Two caveats follow directly from the table, and both are documented rather than hidden. Linux moved off WebKitGTK to **WPE WebKit** in 6.4.0 — pages render off-screen and are shown as a Flutter texture, which means Linux behavior is not "desktop WebKit" in any sense you might assume. The Web implementation is **deliberately incomplete**: APIs that the browser cannot honestly provide (screenshot, PDF) return `null` instead of faking success. Treat platform capability as a matrix you verify, not a promise you inherit. Sources: [CHANGELOG.md](CHANGELOG.md#L30-L36), [AGENTS.md](AGENTS.md#L296-L302), [zikzak_inappwebview_web.dart](zikzak_inappwebview_web/lib/zikzak_inappwebview_web.dart#L1-L10)

## Architecture at a Glance

The repository is a **monorepo of ten independent pub packages that together form one federated plugin**. It is not an app; it is not one package with folders. Your application depends on exactly one package — the umbrella `zikzak_inappwebview` — and Flutter resolves the matching platform implementation automatically at build time.

```mermaid
graph TD
    App["Your Flutter App"] --> Umbrella["zikzak_inappwebview<br/>umbrella · v6.5.0<br/>widgets + controller facades"]
    Umbrella --> PI["zikzak_inappwebview_platform_interface<br/>abstract facades + Zorphy entities"]
    Umbrella --> Android["zikzak_inappwebview_android<br/>Java · androidx.webkit"]
    Umbrella --> iOS["zikzak_inappwebview_ios<br/>Swift · WKWebView · SPM"]
    Umbrella --> macOS["zikzak_inappwebview_macos<br/>Swift · WKWebView · SPM"]
    Umbrella --> Win["zikzak_inappwebview_windows<br/>Dart facade"]
    Umbrella --> Linux["zikzak_inappwebview_linux<br/>C++ · WPE WebKit"]
    Umbrella --> Web["zikzak_inappwebview_web<br/>pure Dart · js_interop"]
    Win --> Fork["zikzak_webview_windows<br/>BSD-3 fork · v0.5.0 · own version line"]
    Module["zikzak_inappwebview_module<br/>intelligence layer · dev-only"] -.->|"public API only"| Umbrella

    style PI fill:#e8f0ff
    style Fork fill:#fff0e0
    style Module fill:#f0ffe8
```

Read the diagram bottom-up: the **platform interface is the seam**. It declares abstract facades for every capability, and each platform package supplies the concrete implementation. Nothing in the umbrella knows which engine it is talking to. The orange node is the one structural exception worth internalizing early — `zikzak_webview_windows` is a **BSD-3 fork of `webview_windows` 0.4.0** that exists solely because the WebView2 DevTools protocol API is in no hosted upstream release; it carries its own version line (0.5.0) and is published separately and first. Sources: [AGENTS.md](AGENTS.md#L205-L238), [AGENTS.md](AGENTS.md#L240-L266), [PUBLISH.md](PUBLISH.md#L29-L47)

## Ten Packages, One Dependency Graph

| # | Package | Version | Role |
| --- | --- | --- | --- |
| 1 | `zikzak_webview_windows` | 0.5.0 | Forked WebView2 native layer (own version line, published first) |
| 2 | `zikzak_inappwebview_platform_interface` | 6.5.0 | Abstract facades, method channels, 97 Zorphy entity families |
| 3–8 | `zikzak_inappwebview_{android,ios,web,macos,windows,linux}` | 6.5.0 | One platform implementation each |
| 9 | `zikzak_inappwebview` | 6.5.0 | Umbrella — the only package your app imports |
| 10 | `zikzak_inappwebview_module` | 0.0.1-dev | Intelligence layer; `publish_to: none`, never published |

Nine packages publish to pub.dev in a strict dependency order; the module is development-only. The scale is real: roughly **660 Dart files** across the packages' `lib/`, plus about 253 Swift, 161 Java, and 306 C/C++ files of native implementation, and 164 test files. The platform interface alone carries 274 hand-written Dart files alongside 88 generated `.zorphy.dart` and 88 generated `.g.dart` outputs. Sources: [PUBLISH.md](PUBLISH.md#L29-L47), [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L56-L71), [module pubspec](zikzak_inappwebview_module/pubspec.yaml#L1-L8), [AGENTS.md](AGENTS.md#L222-L232)

Your first import pulls the umbrella barrel, which re-exports the platform interface and the umbrella's feature-grouped `src/main.dart`, plus portable webview sessions. Sources: [zikzak_inappwebview.dart](zikzak_inappwebview/lib/zikzak_inappwebview.dart#L22-L40), [main.dart](zikzak_inappwebview/lib/src/main.dart#L1-L22)

## Two Tiers: Thin Core and Intelligence Layer

The most consequential architectural decision in this repository is a **deliberate split into two tiers**, documented class-by-class in the split map. The **Core tier** stays in the umbrella: widgets, controller facades, the platform interface, native packages — raw platform APIs only. The **Module tier** collects every policy, state-management, and agent-facing capability: the WebView pool, network capture distillation, VCR cassettes, dialogue dismissal rules, session recipes, navigation tracking. Sources: [SPLIT_MAP.md](SPLIT_MAP.md#L9-L27), [AGENTS.md](AGENTS.md#L268-L276)

The module may depend on **only seven named things** from the core — the `InAppWebView` widget, `InAppWebViewController`, `HeadlessInAppWebView`, `CookieManager`, the raw capture-event stream, `InAppBrowser`, and `ChromeSafariBrowser` — and must never import platform-interface internals. This is not a guideline; it is a **mechanically enforced gate**. `scripts/grep_gate.sh` fails if any module-tier identifier appears in core, and fails if the module imports the platform interface directly, with a single carve-out for the raw capture-event JavaScript plumbing that must stay near the WebView. Sources: [SPLIT_MAP.md](SPLIT_MAP.md#L15-L27), [SPLIT_MAP.md](SPLIT_MAP.md#L128-L134), [grep_gate.sh](scripts/grep_gate.sh#L14-L30), [grep_gate.sh](scripts/grep_gate.sh#L53-L60)

Why does this matter to a beginner? Because it tells you **where a new feature belongs**. If your change is "call the native API," it goes in core. If your change is "decide, cache, pool, filter, or record," it goes in the module. Getting this wrong fails CI, not review discussion.

## The Controller Is a Set of Facades, Not a Monolith

The app-facing `InAppWebViewController` could have become a thousand-line god object. It did not. The growing API surface is grouped into **four lazily-created domain facades** — `navigation`, `javaScript`, `cookies`, and `settings` — while the original flat methods remain as thin delegates so existing code keeps compiling. When you learn the API, you learn four neighborhoods, not one sprawl. Sources: [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L47-L69), [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L72-L133)

A second design commitment shows up in the headless tier: instance limits are **explicit and platform-aware** rather than silently unbounded. The registry config has no universal default on purpose — native managers hard-stop at 3 instances on iOS/Android and 5 on macOS, so a Dart-side default could promise capacity the platform then refuses. Sources: [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L8-L35)

## Why This Fork Is Worth Trusting

Forks usually decay. This one has the machinery of a maintained product, and four pieces of evidence tell you so.

**A written constitution with TDD as a non-negotiable.** Every behavior change must be driven by a test observed failing first, recorded in `specs/<feature>/tdd/cycle-log.md`; tests are never weakened or skipped to reach green; refactoring happens only on a green suite and never in the same commit as a behavior change. Sources: [constitution.md](.specify/memory/constitution.md#L15-L28)

**A real CI gate.** A 21-job matrix runs `flutter analyze --no-fatal-infos` and `flutter test` per package on every push to `master` and every PR, plus dedicated jobs that actually **compile** the iOS and macOS Swift sources and build the Linux WPE plugin on amd64 and arm64. That last point is not pedantry: the macOS package's tests read `.swift` files as text and assert on their shape, so they passed for months while nothing compiled the package at all. Sources: [AGENTS.md](AGENTS.md#L406-L406), [CHANGELOG.md](CHANGELOG.md#L199-L201), [ci.yml](.github/workflows/ci.yml#L1-L40)

**Spec-driven development with an audit trail.** Features live in `specs/<NNN>-<slug>/` as spec, plan, tasks, and TDD logs — sixteen spec folders exist. Bug work lives in `.specify/bugs/<slug>/` with assessment and issue documents; thirty-three such folders exist. When a fix lands, the reasoning behind it is recoverable. Sources: [AGENTS.md](AGENTS.md#L415-L415), [001 spec](specs/001-screenshot-pdf-export/spec.md#L1-L25)

**Hard-won platform knowledge written down.** `INSIGHTS.md` records only non-obvious findings, and they are the kind you would otherwise rediscover painfully: `NSView.isOpaque` is read-only on macOS while `UIView.isOpaque` is writable on iOS; `allowsInlineMediaPlayback` does not exist on macOS at any version, so an `#available` guard does not save you; `webAuthenticationSupport` is inert on Apple platforms because passkeys are gated by the host app's `webcredentials` entitlement, not by a WebView setting. Sources: [INSIGHTS.md](INSIGHTS.md#L6-L19), [INSIGHTS.md](INSIGHTS.md#L34-L40)

The release cadence backs this up. The changelog shows sustained, specific, per-platform work — 6.5.0 alone lands a FIFO queue for headless registrations that time out instead of crashing when the pool is busy, plus the Flutter floor bump — with every entry naming the issue it closes. Sources: [CHANGELOG.md](CHANGELOG.md#L1-L13), [CHANGELOG.md](CHANGELOG.md#L15-L28)

## Repository Map

```
zikzak_inappwebview/                  ← the umbrella you import
  lib/src/
    in_app_webview/                   ← widget, controller, headless, registry,
    │                                   4 domain controllers, network capture
    in_app_browser/                   ← browser window
    chrome_safari_browser/            ← SFSafariViewController / Custom Tabs
    cookie_manager.dart  proxy_controller.dart  tracing_controller.dart
    session_recipe/  navigation_tracker/  dialogue_dismisser/   ← intelligence
    webview_sessions/                 ← portable sessions (spec 014)
    webview_navigation_guards.dart    ← security helpers
  example/                            ← runnable app + integration_test/ (E2E)
  .gym/                               ← GYM exercises

zikzak_inappwebview_platform_interface/   ← the seam; entities in domain/entities/
zikzak_inappwebview_{android,ios,macos,windows,linux,web}/  ← implementations
zikzak_webview_windows/               ← forked WebView2 native (own version)
zikzak_inappwebview_module/           ← intelligence tier (dev-only)

specs/       16 feature folders (spec · plan · tasks · tdd)
.specify/    constitution, bugs/ (33), extensions, workflows
scripts/     publish + grep_gate + local CI
AGENTS.md  SPLIT_MAP.md  INSIGHTS.md  PUBLISH.md  UPSTREAM_ISSUES_TRIAGE.md
```

Two adjacent directories are worth naming so you do not mistake them for the product: `orders_lab/` is a real Flutter app built *on* the plugin (an authenticated-orders agent with an E2E test), and the multiple `.agents/`, `.claude/`, `.kimi-code/`, `.opencode/` trees are **AI-agent skill definitions for the Spec-Kit workflow**, mirrored per tool. Neither is part of the published plugin. Sources: [AGENTS.md](AGENTS.md#L205-L238), [orders_lab/README.md](orders_lab/README.md#L1-L5)

## Is This the Right Plugin for You?

| You should use it if… | Look elsewhere if… |
| --- | --- |
| You need real script control: `evaluateJavascript`, user scripts, `callHandler` round-trips | You only need to display a static HTML string (a `Text` widget with a renderer suffices) |
| You need cookie/storage access, per-profile isolation, or portable sessions | You need pixel-perfect parity across six engines — the engines genuinely differ |
| You need a headless browser for scraping or pre-rendering | You need Web support for screenshot/PDF (deliberately stubbed) |
| You need OAuth, passkeys, or file uploads inside embedded web content | You cannot meet the Flutter 3.50 / Android API 24 / iOS 15 floors |
| You want a plugin with a documented position on 156 upstream issues | You require an official first-party Flutter plugin |

One migration detail will bite you if nobody mentions it: the injected JavaScript bridge global is **`window.zikzak_inappwebview`**, not `window.flutter_inappwebview`. The `flutterInAppWebViewPlatformReady` event name is unchanged. If you are porting existing web code, that rename is the one required edit. Sources: [README.md](README.md#L89-L106), [AGENTS.md](AGENTS.md#L199-L201)

## Where to Go Next

Work through the **Get Started** pages in order — each assumes the previous one.

1. [Quick Start: Your First InAppWebView on Any Platform](2-quick-start-your-first-inappwebview-on-any-platform) — get a WebView rendering, on your machine, today.
2. [Monorepo Layout: Ten Packages, One Federated Plugin](3-monorepo-layout-ten-packages-one-federated-plugin) — the full package-by-package map and how `default_package` resolution picks your implementation.
3. *Environment and Toolchain Setup* → [Platform Requirements and SDK Floor (Android, iOS, macOS, Windows, Linux, Web)](4-platform-requirements-and-sdk-floor-android-ios-macos-windows-linux-web), then [Bootstrapping a Local Dev Checkout with dependency_overrides](5-bootstrapping-a-local-dev-checkout-with-dependency_overrides), then [Running the Example App Across Desktop and Mobile Targets](6-running-the-example-app-across-desktop-and-mobile-targets).
4. *Migrating from Upstream* → [Migrating from flutter_inappwebview: Import Swap and the Bridge Global Rename](7-migrating-from-flutter_inappwebview-import-swap-and-the-bridge-global-rename), and if you are not a Zuraffa consumer, [Consuming the Value-Add Tier Without Zuraffa (Non-Zuraffa Consumer Paths)](8-consuming-the-value-add-tier-without-zuraffa-non-zuraffa-consumer-paths).
5. [Contributing a Change: PR Flow, Conventions, and What Review Looks Like](9-contributing-a-change-pr-flow-conventions-and-what-review-looks-like) — how a change becomes a merge here.

Then jump into **Deep Dive**. If you want the architectural spine first, read [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass), [The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration), and [Two-Tier Split: Core Plugin vs. Module Intelligence Layer](12-two-tier-split-core-plugin-vs-module-intelligence-layer). For the API you will actually call, go to [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings) and [InAppWebView Widget: Creation Params, Callbacks, and Settings](16-inappwebview-widget-creation-params-callbacks-and-settings).