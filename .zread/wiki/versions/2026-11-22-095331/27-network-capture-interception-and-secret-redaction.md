The Network Capture API turns a page's own JavaScript traffic into structured Dart objects an agent or an app can reason about: every `fetch()` and `XMLHttpRequest` the document issues becomes a `NetworkRequest`, its status line becomes a `NetworkResponse`, and its payload becomes a `NetworkResponseBody`, correlated by a shared `requestId` into a `NetworkEntry`. The distinctive engineering property of this fork's implementation is that **the engine contains no native code at all** — it is a Dart manager plus a JavaScript interceptor injected as a user script, which is why it behaves identically on Android, iOS, macOS, Windows, Linux, and in headless WebViews. This page documents that engine end to end: how capture is enabled, how events survive the race between page start and bridge readiness, what the interceptor can and cannot see, how per-domain budgets bound memory, and precisely where secrets are scrubbed — and where they are not.

Sources: [network_capture_manager.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L30-L46), [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L1075-L1085)

## What "Interception" Means Here

There is no native request interception in this feature. Despite the "intercept" in the feature name, the engine never hooks the platform networking stack, never sees requests issued by the renderer itself (images, stylesheets, documents, service workers, websockets), and cannot block or rewrite a request. It **monkey-patches the two JavaScript egress paths a page script can use** — `window.fetch` and `XMLHttpRequest.prototype.open/send/setRequestHeader` — inside a user script injected at `AT_DOCUMENT_START` into every frame. Every observation is therefore a *post-hoc copy* handed to Dart over the existing `window.zikzak_inappwebview.callHandler` bridge; the original call proceeds untouched and returns its original result. That single design decision explains both the feature's portability and its blind spots, and it is the reason the interceptor's fidelity work (body serialization, MIME classification, truncation, cache heuristics) is so dense: the JavaScript side is the only observer it will ever have.

```mermaid
flowchart TD
    A["Page script calls fetch() / xhr.send()"] --> B["Interceptor (UserScript, AT_DOCUMENT_START, all frames)"]
    B --> C{"shouldCapture: resourceType + urlPatterns"}
    C -- no --> D["original call proceeds, nothing reported"]
    C -- yes --> E["emit(kind, payload) + pageId + seq"]
    E --> F["window.zikzak_inappwebview.callHandler('__zikzakNetworkCapture__', payload)"]
    F --> G["NetworkCaptureManager.attach handler"]
    G --> H{"seen pageId:seq?"}
    H -- duplicate --> I["dropped (bounded 2000-key set)"]
    H -- new --> J["redactRequest / redactResponse / redactBody"]
    J --> K["NetworkCaptureController collector"]
    J --> L["onNetworkRequest / onNetworkResponse / onNetworkLoadingFinished"]
    K --> M["getEntries / getBodies / waitForIdle"]
```

Sources: [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L303-L333), [network_capture_manager.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L195-L247)

## Enabling Capture: The Settings Surface and Its One Trap

Capture is created lazily by the widget, not by the platform plugin. `NetworkCaptureManager.maybeCreate` is called from the `InAppWebView` and `HeadlessInAppWebView` constructors; if it returns a manager, three things happen — the interceptor is appended to `initialUserScripts`, the handler is registered in `onWebViewCreated`, and each load event triggers a flush attempt. If it returns `null`, nothing is injected and no handler exists, so the whole feature has zero footprint. The enablement rule is where the sharp edge lives: `useNetworkCapture == true` always enables, and a `null` value enables when *any* of `settings.networkCapture` or the three callbacks is present — but an **explicit `false` disables capture even when callbacks are supplied**, which silently turns the callbacks into permanent no-ops. Passing a `NetworkCaptureController` yourself is the cleanest path: it enables capture and gives you the collector instance by identity, which the controller then re-exposes via `InAppWebViewController.networkCaptureController`.

Sources: [network_capture_manager.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L77-L106), [in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview.dart#L302-L322), [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L33-L41)

| Setting / callback | Type | Default | Effect |
| --- | --- | --- | --- |
| `useNetworkCapture` | `bool?` | `null` (inferred) | Master switch; explicit `false` wins over callbacks |
| `networkCapture` | `NetworkCaptureController?` | `null` | Collector instance (not serialized); also enables capture |
| `networkCaptureMaxBodySize` | `int?` | `50000` | Character cap; overflow suffixed `[truncated, total: N chars]` |
| `networkCaptureBodies` | `bool?` | `true` | `false` gives URL/status/header-only monitoring |
| `networkCaptureBinaryBodies` | `bool?` | `false` | `true` base64-encodes binary bodies |
| `networkCaptureUrlPatterns` | `List<String>?` | `[]` | Any-match filter; empty means capture everything |
| `networkCaptureUrlPatternType` | `UrlPatternType?` | `substring` | `substring` or `regex` (invalid regexes are skipped in-page) |
| `networkCaptureResourceTypes` | `List<ResourceType>?` | `[xhr, fetch]` | Only `xhr`/`fetch` are observable; other values are forward-compat |
| `networkCaptureMimeTypes` | `List<String>?` | `[]` | Body-only filter (substring); requests and headers still reported |
| `onNetworkRequest` / `onNetworkResponse` / `onNetworkLoadingFinished` | callbacks | `null` | Raw stream to user code, fired after redaction |

Sources: [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L1087-L1150), [resource_type.dart](zikzak_inappwebview_platform_interface/lib/src/types/resource_type.dart#L6-L18), [url_pattern_type.dart](zikzak_inappwebview_platform_interface/lib/src/types/url_pattern_type.dart#L1-L17)

The config block is serialized to JSON and textually substituted into the JavaScript template at build time — `buildNetworkCaptureInterceptorJs` replaces the `@@CONFIG@@` placeholder — so the Dart settings become plain `CONFIG.*` lookups inside the page. Because the interceptor carries `groupName: 'zikzakNetworkCapture'`, `injectionTime: AT_DOCUMENT_START`, and `forMainFrameOnly: false`, it is installed independently in each frame, and each frame keeps its own `pageId`, sequence counter, and queue. The Windows implementation validates whole batches of user scripts for document-start support specifically because `mergeUserScripts` feeds this path; note that the interceptor is **appended after** caller scripts, which the manager test pins explicitly.

Sources: [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L12-L34), [network_capture_manager.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L113-L151), [in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L696-L707), [network_capture_manager_test.dart](zikzak_inappwebview/test/network_capture_manager_test.dart#L126-L151)

## The Pre-Ready Flush Protocol

The interceptor is injected at document start, but the Dart-side JavaScript handler does not exist until `onWebViewCreated` fires. Events in that window would be lost — and worse, the *first* requests of a navigation are exactly the interesting ones. The design resolves this with **optimistic send plus bounded queue plus dedup**: before the bridge is confirmed, every event is sent optimistically *and* pushed onto an in-page queue capped at `MAX_QUEUE_SIZE = 500`; on each load event the manager evaluates `window.__zikzakNetworkCapture__.ready()`, which drains the queue and returns a flush count. The same event can therefore arrive twice, so the manager keys a `pageId:seq` set and drops repeats, trimming the set to its most recent 2000 keys so long-lived pages cannot grow it without bound.

```mermaid
sequenceDiagram
    participant Page
    participant JS as Interceptor (page)
    participant M as NetworkCaptureManager
    participant C as NetworkCaptureController
    Page->>JS: fetch('/api/cart')
    Note over JS: dartReady == false
    JS->>M: callHandler (optimistic, may fail)
    JS->>JS: queue.push(payload) (<= 500)
    Page->>M: onWebViewCreated -> attach()
    M->>M: addJavaScriptHandler('__zikzakNetworkCapture__')
    M->>JS: evaluateJavascript('...ready()')
    JS->>M: callHandler x N (queued replay)
    M->>M: dedup by pageId:seq (<= 2000 keys)
    M->>C: trackRequest / attachResponse / attachBody
    Page->>M: onLoadStart / onLoadStop -> onPageLoad()
    M->>JS: ready() again (empty queue on same document)
```

Sources: [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L36-L81), [network_capture_manager.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L50-L67), [network_capture_manager.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L155-L217)

`attach` registers the manager in an `Expando` keyed on both the façade controller and its platform controller, so `NetworkCaptureManager.of` resolves from either; `detach` removes the handler and nulls both keys. One honest gap worth knowing before you rely on teardown: **`detach` has no call site in the widget dispose paths of this repository** — the manager is attached from the creation callbacks of both widgets, but nothing in those files invokes `detach`, so handler lifetime is bounded by the platform controller's own disposal rather than by an explicit detach. A further consequence of the `pageId` scheme is that `pageId` is regenerated per document (timestamp base-36 plus random suffix), so a same-document SPA route change keeps one id space while a full navigation starts a fresh one — which is precisely why the collector must tolerate out-of-order arrivals across page loads.

Sources: [network_capture_manager.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L108-L111), [network_capture_manager.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L176-L193), [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L382-L405), [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L30-L31)

## Event Taxonomy on the Wire

Four payload kinds cross the bridge, distinguished by the `kind` field the interceptor stamps onto every object alongside `pageId` and `seq`. Malformed payloads are not an error path — the manager returns silently for a missing argument, a non-`Map` payload, or a `fromMap` that yields `null` (a request without a `url`), which the manager test pins as "malformed payloads are ignored".

| `kind` | Emitted when | Dart type | Collector effect |
| --- | --- | --- | --- |
| `request` | call is initiated (body serialized first, possibly async) | `NetworkRequest` | `trackRequest` creates the entry, draining any pending response/body/error |
| `response` | response headers available (`then` / XHR `load`) | `NetworkResponse` | `attachResponse` fills or buffers |
| `body` | body fully read and allowed by config | `NetworkResponseBody` | `attachBody` fills or buffers, subject to domain budget |
| `error` | fetch rejection, XHR `error`/`abort`/`timeout` | — (message string) | `attachError(requestId, message)` |

Sources: [network_capture_manager.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L219-L247), [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L421-L431), [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L587-L599)

The `fromCache` field deserves a footnote because it looks authoritative and is not: it is a **heuristic** derived from `PerformanceResourceTiming` — an entry with `transferSize === 0 && decodedBodySize > 0` is reported as cached. `fromServiceWorker` is hardcoded `false` on both interception paths, and the type's own documentation says as much; a JS-injected observer has no way to attribute a response to a service worker. Likewise, request bodies that are `ArrayBuffer` or views are replaced with the literal string `[binary body, N bytes]` and flagged `bodyIsBinary: true` rather than being read, while `Blob` bodies are read asynchronously only when their type matches the textual MIME regex.

Sources: [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L193-L203), [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L239-L259), [network_response.dart](zikzak_inappwebview_platform_interface/lib/src/types/network_response.dart#L37-L48), [network_request.dart](zikzak_inappwebview_platform_interface/lib/src/types/network_request.dart#L22-L30)

## Body Capture Rules

Body handling is where most of the interceptor's 600 lines live, because "read the body" is not one operation — it depends on how the caller passed it and how the response declares itself. Fetch bodies go through `serializeBodyAsync`, which delegates to a synchronous fast path (string, `URLSearchParams`, `FormData` flattened to an encoded `k=v&...` string with files described as `[file name=…, size=…]`) and falls back to `Blob.text()` for textual MIME types. When the call arrives as a `Request` object with no explicit `options.body`, the interceptor clones the request and reads its text for any non-GET/HEAD method, which is the only way to observe those payloads at all.

| Response shape | Condition | Captured as |
| --- | --- | --- |
| textual MIME (json/text/xml/html/js/svg/csv/yaml/atom/rss) | `captureBodies !== false`, MIME allowed | text, truncated at `maxBodySize` |
| non-textual MIME | `captureBinaryBodies === true` | base64 via `arrayBufferToBase64` / `FileReader` |
| non-textual MIME | `captureBinaryBodies === false` (default) | no body event at all |
| XHR `responseType` `''`/`text` | — | `xhr.responseText` |
| XHR `responseType` `json` | — | `JSON.stringify(xhr.response)` |
| XHR `responseType` `document` | — | `XMLSerializer().serializeToString(...)` |
| XHR `responseType` `arraybuffer`/`blob` | binary capture on/off | base64, or `.text()` when MIME is textual |

Sources: [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L124-L161), [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L205-L301), [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L337-L356), [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L514-L584)

Truncation is applied in-page, before the bridge: a body longer than `maxBodySize` is sliced and suffixed with `... [truncated, total: N chars]`, and `size` always reports the *pre-truncation* length while `truncated` records the fact. On the Dart side, `NetworkResponseBody.decoded` lazily `jsonDecode`s non-base64 non-empty bodies and caches the result (returning `null` for unparseable text, which is also what a truncated JSON body will usually do), and `.bytes` base64-decodes when `isBase64` is true — the pair that makes `getBodies()` directly consumable without re-parsing.

Sources: [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L149-L161), [network_response_body.dart](zikzak_inappwebview_platform_interface/lib/src/types/network_response_body.dart#L48-L77)

## The Collector: Accumulation, Out-of-Order Arrivals, and Budgets

`NetworkCaptureController` lives in the **platform interface**, not in the app package, precisely because it must be constructible by consumer code and passed in through settings. It stores entries in insertion order plus a `requestId` index, and it assumes nothing about arrival order: a response, body, or error that lands before its request is parked in `_pendingResponses` / `_pendingBodies` / `_pendingErrors` and drained the moment `trackRequest` sees the matching id. This is not defensive paranoia — asynchronous request-body serialization genuinely lets a streamed response overtake its own request event. Every mutating method also stamps `_lastActivity`, which is what `waitForIdle` polls: it resets the clock at call time, resolves once the page has been quiet for `quietDuration` (default 1500 ms), and throws `TimeoutException` after `timeout` (default 15 s) otherwise.

Sources: [network_capture_controller.dart](zikzak_inappwebview_platform_interface/lib/src/types/network_capture_controller.dart#L52-L84), [network_capture_controller.dart](zikzak_inappwebview_platform_interface/lib/src/types/network_capture_controller.dart#L186-L226), [network_capture_controller.dart](zikzak_inappwebview_platform_interface/lib/src/types/network_capture_controller.dart#L145-L172)

**Per-domain budgets** are the memory bound, and they are keyed by exact host. `DomainBudget.maxEntries` is enforced in `trackRequest`: once a host hits its cap, further requests for that host return early and are simply never retained, while other hosts continue capturing untouched — the acceptance test drives 50 requests at a budgeted host and 5 at another, and asserts `count == 10 + 5`. `maxBodySize` and `maxBytes` are enforced in `attachBody`, and they interact in a specific order worth internalizing: the body is first truncated to `budget.maxBodySize` (mutating `body.body`, `body.truncated`, `body.size`), then the *post-truncation* length is added to the host's running byte total, and the body is dropped entirely if that would exceed `maxBytes`. Budgets must be set before capture starts; the field is a plain mutable map consulted per event, so a mid-capture change affects subsequent events only.

Sources: [network_capture_controller.dart](zikzak_inappwebview_platform_interface/lib/src/types/network_capture_controller.dart#L9-L26), [network_capture_controller.dart](zikzak_inappwebview_platform_interface/lib/src/types/network_capture_controller.dart#L194-L205), [network_capture_controller.dart](zikzak_inappwebview_platform_interface/lib/src/types/network_capture_controller.dart#L229-L257), [network_capture_controller_budget_test.dart](zikzak_inappwebview_platform_interface/test/types/network_capture_controller_budget_test.dart#L5-L39)

| Budget | Enforced in | Scope key | Overflow behavior |
| --- | --- | --- | --- |
| `maxEntries` | `trackRequest` | `request.url.host` | request dropped, not retained |
| `maxBodySize` | `attachBody` | `body.url.host` (response URL) | body truncated, `truncated = true` |
| `maxBytes` | `attachBody` | `body.url.host` (response URL) | body dropped |

Note the key asymmetry in that table: entry budgets key off the **request** host while body budgets key off the **response** host. For a redirected request those can differ, so a service that redirects to a different origin books its bodies against the final host. `getEntries` filters with AND semantics across `urlPatterns` (case-insensitive substring on the request URL), `mimeTypes` (falls back from `response.mimeType` to `responseBody.mimeType`), `resourceTypes` (exact equality), and `withBodyOnly`; `getBodies` is a thin wrapper that reuses the same filter with `withBodyOnly: true`. `clear()` resets entries, the id index, all three pending maps, both per-domain counters, and the activity clock — call it between missions.

Sources: [network_capture_controller.dart](zikzak_inappwebview_platform_interface/lib/src/types/network_capture_controller.dart#L95-L143), [network_capture_controller.dart](zikzak_inappwebview_platform_interface/lib/src/types/network_capture_controller.dart#L174-L184), [network_entry.dart](zikzak_inappwebview_platform_interface/lib/src/types/network_entry.dart#L9-L37)

## Secret Redaction at the Source

Redaction is the one part of the pipeline that runs **before any consumer sees an event**, and the placement is deliberate: `_onJavaScriptEvent` redacts, then hands the same redacted object to both the collector and the user callbacks, so raw callbacks, `getEntries()`, `getBodies()`, and any future stream all observe scrubbed data. This is requirement 5 of the mission-grade intercept issue — defense in depth against whatever redaction a downstream distiller does — and it is implemented by a small denylist-driven module rather than a general-purpose filter.

Sources: [network_capture_manager.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L219-L240), [secret_redactor.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/secret_redactor.dart#L68-L84), [issue.md](.specify/bugs/network-capture-intercept/issue.md#L18-L26)

| Vector | Denylist | Replacement |
| --- | --- | --- |
| Request/response headers (case-insensitive) | `authorization`, `proxy-authorization`, `cookie`, `set-cookie` | whole value → `<redacted>` |
| URL query params (case-insensitive) | `api_key`, `apikey`, `password`, `passwd`, `secret`, `token`, `access_token`, `refresh_token`, `client_secret` | param value → `<redacted>`, other params and structure preserved |
| `x-www-form-urlencoded` request body | same param list, matched by `(^|&)key=value` | param value → `<redacted>`, non-secret params untouched |

Sources: [secret_redactor.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/secret_redactor.dart#L3-L66), [network_capture_redaction_test.dart](zikzak_inappwebview/test/network_capture_redaction_test.dart#L6-L76)

Understanding the coverage boundary is a security requirement, not a nicety, so state it plainly: **response bodies are not redacted.** `redactBody` is an identity pass-through with a comment noting that body-content redaction is a separate behavior that has not landed, and the task list confirms it — the auth-param work closed A13/A14/A15 at request level while SSO/auth-flow detection and wholesale body dropping for auth-marked entries remain unchecked. Concretely, a JSON login response returned by `fetch()` and captured through `onNetworkLoadingFinished` will retain its token fields; a JSON request body containing `"password"` is likewise not scrubbed, since `_redactFormBody` only rewrites urlencoded pairs. If your threat model includes those, disable body capture (`networkCaptureBodies: false`) or filter aggressively via `networkCaptureMimeTypes`.

Sources: [secret_redactor.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/secret_redactor.dart#L104-L108), [tasks.md](specs/010-network-capture-intercept/tasks.md#L38-L47), [spec.md](specs/010-network-capture-intercept/spec.md#L93-L107), [network_capture_redaction_test.dart](zikzak_inappwebview/test/network_capture_redaction_test.dart#L38-L76)

One wire-format subtlety when asserting on redacted URLs: `_redactUrl` rebuilds the URI via `url.replace(queryParameters: …)`, so the marker is percent-encoded in `url.toString()` and only decodes back to `<redacted>` when read through `Uri.parse(...).queryParameters` — which is exactly how the test asserts it. Compare decoded parameters, not raw strings.

Sources: [secret_redactor.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/secret_redactor.dart#L43-L53), [network_capture_redaction_test.dart](zikzak_inappwebview/test/network_capture_redaction_test.dart#L63-L69)

## Platform Support and Honest Limits

Because the engine is pure Dart plus injected JavaScript, support is determined by two platform capabilities: user-script injection at document start with a per-frame option, and a JavaScript handler bridge reachable as `window.zikzak_inappwebview`. All native packages inherit the feature by satisfying those, and no platform package contains network-capture-specific code — a grep across the Android, iOS, macOS, Linux, and Web package sources returns nothing. The controller getter resolves through the shared manager registry rather than any platform channel.

| Platform | Capture support | Notes |
| --- | --- | --- |
| Android / iOS / macOS / Linux / Windows | Yes | user-script injection + JS handler bridge |
| Headless WebView | Yes | same creation path, callbacks wired identically |
| Web | No capture implementation | no network-capture code in the web package |
| `InAppBrowser` / Chrome Custom Tabs | No callbacks | the browser surfaces expose no `onNetwork*` entry points |

Sources: [network_capture_manager.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_manager.dart#L43-L45), [headless_in_app_webview.dart](zikzak_inappwebview/lib/src/in_app_webview/headless_in_app_webview.dart#L641-L653), [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L33-L41)

The remaining constraints are structural rather than platform-specific, and they are all consequences of the injection approach: only `xhr` and `fetch` are observable; requests made by the renderer, service workers, or cross-origin frames' native loads are invisible unless they flow through the patched JavaScript APIs; capture requires JavaScript to be enabled; each frame maintains an independent queue capped at 500 events, so a burst beyond that inside the pre-ready window can be lost; and `detach` is not invoked from any in-repo dispose path. Also worth flagging as a documentation-versus-example drift: the example app ships "Network Capture Scraper" tiles that push the route `/NetworkCapture`, but no such route is registered in any of its `MaterialApp` route maps — the example will fail to build that screen. The collector API is exercised instead by the unit and contract tests.

Sources: [network_capture_interceptor_js.dart](zikzak_inappwebview/lib/src/in_app_webview/network_capture/network_capture_interceptor_js.dart#L28-L28), [in_app_webview_settings.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/in_app_webview_settings/in_app_webview_settings.dart#L1084-L1085), [main.dart](zikzak_inappwebview/example/lib/main.dart#L95-L100), [main.dart](zikzak_inappwebview/example/lib/main.dart#L207-L266)

## From Raw Entries to Mission-Grade Intercept

The raw engine is the substrate for something larger: the module package defines a `CaptureSource` port whose contract is a *streaming* mission-grade layer — `start()` returns a `Stream<CaptureEvent>`, `CaptureConfig` carries `maxEvents`, `maxPayloadSize`, content-type and URL filters plus a `stopOn` predicate for early termination, and `CaptureResult` carries `wasCancelled`, `cancelReason`, `budgetRemaining` for the salvage-flush guarantee. The current `CaptureService` is explicitly a stub: it maintains per-session broadcast controllers and enforces a `maxEvents` budget (encoding "unlimited" as `-1` so it is distinguishable from "exhausted"), but `stop()` returns an empty event list and the class documents that bridging raw plugin capture events into `CaptureEvent` streams is not yet implemented. Distillation (`getSightings()`), the live stream, salvage flush, and SSO/auth classification are all still unchecked in the feature task list.

Sources: [capture_source.dart](zikzak_inappwebview_module/lib/src/ports/capture_source.dart#L11-L113), [capture_service.dart](zikzak_inappwebview_module/lib/src/services/capture_service.dart#L4-L67), [tasks.md](specs/010-network-capture-intercept/tasks.md#L26-L37)

| Capability | Status | Where |
| --- | --- | --- |
| JS interception + event delivery + dedup + flush | shipped | plugin, pure Dart |
| Per-domain entry/byte/body budgets | shipped (5.2.0) | `NetworkCaptureController` |
| Request-level secret redaction (headers, URL, form body) | shipped (5.2.0) | `secret_redactor.dart` |
| Distillation post-processor / `getSightings()` | not implemented | open tasks T021–T023 |
| Streaming API with `stopOn` early return | port only, stub service | `capture_source.dart` / `capture_service.dart` |
| Salvage flush on cancel/timeout | not implemented | open tasks T028–T030 |
| SSO/auth-flow detection + body dropping | not implemented | open tasks T037–T039 |
| Overhead benchmark (< 5% p50) | not implemented | open tasks T040–T041 |

Sources: [CHANGELOG.md](CHANGELOG.md#L333-L339), [tasks.md](specs/010-network-capture-intercept/tasks.md#L1-L24), [spec.md](specs/010-network-capture-intercept/spec.md#L1-L11)

## Verification Map

The feature is covered at three levels, and each level pins a different contract. Behavioral tests in the app package drive a hand-written fake `PlatformInAppWebViewController` that records handler registration and `evaluateJavascript` calls, letting a test fire synthetic payloads straight through the registered handler — this is how enablement precedence, script config embedding, attach/detach, dedup, and all four event kinds are verified without a real WebView. Contract tests in the platform interface cover the model family (constructor defaults, `toMap` wire format, `fromMap` null tolerance, `decoded`/`bytes` helpers) and the budget enforcement. The redaction suite plants real-looking tokens and session cookies and asserts their absence plus the presence of non-secret survivors at the request level.

| Test file | Pins |
| --- | --- |
| `zikzak_inappwebview/test/network_capture_manager_test.dart` | `maybeCreate` matrix, config JSON in script, `mergeUserScripts` append order, attach/detach + flush call, routing, dedup, malformed payloads |
| `zikzak_inappwebview/test/network_capture_redaction_test.dart` | A13/A14 header + cookie redaction, A15 URL/body param redaction, non-secret survival |
| `zikzak_inappwebview_platform_interface/test/types/network_capture_controller_budget_test.dart` | A10/A11/A12 per-domain caps with cross-domain isolation |
| `zikzak_inappwebview_platform_interface/test/types/network_capture_entities_test.dart` | Model defaults, wire format, round-trips, `ResourceType`/`UrlPatternType` lookups |

Sources: [network_capture_manager_test.dart](zikzak_inappwebview/test/network_capture_manager_test.dart#L1-L57), [network_capture_manager_test.dart](zikzak_inappwebview/test/network_capture_manager_test.dart#L186-L319), [network_capture_redaction_test.dart](zikzak_inappwebview/test/network_capture_redaction_test.dart#L1-L6), [network_capture_entities_test.dart](zikzak_inappwebview_platform_interface/test/types/network_capture_entities_test.dart#L1-L14)

## Where to Go Next

Capture is one of four JavaScript-injection intelligence engines in this fork, and they share a house pattern: a `maybeCreate` factory, a `mergeUserScripts` composer that appends engine scripts after caller scripts, a `__zikzak*__` handler name, and an `Expando` registry for lookup from the controller. Learning that pattern here makes the siblings cheap to read. Continue with [Navigation Tracking and Session Recipe Record/Replay](28-navigation-tracking-and-session-recipe-record-replay) for the recorder that mirrors this manager's structure and consumes `NetworkRequest`/`NetworkResponse` as step signals, then [WebView Pool, VCR Cassettes, and Agent Tool Surfaces in the Module Package](30-webview-pool-vcr-cassettes-and-agent-tool-surfaces-in-the-module-package) for the module tier where `CaptureSource` and the cassette engine turn captured traffic into replayable fixtures. For the controller surface that exposes `networkCaptureController` alongside its domain delegates, see [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings), and for the settings object that carries all ten capture knobs, see [InAppWebView Widget: Creation Params, Callbacks, and Settings](16-inappwebview-widget-creation-params-callbacks-and-settings).