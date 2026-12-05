# Zikzak InAppWebView for OpenHarmony

An unendorsed federated implementation of `zikzak_inappwebview`, using the
system ArkWeb engine. Add this package alongside `zikzak_inappwebview`; OHOS
Flutter registers `OhosInAppWebViewPlatform` automatically. Application code uses
the ordinary `InAppWebView`, `InAppWebViewController` and `CookieManager` APIs.
No generated app backend or dependency on `webview_flutter` is required.

## Requirements

- OpenHarmony Flutter 3.47 or newer, Dart 3.13 or newer.
- HarmonyOS/OpenHarmony API 23 or newer. Native cookie enumeration uses
  `WebCookieManager.fetchAllCookies`, introduced in API 23.
- Declare `ohos.permission.INTERNET` in the application's `module.json5`.
  Camera, microphone and location requests also require the appropriate host
  declarations and runtime consent. A WebView callback never grants OS consent.
- Enable Impeller and OHOS hybrid composition in the host entry module's
  `src/main/resources/rawfile/buildinfo.json5`. Keep these entries in its
  existing `string` array:

  ```json
  [
    { "name": "enable_impeller", "value": "true" },
    { "name": "enable_ohos_hybrid_composition", "value": "true" }
  ]
  ```

  The embedded view uses OHOS hybrid composition. The Flutter engine leaves
  the view unmounted when hybrid composition is disabled.

Pub also checks the Flutter constraints of the resolved umbrella and platform
interface packages. See [#498](https://github.com/arrrrny/zikzak_inappwebview/issues/498)
for the shared dependency floor on OH Flutter.

## ArkWeb startup

If the host accesses ArkWeb cookies before mounting its first WebView, initialize
the Web engine once on the UI thread in the entry ability's `onCreate`, before
starting Flutter. This is the sequence verified in Luotopia on HarmonyOS 7.

```ts
import { webview } from '@kit.ArkWeb';

// Inside EntryAbility.onCreate, before calling super.onCreate(...):
webview.WebviewController.initializeWebEngine();
```

## Implemented surface

- Inline ArkWeb views; URL/HTML/asset loading; back/forward/reload/stop.
- GET request headers and native POST body loading. ArkWeb cannot attach custom
  headers to `postUrl`; such requests fail explicitly rather than becoming GETs.
- Progress, title, history, console, HTTP and resource-error events.
- Main-frame JavaScript evaluation with decoded JSON results and asynchronous
  `window.zikzak_inappwebview.callHandler` results.
- Ordered document-start/end user scripts in the page content world, including
  origin rules and main-frame-only scripts; script changes apply before the
  configuration Future resolves. Isolated worlds are unsupported.
- JavaScript, zoom, viewport, user agent, mixed content, forced dark,
  media gesture and transparent-background settings. Text zoom is not mapped:
  the interface has no `textZoom` (Android's accessibility knob) and ArkWeb's
  declarative `Web` exposes no page-zoom attribute.
- OS-native cookies, including HttpOnly attributes, host/domain/path scoping,
  same-name path variants, writing and deletion. Cookie persistence is owned by
  ArkWeb, not by a Dart-side mirror.
  Deletion without a domain targets the URL host's host-only and domain-cookie
  variants at the requested path; pass a domain to select a specific scope.
  Expiration preserves the stored Secure/HttpOnly flags, and success is checked
  against the native inventory. ArkWeb decides whether a cookie write is valid,
  including the transport requirements for Secure cookies.
- Mixed content defaults to blocked; explicit allow/never/compatibility policies
  map to their ArkWeb equivalents. Text scaling/page zoom is not implemented.
- Controller disposal stops the native view and unregisters its JavaScript proxy.
  Stop/query/evaluation commands do not wait for a page-load completion; initial
  and explicit document loads wait for the native controller to attach. The
  native view has no initial source. Pre-mount settings/scripts are stored
  for the first build; mounted updates wait for the configuration frame.
- Media/geolocation callbacks (deny by default), system document selection and
  camera capture for file inputs.

## Navigation policy boundary

ArkWeb's URL override callback is synchronous, while the public Dart navigation
policy is asynchronous. The implementation cancels and reissues allowed
**main-frame GET** requests, preserving headers. A later navigation invalidates
an outstanding decision. POST bodies and frame identities cannot be recovered
from this native callback, so POST and subframe requests continue natively and
are not offered as cancellable asynchronous navigation events.

Headless views, keep-alive/adopting popup windows, browser windows, isolated
content worlds, subframe JavaScript handler replies, DevTools protocol capture and proxy overrides are not
implemented. Their inherited platform methods throw rather than report success.

## Validation

Run using an OHOS Flutter SDK (the platform widget uses `OhosViewSurface`):

```sh
flutter pub get
dart analyze --fatal-infos lib test
flutter test --concurrency=2
```

Native behavior must also be verified on an API 23+ device through a consumer
application. A Dart-only channel test does not compile ArkTS or prove WebView
rendering, script timing, native permission delivery or cookie persistence.
