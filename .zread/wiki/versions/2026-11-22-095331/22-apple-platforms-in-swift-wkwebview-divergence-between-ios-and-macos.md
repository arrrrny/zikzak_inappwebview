The iOS and macOS packages in this monorepo both wrap Apple's `WKWebView`, and they expose the *same* Dart contract — `InAppWebViewSettings`, `InAppWebViewController`, `HeadlessInAppWebView`, `InAppBrowser`, `PrintJobController`, `ProxyController` — but they are **two independent Swift implementations, not one shared codebase with conditional compilation**. There is no `#if os(iOS)` anywhere in the Swift sources: the iOS package imports `UIKit`/`Flutter`, the macOS package imports `Cocoa`/`FlutterMacOS`, and each file is ported by hand. That structural fact is the origin of every divergence documented here, and it is why the repository carries a dedicated regression suite whose job is to detect "macOS was declared but never wired" bugs.

The engineering stance of this fork is best described as **parity-by-contract, divergence-by-declaration**. Every gap is either a named, tested exception with a comment explaining the WebKit API that does not exist on that OS, or a bug folder in `.specify/bugs/`. Nothing silently no-ops without a recorded reason. If you are consuming this plugin on desktop, read the divergence table below before filing a parity bug; a large fraction of the "missing" macOS behavior is intentional and documented in source.

## Two Package Skeletons, One Plugin Surface

The asymmetry starts at the Swift Package manifest. The iOS package declares a deployment floor of iOS 15.0 — deliberately the *oldest app target supported*, because every newer API used is availability-guarded and Flutter's generated project would otherwise reject the package (this is the recorded regression of issue #316). It links `OrderedSet` because the iOS user-script bookkeeping depends on an ordered set, and it ships resources: a privacy manifest and iOS storyboards that the In-App Browser needs to instantiate its navigation controller. The macOS package floors at macOS 12.0, links no external package, ships no resources, and adds a **second compilation target** — a tiny Objective-C module whose entire purpose is to give Swift an `@try/@catch` boundary it does not otherwise have.

Sources: [Package.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Package.swift#L1-L33), [Package.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Package.swift#L1-L30), [ZikzakExceptionCatcher.m](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/ZikzakExceptionCatcher/ZikzakExceptionCatcher.m#L1-L12)

The plugin entry points diverge the same way. iOS centralizes construction in a `SwiftFlutterPlugin` that owns every manager as an optional property, registers the platform-view factory, and — crucially — wraps several manager constructions in `if #available(...)` blocks so `ProxyManager` only exists from iOS 17 and the cookie/web-storage managers from iOS 11 / iOS 9 respectively. Teardown then has to *mirror those availability guards exactly*, down to the awkward `(proxyManager as! ProxyManager?)?.dispose()` cast, because a manager that was never constructed must not be disposed. macOS constructs a smaller object graph, has no availability-conditional manager except `ProxyManager` at macOS 14, and wires the headless manager into the cookie manager through a static back-reference so cookie operations can be scoped to a specific headless instance's own data store rather than the shared default store.

Sources: [SwiftFlutterPlugin.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/SwiftFlutterPlugin.swift#L42-L102), [InAppWebViewFlutterPlugin.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebViewFlutterPlugin.swift#L13-L53)

The following diagram shows how a single Dart-side widget call resolves into two entirely different native object graphs. Read it left-to-right: the Dart widget and the platform-interface factory are shared, everything to the right of the factory boundary is per-platform code.

```mermaid
graph LR
    A["InAppWebView widget<br/>(zikzak_inappwebview)"] --> B["PlatformInAppWebViewWidget<br/>(platform_interface)"]
    B --> C["IOSInAppWebViewWidget<br/>(iOS package, Dart)"]
    B --> D["MacOSInAppWebViewWidget<br/>(macOS package, Dart)"]
    C --> E["FlutterWebViewFactory<br/>FlutterPlatformViewFactory"]
    D --> F["InAppWebViewFactory<br/>FlutterPlatformViewFactory"]
    E --> G["FlutterWebViewController<br/>-> InAppWebView : WKWebView"]
    F --> H["FlutterWebViewController<br/>-> InAppWebView : WKWebView"]
    E -.->|keepAlive / headless reparent| I["SwiftFlutterPlugin<br/>manager registry"]
    F -.->|objc_setAssociatedObject| J["InAppWebViewFlutterPlugin<br/>manager registry"]
    G --> K["WebViewChannelDelegate<br/>(1318 lines, typed enum)"]
    H --> L["InAppWebView.handle()<br/>(string switch, 3825-line file)"]
```

Sources: [inappwebview_platform.dart](zikzak_inappwebview_ios/lib/src/inappwebview_platform.dart#L17-L96), [inappwebview_platform.dart](zikzak_inappwebview_macos/lib/src/inappwebview_platform.dart#L13-L83), [FlutterWebViewFactory.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/FlutterWebViewFactory.swift#L25-L73), [InAppWebViewFactory.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebViewFactory.swift#L15-L53)

## Platform View Hosting: reparenting vs. container wrapping

Both packages implement `FlutterPlatformViewFactory`, but the native contract differs. iOS conforms to `FlutterPlatformViewFactory` and returns a `FlutterPlatformView` — the factory may adopt an existing headless webview via `disposeAndGetFlutterWebView`, or revive a `keepAlive` webview by removing it from its old superview, and only constructs a new controller when neither applies. It then records the keep-alive id and fires `makeInitialLoad` exactly when `shouldMakeInitialLoad` is true, so a resumed webview does not double-load. macOS returns a raw `NSView` container with `clipsToBounds = true` and autoresizing set, because `NSView` does not clip by default the way `UIView` does; the only reuse path is popup reparenting, which closes the transient off-screen `NSWindow`, rebinds the channel with the *new* view id, and re-parents the webview. Controller lifetime is maintained through `objc_setAssociatedObject` on the returned view, since Flutter retains the view but not the controller.

Sources: [FlutterWebViewFactory.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/FlutterWebViewFactory.swift#L25-L73), [InAppWebViewFactory.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebViewFactory.swift#L15-L53)

Clipping deserves its own note because it is a real cross-platform rendering hazard. The macOS webview sets `wantsLayer = true` **before** `layer?.masksToBounds = true` in its initializer, forcing the backing layer to exist so the clip cannot become a silent no-op on a view that is not yet layer-backed; iOS sets `clipsToBounds = true` directly. Both packages pin the clip twice — once at construction and once in the platform-view setup path — as "belt-and-braces", and both have a Dart source-scan contract test that fails if a future construction path skips it. This is the Flutter 3.47.x TLHC compositing regression (#331 / #337) where a mis-clipped native layer paints over sibling Flutter content.

Sources: [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L380-L402), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L182-L196)

## The Method Channel: typed enum vs. string switch

The single most consequential internal divergence is how each platform dispatches Dart controller calls. iOS routes everything through a **typed enum**: `WebViewChannelDelegate.handle` guards `WebViewChannelDelegateMethods(rawValue:)` and returns `FlutterMethodNotImplemented` for anything unrecognized before a switch over ~90 cases, each of which is a short delegate call into the webview. The enum is a single flat list of case-name/case-value pairs, which makes it trivially diffable against the Dart-side method names.

macOS has no such enum. `InAppWebView.handle` is a giant string switch inside a 3,825-line file, and it carries **macOS-only channel methods** that iOS does not have at all: `getHtml` (which evaluates `document.documentElement.outerHTML`) and `pressKey` (which synthesizes a *trusted* `NSEvent.keyDown/keyUp` pair so React/ProseMirror-style editors, which ignore JS-synthesized events, receive a real Enter or Backspace). These are automation-surface additions driven by the fork's agent/browser consumers, not WebKit capabilities.

| Concern | iOS | macOS |
|---|---|---|
| Dispatch shape | `WebViewChannelDelegateMethods` enum → switch | inline `switch call.method` string switch |
| Unknown method | `FlutterMethodNotImplemented` via enum guard | `default: FlutterMethodNotImplemented` |
| Platform-view factory | `FlutterPlatformViewFactory` → `FlutterPlatformView` | `FlutterPlatformViewFactory` → `NSView` |
| Reuse path | keepAlive + headless adoption | popup reparent only |
| Lifetime anchor | plugin's `keepAliveWebViews` dict | `objc_setAssociatedObject` on the view |
| Unique methods | — | `getHtml`, `pressKey` |

Sources: [WebViewChannelDelegateMethods.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/WebViewChannelDelegateMethods.swift#L10-L93), [WebViewChannelDelegate.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/WebViewChannelDelegate.swift#L20-L28), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L1063-L1075), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L1337-L1350)

## Script Message Safety: the one place macOS is *ahead*

Both platforms inject a JavaScript bridge and both register `WKScriptMessageHandler`s, but only macOS hardens the deserialization boundary. The macOS package routes **every** script message through `WeakScriptMessageHandler`, which reads `WKScriptMessage.body` exactly once, inside the ObjC exception boundary, then recursively sanitizes the value into Flutter standard-message-codec-safe leaves. Anything non-cloneable — a `DOMException`, `NSDate`, `NSURL`, an opaque object — is converted to its string representation, and a deserialization failure is reported to Dart as a human-readable error string rather than crashing the host. iOS registers `self` directly and reads bodies unguarded.

The reason this asymmetry exists is documented: a page can post a `DOMException` through any zikzak macOS script message handler, and WebKit's `CloneDeserializer::readDOMException` SIGSEGVs on it (#309). The fix ships a separate SwiftPM target with a single Objective-C function — `ZikzakCatchException` — because Swift cannot catch `NSException`. The protocol `DefensivelyDeserializedScriptMessageHandling` is the contract: delegates that adopt it receive an already-sanitized body; foreign delegates fall back to the legacy unguarded path with an `NSLog` warning. All six zikzak registrations (console, callHandler, find results, web message port, web message listener, scroll-changed) adopt the sanitizing path.

Sources: [WeakScriptMessageHandler.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/WeakScriptMessageHandler.swift#L18-L121), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L405-L431), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L850-L862)

There is a second, quieter macOS-only defensive pattern in the navigation layer. On macOS 15.x, WebKit can hand a `WKNavigationAction` whose runtime `sourceFrame` is nil even though the Swift overlay declares it non-optional; reading it as a member performs an unconditional ObjC bridge that traps with `EXC_BREAKPOINT` (#327). The macOS port therefore reads `sourceFrame`, the target frame, the frame's `request` and its `securityOrigin` **all through KVC** (`value(forKey:)`), so a nil runtime object yields `nil` instead of trapping. iOS keeps the historical `toMap()` shape and only uses KVC for the frame's `request` — the one place it had already been observed to throw.

| Safety mechanism | iOS | macOS |
|---|---|---|
| ObjC exception boundary | absent | `ZikzakExceptionCatcher` target |
| Guarded `message.body` read | no | yes, single choke point |
| Codec-unsafe value sanitization | no | recursive string fallback |
| KVC frame read | `request` only | `sourceFrame`, `targetFrame`, `request`, `securityOrigin` |

Sources: [WKNavigationAction.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/Types/WKNavigationAction.swift#L19-L49), [WKFrameInfo.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/Types/WKFrameInfo.swift#L11-L26), [WKNavigationAction.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/Types/WKNavigationAction.swift#L11-L28)

## Settings: the same Dart names, three different fates

`InAppWebViewSettings` exists on both platforms as an `@objcMembers` class over `ISettings<InAppWebView>`, and the enum wire-name helpers (`preferredContentModeName`, `selectionGranularityName`, `contentInsetAdjustmentBehaviorName`, `webAuthenticationSupportName`) are duplicated verbatim. The field *lists*, however, are not identical: iOS carries `persistentStoreIdentifier`, `bouncesHorizontally`/`bouncesVertically` (iOS 17.4+), `minimumViewportInset`/`maximumViewportInset`, `disableInputAccessoryView`, `webAuthenticationSupportExplicitlyRequested`, `passkeyBridgeEnabled`, and a `deprecation` attribute on `clearCache`; macOS omits all of those while carrying the same `passkeyBridgeEnabled` and `consoleLogEnabled` (the latter documented as a way to reduce bridge traffic *and* avoid the #309/#312 WebKit crash surface).

The more interesting divergence is in `setSettings`. Both methods follow the same discipline — check `newSettingsMap["key"] != nil` before comparing and assigning, so an unset key never clobbers a value, and gate version-specific WebKit properties behind availability — but the WebKit properties themselves diverge. macOS documents `allowsInlineMediaPlayback is not available on macOS`, drives `transparentBackground` through `setValue(false, forKey: "drawsBackground")` plus an explicit `layer?.backgroundColor`, and reaches `pageZoom`, `limitsNavigationsToAppBoundDomains` and `mediaType` at macOS 11+, `isTextInteractionEnabled`, `upgradeKnownHostsToHTTPS` and `underPageBackgroundColor` at macOS 13.3, and `isInspectable`/`shouldPrintBackgrounds` at macOS 14. iOS's equivalent block runs from iOS 9 through iOS 17.4 and touches UIKit-only surface (`scrollView` insets, deceleration rate, `bouncesHorizontally`, `dataDetectorTypes`, `selectionGranularity`) that has no AppKit counterpart.

The following table captures the settings-level divergence that a consumer actually observes:

| Setting | iOS behavior | macOS behavior |
|---|---|---|
| `allowsInlineMediaPlayback` | applied to configuration | explicitly unsupported (documented) |
| `pageZoom` / `mediaType` | iOS availability ladder | macOS 11.0+ |
| `isInspectable` | iOS 16.4+ | macOS 14.0+ |
| `isInFullscreen` (read) | KVO + `UIWindow` notifications | hardcoded `false` |
| `contentBlockers` | content-hash rule-list identifier (#349) | fixed `ContentBlockingRules` identifier (#338) |
| `useOnDownloadStart` | full `WKDownloadDelegate` chain | now ported (was dead, #339) |
| `webAuthenticationSupport` FOR_BROWSER | applicable | diagnostic-only, unsupported by API |

Sources: [InAppWebViewSettings.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebViewSettings.swift#L11-L115), [InAppWebViewSettings.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebViewSettings.swift#L4-L82), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L2140-L2263), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L1545-L1560)

The `isInFullscreen` line is worth pausing on. iOS implements a dual-mechanism fullscreen detector — `WKWebView.fullscreenState` KVO on iOS 16+ plus `UIWindow` visibility notifications as the primary mechanism, because as of iOS 26 the KVO does not reliably fire — and it is guarded by an `inFullscreen` flag so the two paths cannot double-fire. It also had to be rewritten to avoid private UIKit class names (`_UIAlertControllerShimPresenterWindow`, `UITextEffectsWindow`, `PGHostedWindow`) that were causing App Review rejections under guideline 2.5.1; the replacement is a public-API heuristic (same `windowScene`, ≥90% screen coverage, `windowLevel >= .normal`). macOS has no `fullscreenState` property at all and returns a documented `false`.

Sources: [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L578-L585), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L3880-L3915), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L1569-L1574)

## Content Blockers: the same funnel, one identifier apart

`contentBlockers` is a case study in how this fork handles parity defects. The macOS port declared the setting and decoded it but never compiled a `WKContentRuleList`, so the setting was silently inert on macOS while working on iOS (#338). The fix ported iOS's `applyContentBlockers` funnel — `removeAllContentRuleLists()`, compile via `WKContentRuleListStore.default().compileContentRuleList`, then `userContentController.add` — and both platforms now serialize compilations behind a monotonically increasing `contentRuleListCompileToken` so the completion of a *stale* compilation cannot re-add rules a newer settings update removed. Both hold the initial load in `pendingContentRuleListLoad` until the in-flight compile settles.

The remaining divergence is the **store identifier**. iOS derives it from the SHA-256 of the compiled rule content, because the previous fixed identifier was recompiled across launches and webviews against the persistent store and WebKit could fail to deliver that completion — silently orphaning the initial load and leaving a blank page (#349). macOS still passes the fixed `"ContentBlockingRules"` string, which is the same class of latent bug that #349 fixed on iOS.

Sources: [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L2255-L2317), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L1464-L1543)

## Headless WebViews: LRU eviction vs. FIFO refusal, and two readiness gates

Headless lifecycle is where the platform caps diverge numerically and philosophically. iOS caps live headless webviews at **3** and evicts the **least-recently-used** instance when the cap is reached — explicitly not registration-FIFO, because a session alive since app start is the one most likely still in use, and because native instances outlive a Dart hot restart so a saturated cap would refuse every later create for the rest of the process. macOS caps at **5** and *refuses* with `headless_cap_exceeded` rather than evicting. The Dart-side registry mirrors this: platform defaults are 3 for iOS/Android with a 180s idle TTL, 5 for macOS with a 300s TTL.

The hosting strategy also differs. iOS historically inserted headless views behind the app's key window, which made every headless instance a child of the visible hierarchy; the fix introduced `HeadlessWebViewContainer`, a dedicated off-screen `UIWindow` attached to the same `UIWindowScene`, at `windowLevel = normal - 1`, with `isUserInteractionEnabled = false`, plus a pending-queue that flushes on `UIScene.didActivateNotification` for views attached before a scene existed. macOS simply creates a borderless `NSWindow` positioned at `(-5000, -5000)` per headless instance — and notably must **not** call `close()` on dispose, because closing a never-ordered-in borderless window over-releases it and crashes with `objc_release`.

The readiness gates are different mechanisms solving the same WebKit race — a navigation issued while the WebContent process is still booting is silently dropped with no `didStart`/`didFinish`/`didFail`. macOS fires `evaluateJavaScript("true")` and treats its completion as the "process ready" signal. iOS arms a `firstNavigationCompleted` one-shot callback on the webview and completes `run()` only when the *initial navigation* reaches a terminal state. Both are signal-driven on purpose: no timeout constant, because a stalled gate is a wiring bug that must surface loudly.

Sources: [HeadlessInAppWebViewManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/HeadlessInAppWebView/HeadlessInAppWebViewManager.swift#L15-L85), [HeadlessInAppWebViewManager.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/HeadlessInAppWebView/HeadlessInAppWebViewManager.swift#L7-L110), [HeadlessWebViewContainer.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/HeadlessInAppWebView/HeadlessWebViewContainer.swift#L18-L137), [HeadlessInAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/HeadlessInAppWebView/HeadlessInAppWebView.swift#L27-L99), [headless_webview_registry.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_webview_registry.dart#L45-L69)

## Input, Menus, and Find: UIKit gestures vs. AppKit responders

Input handling is the starkest platform split. iOS builds a long-press gesture recognizer stack (`nativeHighlightLongPressRecognizer`, `nativeLoupeGesture`, `recognizerForDisablingContextMenuOnLinks`) modeled on Firefox-iOS's `ContextMenuHelper`, plus a `UIPanGestureRecognizer`, `UIGestureRecognizerDelegate` conformance, and touch-point tracking for `onTouchX/Y`. macOS overrides **`rightMouseDown`** as the closest equivalent of a long press: it converts the event location, evaluates a JS hit-test, and dispatches `onLongPressHitTestResult`. macOS also conforms to `NSMenuDelegate` and implements `willOpenMenu(_:with:)` to support `hideDefaultSystemContextMenuItems` — a setting that is only observable on macOS when no custom menu items exist, since custom items already *replace* the default menu. Context menu item targets are retained in a `contextMenuItemTargets` array for the lifetime of the displayed menu so `NSMenuItem` targets are not deallocated before click.

Find-in-page diverges similarly. iOS ships a full `FindInteractionController` with a channel delegate, backed by the native `UIFindInteraction`/`UIFindSession` API at iOS 16+ and falling back to a stored `_searchText`/active-session mirror below that. macOS has no `UIFindInteraction`, so it owns a per-view `findInteractionChannel` and a `searchText` property, and its `findAll`/`findNext`/`clearMatches` handlers evaluate `window.<bridge>._findAllAsync(...)`, `._findNext(...)`, `._clearMatches()` in the page — i.e., the JS-shim path, not a native interaction object. macOS also adds `pressKey`, described earlier, which has no iOS analogue because a UIView has no responder-chain key event of that shape.

| Interaction | iOS | macOS |
|---|---|---|
| Long press / hit test | `UILongPressGestureRecognizer` stack | `rightMouseDown` override |
| Context menu suppression | `disableContextMenu`, gesture workarounds | `willOpenMenu` + `NSMenuDelegate` |
| File chooser | UIKit picker | `NSOpenPanel` behind an injectable `openPanelPresenter` seam |
| Find-in-page | native `UIFindInteraction` (iOS 16+) | JS bridge shim + channel |
| Keyboard injection | n/a | `pressKey` via trusted `NSEvent` |

The file chooser is another intentional seam: macOS wraps `NSOpenPanel` in an `openPanelPresenter` closure defaulting to `runModal()`, so automation can substitute a picker that answers instead of hanging the test run on a modal panel.

Sources: [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L150-L177), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L2977-L3028), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L3600-L3662), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L3761-L3796), [FindInteractionController.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/FindInteraction/FindInteractionController.swift#L11-L52)

## Features that exist on only one platform

Some capabilities are absent because the underlying Apple API is iOS-only. `SafariViewController` (`SFSafariViewController`) and `ChromeSafariBrowserManager` exist solely in the iOS package, as does `PullToRefresh` (a `UIRefreshControl` analogue), `WebAuthenticationSession`, and the whole `Security/` directory (`CertificatePinningManager`, `HTTPSOnlyManager`, `URLValidationManager`, `SecurityCoordinator`) plus `SecurityLogger`. `WKProcessPoolManager` — the shared-process-pool optimization — is likewise iOS-only. Correspondingly, the iOS Dart package registers `IOSPullToRefreshController`, `IOSChromeSafariBrowser`, `IOSWebAuthenticationSession`, `IOSHttpAuthCredentialDatabase`, and a full WebMessage/WebStorage surface, while the macOS Dart package registers only cookie manager, controller, widget, find interaction, headless, browser, print job, and proxy.

The In-App Browser is present on both but architecturally unrelated. iOS instantiates a `UIStoryboard` from the package bundle, resolves a `UINavigationController` by identifier, pushes the browser controller, configures a `popoverPresentationController` for iPad, saves/restores `UIApplication.statusBarStyle`, and presents on the visible view controller. macOS creates an `NSWindow` via `showWindow` + `makeKeyAndOrderFront`. The macOS manager also force-unwraps `arguments?["id"] as! String` on the open path — a crash surface the iOS manager shares, and which the headless managers on both platforms explicitly avoid per issue #371 R2.

Sources: [InAppBrowserManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppBrowser/InAppBrowserManager.swift#L13-L136), [InAppBrowserManager.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppBrowser/InAppBrowserManager.swift#L16-L54), [inappwebview_platform.dart](zikzak_inappwebview_ios/lib/src/inappwebview_platform.dart#L1-L14), [inappwebview_platform.dart](zikzak_inappwebview_macos/lib/src/inappwebview_platform.dart#L1-L10)

## How divergence is kept honest: source-scan contract tests

Because the fork cannot run Xcode in its Linux CI, an entire testing idiom exists to enforce native parity from Dart: **source-scan contract tests**. Each one reads the Swift sources, strips comments (and usually string literals, handling Swift's nested block comments, triple-quoted and raw strings), and asserts a code-level invariant. This makes "macOS declared it but never wired it" detectable on any host. The macOS package alone ships dedicated scans for content-blocker parity, download-start parity, open-panel file-chooser parity, user-script-initializer parity, platform-view clipping, and the SourceFrame KVC read; the iOS package ships scans for availability-guard grammar (the #316 fix — `#available` may only be the direct condition of an `if`/`guard`/`while`), fullscreen private-API absence, and the popup-fallback navigation policy.

These tests are the reason this page can make confident claims about intent: each one encodes a documented bug number and a prose explanation of the failure it prevents. If you change either Swift package, check whether a Dart test under `zikzak_inappwebview_ios/test/` or `zikzak_inappwebview_macos/test/` pins the shape you are editing — a green suite does not mean Xcode compiled it, only that the source invariants hold.

Sources: [download_start_request_parity_test.dart](zikzak_inappwebview_macos/test/download_start_request_parity_test.dart#L1-L20), [content_blockers_parity_test.dart](zikzak_inappwebview_macos/test/content_blockers_parity_test.dart#L1-L20), [swift_platform_view_clipping_test.dart](zikzak_inappwebview_macos/test/swift_platform_view_clipping_test.dart#L1-L20), [swift_availability_usage_test.dart](zikzak_inappwebview_ios/test/swift_availability_usage_test.dart#L1-L28), [swift_fullscreen_no_private_api_test.dart](zikzak_inappwebview_ios/test/swift_fullscreen_no_private_api_test.dart#L1-L20), [swift_popup_fallback_navigation_policy_test.dart](zikzak_inappwebview_ios/test/swift_popup_fallback_navigation_policy_test.dart#L1-L20)

## Where to go next

If you need the shared architectural seam that both platforms plug into — how facades, method channels and platform registration turn Dart calls into native work — read [The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration). For the controller surface that these Swift switches implement, see [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings), and for the headless cap/eviction contract from the Dart side, [Headless WebView Lifecycle, Registry Caps, and Eviction Policy](17-headless-webview-lifecycle-registry-caps-and-eviction-policy). The other native backends follow the same "declare divergence, test it" discipline: [Android Implementation: androidx.webkit, ProGuard, and Edge-to-Edge Insets](23-android-implementation-androidx-webkit-proguard-and-edge-to-edge-insets) and [Linux over WPE WebKit: Native C++ Layer and Headless WPEPlatform Backend](24-linux-over-wpe-webkit-native-c-layer-and-headless-wpeplatform-backend). Finally, [Project Memory: Insights, Upstream Issue Triage, and Migration Logs](36-project-memory-insights-upstream-issue-triage-and-migration-logs) is where the bug folders referenced throughout this page are catalogued.