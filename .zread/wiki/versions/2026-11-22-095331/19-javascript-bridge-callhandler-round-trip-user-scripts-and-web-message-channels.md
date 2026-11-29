This page documents the three JavaScript-facing capabilities of the WebView controller: the **`callHandler` round-trip** (JavaScript → Dart → JavaScript, with a resolved `Promise`), **user scripts** (pre-injected JavaScript/CSS that runs at document start or end), and the **Web Message Channel / Listener** APIs (HTML5 `MessageChannel` ports and origin-gated postMessage listening). It traces each capability from the public Dart facade (`JavaScriptController`) down through the platform interface, the method channels, and into the native Android (Java) and Apple (Swift) bridge layers.

## Architecture at a Glance

The JavaScript bridge is split across four layers: a **public facade** on `InAppWebViewController`, a **platform-interface contract**, a **per-platform Dart controller** that owns method channels and in-memory handler/script registries, and a **native implementation** (Java `WebView` + `addJavascriptInterface`, or Swift `WKWebView` + `WKScriptMessageHandler`). The bridge global itself is injected as a **plugin script** at document start — the same mechanism that carries user scripts.

```mermaid
flowchart LR
    subgraph Dart
      A[JavaScriptController<br/>facade] --> B[PlatformInAppWebViewController<br/>platform interface]
      B --> C[Android / iOS / macOS<br/>Dart controller]
    end
    subgraph Native
      C -->|MethodChannel| D[WebViewChannelDelegate<br/>onCallJsHandler / addUserScript]
      D -->|Java| E[InAppWebView +<br/>JavaScriptBridgeInterface]
      D -->|Swift| F[InAppWebView +<br/>WKScriptMessageHandler]
    end
    E -->|evaluateJavascript| G[window.zikzak_inappwebview<br/>_callHandler resolve/reject]
    F -->|evaluateJavaScript| G
```

The injection point for the bridge global differs by platform but the contract is identical: a **plugin script** registered at `.atDocumentStart`, required in all content worlds, that installs `window.zikzak_inappwebview.callHandler(...)`. On Apple platforms this is a `PluginScript` with `messageHandlerNames: ["callHandler"]`; on Android it is a `PluginScript` group registered through `addDocumentStartJavaScript`.

Sources: [JavaScriptBridgeJS.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/PluginScriptsJS/JavaScriptBridgeJS.swift#L10-L34), [JavaScriptBridgeJS.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/plugin_scripts_js/JavaScriptBridgeJS.java#L6-L16), [javascript_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/javascript_controller.dart#L1-L16)

## The callHandler Round-Trip

### The Public Surface

From Dart, you register a handler with `addJavaScriptHandler(handlerName, callback)`, query it with `hasJavaScriptHandler`, and remove it with `removeJavaScriptHandler`. The callback type is `typedef JavaScriptHandlerCallback = dynamic Function(List<dynamic> arguments)` — it receives the decoded arguments and returns any JSON-encodable value. All three methods route through the `JavaScriptController` facade and land in the platform controller's `_javaScriptHandlersMap`.

Sources: [javascript_handler_callback.dart](zikzak_inappwebview_platform_interface/lib/src/types/javascript_handler_callback.dart#L1-L13), [javascript_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/javascript_controller.dart#L54-L70), [platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L729-L804)

### The JavaScript Side

The injected bridge global exposes a single function: `window.zikzak_inappwebview.callHandler(handlerName, ...args)`. It serializes the arguments with `JSON.stringify`, mints a unique `_callHandlerID` (via `setTimeout`), posts the message to the native layer, and returns a `Promise` whose `resolve`/`reject` are stashed under `window.zikzak_inappwebview[_callHandlerID]`. The native layer later injects a one-liner that resolves or rejects that promise and deletes the entry.

On iOS the post goes through `window.webkit.messageHandlers['callHandler'].postMessage(...)` with a `_windowId` field so that `window.open`-spawned child webviews (which share the opener's `userContentController`) route their messages to the correct owning webview. On Android the post goes through `window.zikzak_inappwebview._callHandler(...)` (the `@JavascriptInterface` method on `JavaScriptBridgeInterface`), and a second branch handles cross-origin iframes by forwarding to `window.top.zikzak_inappwebview`.

Sources: [JavaScriptBridgeJS.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/PluginScriptsJS/JavaScriptBridgeJS.swift#L21-L34), [JavaScriptBridgeJS.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/plugin_scripts_js/JavaScriptBridgeJS.java#L217-L242)

### The Native Interception and the Promise Resolution

When the native layer receives a `callHandler` message, it decodes the `handlerName` and `args`, invokes the Dart callback through the channel delegate's `onCallJsHandler`, and uses the callback's return value to either resolve or reject the JS promise. The resolution is performed by evaluating a small snippet of JavaScript that looks up `window.zikzak_inappwebview[_callHandlerID]` and calls `.resolve(json)` or `.reject(new Error(...))`, then deletes the entry.

On iOS, `InAppWebView.swift` intercepts the message in its `userContentController` delegate: it first checks for internal handler names (`onPrintRequest`, `PasskeyBridge`), then builds a `CallJsHandlerCallback` whose `defaultBehaviour` resolves the promise and whose `error` callback rejects it with a properly JSON-escaped error message. On Android, `JavaScriptBridgeInterface._callHandler` is the `@JavascriptInterface` entry point: it dispatches to the channel delegate's `onCallJsHandler` and resolves/rejects via `evaluateJavascript` (or `loadUrl("javascript:...")` on pre-KitKat devices). The Dart side's `_javaScriptHandlersMap` lookup and `jsonEncode` of the callback result happens in the platform controller's method-call handler.

Sources: [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L4069-L4124), [JavaScriptBridgeInterface.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/JavaScriptBridgeInterface.java#L46-L168), [in_app_webview_controller.dart (iOS)](zikzak_inappwebview_ios/lib/src/in_app_webview/in_app_webview_controller.dart#L1294-L1340), [in_app_webview_controller.dart (Android)](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview_controller.dart#L1423-L1434)

### The Forbidden Names Guard

A fixed set of handler names is reserved for internal bridge traffic and cannot be registered via `addJavaScriptHandler`. On iOS and macOS this is enforced with an `assert` against `_JAVASCRIPT_HANDLER_FORBIDDEN_NAMES`; on Android the same list is checked at registration time. The forbidden names include `onLoadResource`, `shouldInterceptAjaxRequest`, `onAjaxReadyStateChange`, `onAjaxProgress`, `shouldInterceptFetchRequest`, `onPrintRequest`, `onWindowFocus`, `onWindowBlur`, `callAsyncJavaScript`, and `evaluateJavaScriptWithContentWorld`.

Sources: [in_app_webview_controller.dart (iOS)](zikzak_inappwebview_ios/lib/src/in_app_webview/in_app_webview_controller.dart#L47-L58), [in_app_webview_controller.dart (macOS)](zikzak_inappwebview_macos/lib/src/in_app_webview/in_app_webview_controller.dart#L11-L20), [in_app_webview_controller.dart (Android)](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview_controller.dart#L1935-L1943)

### The Renamed Bridge Global (Migration Note)

This fork renamed the injected bridge global from `window.flutter_inappwebview` (upstream) to `window.zikzak_inappwebview`. The `flutterInAppWebViewPlatformReady` event name is unchanged and still fires once the bridge is ready. Calls against the old name throw a `TypeError` because `window.flutter_inappwebview` is undefined. The same rename applies to the `JAVASCRIPT_BRIDGE_NAME` constant in the native sources and the `@JavascriptInterface` object name registered with `addJavascriptInterface`.

Sources: [platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L781-L790), [JavaScriptBridgeJS.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/plugin_scripts_js/JavaScriptBridgeJS.java#L7-L7), [JavaScriptBridgeJS.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/PluginScriptsJS/JavaScriptBridgeJS.swift#L10-L10), [docs-js-bridge-global-rename/issue.md](.specify/bugs/docs-js-bridge-global-rename/issue.md#L20-L34)

## User Scripts

### The Entity and Its Fields

A `UserScript` carries a `source` string, an `injectionTime` (`AT_DOCUMENT_START` or `AT_DOCUMENT_END`), an optional `groupName` (for bulk removal), a `contentWorld` (defaulting to the page world), `forMainFrameOnly` (default `true`), and `allowedOriginRules` (defaulting to `{'*'}`). The class is generated by Zorphy with full `==`/`hashCode`/`toString` support and a `fromMap`/`toJson` pair for wire transfer.

Sources: [user_script.zorphy.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/user_script/user_script.zorphy.dart#L11-L41), [UserScript.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/Types/UserScript.swift#L11-L43), [UserScript.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/types/UserScript.java#L11-L33)

### The Dart Lifecycle

The facade exposes `addUserScript`, `addUserScripts`, `removeUserScript`, `removeUserScripts`, `removeUserScriptsByGroupName`, `removeAllUserScripts`, and `hasUserScript`. All route through `JavaScriptController` to the platform controller. On Android, the platform controller maintains an in-memory `_userScripts` map keyed by injection time so that `removeUserScript` can compute the script's index and pass it to the native `removeUserOnlyScriptAt(index, injectionTime)` call. `hasUserScript` is a pure Dart-side check against that map and does not touch the native layer.

Sources: [in_app_webview_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/in_app_webview_controller.dart#L323-L348), [javascript_controller.dart](zikzak_inappwebview/lib/src/in_app_webview/controllers/javascript_controller.dart#L72-L98), [in_app_webview_controller.dart (Android)](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview_controller.dart#L2326-L2406)

### Native Registration

On Android, user scripts are registered with `WebViewCompat.addDocumentStartJavaScript` (guarded by a `WebViewFeature.DOCUMENT_START_SCRIPT` check) and tracked in a `scriptHandlerMap` keyed by injection time. The native `UserContentController.addUserOnlyScript` wraps the call in a `try/catch (RuntimeException)` because Chromium's browser process may not have finished starting on cold release launches ("Must be started before we block!") — on failure the script is logged and left out of the map so a later add can retry. On iOS, user scripts are added to `configuration.userContentController` as `WKUserScript` instances, and the same `removeAllUserScripts` call clears them on dispose.

Sources: [WebViewChannelDelegate.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/WebViewChannelDelegate.java#L532-L562), [UserContentController.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/types/UserContentController.java#L211-L240), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L1658-L1680)

### Plugin Scripts vs. User Scripts

The bridge itself is injected as a **plugin script** (a `PluginScript` with `requiredInAllContentWorlds: true`), not a user script. Plugin scripts are always registered at document start, run in every content world, and are removed only on dispose — they carry the bridge, the promise polyfill, the console-log interceptor, and the fetch/Ajax interceptors. User scripts, by contrast, are registered on demand, scoped to a single content world by default, and individually removable. The distinction matters because `removeAllUserScripts()` clears user scripts but leaves plugin scripts (including the bridge) intact.

Sources: [JavaScriptBridgeJS.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/PluginScriptsJS/JavaScriptBridgeJS.swift#L13-L19), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L790-L862), [UserContentController.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/types/UserContentController.java#L294-L325)

## Web Message Channels and Listeners

### The HTML5 MessageChannel Bridge

A `WebMessageChannel` wraps a native HTML5 `MessageChannel` (two `WebMessagePort` objects). On iOS, `createWebMessageChannel` generates a UUID, instantiates a Swift `WebMessageChannel`, and calls `initJsInstance` which evaluates JavaScript that creates `new MessageChannel()` and stores it under `window.zikzak_inappwebview._webMessageChannels[id]`. On Android, the channel is created via `WebViewCompat.createWebMessageChannel` (or the legacy `WebMessagePort` pair for non-`InAppWebView` implementations), and the JS instance is created the same way.

Sources: [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L4463-L4476), [WebMessageChannel.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/WebMessage/WebMessageChannel.swift#L38-L55), [WebMessageChannel.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/web_message/WebMessageChannel.java#L41-L69)

### Port Messaging

Messages sent on a channel's ports travel back to Dart through a per-channel `MethodChannel` named `wtf.zikzak/zikzak_inappwebview_web_message_channel_<id>`. On Android, `setWebMessageCallbackForInAppWebView` registers a `WebMessagePortCompat.WebMessageCallbackCompat` that forwards each message to Dart via `onMessage`. On iOS, `postWebMessage` evaluates JavaScript that calls `window.postMessage(data, targetOrigin, ports)`, transferring ports by their JS variable names. The Dart-side `AndroidWebMessageChannel._handleMethod` decodes the `onMessage` call and dispatches to the appropriate port's `onMessage` callback.

Sources: [WebMessageChannel.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/webview/web_message/WebMessageChannel.java#L71-L122), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L4478-L4507), [web_message_channel.dart (Android)](zikzak_inappwebview_android/lib/src/web_message/web_message_channel.dart#L101-L119)

### WebMessageListeners and Origin Rules

A `WebMessageListener` injects a named JS object into the page that can receive `postMessage` events from any origin, gated by an `allowedOriginRules` set. On iOS, `initJsInstance` evaluates JavaScript that checks the current origin against the rules (using the `_isOriginAllowed` helper in the injected listener JS) and, if allowed, installs `window[jsObjectName] = new FlutterInAppWebViewWebMessageListener(jsObjectName)`. The listener's `postMessage` method forwards data (string or ArrayBuffer) to Dart through a per-listener method channel. Origin rules support exact matches, wildcard subdomains (`*.example.com`), and IPv6 normalization.

Sources: [WebMessageListener.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/WebMessage/WebMessageListener.swift#L95-L134), [WebMessageListenerJS.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/PluginScriptsJS/WebMessageListenerJS.swift#L10-L115), [in_app_webview_controller.dart (Android)](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview_controller.dart#L2484-L2510)

## callAsyncJavaScript: The Async Evaluation Path

`callAsyncJavaScript` is distinct from `callHandler`: it invokes a JavaScript **function body** with named arguments and awaits its returned `Promise`, returning a `CallAsyncJavaScriptResult` (with `value` and `error` fields). On iOS it delegates to `WKWebView.callAsyncJavaScript` (with a below-iOS-14 fallback that wraps the body in a `CALL_ASYNC_JAVASCRIPT_BELOW_IOS_14_WRAPPER_JS` and uses a `resultUuid` to route the result back). On Android it calls the native `WebView.evaluateJavascript` with a `ValueCallback`. The result is decoded on the Dart side into a `CallAsyncJavaScriptResult` entity.

Sources: [platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L1439-L1483), [call_async_javascript_result.zorphy.dart](zikzak_inappwebview_platform_interface/lib/src/domain/entities/call_async_javascript_result/call_async_javascript_result.zorphy.dart#L11-L20), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L2278-L2379), [in_app_webview_controller.dart (iOS)](zikzak_inappwebview_ios/lib/src/in_app_webview/in_app_webview_controller.dart#L2478-L2495)

## Feature Comparison Across Platforms

| Capability | Android | iOS | macOS | Web |
|---|---|---|---|---|
| `callHandler` round-trip | `addJavascriptInterface` + `JavaScriptBridgeInterface` | `WKScriptMessageHandler` + `callHandler` message | Same as iOS (shared Swift code) | Not implemented (stub) |
| User scripts | `WebViewCompat.addDocumentStartJavaScript` | `WKUserContentController.addUserScript` | Same as iOS | Not implemented (stub) |
| WebMessageChannel | `WebViewCompat.createWebMessageChannel` | `MessageChannel` via JS eval | Same as iOS | Not implemented (stub) |
| WebMessageListener | `addWebMessageListener` via JS eval + port | `FlutterInAppWebViewWebMessageListener` + origin check | Same as iOS | Not implemented (stub) |
| `callAsyncJavaScript` | `WebView.evaluateJavascript` + `ValueCallback` | `WKWebView.callAsyncJavaScript` (with <iOS 14 fallback) | Same as iOS | Not implemented (stub) |

## Disposal and Lifecycle

When a WebView is disposed, the native layer tears down every JavaScript-facing resource: `disposeWebMessageChannels()` closes both ports and deletes the channel's JS instance; each `WebMessageListener` is disposed; `_javaScriptHandlersMap` is cleared; and on iOS, `removeAllPluginScriptMessageHandlers`, `removeScriptMessageHandler`, and `removeAllUserScripts` are called (only for the main-frame webview, not for `window.open` children which share the opener's `userContentController`). On Android, `dispose()` clears the handler map, disposes each web message listener, and clears the listener object-name set.

Sources: [in_app_webview_controller.dart (Android)](zikzak_inappwebview_android/lib/src/in_app_webview/in_app_webview_controller.dart#L2728-L2740), [InAppWebView.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/InAppWebView.swift#L4541-L4617), [WebMessageChannel.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebView/WebMessage/WebMessageChannel.swift#L63-L88)

## Next Steps

- To see how the controller facade is structured and how the domain split routes JavaScript calls, read [InAppWebViewController and the Domain Facade Split (Navigation, JavaScript, Cookies, Settings)](15-inappwebviewcontroller-and-the-domain-facade-split-navigation-javascript-cookies-settings).
- For the widget-level creation params and callbacks that wire these controllers into the widget tree, read [InAppWebView Widget: Creation Params, Callbacks, and Settings](16-inappwebview-widget-creation-params-callbacks-and-settings).
- For the native Swift divergence between iOS and macOS (including the shared `userContentController` logic), read [Apple Platforms in Swift: WKWebView Divergence Between iOS and macOS](22-apple-platforms-in-swift-wkwebview-divergence-between-ios-and-macos).
- For the Android-specific `androidx.webkit` and ProGuard considerations, read [Android Implementation: androidx.webkit, ProGuard, and Edge-to-Edge Insets](23-android-implementation-androidx-webview-proguard-and-edge-to-edge-insets).
- For the Passkey/WebAuthn bridge that shares the `callHandler` channel but never round-trips to Dart, read [Portable Sessions and the WebAuthn/Passkey Bridge](31-portable-sessions-and-the-webauthn-passkey-bridge).