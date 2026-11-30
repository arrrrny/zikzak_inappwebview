A WebView is a stateful browser: it keeps a cookie jar, two JavaScript storage areas, and a store of HTTP authentication credentials. This page documents the three Dart facades that expose that state — `CookieManager`, `WebStorageManager` (plus the per-controller `WebStorage`), and `HttpAuthCredentialDatabase` — how the per-WebView `CookieController` facade narrows the global cookie API to the current URL, and where each platform's native cookie store actually lives. It closes with the settings that decide *which* store a WebView writes to (`incognito`, `persistentStoreIdentifier`, `sharedCookiesEnabled`, `thirdPartyCookiesEnabled`), because on Apple platforms the cookie manager's target store is derived from those settings rather than configured separately.

## The Three Facades and How They Reach the Platform

All three managers follow the same federated shape: a thin app-facing class holds a `platform` field, every method is a `PlatformInterface`-verified abstract declaration in the platform interface package, and the concrete platform package supplies the channel implementation. `CookieManager` is the only one that serializes calls — it wraps every operation in a `synchronized` `Lock`, so concurrent cookie mutations from multiple isolates of Dart code are ordered rather than interleaved. `HttpAuthCredentialDatabase` and `WebStorageManager` are plain pass-throughs with cached singletons.

```mermaid
graph TD
    subgraph App-facing package
        CM["CookieManager<br/>(Lock-synchronized singleton)"]
        CC["CookieController<br/>(per-WebView facade)"]
        WSM["WebStorageManager"]
        WS["WebStorage / LocalStorage / SessionStorage"]
        HAD["HttpAuthCredentialDatabase"]
    end
    subgraph Platform interface
        PCM["PlatformCookieManager"]
        PCD["PlatformCookieDelegate"]
        PWS["PlatformWebStorage + PlatformStorage"]
        PWSM["PlatformWebStorageManager"]
        PHAD["PlatformHttpAuthCredentialDatabase"]
    end
    subgraph Platform packages
        A["Android (MethodChannel)"]
        I["iOS / macOS (MethodChannel)"]
        L["Linux (WebKitGTK / libsecret)"]
        W["Windows (CDP over WebView2)"]
        O["OHOS (ArkWeb)"]
    end
    CC --> CM
    CM --> PCM
    PCM --> PCD
    WSM --> PWSM
    WS --> PWS
    HAD --> PHAD
    PCM --> A
    PCM --> I
    PCM --> L
    PCM --> W
    PCM --> O
```

Sources: [cookie_manager.dart](zikzak_inappwebview/lib/src/cookie_manager.dart#L10-L48), [platform_cookie_manager.dart](zikzak_inappwebview_platform_interface/lib/src/platform_cookie_manager.dart#L45-L73), [http_auth_credentials_database.dart](zikzak_inappwebview/lib/src/http_auth_credentials_database.dart#L6-L32), [web_storage_manager.dart](zikzak_inappwebview/lib/src/web_storage/web_storage_manager.dart#L9-L43)

The `PlatformCookieDelegate` seam is the domain-controller split applied to cookies (issue #229, P3). The shared `PlatformCookieManager` stays the source of truth for global operations, while the delegate exposes only the per-controller subset — the operations that need a `PlatformInAppWebViewController` as context. Its default getter returns `null`, so a platform package that has not been migrated keeps compiling and simply has no delegate.

Sources: [platform_cookie_delegate.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/modules/platform_cookie_delegate.dart#L6-L22), [platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L137-L137), [android_cookie_delegate.dart](zikzak_inappwebview_android/lib/src/in_app_webview/modules/android_cookie_delegate.dart#L6-L20)

## CookieManager: The Global Jar

`CookieManager.instance()` returns a lazily created process-wide singleton. On Windows only, passing a `webViewEnvironment` bypasses the cache and constructs a manager bound to that specific WebView2 environment instead, which is how a non-default user-data folder gets its own jar.

Sources: [cookie_manager.dart](zikzak_inappwebview/lib/src/cookie_manager.dart#L32-L48), [platform_cookie_manager.dart](zikzak_inappwebview_platform_interface/lib/src/platform_cookie_manager.dart#L13-L27)

The `webViewController` parameter is not decorative. On iOS below 10.13, macOS below 10.13, and the Web platform, there is no native cookie API to call, so the manager falls back to JavaScript: `setCookie` becomes `document.cookie="…"` evaluated in that controller (or in a throwaway `PlatformHeadlessInAppWebView` when the controller is null or has JavaScript disabled), and `getCookies` reads `document.cookie` back. That fallback path cannot see `HttpOnly` cookies and returns only `name` and `value` populated.

Sources: [platform_cookie_manager.dart](zikzak_inappwebview_platform_interface/lib/src/platform_cookie_manager.dart#L75-L132), [cookie_manager.dart](zikzak_inappwebview_ios/lib/src/cookie_manager.dart#L160-L186), [cookie_manager.dart](zikzak_inappwebview_ios/lib/src/cookie_manager.dart#L477-L481)

| Method | Scope | Notes |
| --- | --- | --- |
| `setCookie` | One URL | Replaces any cookie with same host/path/name; ignored if already expired |
| `getCookies` / `getCookie` | One URL | `getCookie` is a name filter over the same native query |
| `deleteCookie` / `deleteCookies` | One URL (+ path/domain) | `deleteCookies` removes every cookie at that path/domain |
| `getAllCookies` | Whole store | No controller context; global |
| `deleteAllCookies` | Whole store | Global |
| `removeSessionCookies` | Whole store | Reports whether anything was removed |

Sources: [cookie_manager.dart](zikzak_inappwebview/lib/src/cookie_manager.dart#L50-L155), [platform_cookie_manager.dart](zikzak_inappwebview_platform_interface/lib/src/platform_cookie_manager.dart#L141-L148)

## CookieController: Scoped to the Current WebView

`InAppWebViewController.cookies` returns a lazily created `CookieController`. Its contract is small and precise: when you omit `url`, it resolves the WebView's own current URL via `getUrl()` and passes the parent controller as context; when no URL is available it degrades gracefully (`[]`, `null`, or `false`) instead of throwing. The three global operations — `getAllCookies`, `deleteAllCookies`, `removeSessionCookies` — are forwarded without URL resolution because they are store-wide by definition.

Sources: [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L43-L65), [cookie_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/cookie_controller.dart#L13-L36), [cookie_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/cookie_controller.dart#L125-L132)

The behavioral test suite pins this contract down: it asserts that the facade forwards identical arguments plus the platform controller as context, that an explicit URL wins over the current URL, and that the no-override path resolves `CookieManager.instance()` cleanly.

Sources: [domain_controllers_cookie_behavioral_test.dart](zikzak_inappwebview/test/domain_controllers_cookie_behavioral_test.dart#L1-L20), [fake_cookie_manager.dart](zikzak_inappwebview/test/src/fake_cookie_manager.dart#L1-L27)

## Web Storage: localStorage and sessionStorage

`WebStorage` is reached from the controller, not from a singleton: `controller.webStorage` exposes `localStorage` and `sessionStorage`, each a `Storage` subclass whose `webStorageType` is fixed at construction (`LOCAL_STORAGE` or `SESSION_STORAGE`). The wire value of that enum is the JavaScript identifier itself — `'localStorage'` / `'sessionStorage'` — which is what the platform implementations interpolate into their evaluated script.

Sources: [web_storage.dart](zikzak_inappwebview/lib/src/web_storage/web_storage.dart#L6-L43), [web_storage.dart](zikzak_inappwebview/lib/src/web_storage/web_storage.dart#L97-L155), [web_storage_type.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/enums/web_storage_type.dart#L1-L20)

The Android implementation is pure JavaScript evaluation against the controller: `length`, `setItem`, `getItem`, `removeItem`, `clear`, `key`, and a `getItems()` that walks the store with a `for` loop and returns key/value maps. Values are `json.encode`d on write and `json.decode`d on read, with a raw-string fallback when decoding fails. `dispose()` simply drops the controller reference.

Sources: [web_storage.dart](zikzak_inappwebview_android/lib/src/web_storage/web_storage.dart#L83-L190), [web_storage.dart](zikzak_inappwebview_android/lib/src/web_storage/web_storage.dart#L196-L204)

`WebStorageManager` is the store-wide counterpart: `getOrigins`, `deleteAllData`, `deleteOrigin`, `getQuotaForOrigin`, `getUsageForOrigin` map to Android's `WebStorage` class, while `fetchDataRecords`, `removeDataFor`, and `removeDataModifiedSince` map to `WKWebsiteDataStore` on iOS/macOS and are Apple-only. The `WebsiteDataType` enum carries the `WKWebsiteDataType*` wire strings verbatim, so records fetched on Apple platforms round-trip without a translation table. The `AndroidWebStorageManager` and `IOSWebStorageManager` fields on the manager are deprecated shims that forward to `WebStorageManager.instance()`.

Sources: [web_storage_manager.dart](zikzak_inappwebview/lib/src/web_storage/web_storage_manager.dart#L29-L78), [platform_web_storage_manager.dart](zikzak_inappwebview_platform_interface/lib/src/web_storage/platform_web_storage_manager.dart#L64-L184), [website_data_type.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/enums/website_data_type.dart#L1-L25), [web_storage_manager.dart](zikzak_inappwebview/lib/src/web_storage/ios/web_storage_manager.dart#L11-L27)

## Credential Management: HTTP Auth

`HttpAuthCredentialDatabase` manages username/password (and client-certificate) credentials keyed by a `URLProtectionSpace` — host, protocol, realm, port, authentication method, plus certificate and proxy metadata. Its six operations are `getAllAuthCredentials`, `getHttpAuthCredentials`, `setHttpAuthCredential`, `removeHttpAuthCredential`, `removeHttpAuthCredentials`, and `clearAllAuthCredentials`. Unlike the cookie manager, it takes no controller: credentials are keyed by protection space, not by WebView.

Sources: [http_auth_credentials_database.dart](zikzak_inappwebview/lib/src/http_auth_credentials_database.dart#L34-L67), [platform_http_auth_credentials_database.dart](zikzak_inappwebview_platform_interface/lib/src/platform_http_auth_credentials_database.dart#L19-L30), [url_protection_space.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/url_protection_space/url_protection_space.dart#L19-L70)

The wire shape is a two-level entity: `URLProtectionSpaceHttpAuthCredentials` pairs one protection space with its list of `URLCredential`, and `getAllAuthCredentials` returns a list of those pairs. `URLCredential` carries `username`, `password`, optional client `certificates`, and a `URLCredentialPersistence` (`NONE`, `FOR_SESSION`, `PERMANENT`, `SYNCHRONIZABLE`).

Sources: [url_protection_space_http_auth_credentials.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/url_protection_space_http_auth_credentials/url_protection_space_http_auth_credentials.dart#L15-L27), [url_credential.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/url_credential/url_credential.dart#L15-L30), [url_credential_persistence.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/enums/url_credential_persistence.dart#L1-L14)

At runtime the challenge arrives through the `onReceivedHttpAuthRequest` event, which hands your handler an `HttpAuthenticationChallenge` (protection space, `previousFailureCount`, `proposedCredential`, and iOS-only `failureResponse` / `error`) and expects an `HttpAuthResponse` carrying `username`, `password`, `permanentPersistence`, and an `HttpAuthResponseAction` of `CANCEL`, `PROCEED`, or `USE_SAVED_HTTP_AUTH_CREDENTIALS`.

Sources: [http_authentication_challenge.dart](zikzak_inappwebview_platform_interface/lib/src/types/http_authentication_challenge.dart#L12-L49), [http_auth_response.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/http_auth_response/http_auth_response.dart#L14-L35), [http_auth_response_action.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/enums/http_auth_response_action.dart#L1-L10)

## Platform Backends at a Glance

| Platform | Cookie backend | Credential backend | Notable behavior |
| --- | --- | --- | --- |
| Android | `android.webkit.CookieManager` via `wtf.zikzak/zikzak_inappwebview_cookiemanager` | SQLite via `wtf.zikzak/zikzak_inappwebview_credential_database` | Lazily initializes the Chromium task; `flush()` after mutations; uses `CookieManagerCompat.getCookieInfo` when `GET_COOKIE_INFO` is supported |
| iOS / macOS | `WKHTTPCookieStore` | `URLCredentialStorage.shared` | Store is resolved per `webViewId`; JS fallback below iOS 10.13 / macOS 10.13 |
| Linux | WebKitGTK `SoupCookie` via `wtf.zikzak/zikzak_inappwebview_cookiemanager` | libsecret (Secret Service D-Bus) | `maxAge` is converted to an absolute `expiresDate` because native never reads it |
| Windows | CDP `Network.*` / `Storage.getCookies` on WebView2 | — | Cookie selection stays inside WebView2; a shared environment controller serves global ops |
| OHOS | ArkWeb via `wtf.zikzak/arkweb_cookies` | — | Dart-side domain/path matching and expiry-based deletion |

Sources: [MyCookieManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/MyCookieManager.java#L26-L47), [MyCookieManager.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/MyCookieManager.java#L143-L182), [MyCookieManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/MyCookieManager.swift#L12-L37), [CredentialDatabase.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/CredentialDatabase.swift#L12-L13), [cookie_manager.cc](zikzak_inappwebview_linux/linux/cookie_manager.cc#L55-L130), [credential_database.h](zikzak_inappwebview_linux/linux/credential_database.h#L53-L64), [cookie_manager.dart](zikzak_inappwebview_windows/lib/src/cookie_manager.dart#L5-L23), [cookie_manager.dart](zikzak_inappwebview_ohos/lib/src/cookie_manager.dart#L11-L49)

Two platform details are worth internalizing. First, the Windows delete path compensates for CDP's exact-domain matching: a cookie stored as `.example.com` will not be deleted by a request built from the bare host `example.com`, so `_storedDomain` reads the cookie back first and falls back to the host only when nothing matches. Second, the OHOS implementation reproduces RFC 6265 matching in Dart — leading-dot domain comparison, longest-path-first ordering, and secure-only-over-https filtering — because ArkWeb exposes only a whole-jar inventory.

Sources: [cookie_manager.dart](zikzak_inappwebview_windows/lib/src/cookie_manager.dart#L131-L161), [cookie_manager.dart](zikzak_inappwebview_windows/lib/src/cookie_manager.dart#L163-L185), [cookie_manager.dart](zikzak_inappwebview_ohos/lib/src/cookie_manager.dart#L83-L108)

## Which Store Gets Used: The Settings That Matter

Cookie isolation on Apple platforms is decided before the `WKWebView` exists, because `websiteDataStore` is immutable after initialization. Three settings interact: `incognito` selects `WKWebsiteDataStore.nonPersistent()` and wins over everything else; `persistentStoreIdentifier` (iOS 17+ / macOS 14+) selects a per-identifier persistent store so an account's cookies survive relaunch in isolation from other accounts; otherwise `cacheEnabled` selects the shared `.default()` store. The identifier accepts a raw UUID, a 64-char SHA-256 hex string, or any stable string (hashed to a UUID).

Sources: [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L888-L921), [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L169-L199)

Because the store is chosen there, the cookie manager must resolve the *same* store when a `webViewId` is supplied. Both Apple implementations do exactly that: `cookieStore(for:)` looks the ID up in the headless WebView manager and returns that WebView's `configuration.websiteDataStore.httpCookieStore`, falling back to `WKWebsiteDataStore.default()` for unscoped callers. This is the mechanism that keeps one account's cookies out of another's jar.

Sources: [MyCookieManager.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/MyCookieManager.swift#L23-L37), [MyCookieManager.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/MyCookieManager.swift#L95-L109)

Two more settings shape cookie visibility rather than location. `sharedCookiesEnabled` (iOS 11+, default `false`) makes the WebView use `HTTPCookieStorage.shared` for every load request, which is what lets cookies written by the app's networking stack reach the page. `thirdPartyCookiesEnabled` (Android, default `true`) maps to `setAcceptThirdPartyCookies` on the WebView instance and is re-applied on settings updates.

Sources: [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L411-L415), [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L699-L702), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L954-L954), [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L430-L432)

Note that Android's `incognito` is a different mechanism entirely: it calls `CookieManager.getInstance().removeAllCookies(null)` and disables caching, rather than swapping in an isolated store. Cookies set after that point still land in the process-wide jar.

Sources: [InAppWebView.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/in_app_webview/InAppWebView.java#L1025-L1035)

## Where These Facades Get Reused

`WebViewSessions` is the clearest consumer: harvesting a session reads cookies through `CookieManager.getCookies(url:)` and localStorage through JavaScript evaluation, maps each plugin `Cookie` onto a portable `CookieEntry` field by field, and restoring clears the destination origin with `deleteAllCookies()` before replaying `setCookie` for each entry. The cookie manager is injectable so pure-Dart tests can run without a live WebView.

Sources: [webview_sessions.dart](zikzak_inappwebview/lib/src/webview_sessions/webview_sessions.dart#L83-L110), [webview_sessions.dart](zikzak_inappwebview/lib/src/webview_sessions/webview_sessions.dart#L150-L200), [webview_sessions_test.dart](zikzak_inappwebview/test/webview_sessions_test.dart#L1-L16)

## Where to Go Next

Continue with [Disposal Lifecycle and KeepAlive Patterns](16-disposal-lifecycle-and-keepalive-patterns) to see how `WebStorage.dispose()`, the cookie manager singletons, and the credential database fit the package-wide disposal contract. For the store-isolation settings in depth — `incognito`, `persistentStoreIdentifier`, and per-account profiles — read [Headless WebView and the Live-Instance Cap](13-headless-webview-and-the-live-instance-cap) and [Domain Controller Facades: Navigation, JavaScript, Cookies, Settings](10-domain-controller-facades-navigation-javascript-cookies-settings). For the native code behind the channel names listed above, see [Android Native Layer (Java)](23-android-native-layer-java), [Apple Native Layer (Swift and Swift Package Manager)](24-apple-native-layer-swift-and-swift-package-manager), [Linux WPE WebKit Backend](25-linux-wpe-webkit-backend), and [Windows WebView2 Facade and the DevTools Fork](26-windows-webview2-facade-and-the-devtools-fork). Portable cookie-and-storage export is covered in [Session Recording and Replay (Recipes)](18-session-recording-and-replay-recipes), and the WebAuthn credential path that sits alongside HTTP auth is in [WebAuthn and Passkey Bridge](21-webauthn-and-passkey-bridge).