Three capabilities in this monorepo sit deliberately outside the per-widget controller surface: **declarative request filtering** through `InAppWebViewSettings.contentBlockers`, **runtime proxy redirection** through the process-wide `ProxyController`, and **WebView performance tracing** through `TracingController`. They share one architectural shape — a thin app-facing facade in `zikzak_inappwebview`, an abstract contract in `zikzak_inappwebview_platform_interface`, and a per-platform implementation that talks to the native engine — but they diverge sharply in *where* the work happens: content blockers are evaluated by the native engine before a request starts (or, on Android, inside `shouldInterceptRequest`), proxy overrides mutate a native session or data store, and tracing is a single Android-only API. Understanding those three execution models is the difference between a rule that silently does nothing and one that blocks a request before it leaves the process.

Sources: [content_blocker.dart](zikzak_inappwebview_platform_interface/lib/src/content_blocker.dart#L1-L38), [platform_proxy_controller.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/platform_proxy_controller/platform_proxy_controller.dart#L25-L93), [platform_tracing_controller.dart](zikzak_inappwebview_platform_interface/lib/src/platform_tracing_controller.dart#L22-L107)

## The Shared Three-Layer Shape

Every capability below is wired the same way, which means the same mental model transfers across all three. The app-facing object is a **singleton facade** that forwards to a platform object; the platform object is created through a factory on `InAppWebViewPlatform`; and each platform package either overrides that factory or inherits the interface's `UnimplementedError` default.

```mermaid
flowchart TB
    subgraph APP["App code — package: zikzak_inappwebview"]
        CB["InAppWebViewSettings.contentBlockers"]
        PC["ProxyController.instance()"]
        TC["TracingController.instance()"]
    end
    subgraph PI["zikzak_inappwebview_platform_interface"]
        CBM["ContentBlocker / Trigger / Action"]
        PIF["PlatformProxyController + ProxySettings"]
        TIF["PlatformTracingController + TracingSettings"]
    end
    subgraph IMPL["Platform packages"]
        A1["Android — Java: ContentBlockerHandler, ProxyManager, TracingControllerManager"]
        I1["iOS — Swift: WKContentRuleListStore, ProxyManager"]
        M1["macOS — Swift: WKContentRuleListStore, ProxyManager"]
        L1["Linux — C: WebKitUserContentFilterStore, WebKitNetworkProxySettings"]
    end
    CB --> CBM --> A1
    PC --> PIF --> A1
    PC --> PIF --> I1
    PC --> PIF --> M1
    PC --> PIF --> L1
    TC --> TIF --> A1
```

The matrix below is the single most important table on this page: it tells you, per capability, which native engine actually runs and what happens on the platforms that do not implement it.

| Capability | Android | iOS | macOS | Linux (WPE) | Windows / Web / OHOS |
|---|---|---|---|---|---|
| Content blockers | Custom `ContentBlockerHandler` in `shouldInterceptRequest` | `WKContentRuleListStore` + `userContentController` | Same as iOS | `WebKitUserContentFilterStore` | Setting decoded but never consumed |
| Proxy override | `androidx.webkit.ProxyController` | `WKWebsiteDataStore.proxyConfigurations` (iOS 17+) | Same API (macOS 14+) | `WebKitNetworkProxySettings` on the default session | Factory not overridden |
| Tracing | `androidx.webkit.TracingController` | Factory not overridden | Factory not overridden | Factory not overridden | Factory not overridden |

Sources: [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L326-L336), [inappwebview_platform.dart](zikzak_inappwebview_android/lib/src/inappwebview_platform.dart#L276-L284), [proxy_controller.dart](zikzak_inappwebview_linux/lib/src/proxy_controller/proxy_controller.dart#L30-L47)

## Content Blockers: The Rule Model

A content blocker is a **trigger/action pair**. The trigger decides *when* the rule applies; the action decides *what* happens. `ContentBlockerTrigger` requires `urlFilter` (a regular expression matched against the URL) and treats everything else as an optional narrowing clause: `ifFrameUrl`, `urlFilterIsCaseSensitive`, `resourceType`, `ifDomain`, `unlessDomain`, `loadType`, `ifTopUrl`, `unlessTopUrl`, `loadContext`. The constructor's own documentation marks several of these as iOS/macOS-only, and the wire encoder simply drops empty lists and nulls, so the JSON that reaches native code contains only the clauses you actually set.

Sources: [content_blocker.dart](zikzak_inappwebview_platform_interface/lib/src/content_blocker.dart#L40-L143), [content_blocker.dart](zikzak_inappwebview_platform_interface/lib/src/content_blocker.dart#L145-L184)

One asymmetry is worth knowing before you write your first rule set: `ContentBlockerActionType` has five members, but the Android native enum only declares three. `block-cookies` and `ignore-previous-rules` exist in the shared Dart model and on Apple platforms, while Android's `ContentBlockerActionType` is limited to `BLOCK`, `CSS_DISPLAY_NONE` and `MAKE_HTTPS` — an Android build receiving the other two has no constant to map them onto.

| Action | Wire value | Android | Apple / Linux | Notes |
|---|---|---|---|---|
| `BLOCK` | `block` | Yes | Yes | Android returns an empty `WebResourceResponse` |
| `CSS_DISPLAY_NONE` | `css-display-none` | Yes | Yes | Requires `selector`; on Android JavaScript must be enabled |
| `MAKE_HTTPS` | `make-https` | Yes | Yes | Android re-fetches the resource over HTTPS itself |
| `BLOCK_COOKIES` | `block-cookies` | No | Yes | Strips cookies from the request header |
| `IGNORE_PREVIOUS_RULES` | `ignore-previous-rules` | No | Yes | Skips all previously triggered actions |

Sources: [content_blocker_action_type.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/enums/content_blocker_action_type.dart#L3-L47), [ContentBlockerActionType.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/content_blocker/ContentBlockerActionType.java#L3-L6), [content_blocker.dart](zikzak_inappwebview_platform_interface/lib/src/content_blocker.dart#L239-L256)

A debug-build caveat follows directly from the constructor source: the guard clauses read `assert(!(ifDomain.isEmpty || unlessDomain.isEmpty) == false)` and the same shape for `ifTopUrl`/`unlessTopUrl`, which as written demands that at least one of each pair be non-empty. Since Dart asserts are compiled out of release and profile builds, a minimal `urlFilter`-only rule behaves correctly in a shipped app but trips the assertion in a debug run.

Sources: [content_blocker.dart](zikzak_inappwebview_platform_interface/lib/src/content_blocker.dart#L139-L143)

## Content Blockers: Three Native Engines

The setting itself is a plain list on `InAppWebViewSettings`, deserialized through `_deserializeContentBlockers` and serialized back with `toMap()`. What happens next is entirely platform-local, and the three engines differ in *when* they evaluate a rule and *how* they persist compiled state.

| | iOS / macOS | Android | Linux (WPE) |
|---|---|---|---|
| Engine | `WKContentRuleListStore.default().compileContentRuleList` | Hand-written matcher over `ContentBlocker` objects | `webkit_user_content_filter_store_save` |
| Evaluation point | WebKit, before the request starts | `shouldInterceptRequest` in the `WebViewClient` | WebKit user content filter |
| Compiled-state identifier | iOS: SHA-256 hex of the rule JSON; macOS: fixed `"ContentBlockingRules"` | None (in-memory rule list) | Fixed `zikzak_inappwebview_content_rules` under the XDG cache dir |
| Concurrency guard | Monotonic compile token + pending-load closure | `CopyOnWriteArrayList` snapshot per check | `pending_compiles_` set with lifetime flag |
| Empty list | Removes all rule lists, compiles nothing | Clears the rule list | Removes all filters, reports success |

Sources: [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L1477-L1531), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L2293-L2345), [content_blocker_handler.cc](zikzak_inappwebview_linux/linux/content_blocker/content_blocker_handler.cc#L15-L47), [ContentBlockerHandler.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/content_blocker/ContentBlockerHandler.java#L73-L76)

The Apple implementations are intentionally near-identical: both funnel creation-time settings and runtime `setSettings` updates through a single `applyContentBlockers` function that first calls `removeAllContentRuleLists()`, returns early on an empty list, then compiles asynchronously and adds the result on the main thread. The divergence is the store identifier — iOS derives it from the rule content so a changed ruleset gets a fresh store slot, while macOS still uses the fixed identifier. That difference is the residue of two separate bug fixes and is documented in the changelog rather than hidden.

Sources: [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L1464-L1494), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L2310-L2325), [CHANGELOG.md](CHANGELOG.md#L233-L233), [CHANGELOG.md](CHANGELOG.md#L252-L252)

## Content Blockers: The Compile Gate

Content-rule compilation is asynchronous, and the first navigation must not outrun it — otherwise the initial page load obeys no rules at all. Both Apple platforms solve this with the same two-part mechanism: a boolean `isCompilingContentRuleLists` plus a single-slot `pendingContentRuleListLoad` closure, exposed through `loadAfterContentRuleLists`. Every initial-load path — headless `makeInitialLoad`, `FlutterWebViewController`, and `InAppBrowserWebViewController.viewDidLoad` — routes through that gate.

```mermaid
sequenceDiagram
    participant App
    participant WebView as InAppWebView (Swift)
    participant Store as WKContentRuleListStore
    App->>WebView: setSettings(contentBlockers: rules)
    WebView->>WebView: removeAllContentRuleLists()
    WebView->>Store: compileContentRuleList(identifier, json)
    Note over WebView: token += 1<br/>isCompiling = true
    App->>WebView: loadAfterContentRuleLists(load)
    Note over WebView: isCompiling → store closure, return
    Store-->>WebView: completion(ruleList, error)
    WebView->>WebView: token still current? isCompiling = false
    alt error
        WebView->>WebView: print(error) — no rule added
    else ruleList
        WebView->>WebView: userContentController.add(ruleList)
    end
    WebView->>App: pendingLoad() — navigation starts
```

The critical property is that the pending load fires on **success and on error alike**, and that a stale completion (an older compile finishing after a newer settings update) is discarded by the token check rather than re-adding rules the consumer just removed. This is the fix for the class of bug where a compile error or an undelivered completion left the WebView permanently blank with no `onLoadStart`, no `onLoadError`, and no logs.

Sources: [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L1494-L1543), [InAppWebView.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift#L2347-L2355), [FlutterWebViewController.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/FlutterWebViewController.swift#L122-L133), [InAppBrowserWebViewController.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppBrowser/InAppBrowserWebViewController.swift#L147-L156)

Android needs no gate because nothing is compiled: the rule list is rebuilt synchronously whenever settings change, and each request is matched against a snapshot copy of that list inside `shouldInterceptRequest`. Linux occupies a middle position — `setContentBlockers` compiles asynchronously and the initial load is issued from the completion callback, guarded by a lifetime flag so a WebView disposed mid-compile never dereferences freed state.

Sources: [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L798-L812), [InAppWebViewClient.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebViewClient.java#L1196-L1210), [in_app_webview.cc](zikzak_inappwebview_linux/linux/in_app_webview/in_app_webview.cc#L294-L315), [content_blocker_handler.cc](zikzak_inappwebview_linux/linux/content_blocker/content_blocker_handler.cc#L310-L385)

## Content Blockers: How Android Fakes It

Because Android's WebView has no content-rule engine, `ContentBlockerHandler.checkUrl` is a hand-written matcher that runs on the resource-request path. It resolves the request URI (falling back to a scheme-rewritten `URL` when the `URI` parser rejects it), compiles the `url-filter` regex once per trigger, and then evaluates `resourceType`, `ifDomain`, `unlessDomain`, `loadType`, `ifTopUrl` and `unlessTopUrl` in that order — returning `null` (no opinion) as soon as any clause fails to match. When the rule list is empty the whole check is skipped, and when a `BLOCK` action matches, the handler returns an empty `WebResourceResponse` which the client then decorates with security headers.

Two Android-specific behaviours surprise people. First, resource types are not known from the request alone: `getResourceTypeFromUrl` issues an HTTP `HEAD` request to read `Content-Type`, and `getResourceTypeFromContentType` maps MIME types onto `ContentBlockerTriggerResourceType` — so a rule scoped to `image` can cost an extra network round trip. Second, `CSS_DISPLAY_NONE` is implemented by injecting a `<style>` element plus inline `display: none !important` via `evaluateJavascript` after an 800 ms delay, which is why the action requires JavaScript to be enabled; `MAKE_HTTPS` is implemented by re-issuing the request with `HttpURLConnection` against the `https://` URL and returning that response body.

Sources: [ContentBlockerHandler.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/content_blocker/ContentBlockerHandler.java#L52-L107), [ContentBlockerHandler.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/content_blocker/ContentBlockerHandler.java#L151-L185), [ContentBlockerHandler.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/content_blocker/ContentBlockerHandler.java#L187-L238), [ContentBlockerHandler.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/content_blocker/ContentBlockerHandler.java#L289-L335)

Note also that Android's native `ContentBlockerTrigger` has no `ifFrameUrl` or `loadContext` fields at all, and that when `resource-type` is absent the parser adds *every* resource type — meaning the rule matches any resource rather than being ignored.

Sources: [ContentBlockerTrigger.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/content_blocker/ContentBlockerTrigger.java#L15-L23), [ContentBlockerTrigger.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/content_blocker/ContentBlockerTrigger.java#L49-L63)

## Proxy: One API, Four Dialects

`ProxyController` is a process-wide singleton with exactly two operations — `setProxyOverride(settings:)` and `clearProxyOverride(profileId:)` — and a single `ProxySettings` value object that carries **either** `androidProxySettings` **or** `iOSProxySettings`, plus an optional `profileId`. The platform implementation picks the branch it understands; the other is silently ignored. That is the whole contract, and it is why the same Dart call site can drive four different native APIs.

Sources: [proxy_controller.dart](zikzak_inappwebview/lib/src/proxy_controller.dart#L5-L41), [platform_proxy_controller.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/platform_proxy_controller/platform_proxy_controller.dart#L95-L122)

| Field group | Type | Android | iOS / macOS | Linux |
|---|---|---|---|---|
| `bypassRules` | `List<String>` | `ProxyConfig.Builder.addBypassRule` | `excludedDomains` | `ignore_hosts` array |
| `directs` | `List<String>` | `addDirect` | — | — |
| `proxyRules` | `List<ProxyRule>` | `addProxyRule(url, schemeFilter)` | `proxyUrl` (single) | `proxyRules` → default + per-scheme |
| `bypassSimpleHostnames` | `bool?` | `bypassSimpleHostnames()` | — | — |
| `removeImplicitRules` | `bool?` | `removeImplicitRules()` | — | — |
| `reverseBypassEnabled` | `bool` | `setReverseBypassEnabled` (feature-gated) | — | — |
| `allowFailover` / `matchDomains` | — | — | `ProxyConfiguration` | — |
| `profileId` | `String?` | ignored | per-profile registry key | ignored |

Sources: [platform_proxy_controller.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/platform_proxy_controller/platform_proxy_controller.dart#L162-L220), [ProxyManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/proxy/ProxyManager.java#L69-L106), [wire.dart](zikzak_inappwebview_linux/lib/src/util/wire.dart#L98-L127)

On Apple platforms the URL is the single source of truth: `resolveProxyConfiguration` normalizes a missing scheme to `http`, validates host and port (explicit port required, 1–65535), and then branches on scheme — `socks`/`socks5` builds a `ProxyConfiguration(socksv5Proxy:)`, while `http`/`https` builds `httpCONNECTProxy` with `tlsOptions: NWProtocolTLS.Options()` **only** for `https`. Credentials embedded as `user:pass@host:port` are read from `URLComponents` (already percent-decoded, so no second decoding pass) and applied via `applyCredential` on both legs. Failures surface as `FlutterError`s with codes `INVALID_PROXY_URL` or `UNSUPPORTED_PROXY_SCHEME` rather than as silent no-ops.

Sources: [ProxyManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/ProxyManager.swift#L140-L215), [ProxyManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/ProxyManager.swift#L258-L286)

The subtlety that costs the most debugging time is **per-profile routing**. A WebView created with a `persistentStoreIdentifier` uses a custom `WKWebsiteDataStore`, and `proxyConfigurations` written to the *default* store never reach it. Both Apple `ProxyManager`s therefore keep a static `profileProxies` registry keyed by the trimmed identifier plus a weak table of live stores: `setProxyOverride` with a `profileId` writes the configuration into the registry and onto every live store of that profile, and `applyProxy(forIdentifier:to:)` is called at data-store creation time so a store that already exists still gets its route.

```mermaid
sequenceDiagram
    participant App
    participant Dart as IosProxyController
    participant PM as ProxyManager (static)
    participant Store as WKWebsiteDataStore
    App->>Dart: setProxyOverride(settings, profileId: "work")
    Dart->>PM: profileProxies["work"] = config
    PM->>PM: applyProxyToLiveStores("work", config)
    PM-->>Store: proxyConfigurations = [config] (existing stores)
    Note over Store: WebKit applies this only to content<br/>processes created after the write
    App->>Dart: new InAppWebView(persistentStoreIdentifier: "work")
    Dart->>PM: applyProxy(forIdentifier: "work", to: newStore)
    PM-->>Store: proxyConfigurations = [config]
```

Two consequences follow. First, a page that is already loading keeps its previous route until its content process is recreated, so a consumer that wants an immediate switch must reload or recreate the tab. Second, `clearProxyOverride` is symmetric: a non-empty `profileId` removes only that profile's entry and clears its live stores, while a bare call wipes the registry, clears every live store, and resets the default store — the shared store is never touched by a per-profile write, so a profile route cannot leak onto identifier-less profiles.

Sources: [ProxyManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/ProxyManager.swift#L18-L42), [ProxyManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/ProxyManager.swift#L52-L138), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L907-L918), [ProxyManager.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/ProxyManager.swift#L18-L40)

Android is the most literal port: `ProxyManager.init()` only acquires `ProxyController.getInstance()` when `WebViewFeature.PROXY_OVERRIDE` is supported, and every builder call is mirrored one-to-one from `ProxySettings`. The `reverseBypassEnabled` flag is additionally gated on `PROXY_OVERRIDE_REVERSE_BYPASS`, and both `setProxyOverride` and `clearProxyOverride` complete asynchronously through an executor, resolving the Dart future only in the completion runnable — which is why the interface documentation insists you await the call before loading a page.

Sources: [ProxyManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/proxy/ProxyManager.java#L33-L38), [ProxyManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/proxy/ProxyManager.java#L94-L122), [platform_proxy_controller.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/platform_proxy_controller/platform_proxy_controller.dart#L72-L92)

Linux translates the same `ProxySettings` into `WebKitNetworkProxySettings` on the **default network session**: the first rule with no scheme filter (or `*`) becomes the default proxy URI, remaining `http`/`https`/`socks`/`socks4`/`socks5` rules become per-scheme proxies, and `bypassRules` become the `ignore_hosts` array. An empty `proxyRules` list is treated as a clear, and `clearProxyOverride` sets `WEBKIT_NETWORK_PROXY_MODE_DEFAULT`. The Dart-side `proxySettingsToWire` helper is what makes this work: it maps `AndroidProxySettings` directly, and falls back to `IOSProxySettings.proxyUrl` as the default proxy with `excludedDomains` as the bypass list — the fields with no WPE equivalent (`directs`, `bypassSimpleHostnames`, `removeImplicitRules`, `reverseBypassEnabled`) are simply dropped.

Sources: [proxy_manager.cc](zikzak_inappwebview_linux/linux/proxy_manager.cc#L101-L189), [proxy_manager.cc](zikzak_inappwebview_linux/linux/proxy_manager.cc#L191-L204), [wire.dart](zikzak_inappwebview_linux/lib/src/util/wire.dart#L98-L127), [proxy_controller.dart](zikzak_inappwebview_linux/lib/src/proxy_controller/proxy_controller.dart#L83-L89)

One security note that applies to every platform: the proxy password travels inside the URL, and `IOSProxySettings.toJson()` serializes it verbatim. Do not log or persist that JSON — the same object is what crosses the method channel.

Sources: [platform_proxy_controller.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/platform_proxy_controller/platform_proxy_controller.dart#L129-L150)

## Tracing: Android Only, and Deliberately So

`TracingController` is the narrowest of the three: `start(settings:)`, `stop(filePath:)`, `isTracing()`. Only the Android package overrides `createPlatformTracingController`; on iOS, macOS, Linux, Windows, Web and OHOS the inherited factory throws `UnimplementedError`, so calling `TracingController.instance().start(...)` on those platforms fails loudly rather than silently doing nothing.

Sources: [tracing_controller.dart](zikzak_inappwebview/lib/src/tracing_controller.dart#L5-L43), [platform_tracing_controller.dart](zikzak_inappwebview_platform_interface/lib/src/platform_tracing_controller.dart#L66-L107), [inappwebview_platform.dart](zikzak_inappwebview_android/lib/src/inappwebview_platform.dart#L276-L284)

The native side is a thin `TracingConfig` builder over `androidx.webkit.TracingController`, gated on `WebViewFeature.TRACING_CONTROLLER_BASIC_USAGE` at both `init()` and every method call — if the feature is missing, `start` and `stop` resolve `false` and `isTracing` resolves `false` instead of throwing. `stop(filePath:)` wraps the path in a `FileOutputStream` and flushes through a single-thread executor; the resulting JSON is a Chromium trace event stream, loadable in `chrome://tracing`.

Sources: [TracingControllerManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/tracing/TracingControllerManager.java#L28-L49), [TracingControllerChannelDelegate.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/tracing/TracingControllerChannelDelegate.java#L28-L71), [tracing_controller.dart](zikzak_inappwebview_android/lib/src/tracing_controller.dart#L68-L91)

`TracingSettings` has two fields: `categories` (a mixed list of `TracingCategory` values and raw strings, where strings may contain wildcards such as `blink*`) and `tracingMode`. The category enum is the one place in this page where the wire format is deliberately non-obvious — its values are `1, 2, 64, 8, 32, 0, 16, 4`, not `0..7`, so `tracingCategoryToJson` performs a lookup by value rather than using `.index`. Hand-rolled JSON that assumes sequential indices will silently select the wrong category set.

| Mode | Buffer behaviour | Typical capacity |
|---|---|---|
| `RECORD_CONTINUOUSLY` (default) | Ring buffer, overwrites oldest events | ~64k events |
| `RECORD_UNTIL_FULL` | Records until the buffer fills, then stops | ~256k events, larger memory |

Sources: [tracing_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/tracing_settings/tracing_settings.dart#L9-L34), [tracing_category.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/enums/tracing_category.dart#L2-L45), [tracing_mode.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/enums/tracing_mode.dart#L2-L14)

## Lifecycle and Channel Wiring

All three controllers are singletons with no-op `dispose` on the platform side, because the native objects are process-scoped: the proxy override applies to *all* WebViews in the app, and the tracing controller traces *all* WebViews. `dispose` exists to satisfy the shared `Disposable` interface, not because there is per-instance state to release. The channel names are stable and identical across platforms, which is what lets one Dart call site work everywhere.

| Controller | Method channel | Platform singleton accessor |
|---|---|---|
| `ProxyController` | `wtf.zikzak/zikzak_inappwebview_proxycontroller` | `AndroidProxyController.instance()`, `IosProxyController.instance()`, `MacOSProxyController.instance()`, `LinuxProxyController.instance()` |
| `TracingController` | `wtf.zikzak/zikzak_inappwebview_tracingcontroller` | `AndroidTracingController.instance()` |

Sources: [proxy_controller.dart](zikzak_inappwebview_android/lib/src/proxy_controller.dart#L42-L47), [tracing_controller.dart](zikzak_inappwebview_android/lib/src/tracing_controller.dart#L43-L48), [proxy_controller.dart](zikzak_inappwebview_ios/lib/src/proxy_controller.dart#L31-L36), [proxy_controller.dart](zikzak_inappwebview_linux/lib/src/proxy_controller/proxy_controller.dart#L35-L37), [ProxyManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/proxy/ProxyManager.java#L20-L21)

## How These Paths Are Tested

Because most of the interesting logic lives in Swift, Java and C++ that a Dart test cannot execute, the repo leans on **source-scan contract tests**: host-runnable Dart tests that strip comments from the native source and assert the presence of the exact code shape that constitutes a fix. They prove shape, not compilation — the `build-ios` / `build-macos` CI jobs remain the layer that type-checks. The behavioural layer is a fake-platform test that verifies the core facades forward arguments and propagate results unchanged.

| Test | What it pins |
|---|---|
| `proxy_tracing_controllers_test.dart` | Core facade passthrough for `ProxySettings`, `TracingSettings`, `filePath`, plus wire JSON for both settings types |
| `content_blockers_initial_load_test.dart` (iOS) | The `applyContentBlockers` + `loadAfterContentRuleLists` gate and SHA-256 identifier (#349) |
| `content_blockers_parity_test.dart` (macOS) | macOS reaches the same funnel from creation and update paths (#338) |
| `ios_proxy_profile_registry_contract_test.dart` | `profileId` is forwarded and the registry is applied at store creation (#410) |
| `proxy_manager_tls_auth_contract_test.dart` | `https://` gets `tlsOptions:`, URL userinfo becomes `applyCredential` (#387) |

Sources: [proxy_tracing_controllers_test.dart](zikzak_inappwebview/test/proxy_tracing_controllers_test.dart#L1-L52), [content_blockers_initial_load_test.dart](zikzak_inappwebview_ios/test/content_blockers_initial_load_test.dart#L1-L23), [content_blockers_parity_test.dart](zikzak_inappwebview_macos/test/content_blockers_parity_test.dart#L1-L20), [ios_proxy_profile_registry_contract_test.dart](zikzak_inappwebview_ios/test/ios_proxy_profile_registry_contract_test.dart#L1-L20), [proxy_manager_tls_auth_contract_test.dart](zikzak_inappwebview_ios/test/proxy_manager_tls_auth_contract_test.dart#L1-L15)

## Where to Go Next

Content blockers are a *setting*, so the full construction and update path lives with the widget and its settings object — see [InAppWebView Widget and InAppWebViewController](12-inappwebview-widget-and-inappwebviewcontroller) and the settings section of [Domain Controller Facades: Navigation, JavaScript, Cookies, Settings](10-domain-controller-facades-navigation-javascript-cookies-settings). The per-profile proxy registry only makes sense alongside persistent data stores, covered in [Cookies, Web Storage, and Credential Management](15-cookies-web-storage-and-credential-management) and [Disposal Lifecycle and KeepAlive Patterns](16-disposal-lifecycle-and-keepalive-patterns). For the native engines themselves, continue to [Android Native Layer (Java)](23-android-native-layer-java), [Apple Native Layer (Swift and Swift Package Manager)](24-apple-native-layer-swift-and-swift-package-manager) and [Linux WPE WebKit Backend](25-linux-wpe-webkit-backend); for how the contract tests above are run per package, see [Testing Strategy and Per-Package Commands](28-testing-strategy-and-per-package-commands).