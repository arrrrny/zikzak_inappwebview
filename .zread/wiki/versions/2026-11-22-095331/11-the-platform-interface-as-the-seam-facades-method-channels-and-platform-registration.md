The federated wiring in [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass) explains *how Flutter selects* a platform package. This page examines what happens on the far side of that selection: the `zikzak_inappwebview_platform_interface` package, which defines a single abstract factory (`InAppWebViewPlatform`), the abstract per-resource controllers it vends, and the **method-channel topology** those controllers use to reach native code. It also documents the domain-facade layer that was layered onto the seam twice — once on the platform-interface side of the boundary and once on the app-facing side — and shows why both layers are pure forwarding facades rather than re-partitioned implementations. Everything here is verifiable from source; the boundary's *behavioral* consequences are covered in the controller and native pages linked at the end.

## The Seam in One Object: `InAppWebViewPlatform` as an Abstract Factory

The entire contract between Dart application code and platform implementations reduces to one abstract class. `InAppWebViewPlatform` extends Flutter's `PlatformInterface` and holds a private verification token, a nullable static instance, and roughly thirty `createPlatform*` methods that act as a **typed abstract factory**: each method accepts a `Platform*CreationParams` value object and returns the corresponding abstract `Platform*` resource. The base implementation of every factory method throws `UnimplementedError` with a message naming the missing capability, so an incomplete port fails loudly at the point of use rather than silently returning null. Critically, the class carries no channel names, no serialization logic, and no state — it is a pure dispatch table.

Two factory methods deviate from the `create*`/`create*Static` pairing and return concrete defaults instead of throwing: `createPlatformInAppLocalhostServer` returns a `DefaultInAppLocalhostServer`, giving every port the Dart-side localhost server for free unless it deliberately overrides. The `*Static` variants deserve particular attention because they are not a convenience — they are the seam's answer to Dart's lack of static inheritance. Operations like `WebViewFeature.isFeatureSupported` or `CookieManager.instance()` are conceptually static, yet there is no static dispatch in Dart, so the interface vends an **empty throwaway instance** whose only job is to carry the static call to native. Ports that do not support a capability still implement the corresponding `create*Static` to return a stub, precisely so that the static query path degrades to "unsupported" instead of raising a missing-implementation error.

Sources: [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L29-L52), [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L430-L448), [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L462-L492), [inappwebview_platform.dart](zikzak_inappwebview_linux/lib/src/inappwebview_platform.dart#L60-L74), [inappwebview_platform.dart](zikzak_inappwebview_linux/lib/src/inappwebview_platform.dart#L118-L137), [inappwebview_platform.dart](zikzak_inappwebview_linux/lib/src/inappwebview_platform.dart#L205-L227)

## The Token Protocol: Who Verifies Whom, and When

The seam is enforced by `plugin_platform_interface`'s token handshake, and it is applied at **two distinct moments** that are easy to conflate. Understanding the asymmetry matters when you add a new platform resource, because getting it wrong produces either a runtime `AssertionError` or, worse, an unverified object escaping into application code.

```mermaid
sequenceDiagram
    autonumber
    participant App as App code
    participant PI as Platform interface (abstract)
    participant Reg as InAppWebViewPlatform.instance
    participant Impl as Platform impl object

    Note over Reg,Impl: Phase 1 — registration (once per engine)
    Reg->>Impl: construct (e.g. AndroidInAppWebViewPlatform())
    Impl-->>Reg: InAppWebViewPlatform.instance = impl
    Reg->>Impl: PlatformInterface.verify(instance, _token)
    Note over Reg: AssertionError if not extends<br/>InAppWebViewPlatform

    Note over App,Impl: Phase 2 — per-resource acquisition
    App->>PI: PlatformInAppWebViewController(params)
    PI->>Reg: instance!.createPlatformInAppWebViewController(params)
    Reg-->>PI: AndroidInAppWebViewController
    PI->>Impl: PlatformInterface.verify(result, _token)
    Note over PI: Second token check on the<br/>RETURNED object
    PI-->>App: verified controller
```

Phase one runs inside the `instance` setter: assignment is rejected if the value is null, and `PlatformInterface.verify` throws unless the candidate's class chain reaches `InAppWebViewPlatform` with the matching token. Phase two runs inside each **factory constructor on the abstract resource class**. `PlatformInAppWebViewController` has a factory (not a normal constructor) that asserts the instance is registered, calls the platform's `createPlatformInAppWebViewController`, then verifies the returned object against its own `_token` before handing it back. The same shape repeats verbatim in `PlatformCookieManager`, `PlatformInAppWebViewWidget`, and every other abstract resource — roughly thirty `PlatformInterface` subclasses carry their own token. The protected `.implementation` constructor exists solely so platform subclasses can `super(token: _token)` and pass that second check; it is documented as never to be called from app code, and indeed it cannot be, since only the factory is publicly reachable in the usual construction path.

Sources: [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L30-L52), [platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L55-L111), [platform_cookie_manager.dart](zikzak_inappwebview_platform_interface/lib/src/platform_cookie_manager.dart#L45-L73), [platform_inappwebview_widget.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_widget.dart#L166-L193), [README.md](zikzak_inappwebview_platform_interface/README.md#L1-L21)

## Three Tiers of Facade, and What Each One Costs

The word "facade" appears at three different layers of this codebase, and conflating them is the most common source of confusion when reading a call site. The distinction that resolves it: **tier 1 forwards across the process boundary, tier 2 forwards across a package boundary, tier 3 forwards across nothing at all** — it exists purely to group an over-large API surface.

| Tier | Location | Forwards to | Adds behavior? | Exists because |
| --- | --- | --- | --- | --- |
| Platform controller → platform object | `Platform*` abstract class (interface pkg) | The registered `InAppWebViewPlatform` | None — token verification only | Dart has no static inheritance; platform dispatch must be dynamic |
| App facade → platform object | `NavigationController`, `JavaScriptController`, `CookieController`, `SettingsController` | `InAppWebViewController.platform` | Optional composition (e.g. cookie URL defaulting) | App-facing API grouping; stable surface independent of platform |
| Platform delegate → same controller | `AndroidNavigationDelegate` et al. | `_controller.someMethod()` — **the object it hangs off** | None — line-for-line forwarding | Interface-side API grouping (issue #229, P3) |

Tier 3 is the genuinely unusual one. `AndroidNavigationDelegate` holds a private `final AndroidInAppWebViewController _controller` and forwards all fifteen of its methods to that controller in one-line expressions: `getUrl() => _controller.getUrl()`, `loadUrl(...) => _controller.loadUrl(...)`. The delegate is instantiated lazily and memoized on the controller (`_navigationDelegate ??= AndroidNavigationDelegate(this)`), so the pair is always co-allocated and there is exactly one delegate per controller. Its own doc comment states the contract plainly: *"this is a focused facade, not a separate implementation."* The app-facing tier-2 facade is subtly different — `NavigationController.getUrl()` calls `_controller.platform.getUrl()`, skipping the controller's own method, while the monolith's `getUrl()` calls *back* into `navigation.getUrl()`. That mutual routing is deliberate: the facade is the canonical entry point and the monolith method is kept as a thin alias so existing callers do not break.

Sources: [android_navigation_delegate.dart](zikzak_inappwebview_android/lib/src/in_app_webview/modules/android_navigation_delegate.dart#L7-L28), [in_app_webview_controller.dart](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview_controller.dart#L118-L140), [navigation_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/navigation_controller.dart#L7-L36), [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L47-L78), [platform_navigation_delegate.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/modules/platform_navigation_delegate.dart#L9-L22)

## Backward Compatibility as a Structural Constraint, Not a Policy

The four platform delegates (`PlatformNavigationDelegate`, `PlatformJavaScriptDelegate`, `PlatformCookieDelegate`, `PlatformSettingsDelegate`) all follow the same compatibility discipline, and it is stricter than "we try not to break things." Each new delegate method is added with a body that throws `UnimplementedError`, and each controller getter that exposes a delegate **returns `null` by default** rather than returning a synthesized delegate. The consequence is precise: a port written before the split still compiles, still links, and still functions, because the getter's default `null` is never dereferenced by the abstract layer. The abstract class carries only `{@macro ...}` doc references to the corresponding method on `PlatformInAppWebViewController`, so the canonical documentation lives in exactly one place and the delegate cannot drift in its documented contract.

This mirrors the platform interface's own stated policy in its README: *"Strongly prefer non-breaking changes (such as adding a method to the interface) over breaking changes for this package"*, with an explicit link to Flutter's platform-interface breaking-changes guidance. Adding a method with a throwing default is the mechanism that makes this policy executable rather than aspirational — which is why `createPlatform*` methods throw `UnimplementedError` instead of being abstract-with-no-body, and why `createPlatformInAppLocalhostServer` ships a working default instead of a throw.

Sources: [platform_navigation_delegate.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/modules/platform_navigation_delegate.dart#L9-L29), [platform_settings_delegate.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/modules/platform_settings_delegate.dart#L6-L19), [platform_cookie_delegate.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/modules/platform_cookie_delegate.dart#L7-L24), [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L440-L448), [README.md](zikzak_inappwebview_platform_interface/README.md#L15-L21)

## Registration: Two Signatures, One Effect

Every port exposes a `static void registerWith()` that assigns a fresh platform object to `InAppWebViewPlatform.instance`. The signature differs on exactly one platform, and the reason is structural rather than stylistic.

| Package | Class | Signature | Selected by |
| --- | --- | --- | --- |
| `zikzak_inappwebview_android` | `AndroidInAppWebViewPlatform` | `registerWith()` | `dartPluginClass:` + `pluginClass: InAppWebViewFlutterPlugin` |
| `zikzak_inappwebview_ios` | `IOSInAppWebViewPlatform` | `registerWith()` | `dartPluginClass:` |
| `zikzak_inappwebview_macos` | `MacOSInAppWebViewPlatform` | `registerWith()` | `dartPluginClass:` |
| `zikzak_inappwebview_windows` | `ZikzakInAppWebViewWindows` | `registerWith()` | `dartPluginClass:` |
| `zikzak_inappwebview_linux` | `LinuxInAppWebViewPlatform` | `registerWith()` | `dartPluginClass:` |
| `zikzak_inappwebview_web` | `ZikzakInAppWebViewWeb` | `registerWith(Registrar registrar)` | `pluginClass:` (web has no native `pluginClass`) |

The web port takes a `Registrar` because Flutter Web's plugin registration passes one, but the body ignores it entirely and performs the same instance assignment. The registrar parameter is a vestige of the `flutter_web_plugins` registration contract, not a dependency the implementation actually needs — visible in the fact that `ZikzakInAppWebViewWeb.registerWith` simply forwards to the identical assignment in `ZikzakInAppWebViewWebPlatform.registerWith`. Note also that the web port overrides only three factory methods (widget, find-interaction controller, headless webview) and inherits `UnimplementedError` for everything else; this is the seam's designed degradation path rather than a gap, and it is the mechanism behind [Web Implementation and Deliberate Capability Stubs](26-web-implementation-and-deliberate-capability-stubs).

Because `registerWith` is invoked from generated registrants, the concrete call sites are machine-generated rather than hand-written — the example app's build output shows each platform's `registerWith()` invoked in turn as the engine attaches. That is why a port that forgets to declare `dartPluginClass` produces a null-instance assertion at first widget construction rather than a compile error.

Sources: [inappwebview_platform.dart](zikzak_inappwebview_android/lib/src/inappwebview_platform.dart#L20-L25), [inappwebview_platform.dart](zikzak_inappwebview_ios/lib/src/inappwebview_platform.dart#L16-L21), [zikzak_inappwebview_windows.dart](zikzak_inappwebview_windows/lib/zikzak_inappwebview_windows.dart#L11-L32), [zikzak_inappwebview_web.dart](zikzak_inappwebview_web/lib/zikzak_inappwebview_web.dart#L6-L12), [in_app_webview_web_platform.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_platform.dart#L8-L33), [pubspec.yaml](zikzak_inappwebview_android/pubspec.yaml#L44-L50), [dart_plugin_registrant.dart](zikzak_inappwebview/example/.dart_tool/flutter_build/dart_plugin_registrant.dart#L51-L51)

## Method-Channel Topology: Manager Channels, Per-Instance Channels, and the ID Suffix

Underneath the seam, transport is ordinary Flutter `MethodChannel` — there is no custom codec and no FFI on the mobile or desktop targets. What is distinctive is the **naming convention that partitions the namespace**, and the fact that the Dart-side name and the native-side name are declared in separate files that must agree by hand.

```mermaid
graph LR
    subgraph Dart["Dart side"]
        A["PlatformXController"] -->|"channel = MethodChannel(name)"| B[channel]
    end
    subgraph Native["Native side (Kotlin / Swift / Obj-C)"]
        C["METHOD_CHANNEL_NAME constant"] --> D["ChannelDelegateImpl / FlutterMethodChannel"]
    end
    B -.->|"same string literal"| D
    A -->|"onMethodCall / invokeMethod"| D

    subgraph Names["Channel name patterns"]
        E["wtf.zikzak/zikzak_inappwebview_manager<br/>singleton manager ops"]
        F["wtf.zikzak/zikzak_inappwebview_&lt;id&gt;<br/>per-webview instance ops"]
        G["wtf.zikzak/zikzak_inappwebview_&lt;domain&gt;<br/>cookie / proxy / tracing / storage"]
        H["wtf.zikzak/flutter_headless_inappwebview_&lt;id&gt;<br/>legacy-prefixed headless"]
    end
```

Three patterns coexist, and the inconsistency is historical rather than principled. **Manager channels** are singletons named without a suffix (`wtf.zikzak/zikzak_inappwebview_manager`, `_credential_database`, `_webstoragemanager`, `_proxycontroller`, `_tracingcontroller`). **Per-instance channels** append the WebView's `id` to a shared prefix: the Android Dart controller constructs `MethodChannel('wtf.zikzak/zikzak_inappwebview_$id')`, and the Android native `InAppWebView` declares `METHOD_CHANNEL_NAME_PREFIX = "wtf.zikzak/zikzak_inappwebview_"` and concatenates the same `id`. iOS mirrors this exactly with the same prefix and the same `$id` interpolation. A **third group** of channels retains the upstream `flutter_`-prefixed names — `flutter_headless_inappwebview_`, `flutter_chromesafaribrowser_` — while their siblings use the `zikzak_` prefix. Because the strings are duplicated across the language boundary with no shared constant, a rename must be applied on both sides simultaneously; the repo carries shell tooling (`tool/check_upstream_names.sh`) precisely to audit this.

Sources: [_static_channel.dart](zikzak_inappwebview_android/lib/src/in_app_webview/_static_channel.dart#L1-L4), [in_app_webview_controller.dart](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview_controller.dart#L142-L153), [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L128-L134), [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L250-L254), [in_app_webview_controller.dart](zikzak_inappwebview_ios/lib/src/in_app_webview/in_app_webview_controller.dart#L164-L164), [PlatformUtil.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/PlatformUtil.swift#L12-L16), [check_upstream_names.sh](zikzak_inappwebview_linux/tool/check_upstream_names.sh)

## The Channel Plumbing Injected by the Interface: `ChannelController`

The interface package contributes one non-obvious piece of transport machinery: a `mixin ChannelController on Disposable` plus an extension that exposes it. The mixin's fields are **private**, so the extension is the only way a platform controller can touch them — and the extension is where the seam's discipline is actually encoded. Reading `channel` asserts `debugAssertNotDisposed`, which throws a `FlutterError` naming the runtime type when the underlying channel has been nulled. Disposal is therefore structurally detectable: `disposed` is literally `_channel == null`, and `disposeChannel()` removes the native handler, nulls the channel, and nulls the Dart handler in one step.

`initMethodCallHandler()` is the other half. It asserts both channel and handler are non-null, then installs a wrapper around `setMethodCallHandler` that returns `null` immediately when disposed, and — notably — **catches `Error` (not `Exception`), prints it with its stack trace, and swallows it**. That means a Dart-side bug in an incoming native call does not tear down the platform view; it disappears into the log. Any debugging of "the native side called a method and nothing happened" must account for this swallow. The pattern is applied uniformly: the Android controller mixes in `ChannelController`, assigns `channel` and `handler = handleMethod`, and calls `initMethodCallHandler()` in its constructor before any initialization work begins.

Sources: [util.dart](zikzak_inappwebview_platform_interface/lib/src/util.dart#L601-L660), [types/disposable.dart](zikzak_inappwebview_platform_interface/lib/src/types/disposable.dart#L1-L3), [in_app_webview_controller.dart](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview_controller.dart#L88-L89), [in_app_webview_controller.dart](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview_controller.dart#L151-L153)

## Capability Asymmetry by Construction: Three Shades of "Supported"

The seam does not encode capability as a flag. It encodes it as **which factory methods a port overrides**, which produces three materially different runtime behaviors that a reader should learn to distinguish.

| Override behavior | Runtime result | Example |
| --- | --- | --- |
| Factory overridden, method overridden | Works | `createPlatformInAppWebViewController` → full controller on all six native ports |
| Factory overridden, specific method not overridden | `UnimplementedError('X is not implemented on the current platform')` | Web: `createPlatformInAppWebViewWidget` overridden, `createPlatformCookieManager` not |
| Factory not overridden at all | `UnimplementedError('createPlatformX is not implemented on the current platform.')` from the **base class** | Linux: `createPlatformChromeSafariBrowserStatic` → `_PlatformChromeSafariBrowser.static()` |

The third shade is handled on Linux with an explicit stub pattern: private classes (`_PlatformChromeSafariBrowser`, `_PlatformServiceWorkerController`, `_PlatformWebAuthenticationSession`, `_PlatformWebViewFeature`) extend the abstract type via `.implementation`, hold a `_staticValue` singleton, and override `dispose` as a no-op with a comment noting the stub holds no resources. This is what allows `isClassSupported`-style static queries to return "unsupported" instead of throwing. Android uses a different mechanism for the same goal — a top-level `_staticChannel.dart` holding the shared `MethodChannel` constant, plus a `AndroidInAppWebViewController.static()` factory backed by a single `_staticValue` with `id: null` — so the static call path is a real object bound to the manager channel rather than the per-instance channel.

Sources: [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L58-L64), [in_app_webview_web_platform.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_platform.dart#L15-L33), [inappwebview_platform.dart](zikzak_inappwebview_linux/lib/src/inappwebview_platform.dart#L64-L68), [inappwebview_platform.dart](zikzak_inappwebview_linux/lib/src/inappwebview_platform.dart#L203-L227), [in_app_webview_controller.dart](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview_controller.dart#L174-L180)

## Testing the Seam Without a Platform: Hand-Written Fakes Over Mock Plugins

Because the seam is a set of abstract classes with throwing defaults, it can be tested with **hand-written fakes that override only the methods under test** and inherit `UnimplementedError` for everything else. `FakePlatformInAppWebViewController` extends the abstract controller via `.implementation` and records every call as a `_Call(method, args)` pair into an ordered list, exposing canned return values as mutable fields (`nextUrl`, `nextBool`, `nextHistory`, `nextSettings`). A test asserts `cookieFake.recorded('getCookies').single.args['url']` equals the expected `WebUri` — the seam's argument-forwarding contract, verified without a channel, a platform view, or a mock-generation dependency.

Registering a fake platform is a one-liner because the token protocol is satisfied by subclassing: `class _TestPlatform extends InAppWebViewPlatform` with a single overridden factory, assigned in `setUpAll` via `InAppWebViewPlatform.instance = _TestPlatform(...)`. Note that this bypasses `MockPlatformInterfaceMixin` entirely — the repo uses neither that mixin nor `verifyToken` in its test suites. The seam's own package instead relies on **compile-time probes**: `in_app_webview_controller_delegates_test.dart` defines `_ProbeNavigation`, `_ProbeJavaScript`, and friends that `extends` each delegate and `@override`s every method, so any drift in a delegate signature fails `flutter analyze` and `flutter test` together.

Sources: [fake_platform_controller.dart](zikzak_inappwebview/test/src/fake_platform_controller.dart#L5-L55), [domain_controllers_cookie_behavioral_test.dart](zikzak_inappwebview/test/domain_controllers_cookie_behavioral_test.dart#L18-L50), [in_app_webview_controller_delegates_test.dart](zikzak_inappwebview_platform_interface/test/in_app_webview_controller_delegates_test.dart#L1-L49), [in_app_webview_controller_delegates_test.dart](zikzak_inappwebview_platform_interface/test/in_app_webview_controller_delegates_test.dart#L169-L169)

## The Seam's Sharpest Edge: Relative Imports That Ship Broken

One structural weakness is worth calling out because it has already caused a published-package failure. The platform interface's internal modules are stitched together with **relative** imports (`import '../web_uri.dart'`, `import '../../domain/entities/in_app_webview_settings/in_app_webview_settings.dart'`), and the generated entity files live under `lib/src/domain/entities/`. Version 5.0.1 shipped `platform_settings_delegate.dart` with a stale `import '../in_app_webview_settings.dart';` — a path that resolved to the *pre-migration* location. Every consumer of that version failed to compile with "No such file or directory", and the analyzer's `uri_does_not_exist` diagnostic did not prevent publication because the broken file was only reachable through a consumer's build.

Two regression guards now exist. `relative_import_integrity_test.dart` walks every `.dart` file under `lib/`, extracts every relative `import`/`export`/`part` URI (including conditional alternatives), resolves it against the filesystem, and collects dangling targets. `in_app_webview_settings_migration_regression_test.dart` is narrower and more pointed: it asserts the canonical entity file exists at its migrated path, that the pre-migration path is **gone** so no stale import can silently resolve again, that the delegate carries the canonical import, and — as a sweep — that no file under `lib/` carries *any* relative import resolving to the old path. The lesson generalizes: on a federated seam where the interface package is consumed by six sibling packages, a relative import is a cross-package contract with no compiler enforcement until someone runs a consumer build.

Sources: [relative_import_integrity_test.dart](zikzak_inappwebview_platform_interface/test/relative_import_integrity_test.dart#L5-L28), [relative_import_integrity_test.dart](zikzak_inappwebview_platform_interface/test/relative_import_integrity_test.dart#L47-L95), [in_app_webview_settings_migration_regression_test.dart](zikzak_inappwebview_platform_interface/test/in_app_webview_settings_migration_regression_test.dart#L1-L33), [platform_settings_delegate.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/modules/platform_settings_delegate.dart#L1-L4), [GENERATOR_NOTES.md](zikzak_inappwebview_platform_interface/GENERATOR_NOTES.md#L1-L16)

## Where the Seam Ends and Behavior Begins

This page has described the seam as a structural artifact: an abstract factory, a token protocol applied at two moments, three tiers of forwarding facade, a hand-duplicated channel-naming convention, and a dispose-aware channel mixin. The seam deliberately contains **no** knowledge of navigation policy, JavaScript injection, cookie semantics, or rendering. Those live on either side of it, and each has its own page: the app-facing controller and its four domain facades in [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings); the widget, its creation params, and callback plumbing in [InAppWebView Widget: Creation Params, Callbacks, and Settings](16-inappwebview-widget-creation-params-callbacks-and-settings); the codegen that populates the seam's entity types in [Entity and Model Layer: Zorphy Code Generation and the build_runner Pipeline](13-entity-and-model-layer-zorphy-code-generation-and-the-build-runner-pipeline); and the testing approach that keeps the seam honest in [Testing Strategy: Behavioral Tests, Hand-Written Fakes, and Concurrency Caps](32-testing-strategy-behavioral-tests-hand-written-fakes-and-concurrency-caps). For the immediately adjacent concern — how the pubspec declarations cause a port to be selected at all — see [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass), and for what the module layer builds on top of the app-facing surface rather than on the seam, see [Two-Tier Split: Core Plugin vs. Module Intelligence Layer](12-two-tier-split-core-plugin-vs-module-intelligence-layer).