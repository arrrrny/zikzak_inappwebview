The five process-wide managers documented here sit outside the `InAppWebViewController` instance model. They are **app-scoped singletons** that mutate state shared by every WebView in the process: the cookie jar, the JavaScript storage buckets, the network egress route, the native tracing buffer, and the service-worker interception hook. Understanding them means understanding a different set of tradeoffs than the per-WebView controller — global blast radius, no lifecycle owner, and heavy platform divergence in which methods actually exist. Each manager follows the same three-layer shape (a mutable Dart singleton with a `Lock`, an abstract `Platform*` interface that returns `UnimplementedError` by default, and a per-platform MethodChannel implementation), so once that shape is legible the individual APIs read quickly. What does *not* generalize is the support matrix: `CookieManager` reaches six platforms, `ProxyController` and `WebStorageManager` reach four or five with materially different semantics, and `TracingController` plus `ServiceWorkerController` are effectively Android-only, which makes the `WebViewFeature` gate the most important companion API on this page.

Sources: [platform_cookie_manager.dart](zikzak_inappwebview_platform_interface/lib/src/platform_cookie_manager.dart#L29-L73), [cookie_manager.dart](zikzak_inappwebview/lib/src/cookie_manager.dart#L9-L48)

## The Three-Layer Shape and Why It Matters

Every manager on this page is built identically, and the uniformity is deliberate rather than incidental. The **public class** lives in the umbrella `zikzak_inappwebview` package and is a thin, human-facing wrapper: it exposes a lazily-initialized `static ... instance()` singleton, forwards each call to a `platform` field, and — in the cookie case — serializes calls through a `synchronized` `Lock`. The **platform interface** lives in `zikzak_inappwebview_platform_interface` and extends `PlatformInterface` with a private `Object` token, so the `plugin_platform_interface` package can reject any implementation that was not built by extending the correct base class. Every method body there is `throw UnimplementedError`, which is what makes "unsupported on this platform" a runtime error rather than a compile-time one. The **platform implementation** then overrides only what its native engine can do, and each one registers a `MethodChannel` named under the `wtf.zikzak/` namespace in its constructor.

The consequence for consumers is that **calling an unsupported method does not fail at build time or return a sentinel — it throws `UnimplementedError` at the moment of the call.** That single fact drives most of the defensive patterns in this documentation, and it is why the feature-gate check described later is not optional ceremony. The `PlatformInterface.verify` call in each factory is the enforcement mechanism that keeps third-party packages from impersonating a manager, and it is invoked uniformly across cookie, storage, proxy, tracing, and service-worker factories alike.

Sources: [platform_cookie_manager.dart](zikzak_inappwebview_platform_interface/lib/src/platform_cookie_manager.dart#L45-L70), [platform_tracing_controller.dart](zikzak_inappwebview_platform_interface/lib/src/platform_tracing_controller.dart#L33-L64), [platform_service_worker_controller.dart](zikzak_inappwebview_platform_interface/lib/src/platform_service_worker_controller.dart#L29-L75)

```mermaid
graph TD
    subgraph Core["zikzak_inappwebview (public API)"]
        CM["CookieManager<br/>(Lock-synchronized)"]
        WSM["WebStorageManager"]
        PC["ProxyController"]
        TC["TracingController"]
        SWC["ServiceWorkerController"]
        HADB["HttpAuthCredentialDatabase"]
        CC["CookieController<br/>(per-WebView facade)"]
    end

    subgraph PI["zikzak_inappwebview_platform_interface"]
        PCM["PlatformCookieManager"]
        PWSM["PlatformWebStorageManager"]
        PPC["PlatformProxyController<br/>+ ProxySettings"]
        PTC["PlatformTracingController<br/>+ TracingSettings"]
        PSWC["PlatformServiceWorkerController<br/>+ ServiceWorkerClient"]
        PHAD["PlatformHttpAuthCredentialDatabase"]
    end

    subgraph Impl["Platform packages"]
        A["Android"]
        I["iOS / macOS"]
        L["Linux (WPE)"]
        W["Windows (WebView2)"]
    end

    CC -->|"wraps, defaults url"| CM
    CM --> PCM
    WSM --> PWSM
    PC --> PPC
    TC --> PTC
    SWC --> PSWC
    HADB --> PHAD

    PCM --> A
    PCM --> I
    PCM --> L
    PCM --> W
    PWSM --> A
    PWSM --> I
    PWSM --> L
    PPC --> A
    PPC --> I
    PPC --> L
    PTC --> A
    PSWC --> A
    PHAD --> A
    PHAD --> I
```

Note that `CookieManager` is the only manager with a second entry point: the per-WebView `CookieController`, exposed as `InAppWebViewController.cookies`. That facade is documented in the controller-split page and is summarized here only where it changes cookie semantics.

Sources: [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L43-L69), [cookie_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/cookie_controller.dart#L6-L36)

## CookieManager: The Only Manager with Cross-Platform Parity

`CookieManager` is the mature surface of this group. It exposes nine operations — `setCookie`, `getCookies`, `getCookie`, `deleteCookie`, `deleteCookies`, `deleteAllCookies`, `getAllCookies`, and `removeSessionCookies` — and wraps every one in `_lock.synchronized`, so concurrent cookie mutations from multiple isolates of Dart code are serialized before they reach the platform channel. That lock is unique to this manager; none of the others serialize, because none of them are called at the frequency of cookie writes.

The singleton is where Windows diverges. `CookieManager.instance()` accepts an optional `WebViewEnvironment`, and passing one **bypasses the cached singleton entirely**, constructing a fresh `CookieManager` from `PlatformCookieManagerCreationParams(webViewEnvironment: ...)`. Without an environment it returns the lazily-created shared instance. This matters on Windows because the native cookie store belongs to a specific WebView2 user-data folder, not to the process, so an environment-scoped manager addresses a different store than the default one.

Sources: [cookie_manager.dart](zikzak_inappwebview/lib/src/cookie_manager.dart#L30-L79), [platform_cookie_manager.dart](zikzak_inappwebview_platform_interface/lib/src/platform_cookie_manager.dart#L13-L27)

| Operation | Android | iOS / macOS | Linux | Windows |
|---|---|---|---|---|
| `setCookie` / `getCookies` / `getCookie` | Yes | Yes | Yes | Yes |
| `deleteCookie` / `deleteCookies` | Yes | Yes | Yes | Yes |
| `deleteAllCookies` | Yes | Yes (iOS 11+) | Yes | Yes |
| `getAllCookies` | No (throws) | Yes | Yes | Yes |
| `removeSessionCookies` | Yes | No (throws) | Yes | Yes |

The asymmetry in that table is real and enforced by the interface rather than documented aspiration. `getAllCookies` is declared only as an Apple-shaped API backed by `WKHTTPCookieStore.getAllCookies`, and `removeSessionCookies` is declared only against Android's `CookieManager.removeSessionCookies`. Calling the wrong one on the wrong platform produces the `UnimplementedError` described earlier.

Sources: [platform_cookie_manager.dart](zikzak_inappwebview_platform_interface/lib/src/platform_cookie_manager.dart#L257-L308), [cookie_manager.dart](zikzak_inappwebview_windows/lib/src/cookie_manager.dart#L113-L119)

### Platform Backends Diverge Beyond the Channel

The Dart channel names converge — Android, iOS, and macOS all use `wtf.zikzak/zikzak_inappwebview_cookiemanager` — but the behavior behind them does not. Android drives `CookieManager.setCookie` and friends directly and always sends the same argument map, so `getAllCookies` is simply absent from `AndroidCookieManager` and inherits the throwing base implementation. iOS additionally carries a **JavaScript fallback path**: `_shouldUseJavascript()` compares the reported system version against `10.13`, and when the OS is older, `setCookie` and `getCookies` are routed through `document.cookie` in a live or headless WebView instead of `WKHTTPCookieStore`. That fallback cannot see or set `isHttpOnly` cookies, and it only returns `name` and `value` with all other fields null — a limitation inherited from the browser, not from this plugin. Windows is the outlier in mechanism: `WindowsCookieManager` issues **DevTools Protocol** commands (`Network.*`) rather than a bespoke channel, and decodes CDP's `expires` (seconds, possibly negative) into the plugin's millisecond `expiresDate`, mapping `session` to `isSessionOnly`.

Sources: [cookie_manager.dart](zikzak_inappwebview_android/lib/src/cookie_manager.dart#L46-L107), [cookie_manager.dart](zikzak_inappwebview_ios/lib/src/cookie_manager.dart#L73-L132), [cookie_manager.dart](zikzak_inappwebview_windows/lib/src/cookie_manager.dart#L5-L48)

The `CookieController` facade on `InAppWebViewController` exists to remove the most common source of cookie bugs: passing the wrong `url`. Its `_resolveUrl` helper falls back to `await _controller.platform.getUrl()` whenever `url` is omitted, so `controller.cookies.getCookies()` reads the page you are actually on. When no URL is available it degrades gracefully — `[]` for the list-returning reads, `null` for `getCookie`, `false` for the boolean-returning writes — rather than throwing. Every call also passes `_controller` as the `webViewController` context, which is what enables the JavaScript fallback on old Apple OSes and same-origin Web.

Sources: [cookie_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/cookie_controller.dart#L22-L83), [cookie_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/cookie_controller.dart#L85-L133)

### HttpAuthCredentialDatabase: The Cookie Manager's Sibling

Closely related and frequently confused with it, `HttpAuthCredentialDatabase` manages the **HTTP authentication** credential cache — the username/password pairs behind `401` challenges, not cookies. Its six methods (`getAllAuthCredentials`, `getHttpAuthCredentials`, `setHttpAuthCredential`, `removeHttpAuthCredential`, `removeHttpAuthCredentials`, `clearAllAuthCredentials`) are keyed by a `URLProtectionSpace` and store `URLCredential` values. Notably, this manager has **no `Lock`** and no environment parameter, so it is a straight passthrough singleton. On Apple platforms it maps onto `URLCredentialStorage`; on Android the interface documentation is explicit that the reason a custom SQLite implementation exists is that Android's `WebViewDatabase` does not offer the same functionality as `URLCredentialStorage` — a rare acknowledgement of a capability gap in the native API rather than in this plugin.

Sources: [http_auth_credentials_database.dart](zikzak_inappwebview/lib/src/http_auth_credentials_database.dart#L5-L41), [platform_http_auth_credentials_database.dart](zikzak_inappwebview_platform_interface/lib/src/platform_http_auth_credentials_database.dart#L19-L96)

## WebStorageManager: Three Different Storage Concepts Under One Name

`WebStorageManager` is the most misread class on this page, because "web storage" means three unrelated things across its surface. The manager itself covers **persistence-level site data**: origins and quotas (Android's `WebStorage` API: `getOrigins`, `deleteAllData`, `deleteOrigin`, `getQuotaForOrigin`, `getUsageForOrigin`) and record-based bulk deletion (Apple's `WKWebsiteDataStore`: `fetchDataRecords`, `removeDataFor`, `removeDataModifiedSince`). These two families are not alternates for the same job — the first is Android-only and quota-oriented, the second is Apple-and-Linux-only and type-set-oriented.

The bridge between them is the `WebsiteDataType` enum, whose wire values are the literal `WKWebsiteDataType*` strings (`WKWebsiteDataTypeCookies`, `WKWebsiteDataTypeDiskCache`, `WKWebsiteDataTypeServiceWorkerRegistrations`, and so on). Apple consumes those strings directly. Linux has to translate: `LinuxWebStorageManager._toWpeDataType` maps each to WPE's `WEBKIT_WEBSITE_DATA_*` constants, and the mapping is **lossy in two documented places** — `WKWebsiteDataTypeFetchCache` collapses into `WEBKIT_WEBSITE_DATA_DISK_CACHE`, and the deprecated `WKWebsiteDataTypeWebSQLDatabases` collapses into local storage, because WPE has no equivalent for either. The reverse mapping (`_fromWpeDataType`) returns `null` for anything it does not recognize, so a WPE type with no Apple counterpart does not round-trip.

Sources: [platform_web_storage_manager.dart](zikzak_inappwebview_platform_interface/lib/src/web_storage/platform_web_storage_manager.dart#L19-L62), [web_storage_type.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/enums/website_data_type.dart#L38-L62), [web_storage_manager.dart](zikzak_inappwebview_linux/lib/src/web_storage/web_storage_manager.dart#L51-L102)

Two further pieces complete the picture. `WebStorage` is a **per-WebView** object reachable as `InAppWebViewController.webStorage`, exposing `localStorage` and `sessionStorage` — the JavaScript `window.localStorage` / `window.sessionStorage` API. That is a completely separate concept from `WebStorageManager`, despite the naming overlap. And `WebStorageManager` itself carries two **deprecated** fields, `android` and `ios`, of types `AndroidWebStorageManager` and `IOSWebStorageManager`; both are annotated `@Deprecated("Use WebStorageManager instead")` and simply forward to the unified singleton, kept only for source compatibility with pre-split code.

Sources: [web_storage.dart](zikzak_inappwebview/lib/src/web_storage/web_storage.dart#L5-L43), [web_storage_manager.dart](zikzak_inappwebview/lib/src/web_storage/web_storage_manager.dart#L26-L46), [web_storage_manager.dart](zikzak_inappwebview/lib/src/web_storage/android/web_storage_manager.dart#L7-L22)

## ProxyController: Process-Wide Egress with a Per-Profile Registry

`ProxyController` is where this page's most consequential recent engineering lives. The surface is tiny — `setProxyOverride({required ProxySettings settings})` and `clearProxyOverride({String? profileId})` — but `ProxySettings` is a **composite** carrying three fields: `androidProxySettings`, `iOSProxySettings`, and an optional `profileId`. A single `ProxySettings` instance is meant to be constructed once per platform target and to carry both platform payloads, which is why the core test constructs one object with both `AndroidProxySettings` and `IOSProxySettings` populated and asserts the platform layer receives it by identity.

The two platform payloads are structurally very different. `IOSProxySettings` is a single-URL model (`proxyUrl`, `allowFailover`, `excludedDomains`, `matchDomains`), and its `proxyUrl` documentation is unusually load-bearing: scheme defaults to `HTTP`, an explicit port is **required**, `https://` establishes TLS to the proxy while `http://` sends a plaintext `CONNECT`, and `socks`/`socks5` use SOCKS v5 with no TLS. Credentials may be embedded as `user:pass@host:port`, are percent-decoded once, and work for both `CONNECT` auth and SOCKS5's RFC 1929 sub-negotiation. The doc comment ends with a security warning that should be respected literally: `IOSProxySettings.toJson()` serializes the password verbatim, so **do not log or persist this object's JSON**. `AndroidProxySettings` is rule-based instead: `bypassRules`, `directs`, `proxyRules` (a list of `ProxyRule`, each pairing a `WebUri` with a `ProxySchemeFilter`), `bypassSimpleHostnames`, `removeImplicitRules`, and `reverseBypassEnabled`.

Sources: [proxy_controller.dart](zikzak_inappwebview/lib/src/proxy_controller.dart#L5-L41), [platform_proxy_controller.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/platform_proxy_controller/platform_proxy_controller.dart#L95-L219), [proxy_rule.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/proxy_rule/proxy_rule.dart#L9-L33)

### The profileId Problem and the iOS Registry

`profileId` is the fix for a genuine defect, and the source comments preserve the reasoning. Before it existed, the iOS controller dropped any profile scoping entirely: the resolved `ProxyConfiguration` only ever reached `WKWebsiteDataStore.default()`, so **every WebView created with a custom `persistentStoreIdentifier` egressed directly** — enabling the managed proxy routed no traffic for isolated profiles. The macOS port already had the correct design, and iOS was brought to parity.

The design is a static registry in `ProxyManager.swift`: `profileProxies` maps a profile identifier to its `ProxyConfiguration`, and `liveStores` holds **weak** references (`NSHashTable.weakObjects()`) to the `WKWebsiteDataStore` instances created for that identifier, so the registry never keeps a store alive. `setProxyOverride` with a `profileId` writes into the registry and then pushes the configuration onto every live store of that profile; `applyProxy(forIdentifier:to:)` is called at data-store creation time to apply a previously-registered configuration to a store that is only now being created. Both the set and clear paths normalize the identifier through `registryKey`, which trims whitespace, because `persistentUUID(from:)` trims too — an untrimmed key would make a padded `profileId` and a padded `persistentStoreIdentifier` miss each other despite addressing the same on-disk store. The clear path is deliberately symmetric: an **empty** `profileId` after trimming is treated as not-a-scoped-clear and wipes the whole registry, rather than removing a `""` key no entry ever uses.

One behavioral caveat is documented in three places and must be repeated to consumers: **WebKit applies `proxyConfigurations` only to web content processes created after the write.** A page already loading keeps its previous route until its process is recreated, so a consumer who needs an immediate switch must reload or recreate the tab. `setProxyOverride` returning successfully does not mean in-flight navigations moved.

Sources: [ProxyManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/ProxyManager.swift#L18-L42), [ProxyManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/ProxyManager.swift#L52-L138), [proxy_controller.dart](zikzak_inappwebview_ios/lib/src/proxy_controller.dart#L53-L75)

The non-Apple implementations accept `profileId` in the signature and then ignore it, each with a documented reason. Android's `clearProxyOverride` does not read the argument at all and `setProxyOverride` forwards only `androidProxySettings`. Linux states the constraint plainly in a doc comment: *"`profileId` is not used on Linux: WPE has one proxy configuration per network session."* Linux also goes through a dedicated wire adapter, `proxySettingsToWire`, which flattens either payload into WPE's `{bypassRules, proxyRules}` shape — and when it takes the iOS branch it repurposes `excludedDomains` as the bypass list, since WPE has no match/exclude domain split. Rules that have no WPE equivalent (`directs`, `bypassSimpleHostnames`, `removeImplicitRules`, `reverseBypassEnabled`) are simply dropped.

Sources: [proxy_controller.dart](zikzak_inappwebview_android/lib/src/proxy_controller.dart#L67-L78), [proxy_controller.dart](zikzak_inappwebview_linux/lib/src/proxy_controller/proxy_controller.dart#L76-L93), [wire.dart](zikzak_inappwebview_linux/lib/src/util/wire.dart#L88-L120)

## TracingController: Android-Only Profiling

`TracingController` has three methods — `start({required TracingSettings settings})`, `stop({String? filePath})`, and `isTracing()` — and the interface documentation names exactly one supported implementation: Android's `androidx.webkit.TracingController`. The output is Chromium trace-event JSON, loadable in `chrome://tracing`, which is the intended tool for profiling WebView performance and memory in production scenarios rather than a general-purpose logging facility.

`TracingSettings` carries a `categories` list that deliberately mixes enums and strings: `TracingCategory` constants for the well-known Chromium categories, plus arbitrary custom category strings, and the serializer passes each through according to its runtime type. Wildcard patterns are supported (`"blink*"`) as are fully-qualified names (`"renderer.scheduler"`), and the doc comment notes that valid categories are defined by the **currently-in-use WebView version** — they live in Chromium code and are not part of the Android API, so an unrecognized category is not a plugin error. `tracingMode` defaults to `TracingMode.RECORD_CONTINUOUSLY`, which uses a ring buffer (~64k events) that overwrites old events; the alternative `RECORD_UNTIL_FULL` holds events until the buffer fills (~256k) at higher memory cost. For `RECORD_UNTIL_FULL` and `RECORD_CONTINUOUSLY` alike, events accumulate internally and are flushed only when `stop` is called, which returns `false` if the framework was not tracing at the time.

Sources: [platform_tracing_controller.dart](zikzak_inappwebview_platform_interface/lib/src/platform_tracing_controller.dart#L22-L107), [tracing_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/tracing_settings/tracing_settings.dart#L9-L61), [tracing_mode.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/enums/tracing_mode.dart#L2-L24), [tracing_controller.dart](zikzak_inappwebview_android/lib/src/tracing_controller.dart#L68-L86)

## ServiceWorkerController: Android-Only, and Mostly Static

`ServiceWorkerController` has the unusual property that its instance surface is one setter plus one getter, while its **configuration surface is static**. `serviceWorkerClient` and `setServiceWorkerClient` operate on the singleton from `instance()`; `getAllowContentAccess`, `setAllowContentAccess`, `getAllowFileAccess`, `setAllowFileAccess`, `getBlockNetworkLoads`, `setBlockNetworkLoads`, `getCacheMode`, and `setCacheMode` are all `static` methods that route through a **second factory**, `PlatformServiceWorkerController.static()`. The interface explains why: the static factory exists specifically "to access static methods," and on Android both factories collapse to the same singleton (`AndroidServiceWorkerController.static()` just returns `instance()`). The static/instance split is therefore an API-shape artifact, not a difference in what is being addressed.

Sources: [service_worker_controller.dart](zikzak_inappwebview/lib/src/service_worker_controller.dart#L28-L71), [platform_service_worker_controller.dart](zikzak_inappwebview_platform_interface/lib/src/platform_service_worker_controller.dart#L50-L64), [service_worker_controller.dart](zikzak_inappwebview_android/lib/src/service_worker_controller.dart#L51-L69)

The interception hook is the reason this controller exists at all for most consumers. `ServiceWorkerClient` wraps a single optional callback, `shouldInterceptRequest`, typed `Future<WebResourceResponse?> Function(WebResourceRequest)`. Returning `null` lets the service worker load the resource normally; returning a response substitutes its data. The ordering constraint is explicit and easy to violate: **the client must be set before any service workers are active**, with "before any WebView instances are created or pages loaded" given as the safe place. On the Dart side `setServiceWorkerClient` sends only an `isNull` flag over the channel and caches the client locally; the native side then invokes `shouldInterceptRequest` as an inbound method call, deserializing the arguments into a `WebResourceRequest` and serializing the returned response back. Every settings getter and setter in this controller carries a precondition naming the `WebViewFeature` constant that must be supported first — `SERVICE_WORKER_CONTENT_ACCESS`, `SERVICE_WORKER_FILE_ACCESS`, `SERVICE_WORKER_BLOCK_NETWORK_LOADS`, `SERVICE_WORKER_CACHE_MODE`, `SERVICE_WORKER_SHOULD_INTERCEPT_REQUEST` — and the whole controller requires Android 24+.

Sources: [platform_service_worker_controller.dart](zikzak_inappwebview_platform_interface/lib/src/platform_service_worker_controller.dart#L85-L96), [platform_service_worker_controller.dart](zikzak_inappwebview_platform_interface/lib/src/platform_service_worker_controller.dart#L211-L236), [service_worker_controller.dart](zikzak_inappwebview_android/lib/src/service_worker_controller.dart#L73-L99)

Like `WebStorageManager`, this class retains a deprecated compatibility shim: `AndroidServiceWorkerController`, annotated `@Deprecated("Use ServiceWorkerController instead")`, which re-exposes the same operations as static members and adapts its own `AndroidServiceWorkerClient` into the unified `ServiceWorkerClient` by copying `shouldInterceptRequest` across.

Sources: [service_worker_controller.dart](zikzak_inappwebview/lib/src/service_worker_controller.dart#L74-L195)

## Support Matrix and Feature Gating

Because unsupported methods throw rather than no-op, the practical discipline is to consult `WebViewFeature.isFeatureSupported` before touching the proxy and service-worker surfaces. The enum carries constants that map one-to-one onto the risky calls: `PROXY_OVERRIDE` covers `setProxyOverride`/`clearProxyOverride`, `PROXY_OVERRIDE_REVERSE_BYPASS` covers `ProxySettings.reverseBypassEnabled`, `TRACING_CONTROLLER_BASIC_USAGE` covers the tracing controller, and the six `SERVICE_WORKER_*` constants cover the corresponding service-worker operations.

| Manager | Android | iOS | macOS | Linux | Windows | Web |
|---|---|---|---|---|---|---|
| `CookieManager` | Full | Full (JS fallback < 10.13) | Full | Full | Full (CDP) | Limited |
| `WebStorageManager` | Origins + quotas | Data records | Data records | Data records | — | — |
| `ProxyController` | Yes | iOS 17+ | Yes | Yes (WPE) | — | — |
| `TracingController` | Yes | — | — | — | — | — |
| `ServiceWorkerController` | Yes (API 24+) | — | — | — | — | — |
| `HttpAuthCredentialDatabase` | Yes (SQLite) | Yes | Yes | — | — | — |

Sources: [platform_webview_feature.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/platform_webview_feature/platform_webview_feature.dart#L143-L207), [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L327-L366), [inappwebview_platform.dart](zikzak_inappwebview_ios/lib/src/inappwebview_platform.dart#L251-L282)

## Testing the Managers Without a Device

The manager surface is unusually testable because every platform interface is designed to be subclassed by a fake. The pattern used throughout the suite is a hand-written class extending the `Platform*` base via its `.implementation` constructor, recording each call, and then wrapping it with the public `fromPlatform` constructor so the real core logic — including the cookie `Lock` — is exercised. This is how `CookieManager`, `ProxyController`, and `TracingController` are covered headlessly, with no emulator: the proxy test asserts settings pass through by identity and that `TracingController.stop` propagates both the file path and the boolean result.

Sources: [proxy_tracing_controllers_test.dart](zikzak_inappwebview/test/proxy_tracing_controllers_test.dart#L1-L52), [cookie_manager_test.dart](zikzak_inappwebview/test/cookie_manager_test.dart#L1-L50)

The behavioral tests for `CookieController` add one more technique worth knowing: a minimal `InAppWebViewPlatform` subclass whose `createPlatformCookieManager` returns a shared fake, installed in `setUpAll` so the **no-override path** — where `CookieController` lazily resolves `CookieManager.instance()` — resolves to the fake instead of a real platform manager. That is the only way to test the singleton fallback, and it works because the factory indirection in the platform interface is a genuine seam.

Sources: [domain_controllers_cookie_behavioral_test.dart](zikzak_inappwebview/test/domain_controllers_cookie_behavioral_test.dart#L18-L50)

Apple-platform proxy behavior needs a different approach, since the interesting logic lives in Swift and cannot be executed from a Dart test on a Linux or Windows host. The repository's answer is **source-contract tests**: `ios_proxy_profile_registry_contract_test.dart` and `proxy_manager_tls_auth_contract_test.dart` read the `.swift` and `.dart` files as text, strip comments (carefully preserving string literals so channel argument keys like `"profileId"` remain visible), and assert the *shape* of the fix. The test file is explicit that these are **pin tests, not behavior tests** — a failure after a semantics-preserving refactor means the spelling moved, not that the defect returned — and that compilation is proven elsewhere, by the `build-ios` / `build-macos` CI jobs.

Sources: [ios_proxy_profile_registry_contract_test.dart](zikzak_inappwebview_ios/test/ios_proxy_profile_registry_contract_test.dart#L1-L22), [ios_proxy_profile_registry_contract_test.dart](zikzak_inappwebview_ios/test/ios_proxy_profile_registry_contract_test.dart#L94-L97)

## Where to Go Next

The managers here are consumed by, and interact with, several other parts of the system. Per-WebView cookie access and the full domain-facade set are covered in [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings). The mechanism that makes per-profile proxy routing possible — persistent data stores and profile identifiers — belongs to [Portable Sessions and the WebAuthn/Passkey Bridge](31-portable-sessions-and-the-webauthn-passkey-bridge). The platform interface factories referenced throughout, and the token-verification pattern that makes them a trustworthy seam, are introduced in [The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration). For the native engines behind the channel names — `androidx.webkit` on Android, `WKWebsiteDataStore` and `ProxyConfiguration` in Swift, WPE's `WebKitNetworkProxySettings` on Linux, and the CDP-based WebView2 cookie path — see [Apple Platforms in Swift: WKWebView Divergence Between iOS and macOS](22-apple-platforms-in-swift-wkwebview-divergence-between-ios-and-macos), [Android Implementation: androidx.webkit, ProGuard, and Edge-to-Edge Insets](23-android-implementation-androidx-webkit-proguard-and-edge-to-edge-insets), [Linux over WPE WebKit: Native C++ Layer and Headless WPEPlatform Backend](24-linux-over-wpe-webkit-native-c-layer-and-headless-wpeplatform-backend), and [Windows via the zikzak_webview_windows Fork: WebView2 and the DevTools Protocol](25-windows-via-the-zikzak_webview_windows-fork-webview2-and-the-devtools-protocol). Service-worker request interception overlaps with the network interception layer described in [Network Capture, Interception, and Secret Redaction](27-network-capture-interception-and-secret-redaction). The `{@macro ...}` documentation-template mechanism that keeps these doc comments synchronized between the interface and the public classes is explained alongside the codegen pipeline in [Entity and Model Layer: Zorphy Code Generation and the build_runner Pipeline](13-entity-and-model-layer-zorphy-code-generation-and-the-build-runner-pipeline).