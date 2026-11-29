The `InAppWebView` widget puts a WebView inside the Flutter widget tree, which is the right choice when you need to style, measure, or stack it against Flutter content. But a large class of navigation problems is not about layout at all: OAuth flows, payment sheets, document viewers, and any page that owns the whole screen and its own chrome. For those, this repository offers three distinct out-of-tree surfaces — a **full native WebView browser** (`InAppBrowser`), a **delegated system browser** (`ChromeSafariBrowser`, which is Chrome Custom Tabs on Android and `SFSafariViewController` on iOS), and a **render-wait coordination layer** (`WebViewRenderWait`) that answers the question neither native surface can: "has the page actually finished rendering?"

The first two are about *who owns the viewport*. The third is about *when it is safe to read it*. They are covered together here because they meet at the same seam: `InAppBrowser.webViewController` hands back a real `InAppWebViewController`, and that controller is where render-wait lives.

Sources: [platform_in_app_browser.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_browser/platform_in_app_browser.dart#L67-L78), [platform_chrome_safari_browser.dart](zikzak_inappwebview_platform_interface/lib/src/chrome_safari_browser/platform_chrome_safari_browser.dart#L17-L33), [webview_render_wait.dart](zikzak_inappwebview/lib/src/in_app_webview/webview_render_wait.dart#L51-L68)

## Choosing a Surface: Three Ownership Models

The decision is architectural, not cosmetic. Each surface answers a different question about who controls navigation, chrome, and lifetime, and swapping one for another later is not a drop-in change because the callback sets do not overlap.

| Surface | Native backing | Owns the viewport | Crosses an OS process boundary | Controller access | Supported platforms |
| --- | --- | --- | --- | --- | --- |
| `InAppBrowser` | Platform WebView in a native container (Android `Activity`, iOS `UIViewController`, macOS window) | Your app | No | Yes — `webViewController` is a full `PlatformInAppWebViewController` | Android, iOS, macOS, Windows |
| `ChromeSafariBrowser` | Chrome Custom Tabs / Trusted Web Activity (Android), `SFSafariViewController` (iOS) | The browser app or the OS | Yes | No — no controller, no JS | Android, iOS only |
| `InAppWebView` (widget) | Platform WebView composited into the Flutter tree | Flutter | No | Yes | All platforms |

`InAppBrowser` is the middle path and the only surface that is both out-of-tree and scriptable. The platform interface states the distinction directly: it "represents a native WebView displayed on top of the Flutter App, so it's not integrated into the Flutter widget tree," and `ChromeSafariBrowser` "provides a visible standard interface for browsing the web… If you need to customize or interact with the web content, use the `InAppWebView` widget."

That last sentence is the important constraint on `ChromeSafariBrowser`: it has no controller, therefore no `evaluateJavascript`, therefore **no render-wait**. Every method on it is a request to the *browser* (open, launch, may-launch, toolbar, post-message), never a command to a page. If your flow needs to read the DOM after a redirect, `ChromeSafariBrowser` is the wrong surface regardless of how attractive its shared-cookie and autofill story is.

Sources: [platform_in_app_browser.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_browser/platform_in_app_browser.dart#L67-L78), [platform_chrome_safari_browser.dart](zikzak_inappwebview_platform_interface/lib/src/chrome_safari_browser/platform_chrome_safari_browser.dart#L17-L33), [chrome_safari_browser.dart](zikzak_inappwebview/lib/src/chrome_safari_browser/chrome_safari_browser.dart#L8-L16), [in_app_browser.dart](zikzak_inappwebview/lib/src/in_app_browser/in_app_browser.dart#L16-L52)

## The Federated Path for `InAppBrowser`

`InAppBrowser` follows the same three-layer shape as the rest of the plugin — a public Dart class, a platform-interface abstract, and one implementation per federated package — with one asymmetry worth internalising: the Dart class **implements the event interface itself** and registers as the platform's `eventHandler`. Events are not a stream you subscribe to; they are overrides you write on your subclass.

```dart
class MyBrowser extends InAppBrowser {
  @override
  void onBrowserCreated() { /* native container exists */ }

  @override
  void onLoadStop(WebUri? url) { /* didFinish, not "rendered" */ }

  @override
  void onExit() { /* closed by user or by close() */ }
}

final browser = MyBrowser();
await browser.openUrlRequest(urlRequest: URLRequest(url: WebUri('https://example.com')));
```

Every `open*` method re-assigns `platform.eventHandler = this` before delegating, which is what makes the pattern safe to reuse across navigations on a single instance. The `fromPlatform` constructor also wires `platform.eventHandler = this`, so a browser built from an existing platform object is hooked up at construction time.

Three opening methods exist and all three converge on the same native "open" call: `openUrlRequest` for a `URLRequest`, `openFile` for a bundled asset path, and `openData` for inline HTML with an optional `baseUrl` and `historyUrl`. On iOS all three are marshalled into one `open` method channel call with the payload serialised under distinct keys (`urlRequest`, `assetFilePath`, `data`), and the native `InAppBrowserManager` reads them back in that priority order.

Sources: [in_app_browser.dart](zikzak_inappwebview/lib/src/in_app_browser/in_app_browser.dart#L16-L49), [in_app_browser.dart](zikzak_inappwebview/lib/src/in_app_browser/in_app_browser.dart#L101-L137), [InAppBrowserManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppBrowser/InAppBrowserManager.swift#L70-L104)

## Native Lifecycle: Who Calls `onExit`

The lifecycle contract is asymmetric between the two mobile platforms, and this is the single most common source of surprise when integrating `InAppBrowser`.

```mermaid
sequenceDiagram
    participant D as Dart InAppBrowser
    participant P as AndroidInAppBrowser / IOSChromeSafariBrowser
    participant N as Native container

    D->>P: openUrlRequest(urlRequest, settings)
    P->>P: assert(!_isOpened); _isOpened = true; _init()
    P->>N: invokeMethod("open", args)
    N-->>P: onBrowserCreated()
    P-->>D: onBrowserCreated()
    Note over N: user dismisses, or close() is called
    alt Android (Activity.close)
        N->>N: channelDelegate.onExit() then dispose()
        N-->>P: onExit
        P->>P: _isOpened = false; dispose(); onExit()
        P-->>D: onExit()
    else iOS (UIViewController.dispose)
        N->>N: channelDelegate.onExit() then full teardown
        N-->>P: onExit
        P-->>D: onExit()
    end
```

On Android, `InAppBrowserActivity.close()` invokes `channelDelegate.onExit()` and then calls `dispose()`. On iOS, `onExit()` is fired from `InAppBrowserWebViewController.dispose()`, which also tears down the WebView, restores the previous status bar style, and nils every button target. Both Dart handlers treat `onExit` as terminal: they capture the callback, call `dispose()`, and only then invoke the user's override — so by the time your `onExit` body runs, the browser's channel is already gone.

That ordering has a practical consequence: `webViewController` becomes `null` at exit, and calling any method that asserts `_isOpened` (`show`, `hide`, `close`, `isHidden`, `setSettings`, `getSettings`) after exit is a programming error rather than a graceful no-op. The Dart-side `_isOpened` flag is set inside `_prepareOpenRequest` (Android) or at the top of `open` (iOS/ChromeSafariBrowser), and cleared in the `onExit` / `onClosed` handler before `dispose()` runs.

Sources: [InAppBrowserActivity.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/in_app_browser/InAppBrowserActivity.java#L398-L408), [InAppBrowserWebViewController.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppBrowser/InAppBrowserWebViewController.swift#L727-L753), [in_app_browser.dart](zikzak_inappwebview_android/lib/src/in_app_browser/in_app_browser.dart#L124-L149), [in_app_browser.dart](zikzak_inappwebview_android/lib/src/in_app_browser/in_app_browser.dart#L291-L321)

## Channel Topology: Static Channel vs. Per-Instance Channel

Both browser families use **two method channels**: one static, name-fixed channel for process-wide operations, and one per-instance channel suffixed with the generated id. The split is visible in the constant declarations and it determines which operations are available before `open` is called.

| Family | Static channel | Per-instance channel |
| --- | --- | --- |
| Android / iOS `InAppBrowser` | `wtf.zikzak/zikzak_inappbrowser` — `open`, `openWithSystemBrowser` | `wtf.zikzak/zikzak_inappbrowser_<id>` — everything else |
| Android / iOS `ChromeSafariBrowser` | `wtf.zikzak/flutter_chromesafaribrowser` — `open`, `isAvailable`, `getMaxToolbarItems`, `getPackageName`, `prewarmConnections`, `invalidatePrewarmingToken`, `clearWebsiteData` | `wtf.zikzak/flutter_chromesafaribrowser_<id>` — `launchUrl`, `mayLaunchUrl`, `close`, `validateRelationship`, `requestPostMessageChannel`, `postMessage`, toolbar mutations |

`_init()` creates the per-instance channel and, on Android `InAppBrowser`, also constructs the `AndroidInAppWebViewController` bound to that same channel and initialises the pull-to-refresh and find-interaction controllers with the browser's id. The `id` is therefore the join key for the whole native object graph — the WebView inside the browser shares the browser's channel, which is why a `MethodCall` that is not one of the browser's three own cases (`onBrowserCreated`, `onMenuItemClicked`, `onExit`) is forwarded to `_webViewController?.handleMethod(call)`.

On the native side, the per-instance channel name is rebuilt from the id passed through the intent `Bundle` (`ChromeCustomTabsActivity.METHOD_CHANNEL_NAME_PREFIX + id`) or the presentation arguments (`SafariViewController.METHOD_CHANNEL_NAME_PREFIX + id`), and the manager registers the instance in a static `shared` map keyed by that id so the activity can find its manager again after the OS recreated it.

Sources: [in_app_browser.dart](zikzak_inappwebview_android/lib/src/in_app_browser/in_app_browser.dart#L81-L112), [chrome_safari_browser.dart](zikzak_inappwebview_android/lib/src/chrome_safari_browser/chrome_safari_browser.dart#L54-L66), [in_app_browser.dart](zikzak_inappwebview_ios/lib/src/chrome_safari_browser/chrome_safari_browser.dart#L54-L64), [ChromeCustomTabsActivity.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/chrome_custom_tabs/ChromeCustomTabsActivity.java#L83-L92), [InAppBrowserManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppBrowser/InAppBrowserManager.swift#L13-L28)

## Settings: One Flat Wire Map, Two Schema Owners

`InAppBrowserClassSettings` is the most easily misread type in this area. It looks like a wrapper but it is a **merge**: it holds a `browserSettings` and a `webViewSettings`, and its `toMap()` flattens both into a single `Map<String, dynamic>`. `fromMap` reverses this by feeding the same flat map to both `InAppBrowserSettings.fromJson` and `InAppWebViewSettings.fromJson`, each of which picks out the keys it recognises.

```
InAppBrowserClassSettings
├── browserSettings  → toolbarTop*, toolbarBottom*, hideCloseButton,
│                      presentationStyle, transitionStyle, windowType,
│                      windowFrame, closeOnCannotGoBack, ...
└── webViewSettings  → the full InAppWebView settings surface
         ↓ toMap()
    one flat Map<String, dynamic>  → the method channel
```

This has a concrete implication for native parsing: `InAppBrowserActivity` calls `webViewSettings.parse(settingsMap)` and iOS `InAppBrowserManager.prepareInAppBrowserWebViewController` instantiates *both* `InAppBrowserSettings()` and `InAppWebViewSettings()` and parses the same dictionary into each. Adding a browser-level setting therefore requires no wire change beyond the entity — but it does require each platform's settings class to learn the key, which is exactly the failure mode the `hideCloseButton` contract tests were written to prevent.

The close-button history is the clearest illustration. The setting existed on the platform interface and round-tripped on the wire, but Android's `InAppBrowserSettings` parsed 11 keys without it and the close affordance was gated by `hideDefaultMenuItems` alone — an all-or-nothing switch that also hid back, reload, forward, and share. The fix pinned a **one-writer** shape: exactly one site resolves `R.id.action_close`, its visibility is computed from *both* flags, it touches no other menu item, `onCreateOptionsMenu` applies it after inflation, and `setSettings` re-applies it under a diff guard on `hideCloseButton`. iOS took the same shape with `applyCloseButtonVisibility()` as the single writer, re-applied from `viewWillAppear` because UIKit installs navigation items during the appearance transition, and `setCloseButton()` removing the outgoing item before installing the replacement (two inline writers had produced two close buttons, #438).

Sources: [in_app_browser_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_browser_settings/in_app_browser_settings.dart#L18-L65), [InAppBrowserActivity.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/in_app_browser/InAppBrowserActivity.java#L126-L148), [InAppBrowserManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppBrowser/InAppBrowserManager.swift#L48-L68), [in_app_browser_close_button_contract_test.dart](zikzak_inappwebview_android/test/in_app_browser_close_button_contract_test.dart#L1-L22), [InAppBrowserWebViewController.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppBrowser/InAppBrowserWebViewController.swift#L360-L402)

## Chrome Custom Tabs: Connection Is Asynchronous, So Opening Is Two-Phase

`ChromeSafariBrowser` on Android is not a single call. Launching a tab requires a bound `CustomTabsSession`, and binding to the Custom Tabs service is asynchronous. The implementation makes this explicit with a two-phase open: the manager serialises everything into an intent `Bundle` and starts the activity, then the activity binds to the service, and **only inside `onCustomTabsConnected`** does it call `launchUrl` with the saved initial URL.

```mermaid
sequenceDiagram
    participant D as ChromeSafariBrowser (Dart)
    participant M as ChromeSafariBrowserManager
    participant A as ChromeCustomTabsActivity
    participant S as CustomTabsService

    D->>M: invokeMethod("open", {id, url, settings, ...})
    M->>M: isAvailable(activity) via CustomTabsHelper
    alt available
        M->>A: startActivity(intent with extras)
        M-->>D: result.success(true)
        A->>A: onCreate → parse settings, register in manager.browsers
        A->>S: bindCustomTabsService(...)
        S-->>A: onServiceConnected(client) → warmup(0)
        A->>A: customTabsConnected(): getSession(), register callbacks
        A-->>D: onServiceConnected (channel)
        A->>A: if (isBindSuccess && initialUrl != null) launchUrl(...)
        A->>S: CustomTabsIntent (mayLaunchUrl first)
        S-->>A: TAB_SHOWN → onOpened
        S-->>A: NAVIGATION_FINISHED → onCompletedInitialLoad
    else unavailable
        M-->>D: error "ChromeCustomTabs is not available!"
    end
```

Several details in that flow are load-bearing. `warmup(0L)` is called on connect so the browser process is warm before the intent fires. `mayLaunchUrl` is invoked *before* `builder.build()` inside `launchUrlWithSession`, pre-declaring the likely destination. The activity subclass is chosen from two booleans read off the settings map — `isSingleInstance` and `isTrustedWebActivity` select among four classes (`ChromeCustomTabsActivity`, `ChromeCustomTabsActivitySingleInstance`, `TrustedWebActivity`, `TrustedWebActivitySingleInstance`) — and `noHistory` adds `Intent.FLAG_ACTIVITY_NO_HISTORY` plus registers the id with `noHistoryCustomTabsActivityCallbacks`. When Custom Tabs is unavailable, `isAvailable` fails and the manager returns an error rather than silently falling back to a plain intent.

Sources: [ChromeSafariBrowserManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/chrome_custom_tabs/ChromeSafariBrowserManager.java#L43-L123), [ChromeCustomTabsActivity.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/chrome_custom_tabs/ChromeCustomTabsActivity.java#L112-L263), [CustomTabActivityHelper.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/chrome_custom_tabs/CustomTabActivityHelper.java#L125-L160)

## Callback Surface Divergence: What iOS Cannot Tell You

`ChromeSafariBrowser` shares one Dart event interface across two very different native engines, and the platform implementations subscribe to disjoint subsets. The table below is the practical contract; anything not listed for a platform is silently absent, because the Dart class ships empty overrides for every callback.

| Callback | Android (Custom Tabs) | iOS (`SFSafariViewController`) |
| --- | --- | --- |
| `onOpened` | Yes — on `TAB_SHOWN` | Yes — `viewWillAppear` |
| `onClosed` | Yes | Yes — `viewDidDisappear`, then `dispose()` |
| `onCompletedInitialLoad` | Yes — on `NAVIGATION_FINISHED` | Yes — `didCompleteInitialLoad(didLoadSuccessfully:)` |
| `onNavigationEvent` | Yes — all six wire values | No |
| `onInitialLoadDidRedirect` | No | Yes |
| `onWillOpenInBrowser` | No | Yes |
| `onServiceConnected` / `onSessionEnded` / scroll signals | Yes — engagement signals API | No |
| `onMessageChannelReady` / `onPostMessage` | Yes — post-message channel | No |
| `onRelationshipValidationResult` | Yes — Digital Asset Links | No |
| `onVerticalScrollEvent` / `onGreatestScrollPercentageIncreased` | Yes | No |

`CustomTabsNavigationEventType` maps `STARTED → 1` through `TAB_HIDDEN → 6`, deliberately **not** zero-based; the wire converters `customTabsNavigationEventTypeFromWire` / `ToWire` exist because a plain enum's `.index` would be off by one. Android's `onNavigationEvent` handler also de-duplicates lifecycle events with `onOpened` and `onCompletedInitialLoad` guards so `onOpened` fires once per tab even though `TAB_SHOWN` can recur.

Two Android-specific behaviours are worth noting because they differ from the naive reading. `close()` in `ChromeCustomTabsChannelDelegate` calls `onStop()`, then `onDestroy()`, then `close()`, then relaunches the host activity with `FLAG_ACTIVITY_CLEAR_TOP | FLAG_ACTIVITY_SINGLE_TOP` to bring the app forward, and finally `dispose()`. And `onItemActionPerform` dispatches by id across *both* the action button and the menu item map, so a single native callback feeds two different Dart objects.

On iOS, `ChromeSafariBrowser` implements only the static channel operations plus `open`, `close`, and menu items — `setActionButton`, `setSecondaryToolbar`, `requestPostMessageChannel`, `postMessage`, `mayLaunchUrl`, `validateRelationship`, and `isEngagementSignalsApiAvailable` are Android-only in practice, matching the `**Officially Supported Platforms/Implementations**` annotations on the interface.

Sources: [chrome_safari_browser.dart](zikzak_inappwebview/lib/src/chrome_safari_browser/chrome_safari_browser.dart#L164-L199), [chrome_safari_browser.dart](zikzak_inappwebview_android/lib/src/chrome_safari_browser/chrome_safari_browser.dart#L78-L181), [ChromeCustomTabsActivity.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/chrome_custom_tabs/ChromeCustomTabsActivity.java#L136-L184), [custom_tabs_navigation_event_type.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/enums/custom_tabs_navigation_event_type.dart#L1-L39), [SafariViewControllerChannelDelegate.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/SafariViewController/SafariViewControllerChannelDelegate.swift#L35-L71), [platform_chrome_safari_browser.dart](zikzak_inappwebview_platform_interface/lib/src/chrome_safari_browser/platform_chrome_safari_browser.dart#L212-L241)

## The Render-Wait Problem

`onLoadStop` fires on the native `didFinish`, before the page's own scripts have populated the DOM. `onPageCommitVisible` fires earlier still. Neither is a rendering signal — they are navigation signals — and this is precisely why consumers hand-rolled polling loops: `Future.delayed` chains, "poll `outerHTML.length` ten times," the scroll-to-bottom dance to force lazy hydration. `WebViewRenderWait` replaces that with a bounded, cancellable awaitable defined once over `evaluateJavascript`, which means it works on **every** engine that can evaluate JavaScript, including the native iOS, Android, and macOS headless WebViews, without a second native code path per platform.

```mermaid
flowchart TD
    A["waitForSelector(sel) or waitForDomSettled()"] --> B{"selector empty or stableSamples < 1?"}
    B -- yes --> C["throw ArgumentError"]
    B -- no --> D["_startWait: completer, stopwatch, run() unawaited"]
    D --> E{"cancelled?"}
    E -- yes --> F["status = cancelled<br/>probeCount preserved"]
    E -- no --> G{"remaining = timeout - elapsed <= 0?"}
    G -- yes --> H["status = timedOut<br/>+ stableSamples, fingerprint"]
    G -- no --> I["probeCount++<br/>probe().timeout(remaining)"]
    I -- TimeoutException --> H
    I -- throws --> J["status = failed<br/>error captured"]
    I --> K{"cancelled while in flight?"}
    K -- yes --> F
    K -- no --> L{"satisfied?"}
    L -- yes --> M["status = satisfied<br/>+ stableSamples, fingerprint"]
    L -- no --> N["delay min(pollInterval, remaining)"]
    N --> E
```

Two design decisions carry most of the weight. First, **every completion goes through `_complete`**, which checks `_completer.isCompleted` before completing. Without it, a probe that resolves after `cancel()` or after a timeout completes an already-completed future and throws `Bad state: Future already completed` out of the unawaited `run()` as an unhandled async error — a real bug caught during review of issue #371. Second, **the probe count lives on the wait object, not on `run()`'s stack frame**, so `cancel()` can still report how many probes ran before the caller intervened.

`waitForSelector` compiles the selector into `!!(document.querySelector(<json-encoded>))` and JSON-encodes it, so any normal CSS selector works and quoting is safe. An empty or whitespace-only selector throws `ArgumentError.value` at call time rather than failing later. `waitForDomSettled` computes a fingerprint as `"<outerHTML length>:<element count>"` and counts **consecutive** identical samples, including the first — so `stableSamples: 3` means the fingerprint was observed unchanged three probes in a row. A malformed probe result resets the streak to zero rather than treating it as stability.

| | `waitForSelector` | `waitForDomSettled` |
| --- | --- | --- |
| Signal | `document.querySelector(selector)` truthy | Fingerprint unchanged for `stableSamples` consecutive probes |
| Fingerprint in result | No | Yes — `"length:count"` |
| `stableSamples` in result | `0` | Actual streak length |
| Default timeout | 10 s | 10 s |
| Default poll interval | 100 ms | 100 ms |
| Extra validation | non-empty selector | `stableSamples >= 1` |
| Failure mode it prevents | reading a DOM the page has not built | reading a half-hydrated DOM |

Both are heuristics on the same DOM the consumer is about to read. `waitForDomSettled` is explicitly documented as "a heuristic signal, not a guarantee — but it is a bounded, cancellable one." That framing matters: it is an engine-side replacement for consumer heuristics, not a formal rendering barrier.

Sources: [webview_render_wait.dart](zikzak_inappwebview/lib/src/in_app_webview/webview_render_wait.dart#L51-L145), [webview_render_wait.dart](zikzak_inappwebview/lib/src/in_app_webview/webview_render_wait.dart#L147-L202), [webview_render_wait.dart](zikzak_inappwebview/lib/src/in_app_webview/webview_render_wait.dart#L204-L289), [webview_render_wait_test.dart](zikzak_inappwebview/test/webview_render_wait_test.dart#L1-L10)

## Using Render-Wait Correctly

The wait starts on construction, not on `await`, so the pattern is to hold the `WebViewRenderWait` and await its `result`:

```dart
final wait = controller.waitForSelector(
  '#results',
  timeout: const Duration(seconds: 8),
  pollInterval: const Duration(milliseconds: 100),
);

// ... do something else, or cancel if the user navigates away
if (userNavigatedAway) wait.cancel();

final result = await wait.result;
switch (result.status) {
  case WebViewRenderStatus.satisfied:
    break; // result.fingerprint / result.stableSamples carry the evidence
  case WebViewRenderStatus.timedOut:
    break; // bounded: the wait never outlives its timeout
  case WebViewRenderStatus.cancelled:
    break; // result.probeCount says how far it got
  case WebViewRenderStatus.failed:
    log(result.error); // the probe's error, not a render verdict
}
```

The four-status enum matters because it separates "the page is not ready" from "the transport broke". `failed` carries the probe's error and exists so a torn-down WebView or a `PlatformException` surfaces instead of hanging until timeout — a case the test suite pins explicitly with `PlatformException(code: 'no_webview')`. The bounded guarantee is also pinned: a selector that never appears completes with `timedOut` well inside a 3-second ceiling for a 150 ms timeout, and the poll loop clamps its delay to `min(pollInterval, remaining)` so a slow probe cannot push past the deadline.

Cancellation semantics are tested more aggressively than most APIs in this repository, because the in-flight case is the subtle one: cancelling while a probe is outstanding must settle **exactly once**, must report `cancelled`, and must preserve the `probeCount` of probes that actually ran, discarding the late result rather than reporting it. A cancelled wait issues no further probes.

`WebViewRenderWait` is exported from `zikzak_inappwebview/lib/src/in_app_webview/main.dart`, so it reaches consumers through the package's main export alongside the controller. The one thing to keep straight is that it is an **extension on `InAppWebViewController`** — which means it is available on the browser's controller (`browser.webViewController`) but not on `ChromeSafariBrowser`, which has no controller at all.

Sources: [webview_render_wait.dart](zikzak_inappwebview/lib/src/in_app_webview/webview_render_wait.dart#L6-L49), [webview_render_wait.dart](zikzak_inappwebview/lib/src/in_app_webview/webview_render_wait.dart#L113-L122), [webview_render_wait_test.dart](zikzak_inappwebview/test/webview_render_wait_test.dart#L113-L167), [main.dart](zikzak_inappwebview/lib/src/in_app_webview/main.dart#L6-L6)

## Where the Same Problem Already Appears

The render-wait primitive is new, but the *pattern* predates it and appears in at least two other places — useful as evidence that the abstraction matches a real recurring need rather than an imagined one.

`RecipeReplayer._dispatchTap` polls a page until a tap target resolves, bounded by `stepTimeout`, because "replay pages are often SPAs still rendering when `waitForLoad` returns — dispatching once immediately is what made replay fail with `no-selector-matched` (or click the wrong element) on slow sections like the orders list." Its `resolveAndClickJs` only clicks when it finds the target, so polling is side-effect-free until the element appears — the same design constraint that makes `waitForSelector` a read-only probe. It catches and swallows evaluation errors because "the JS context may be torn down mid-navigation; keep polling," which is the opposite policy from `WebViewRenderStatus.failed` — a deliberate difference, since replay must be resilient while a caller of `waitForSelector` usually wants the error.

The Windows platform file also documents the failure mode from the other direction: a load event that never arrives leaves "the webview render[ing] normally while the host waits forever" — the unbounded-wait version of the same bug.

Sources: [recipe_replayer.dart](zikzak_inappwebview/lib/src/session_recipe/recipe_replayer.dart#L302-L334), [in_app_webview_windows_platform.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_platform.dart#L34-L34)

## Tests Worth Reading

The render-wait test file is the reference for behavioural testing of a polling primitive: a `_ScriptedController` extends `PlatformInAppWebViewController`, overrides only `evaluateJavascript`, and records every source string it receives — so `probes` is a precise call counter and no native engine is needed. The tests pin satisfied, timed-out, cancelled, cancel-during-in-flight, failed, and empty-selector cases, plus the `waitForDomSettled` fingerprint progression (`100:10 → 180:12 → 220:14 → 220:14 → 220:14` settling at `220:14` with `stableSamples >= 3`) and the bounded/cancellable parity of the settled wait with the selector wait.

For the browser surfaces, the contract tests are honest about their limits. Both `in_app_browser_close_button_contract_test.dart` files assert **source shape**, not runtime behaviour, because the Android host has no SDK and no Gradle wrapper (so its Java is never compiled in CI) and the iOS behaviour needs a device. They achieve this by masking comments and string literals while preserving length, then brace-counting to extract the exact body of `applyCloseButtonVisibility` or the single `findItem(R.id.action_close)` site — so a commented-out call or a mention inside a log message cannot satisfy a contract. The wire-level `in_app_browser_close_button_wire_test.dart` then pins the round-trip on the Dart side: default false, explicit true survives, `InAppBrowserClassSettings` merge keeps the key, JSON round-trip, and `copyWith`.

Sources: [webview_render_wait_test.dart](zikzak_inappwebview/test/webview_render_wait_test.dart#L12-L42), [webview_render_wait_test.dart](zikzak_inappwebview/test/webview_render_wait_test.dart#L170-L203), [in_app_browser_close_button_contract_test.dart](zikzak_inappwebview_android/test/in_app_browser_close_button_contract_test.dart#L10-L22), [in_app_browser_close_button_contract_test.dart](zikzak_inappwebview_ios/test/in_app_browser_close_button_contract_test.dart#L135-L201), [in_app_browser_close_button_wire_test.dart](zikzak_inappwebview_platform_interface/test/in_app_browser_close_button_wire_test.dart#L14-L39)

## Practical Checklist

**Picking a surface.** Need to script the page or read the DOM → `InAppBrowser` (or the `InAppWebView` widget). Need shared system cookies, autofill, and the user's real browser session, with no scripting → `ChromeSafariBrowser`, but verify your callbacks against the divergence table because iOS omits `onNavigationEvent` entirely.

**Opening a browser.** Register overrides before calling `open*`; each `open*` re-arms the handler so a single instance can be reused. All three `open*` variants land on one native `open` call, with the payload distinguished by key. `openWithSystemBrowser` is static and hands the URL to the OS — no controller, no callbacks.

**Android Custom Tabs.** `open` succeeding does not mean the tab is showing; it means the activity started and the service bind is in flight. Wait for `onServiceConnected` / `onOpened`. Check `ChromeSafariBrowser.isAvailable()` first — there is no silent fallback when Custom Tabs is missing. On Android 11+ (API 30) declare `android.support.customtabs.action.CustomTabsService` in the app manifest's queries, or `isAvailable` will report false.

**Lifecycle.** Treat `onExit` (browser) and `onClosed` (Custom Tabs) as terminal. `webViewController` is `null` after exit; `show`/`hide`/`close`/`isHidden`/`setSettings`/`getSettings` all assert `_isOpened`. `ChromeSafariBrowser`'s `onClosed` handler disposes before invoking your override, mirroring the browser's own ordering.

**Waiting for render.** Prefer `waitForSelector` when you know the element you need; prefer `waitForDomSettled` when you do not and want a bounded hydration heuristic. Always handle all four statuses, and treat `failed` as a transport error rather than a "not ready" verdict. If the user can navigate away mid-wait, keep the `WebViewRenderWait` handle and call `cancel()`.

## Where to Go Next

Continue with [JavaScript Bridge: callHandler Round-Trip, User Scripts, and Web Message Channels](19-javascript-bridge-callhandler-round-trip-user-scripts-and-web-message-channels) for the scripting surface that `InAppBrowser.webViewController` exposes — the same `InAppWebViewController` that render-wait extends. For the WebView that render-wait most often waits on, see [InAppWebView Widget: Creation Params, Callbacks, and Settings](16-inappwebview-widget-creation-params-callbacks-and-settings) and [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings). The native container mechanics behind `InAppBrowser` — storyboards, activity themes, toolbar construction — are covered per platform in [Apple Platforms in Swift: WKWebView Divergence Between iOS and macOS](22-apple-platforms-in-swift-wkwebview-divergence-between-ios-and-macos) and [Android Implementation: androidx.webkit, ProGuard, and Edge-to-Edge Insets](23-android-implementation-androidx-webkit-proguard-and-edge-to-edge-insets). For the consumption side of `waitForSelector`-style polling, see [Navigation Tracking and Session Recipe Record/Replay](28-navigation-tracking-and-session-recipe-record-replay), and for the testing approach used throughout this page, [Testing Strategy: Behavioral Tests, Hand-Written Fakes, and Concurrency Caps](32-testing-strategy-behavioral-tests-hand-written-fakes-and-concurrency-caps).