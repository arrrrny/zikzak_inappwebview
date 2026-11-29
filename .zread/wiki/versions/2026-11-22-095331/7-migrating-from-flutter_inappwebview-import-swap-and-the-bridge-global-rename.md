This page is the complete migration checklist for moving an existing `flutter_inappwebview` application onto `zikzak_inappwebview`. The Dart-side change is a single import line; the change that actually breaks running code is on the JavaScript side of the bridge, where the injected global object was renamed from `window.flutter_inappwebview` to **`window.zikzak_inappwebview`**. That rename is invisible to the Dart analyzer and fails at runtime with a bare `TypeError`, which is exactly how upstream issue #258 was reported against this fork. Everything below is verified against the repository: the rename table, the per-platform native constants that define the bridge name, the documentation surfaces that now carry the warning, and the tooling that keeps upstream names from creeping back in.

Sources: [README.md](README.md#L89-L106), [issue.md](.specify/bugs/docs-js-bridge-global-rename/issue.md#L1-L40)

## What Actually Changes When You Swap the Import

The federated plugin wiring means the public Dart API — `InAppWebView`, `HeadlessInAppWebView`, `InAppWebViewController` and its domain facades, `CookieManager`, the settings classes — keeps its shape. What changes is the package name, the endorsed implementation packages resolved behind it, and every native identifier underneath. Those native identifiers are internal to the plugin, so they are normally invisible to a consumer; the one exception is the JavaScript bridge global, which is injected into *your* page and is therefore part of your code whether you asked for it or not.

| Layer | Upstream `flutter_inappwebview` | This fork (`zikzak_inappwebview`) | Consumer-visible? |
| --- | --- | --- | --- |
| Dart import | `package:flutter_inappwebview/flutter_inappwebview.dart` | `package:zikzak_inappwebview/zikzak_inappwebview.dart` | Yes — the import swap |
| Implementation packages | `flutter_inappwebview_*` | `zikzak_inappwebview_{platform_interface,android,ios,macos,web,windows,linux}` | Transitively (pubspec) |
| Android package / namespace | `com.pichillilorenzo.flutter_inappwebview` | `wtf.zikzak.zikzak_inappwebview_android` | Only if you touch native code |
| Method channels | `com.pichillilorenzo/flutter_inappwebview_*` | `wtf.zikzak/zikzak_inappwebview_*` | No |
| Platform-view type id (Android) | `com.pichillilorenzo/flutter_inappwebview` | `wtf.zikzak/zikzak_inappwebview` | No |
| macOS channel prefix | `dev.zuzu/flutter_inappwebview` | `dev.zuzu/zikzak_inappwebview` | No |
| **JS bridge global** | `window.flutter_inappwebview` | **`window.zikzak_inappwebview`** | **Yes — breaks silently** |
| `flutterInAppWebViewPlatformReady` event | same | same (deliberately unchanged) | Yes — keeps working |

The endpoints of the migration are the import line in the README and the note directly beneath it, which now states the rename explicitly. The version-mapping sentence that used to live only in prose — this fork's `4.x.x` line corresponding to upstream `6.x.x` — has been superseded by the lockstep `6.5.0` line that all ten packages now ship, so ignore any `4.x` guidance you may have read in older READMEs.

Sources: [README.md](README.md#L89-L106), [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L1-L28), [AndroidManifest.xml](zikzak_inappwebview_android/android/src/main/AndroidManifest.xml#L1-L4), [build.gradle](zikzak_inappwebview_android/android/build.gradle#L30-L31), [FlutterWebViewFactory.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/FlutterWebViewFactory.java#L19-L19)

## Step 1: Swap the Import

There is exactly one required Dart edit. Replace the old library directive with the new one, and let the analyzer find the rest.

```dart
// Before
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

// After
import 'package:zikzak_inappwebview/zikzak_inappwebview.dart';

InAppWebView(
  initialUrlRequest: URLRequest(url: WebUri("https://flutter.dev")),
  onWebViewCreated: (controller) {
    // Controller is ready — same API as upstream.
  },
)
```

The umbrella library re-exports the platform interface while hiding the internal channel machinery, then re-exports the app-facing `src/main.dart`. That `hide` list is worth knowing about: `ChannelController`, `InternalChannelController`, `InternalInAppWebViewKeepAlive`, `IdGenerator`, `Util`, `Color_` and the map helpers were never public API upstream either, so code that reached for them was already relying on an export that this fork keeps deliberately closed.

Sources: [zikzak_inappwebview.dart](zikzak_inappwebview/lib/zikzak_inappwebview.dart#L20-L37), [main.dart](zikzak_inappwebview/lib/src/main.dart#L1-L22), [README.md](README.md#L76-L99)

## Step 2: Rename the JavaScript Bridge Global

This is the step that the import swap does not cover, and the one that produces a runtime failure rather than a compile error. Every injected helper script on every platform now builds its JavaScript against a bridge-name constant, and that constant is `"zikzak_inappwebview"` in all of them.

```mermaid
flowchart TD
    A["Your page loads in the WebView"] --> B{"Listen for flutterInAppWebViewPlatformReady"}
    B --> C["Bridge is injected at document start"]
    C --> D{"Which global do you call?"}
    D -- "window.zikzak_inappwebview.callHandler(...)" --> E["Promise resolves with Dart return value"]
    D -- "window.flutter_inappwebview.callHandler(...)" --> F["TypeError: Cannot read properties of undefined"]
```

The failure mode is worth internalizing because it gives no diagnostic hint. `window.flutter_inappwebview` simply does not exist, so reading `.callHandler` off `undefined` throws before any of your handler code runs. The reporter's minimal repro is the cleanest statement of the contract: the same listener body works with the new name and throws with the old one.

```javascript
// Before (throws TypeError)
window.flutter_inappwebview.callHandler('myHandler', ...args);

// After (works)
window.addEventListener('flutterInAppWebViewPlatformReady', function (event) {
  window.zikzak_inappwebview.callHandler('myHandler', ...args);
});
```

`callHandler` returns a JavaScript `Promise` that resolves with whatever your Dart `JavaScriptHandlerCallback` returns, JSON-encoded automatically — so a `.then(...)` chain keeps working unchanged once the global name is fixed. Note also that the `flutterInAppWebViewPlatformReady` event name was **not** renamed; it appears verbatim in the allow-list of the Linux rename gate, and every platform dispatches that exact string. You keep the listener you already have and only change the object you call.

Sources: [issue.md](.specify/bugs/docs-js-bridge-global-rename/issue.md#L40-L70), [javascript_handler_callback.dart](zikzak_inappwebview_platform_interface/lib/src/types/javascript_handler_callback.dart#L3-L13), [check_upstream_names.sh](zikzak_inappwebview_linux/tool/check_upstream_names.sh#L6-L6)

## Where the Bridge Name Is Defined, Platform by Platform

The rename is not a documentation convention layered over one constant — each platform implementation carries its own copy of the name, and all of them agree. This matters for two reasons: it confirms the rename is real and complete rather than aspirational, and it tells you where to look if you ever need to verify a future release.

| Platform | Definition site | Value |
| --- | --- | --- |
| Android | `JavaScriptBridgeJS.JAVASCRIPT_BRIDGE_NAME` | `"zikzak_inappwebview"` |
| iOS | `let JAVASCRIPT_BRIDGE_NAME` in `JavaScriptBridgeJS.swift` | `"zikzak_inappwebview"` |
| macOS | `let JAVASCRIPT_BRIDGE_NAME` in `FindInteractionJS.swift` | `"zikzak_inappwebview"` |
| Linux (WPE) | `_JAVASCRIPT_BRIDGE_NAME` in `javascript_bridge_js.h` | `"zikzak_inappwebview"` |
| Windows (WebView2) | inline bridge literal in `InAppWebViewWindowsController` | `window.zikzak_inappwebview` |

Two implementation details are interesting if you debug bridge behaviour. On Android the bridge source is composed by string concatenation off the constant, including a separate `callHandler` shim for cross-origin child frames that forwards to `window.top.<bridge>._callHandler(...)`; the internal helper properties are `._Util` and `._webMessageChannels`. On Linux the bridge name is mutable at runtime through a `setJavaScriptBridgeName` method channel, defaulting to the same `zikzak_inappwebview` string, so the Dart side can in principle retarget it. On Windows there is no native constant at all — the Dart controller injects a `addScriptToExecuteOnDocumentCreated` bridge that posts through `window.chrome.webview.postMessage` and guards against double installation with a `_isZikzakBridge` marker.

Note that the **web** implementation is different in kind: it does not inject a `window.zikzak_inappwebview` object at all. Its `addJavaScriptHandler` listens for `window` `message` events and reads `handlerName` / `args` off the payload, so on Flutter Web you post a message yourself rather than calling a bridge global.

Sources: [JavaScriptBridgeJS.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/plugin_scripts_js/JavaScriptBridgeJS.java#L7-L19), [JavaScriptBridgeJS.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/PluginScriptsJS/JavaScriptBridgeJS.swift#L10-L38), [FindInteractionJS.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/FindInteractionJS.swift#L3-L3), [javascript_bridge_js.h](zikzak_inappwebview_linux/linux/plugin_scripts_js/javascript_bridge_js.h#L26-L43), [in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L198-L249), [in_app_webview_web_controller.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_controller.dart#L388-L410)

## Migration Checklist

Work top to bottom; the first three items cover essentially every real-world migration.

| # | Action | Where | Failure if skipped |
| --- | --- | --- | --- |
| 1 | Change the Dart import to `package:zikzak_inappwebview/zikzak_inappwebview.dart` | your `lib/` | Compilation fails |
| 2 | Rename `window.flutter_inappwebview` → `window.zikzak_inappwebview` in all HTML/JS strings, assets, and `evaluateJavascript` sources | your assets, `initialUserScripts`, injected JS | Runtime `TypeError` at first `callHandler` |
| 3 | Leave `flutterInAppWebViewPlatformReady` listeners as they are | your HTML/JS | Nothing — unchanged by design |
| 4 | Replace any direct `flutter_inappwebview_platform_interface` imports with the umbrella package, or with `zikzak_inappwebview_platform_interface` if you genuinely need the platform layer | your `lib/` | Compilation fails |
| 5 | Bump the Flutter floor to 3.50.0 / Dart 3.13.0 in `pubspec.yaml` if you pinned lower | your `pubspec.yaml` | Resolution or platform-view rendering failures |
| 6 | Re-check any custom Android native code for `com.pichillilorenzo` references | your `android/` | Native link/registration failure |

Item 4 deserves a note because it catches teams who bypassed the umbrella package for speed. The platform interface is still importable directly, but under the new name; the same rename applies to the `flutter_inappwebview_content_rules` package, which is now `zikzak_inappwebview_content_rules`.

Item 5 is not cosmetic. The current floor is Flutter `>=3.50.0` with Dart `>=3.13.0` across every package, raised because the iOS platform-view rendering-layer regression is fixed only from Flutter 3.50.0 onward. Staying on an older Flutter while migrating will produce a WebView that fails to paint, which is easy to misattribute to the fork rather than the toolchain.

Sources: [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L14-L28), [CHANGELOG.md](zikzak_inappwebview/CHANGELOG.md#L1-L13), [README.md](README.md#L72-L86), [rename_upstream.sh](zikzak_inappwebview_linux/tool/rename_upstream.sh#L20-L27)

## How the Fork Keeps the Rename From Drifting

The rename is enforced mechanically, which is why you can trust the table above rather than treating it as a claim in a README. The Linux package carries a pair of scripts: `rename_upstream.sh` re-applies zikzak's names to a freshly imported upstream tree — file moves via `git mv`, then an ordered `sed` pass where specific rules run before generic ones so that, for example, `package:flutter_inappwebview_platform_interface/...` is rewritten before the broader `flutter_inappwebview` rule can mangle it. Its bridge rules are literal: `_JAVASCRIPT_BRIDGE_NAME = "flutter_inappwebview"` becomes `_JAVASCRIPT_BRIDGE_NAME = "zikzak_inappwebview"`, and `window.flutter_inappwebview` becomes `window.zikzak_inappwebview`.

The companion `check_upstream_names.sh` is the gate. It greps `lib/` and `linux/` for any surviving `pichillilorenzo`, `flutter_inappwebview`, `flutter_inappbrowser`, `FlutterInappwebview` or `FLUTTER_INAPPWEBVIEW`, subtracts an explicit allow-list, and exits non-zero if anything remains. That allow-list is the precise statement of what upstream naming this fork keeps on purpose: `flutter_headless_inappwebview` (the headless method channel was left alone), `flutterInAppWebViewPlatformReady` (the event name), plus the upstream GitHub URL, the pub.dev page URL, and copyright lines. If you are ever unsure whether a given `flutter_`-prefixed identifier is supposed to have been renamed, that one line is the authoritative answer.

```mermaid
flowchart LR
    A["Import newer upstream release"] --> B["rename_upstream.sh"]
    B --> C["File moves + ordered sed pass"]
    C --> D["zikzak names applied"]
    D --> E{"check_upstream_names.sh"}
    E -- "residuals found" --> F["Exit 1: Upstream names left"]
    E -- "only allow-listed names" --> G["OK: no upstream names left"]
```

The rename history is tracked in three commits you can read for context: the original residual sweep (`eb12b2f2`, which also aligned the macOS bridge name, method channel and platform-view type id), the README migration note closing #258 (`4022d81e`), and the follow-up that pushed the same note into the API docstring and example assets (`5c028773`) after the issue pointed out the README alone was not enough.

Sources: [rename_upstream.sh](zikzak_inappwebview_linux/tool/rename_upstream.sh#L1-L49), [check_upstream_names.sh](zikzak_inappwebview_linux/tool/check_upstream_names.sh#L1-L13), [CHANGELOG.md](zikzak_inappwebview/CHANGELOG.md#L452-L453)

## Where the Warning Now Lives

Because issue #258 was fundamentally a documentation defect, the remediation touched three separate surfaces, and knowing them helps you when you or a teammate hits this again.

The **README** carries a blockquote migration note directly under the import swap. The **API reference** carries a `Migration note — renamed bridge global` paragraph inside the `addJavaScriptHandler` documentation template in the platform interface, which is the important one: the app-facing `InAppWebViewController.addJavaScriptHandler`, the `JavaScriptController` facade, and every platform implementation all surface that same template through `{@macro}`, so the warning appears wherever a developer looks up the API on pub.dev. The **`JavaScriptHandlerCallback` typedef** docstring names `window.zikzak_inappwebview.callHandler` in its own text.

Finally, the **example assets** were updated so that anyone copying the sample HTML gets the new name. Both `index.html` and `in_app_webview_javascript_handler_test.html` now open their script with a five-line comment explaining the rename, followed by working `window.zikzak_inappwebview.callHandler(...)` calls inside the `flutterInAppWebViewPlatformReady` listener — copy-paste safe.

Inside the plugin itself, the value-add features all resolve the bridge defensively rather than assuming it: the navigation tracker, network-capture interceptor, session-recipe tap listener and dialogue dismisser each go through a local `bridge()` helper that reads `window.zikzak_inappwebview`, checks `typeof b.callHandler === 'function'`, and returns `null` otherwise. That is the pattern worth copying in your own injected scripts — probe for the function instead of trusting the object, and your code degrades instead of throwing.

Sources: [README.md](README.md#L103-L106), [platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L729-L796), [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L199-L206), [in_app_webview_javascript_handler_test.html](zikzak_inappwebview/example/test_assets/in_app_webview_javascript_handler_test.html#L11-L25), [index.html](zikzak_inappwebview/example/test_assets/index.html#L80-L90), [navigation_tracker_js.dart](zikzak_inappwebview/lib/src/navigation_tracker/navigation_tracker_js.dart#L28-L46)

## Troubleshooting

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| `Uncaught TypeError: Cannot read properties of undefined (reading 'callHandler')` | Still calling `window.flutter_inappwebview` | Rename to `window.zikzak_inappwebview` |
| `callHandler` silently never resolves, no error | Bridge not ready yet — script ran before injection | Move the call inside the `flutterInAppWebViewPlatformReady` listener |
| Bridge works on the top page but not in an iframe | Child frame has its own bridge object | On Android use the top-frame forwarding shim; verify per-frame injection |
| Handler never fires although JS ran | `addJavaScriptHandler` called too late | Register in `onWebViewCreated` / `onLoadStart`, before your JS calls |
| `Error: Forbidden name` assertion on Windows | Handler name collides with a reserved internal name | Avoid `onLoadResource`, `onPrintRequest`, `callAsyncJavaScript` and the rest of the reserved list |
| WebView compiles but shows a blank/unpainted area on iOS | Flutter below 3.50.0 | Raise the Flutter floor to 3.50.0 |
| Unresolved `flutter_inappwebview_platform_interface` | Direct platform-interface import not renamed | Use the umbrella import, or `zikzak_inappwebview_platform_interface` |

The Windows forbidden-name list is specific to that implementation and mirrors the lists used on Android, iOS, macOS and Linux, so behaviour stays consistent — but only Windows asserts on it in Dart, at registration time, via `addJavaScriptHandler`. If you register a handler named `onLoadResource` and wonder why your page's calls go nowhere, that assertion is the reason.

Sources: [issue.md](.specify/bugs/docs-js-bridge-global-rename/issue.md#L22-L44), [platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L775-L790), [in_app_webview_windows_controller.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_controller.dart#L12-L26), [JavaScriptBridgeJS.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/plugin_scripts_js/JavaScriptBridgeJS.java#L226-L239)

## Verifying Your Migration

You do not need a device to prove the bridge rename took effect on your side. Two lightweight checks are available in this repository and both run in-process.

The GYM warmup rep `03-bridge-smoke` exercises the JS bridge through the public controller API, and the graded exercise `js_bridge_round_trip` goes further: it boots an `InAppWebViewController` on a faked platform, registers a Dart handler through the `JavaScriptController` facade, dispatches `window.zikzak_inappwebview.callHandler(...)` the way the native bridge does, and asserts that arguments cross unchanged, the return value crosses back, and `evaluateJavascript` received exactly the expected source. That exercise is the closest thing to a contract test for the rename, and reading it is the fastest way to see the correct calling convention in Dart-adjacent form.

For a whole-project sanity check, `bash scripts/grep_gate.sh` is the structural gate that keeps the two-tier split intact — intelligence-layer identifiers such as `WebViewPool`, `CaptureSource` and `CassetteEngine` must not appear in the plugin core, and the module package must not import the platform interface directly. It is not a rename check, but it is the same class of grep-based enforcement as the upstream-name gate and runs in the same local CI path.

Sources: [gym.yaml](zikzak_inappwebview/.gym/gym.yaml#L15-L55), [js_bridge_round_trip_test.dart](zikzak_inappwebview/.gym/exercises/js_bridge_round_trip_test.dart#L35-L39), [grep_gate.sh](scripts/grep_gate.sh#L1-L20)

## What This Page Does Not Cover

The value-add tier — `WebViewPool`, capture, VCR cassettes, dialogue dismisser, session recipes, navigation tracking — lives in a separate `zikzak_inappwebview_module` package that currently sits at `0.0.1-dev` with `publish_to: none`, and it is not re-exported by the plugin core. If your migration goal includes those features, read [Consuming the Value-Add Tier Without Zuraffa (Non-Zuraffa Consumer Paths)](8-consuming-the-value-add-tier-without-zuraffa-non-zuraffa-consumer-paths); the two-tier boundary itself is explained in [Two-Tier Split: Core Plugin vs. Module Intelligence Layer](12-two-tier-split-core-plugin-vs-module-intelligence-layer).

For everything else, the natural next stops are [Quick Start: Your First InAppWebView on Any Platform](2-quick-start-your-first-inappwebview-on-any-platform) to confirm the swap works end to end, [Monorepo Layout: Ten Packages, One Federated Plugin](3-monorepo-layout-ten-packages-one-federated-plugin) to understand what got resolved behind your single import, and [JavaScript Bridge: callHandler Round-Trip, User Scripts, and Web Message Channels](19-javascript-bridge-callhandler-round-trip-user-scripts-and-web-message-channels) for the full bridge contract beyond the rename.