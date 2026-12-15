import 'dart:collection';
import 'dart:convert';
import 'dart:core';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

import '../print_job/print_job_controller.dart';

final _JAVASCRIPT_HANDLER_FORBIDDEN_NAMES = UnmodifiableListView<String>([
  "onLoadResource",
  "shouldInterceptAjaxRequest",
  "onAjaxReadyStateChange",
  "onAjaxProgress",
  "shouldInterceptFetchRequest",
  "onPrintRequest",
  "onWindowFocus",
  "onWindowBlur",
  "callAsyncJavaScript",
  "evaluateJavaScriptWithContentWorld",
]);

class MacOSInAppWebViewController extends PlatformInAppWebViewController {
  /// Mutable override for the context menu set via [setContextMenu].
  ///
  /// The construction-time [PlatformWebViewCreationParams.contextMenu] is
  /// `final`, so without this override, calling `setContextMenu(newMenu)`
  /// would update the native side but leave Dart-side event routing stuck on
  /// the old menu. Event handlers prefer this field, falling back to
  /// `webviewParams?.contextMenu` (mirroring the iOS port's fallback to
  /// `_inAppBrowser!.contextMenu`).
  ContextMenu? _contextMenu;

  /// Whether `setContextMenu` has been called at least once.
  ///
  /// Without this flag, an explicit `setContextMenu(null)` could not clear
  /// a construction-time `webviewParams.contextMenu`: the event handlers
  /// fell back to `webviewParams?.contextMenu` whenever `_contextMenu` was
  /// null, so the original menu kept receiving lifecycle callbacks forever.
  /// When true, the event handlers prefer `_contextMenu` (even if null)
  /// and skip the construction-time fallback.
  bool _contextMenuSet = false;

  MacOSInAppWebViewController(
    PlatformInAppWebViewControllerCreationParams params,
  ) : super.implementation(params) {
    _channel = MethodChannel('dev.zuzu/zikzak_inappwebview_${params.id}');
    _channel.setMethodCallHandler((call) async {
      try {
        return await handleMethod(call);
      } on Error catch (e) {
        print(e);
        print(e.stackTrace);
      }
    });
  }

  MacOSInAppWebViewController.fromInAppBrowser(
    PlatformInAppWebViewControllerCreationParams params,
    MethodChannel channel,
  ) : super.implementation(params) {
    _channel = channel;
  }

  MacOSInAppWebViewController.static()
    : super.implementation(
        PlatformInAppWebViewControllerCreationParams(id: 'static'),
      );

  late MethodChannel _channel;
  Map<String, JavaScriptHandlerCallback> _javaScriptHandlersMap =
      HashMap<String, JavaScriptHandlerCallback>();
  // Issue #416 review fix: attributes registered by id so the native
  // onInjectedScriptLoaded/onInjectedScriptError bridge calls (emitted by
  // InAppWebView.swift when scriptHtmlTagAttributes.id is set) can be routed
  // back to the caller's onLoad/onError — mirroring the iOS controller.
  final Map<String, ScriptHtmlTagAttributes> _injectedScriptsFromURL = {};

  /// The scripts added through [addUserScript] / [addUserScripts], grouped by
  /// injection time — the same bookkeeping the iOS port keeps, and the one the
  /// native side mirrors in `InAppWebView.userOnlyScripts`.
  ///
  /// The tracker is what makes a repeated `addUserScript` a no-op and gives
  /// [removeUserScript] the index the native `removeUserScript` case expects.
  Map<UserScriptInjectionTime, List<UserScript>> _userScripts = {
    UserScriptInjectionTime.AT_DOCUMENT_START: <UserScript>[],
    UserScriptInjectionTime.AT_DOCUMENT_END: <UserScript>[],
  };

  Future<dynamic> handleMethod(MethodCall call) async {
    final controller = params.webviewParams?.controllerFromPlatform != null
        ? params.webviewParams!.controllerFromPlatform!(this)
        : this;

    switch (call.method) {
      case 'onLoadStart':
        if (params.webviewParams?.onLoadStart != null) {
          String? url = call.arguments['url'];
          params.webviewParams!.onLoadStart!(
            controller,
            url != null ? WebUri(url) : null,
          );
        }
        break;
      case 'onLoadStop':
        if (params.webviewParams?.onLoadStop != null) {
          String? url = call.arguments['url'];
          params.webviewParams!.onLoadStop!(
            controller,
            url != null ? WebUri(url) : null,
          );
        }
        break;
      case 'onPageCommitVisible':
        if (params.webviewParams?.onPageCommitVisible != null) {
          String? url = call.arguments['url'];
          params.webviewParams!.onPageCommitVisible!(
            controller,
            url != null ? WebUri(url) : null,
          );
        }
        break;
      case 'onDidReceiveServerRedirectForProvisionalNavigation':
        if (params
                .webviewParams
                ?.onDidReceiveServerRedirectForProvisionalNavigation !=
            null) {
          params
              .webviewParams!
              .onDidReceiveServerRedirectForProvisionalNavigation!(controller);
        }
        break;
      case 'onReceivedError':
        if (params.webviewParams?.onReceivedError != null) {
          String? url = call.arguments['url'];
          int code = call.arguments['code'];
          String message = call.arguments['message'];

          params.webviewParams!.onReceivedError!(
            controller,
            WebResourceRequest.fromTrusted(
                urlWire: (url != null ? WebUri(url) : WebUri('')).toString()),
            WebResourceError.fromTrusted(
              typeWire: WebResourceErrorType.values.firstWhere(
                (t) => t.name == code,
                orElse: () => WebResourceErrorType.UNKNOWN,
              ),
              description: message,
            ),
          );
        }
        break;
      case 'onProgressChanged':
        if (params.webviewParams?.onProgressChanged != null) {
          int progress = call.arguments['progress'];
          params.webviewParams!.onProgressChanged!(controller, progress);
        }
        break;
      case 'onUpdateVisitedHistory':
        if (params.webviewParams?.onUpdateVisitedHistory != null) {
          String? url = call.arguments['url'];
          bool? isReload = call.arguments['isReload'];
          params.webviewParams!.onUpdateVisitedHistory!(
            controller,
            url != null ? WebUri(url) : null,
            isReload,
          );
        }
        break;
      case 'onTitleChanged':
        if (params.webviewParams?.onTitleChanged != null) {
          String? title = call.arguments['title'];
          params.webviewParams!.onTitleChanged!(controller, title);
        }
        break;
      case 'shouldOverrideUrlLoading':
        if (params.webviewParams?.shouldOverrideUrlLoading != null) {
          Map<String, dynamic> arguments = call.arguments
              .cast<String, dynamic>();
          var navigationAction = NavigationAction.fromJson(
            arguments['navigationAction'].cast<String, dynamic>(),
          ).getOrThrow();
          var policy = await params.webviewParams!.shouldOverrideUrlLoading!(
            controller,
            navigationAction,
          );
          return policy?.index ?? NavigationActionPolicy.CANCEL.index;
        }
        return NavigationActionPolicy.ALLOW.index;
      case 'onCreateWindow':
        if (params.webviewParams?.onCreateWindow != null) {
          Map<String, dynamic> arguments = call.arguments
              .cast<String, dynamic>();
          final createWindowAction = CreateWindowAction.fromJson(arguments).getOrThrow();
          return await params.webviewParams!.onCreateWindow!(
            controller,
            createWindowAction,
          );
        }
        break;
      case 'onCloseWindow':
        if (params.webviewParams?.onCloseWindow != null) {
          params.webviewParams!.onCloseWindow!(controller);
        }
        break;
      case 'onConsoleMessage':
        if (params.webviewParams?.onConsoleMessage != null) {
          var map =
              (call.arguments as Map<dynamic, dynamic>?)
                  ?.cast<String, dynamic>() ??
              {};
          var consoleMessage = ConsoleMessage.fromTrusted(
            messageWire: map['message'] as String? ?? '',
            messageLevelWire: ConsoleMessageLevel.values.firstWhere(
              (level) => level.index == map['messageLevel'],
              orElse: () => ConsoleMessageLevel.LOG,
            ).index,
          );
          params.webviewParams!.onConsoleMessage!(controller, consoleMessage);
        }
        break;
      case 'onReceivedHttpError':
        if (params.webviewParams?.onReceivedHttpError != null) {
          String? url = call.arguments['request']['url'];
          var request = WebResourceRequest.fromTrusted(
            urlWire: (url != null ? WebUri(url) : WebUri('')).toString(),
          );
          var errorResponse = WebResourceResponse.fromJson(
            call.arguments['errorResponse'].cast<String, dynamic>(),
          ).getOrThrow();
          params.webviewParams!.onReceivedHttpError!(
            controller,
            request,
            errorResponse,
          );
        }
        break;
      case 'onWebContentProcessDidTerminate':
        if (params.webviewParams?.onWebContentProcessDidTerminate != null) {
          params.webviewParams!.onWebContentProcessDidTerminate!(controller);
        }
        break;
      case 'onDownloadStartRequest':
        if (params.webviewParams?.onDownloadStartRequest != null) {
          // Native counterpart ships with issue #339 (iOS parity): the macOS
          // Swift sources previously had no download chain, so this event
          // could never arrive. Drop a malformed payload instead of letting
          // it throw out of the decoder: a non-map payload fails the cast, a
          // missing or non-String url fails the entity's required url, and an
          // empty-string url would fire the callback with an empty WebUri.
          if (call.arguments case final Map<dynamic, dynamic> raw
              when raw['url'] is String && (raw['url'] as String).isNotEmpty) {
            DownloadStartRequest? downloadStartRequest;
            try {
              downloadStartRequest = DownloadStartRequest.fromJson(
                raw.cast<String, dynamic>(),
              ).getOrThrow();
            } on Object catch (_) {
              // A url-shaped payload can still carry a type-mismatched sibling
              // field (a String `contentLength`, a non-String
              // `suggestedFilename`). The checked decoder rethrows that as a
              // `CheckedFromJsonException`, which is an `Exception` rather than
              // an `Error` — so the `on Error` wrapper in the constructor does
              // not catch it and it escapes the channel handler entirely.
              // Catch it around the decode only; the callback stays outside the
              // try so a listener bug still surfaces.
            }
            if (downloadStartRequest == null) {
              break;
            }
            params.webviewParams!.onDownloadStartRequest!(
              controller,
              downloadStartRequest,
            );
          }
        }
        break;
      case 'onJsAlert':
        if (params.webviewParams?.onJsAlert != null) {
          Map<String, dynamic> arguments = call.arguments
              .cast<String, dynamic>();
          var request = JsAlertRequest.fromJson(arguments).getOrThrow();
          var response = await params.webviewParams!.onJsAlert!(
            controller,
            request,
          );
          return response?.toJson();
        }
        return null;
      case 'onJsConfirm':
        if (params.webviewParams?.onJsConfirm != null) {
          Map<String, dynamic> arguments = call.arguments
              .cast<String, dynamic>();
          var request = JsConfirmRequest.fromJson(arguments).getOrThrow();
          var response = await params.webviewParams!.onJsConfirm!(
            controller,
            request,
          );
          return response?.toJson();
        }
        return null;
      case 'onJsPrompt':
        if (params.webviewParams?.onJsPrompt != null) {
          Map<String, dynamic> arguments = call.arguments
              .cast<String, dynamic>();
          var request = JsPromptRequest.fromJson(arguments).getOrThrow();
          var response = await params.webviewParams!.onJsPrompt!(
            controller,
            request,
          );
          return response?.toJson();
        }
        return null;
      case 'callHandler':
        var map =
            (call.arguments as Map<dynamic, dynamic>?)
                ?.cast<String, dynamic>() ??
            {};
        String handlerName = map['handlerName'] as String? ?? '';
        String argsJson = map['args'] as String? ?? '[]';
        List<dynamic> args = <dynamic>[];
        try {
          args = jsonDecode(argsJson) as List<dynamic>;
        } catch (_) {}
        // Issue #416 review fix: route the injected-script lifecycle bridge
        // calls to the registered attributes before any user handler lookup
        // (they must never leak into _javaScriptHandlersMap).
        if (handlerName == 'onInjectedScriptLoaded' ||
            handlerName == 'onInjectedScriptError') {
          final id = args.isNotEmpty ? args[0] as String : '';
          final attributes = _injectedScriptsFromURL[id];
          if (handlerName == 'onInjectedScriptLoaded') {
            final onLoadCallback = attributes?.onLoad;
            if (onLoadCallback != null) onLoadCallback();
          } else {
            final onErrorCallback = attributes?.onError;
            if (onErrorCallback != null) onErrorCallback();
          }
          return null;
        }
        if (_javaScriptHandlersMap.containsKey(handlerName)) {
          try {
            return jsonEncode(await _javaScriptHandlersMap[handlerName]!(args));
          } catch (error, stacktrace) {
            debugPrint(error.toString() + '\n' + stacktrace.toString());
            throw Exception(error.toString().replaceFirst('Exception: ', ''));
          }
        }
        break;
      case 'onCreateContextMenu':
        ContextMenu? contextMenu = _contextMenuSet
            ? _contextMenu
            : webviewParams?.contextMenu;
        if (contextMenu != null && contextMenu.onCreateContextMenu != null) {
          Map<String, dynamic> arguments =
              (call.arguments as Map<dynamic, dynamic>).cast<String, dynamic>();
          InAppWebViewHitTestResult hitTestResult =
              InAppWebViewHitTestResult.fromJson(arguments).getOrThrow();
          contextMenu.onCreateContextMenu!(hitTestResult);
        }
        break;
      case 'onHideContextMenu':
        ContextMenu? contextMenu = _contextMenuSet
            ? _contextMenu
            : webviewParams?.contextMenu;
        if (contextMenu != null && contextMenu.onHideContextMenu != null) {
          contextMenu.onHideContextMenu!();
        }
        break;
      case 'onContextMenuActionItemClicked':
        ContextMenu? contextMenu = _contextMenuSet
            ? _contextMenu
            : webviewParams?.contextMenu;
        if (contextMenu != null) {
          dynamic id = call.arguments['id'];
          String title = call.arguments['title'];
          ContextMenuItem menuItemClicked = ContextMenuItem(
            id: id,
            title: title,
            action: null,
          );
          for (var menuItem in contextMenu.menuItems) {
            if (menuItem.id == id) {
              menuItemClicked = menuItem;
              if (menuItem.action != null) {
                menuItem.action!();
              }
              break;
            }
          }
          if (contextMenu.onContextMenuActionItemClicked != null) {
            contextMenu.onContextMenuActionItemClicked!(menuItemClicked);
          }
        }
        break;

      case 'onReceivedHttpAuthRequest':
        if (params.webviewParams?.onReceivedHttpAuthRequest != null) {
          Map<String, dynamic> arguments = call.arguments
              .cast<String, dynamic>();
          HttpAuthenticationChallenge challenge =
              HttpAuthenticationChallenge.fromJson(arguments)!;
          return (await params.webviewParams!.onReceivedHttpAuthRequest!(
            controller,
            challenge,
          ))?.toJson();
        }
        break;
      case 'onReceivedServerTrustAuthRequest':
        if (params.webviewParams?.onReceivedServerTrustAuthRequest != null) {
          Map<String, dynamic> arguments = call.arguments
              .cast<String, dynamic>();
          ServerTrustChallenge challenge = ServerTrustChallenge.fromJson(
            arguments,
          )!;
          return (await params.webviewParams!.onReceivedServerTrustAuthRequest!(
            controller,
            challenge,
          ))?.toJson();
        }
        break;
      case 'onReceivedClientCertRequest':
        if (params.webviewParams?.onReceivedClientCertRequest != null) {
          Map<String, dynamic> arguments = call.arguments
              .cast<String, dynamic>();
          ClientCertChallenge challenge = ClientCertChallenge.fromJson(
            arguments,
          )!;
          return (await params.webviewParams!.onReceivedClientCertRequest!(
            controller,
            challenge,
          ))?.toJson();
        }
        break;
      case 'onScrollChanged':
        if (params.webviewParams?.onScrollChanged != null) {
          params.webviewParams!.onScrollChanged!(
            controller,
            call.arguments['x'] as int? ?? 0,
            call.arguments['y'] as int? ?? 0,
          );
        }
        break;
      case 'onNotificationTap':
        if (params.webviewParams?.onNotificationTap != null) {
          final tap = NotificationTap.fromMap(
            (call.arguments as Map?)?.cast<String, dynamic>(),
          );
          if (tap != null) {
            params.webviewParams!.onNotificationTap!(controller, tap);
          }
        }
        break;
      case 'onContentSizeChanged':
        if (params.webviewParams?.onContentSizeChanged != null) {
          final old = call.arguments['oldContentSize'] as Map? ?? {};
          final neu = call.arguments['newContentSize'] as Map? ?? {};
          params.webviewParams!.onContentSizeChanged!(
            controller,
            Size(
              (old['width'] as num? ?? 0).toDouble(),
              (old['height'] as num? ?? 0).toDouble(),
            ),
            Size(
              (neu['width'] as num? ?? 0).toDouble(),
              (neu['height'] as num? ?? 0).toDouble(),
            ),
          );
        }
        break;
      case 'onOverScrolled':
        if (params.webviewParams?.onOverScrolled != null) {
          params.webviewParams!.onOverScrolled!(
            controller,
            call.arguments['x'] as int? ?? 0,
            call.arguments['y'] as int? ?? 0,
            call.arguments['clampedX'] as bool? ?? false,
            call.arguments['clampedY'] as bool? ?? false,
          );
        }
        break;
      default:
        throw UnimplementedError("Unimplemented ${call.method} method");
    }
  }

  @override
  void addJavaScriptHandler({
    required String handlerName,
    required JavaScriptHandlerCallback callback,
  }) {
    assert(
      !_JAVASCRIPT_HANDLER_FORBIDDEN_NAMES.contains(handlerName),
      '"$handlerName" is a forbidden name!',
    );
    _javaScriptHandlersMap[handlerName] = callback;
  }

  @override
  JavaScriptHandlerCallback? removeJavaScriptHandler({
    required String handlerName,
  }) {
    return _javaScriptHandlersMap.remove(handlerName);
  }

  @override
  bool hasJavaScriptHandler({required String handlerName}) {
    return _javaScriptHandlersMap.containsKey(handlerName);
  }

  @override
  Future<WebUri?> getUrl() async {
    final String? url = await _channel.invokeMethod<String>('getUrl');
    return url != null ? WebUri(url) : null;
  }

  @override
  Future<String?> getTitle() async {
    return await _channel.invokeMethod<String>('getTitle');
  }

  @override
  Future<int?> getProgress() async {
    return await _channel.invokeMethod<int>('getProgress');
  }

  @override
  Future<void> loadUrl({
    required URLRequest urlRequest,
    WebUri? allowingReadAccessTo,
  }) async {
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('urlRequest', () => urlRequest.toJson());
    args.putIfAbsent(
      'allowingReadAccessTo',
      () => allowingReadAccessTo.toString(),
    );
    await _channel.invokeMethod('loadUrl', args);
  }

  @override
  Future<void> setSettings({required InAppWebViewSettings settings}) async {
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('settings', () => settings.toJson());
    await _channel.invokeMethod('setSettings', args);
  }

  @override
  Future<InAppWebViewSettings?> getSettings() async {
    Map<dynamic, dynamic>? settings = await _channel.invokeMethod(
      'getSettings',
    );
    if (settings != null) {
      return InAppWebViewSettings.fromJson(deepCastMap(settings)).valueOrNull;
    }
    return null;
  }

  @override
  Future<void> loadData({
    required String data,
    String mimeType = "text/html",
    String encoding = "utf8",
    WebUri? baseUrl,
    WebUri? historyUrl,
    WebUri? allowingReadAccessTo,
  }) async {
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('data', () => data);
    args.putIfAbsent('mimeType', () => mimeType);
    args.putIfAbsent('encoding', () => encoding);
    args.putIfAbsent('baseUrl', () => baseUrl?.toString() ?? "about:blank");
    args.putIfAbsent(
      'historyUrl',
      () => historyUrl?.toString() ?? "about:blank",
    );
    args.putIfAbsent(
      'allowingReadAccessTo',
      () => allowingReadAccessTo?.toString(),
    );
    await _channel.invokeMethod('loadData', args);
  }

  @override
  Future<String?> getHtml() async {
    return await _channel.invokeMethod<String>('getHtml');
  }

  @override
  Future<Uint8List?> createPdf({PDFConfiguration? pdfConfiguration}) async {
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('pdfConfiguration', () => pdfConfiguration?.toJson());
    return await _channel.invokeMethod<Uint8List?>('createPdf', args);
  }

  @override
  Future<Uint8List?> takeScreenshot({
    ScreenshotConfiguration? screenshotConfiguration,
  }) async {
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent(
      'screenshotConfiguration',
      () => screenshotConfiguration?.toJson(),
    );
    return await _channel.invokeMethod<Uint8List?>('takeScreenshot', args);
  }

  @override
  Future<void> reload() async {
    await _channel.invokeMethod('reload');
  }

  @override
  Future<void> reloadFromOrigin() async {
    await _channel.invokeMethod('reloadFromOrigin');
  }

  @override
  Future<void> goBack() async {
    await _channel.invokeMethod('goBack');
  }

  @override
  Future<bool> canGoBack() async {
    return await _channel.invokeMethod<bool>('canGoBack') ?? false;
  }

  @override
  Future<void> goForward() async {
    await _channel.invokeMethod('goForward');
  }

  @override
  Future<bool> canGoForward() async {
    return await _channel.invokeMethod<bool>('canGoForward') ?? false;
  }

  @override
  Future<bool> isLoading() async {
    return await _channel.invokeMethod<bool>('isLoading') ?? false;
  }

  @override
  Future<void> stopLoading() async {
    await _channel.invokeMethod('stopLoading');
  }

  @override
  Future<dynamic> evaluateJavascript({
    required String source,
    ContentWorld? contentWorld,
  }) async {
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('source', () => source);
    args.putIfAbsent('contentWorld', () => contentWorld?.toMap());
    return await _channel.invokeMethod('evaluateJavascript', args);
  }

  @override
  Future<CallAsyncJavaScriptResult?> callAsyncJavaScript({
    required String functionBody,
    Map<String, dynamic> arguments = const <String, dynamic>{},
    ContentWorld? contentWorld,
  }) async {
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('functionBody', () => functionBody);
    args.putIfAbsent('arguments', () => arguments);
    args.putIfAbsent('contentWorld', () => contentWorld?.toMap());
    var data = await _channel.invokeMethod('callAsyncJavaScript', args);
    if (data == null) {
      return null;
    }
    return CallAsyncJavaScriptResult.fromTrusted(
      valueWire: data["value"],
      error: data["error"],
    );
  }

  // Issue #416: the inject-* trio. The native handlers already ship
  // (InAppWebView.swift cases "injectCSSCode" ~1325, "injectCSSFileFromUrl"
  // ~1333, "injectJavascriptFileFromUrl" ~1313 — the exact iOS approach via
  // injectDeferredObject), but the Dart controller never overrode the
  // platform-interface stubs, so every call threw UnimplementedError before
  // reaching the channel. Same failure class as #375/#376 (callAsyncJavaScript)
  // and #397 (reloadFromOrigin). Argument encoding mirrors the iOS/Android
  // controllers byte for byte.
  @override
  Future<void> injectCSSCode({required String source}) async {
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('source', () => source);
    await _channel.invokeMethod('injectCSSCode', args);
  }

  @override
  Future<void> injectCSSFileFromUrl({
    required WebUri urlFile,
    CSSLinkHtmlTagAttributes? cssLinkHtmlTagAttributes,
  }) async {
    assert(urlFile.toString().isNotEmpty);
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('urlFile', () => urlFile.toString());
    args.putIfAbsent(
      'cssLinkHtmlTagAttributes',
      () => cssLinkHtmlTagAttributes?.toJson(),
    );
    await _channel.invokeMethod('injectCSSFileFromUrl', args);
  }

  @override
  Future<void> injectJavascriptFileFromUrl({
    required WebUri urlFile,
    ScriptHtmlTagAttributes? scriptHtmlTagAttributes,
  }) async {
    assert(urlFile.toString().isNotEmpty);
    final id = scriptHtmlTagAttributes?.id;
    if (scriptHtmlTagAttributes != null && id != null) {
      _injectedScriptsFromURL[id] = scriptHtmlTagAttributes;
    }
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('urlFile', () => urlFile.toString());
    args.putIfAbsent(
      'scriptHtmlTagAttributes',
      () => scriptHtmlTagAttributes?.toMap(),
    );
    await _channel.invokeMethod('injectJavascriptFileFromUrl', args);
  }

  // Issue #419: the asset variants, same failure class as #416 — the call
  // died on the platform-interface stub (UnimplementedError) before reaching
  // the channel. Like iOS, they are pure Dart: the asset file is loaded to
  // a string with rootBundle and dispatched through the already-implemented
  // injectCSSCode / evaluateJavascript channel calls (the native Swift side
  // has no inject*FileFromAsset cases of its own).
  @override
  Future<dynamic> injectJavascriptFileFromAsset({
    required String assetFilePath,
  }) async {
    String source = await rootBundle.loadString(assetFilePath);
    return await evaluateJavascript(source: source);
  }

  @override
  Future<void> injectCSSFileFromAsset({required String assetFilePath}) async {
    String source = await rootBundle.loadString(assetFilePath);
    await injectCSSCode(source: source);
  }

  @override
  Future<void> pressKey({
    required String key,
    required int keyCode,
    String characters = '',
  }) async {
    await _channel.invokeMethod('pressKey', <String, dynamic>{
      'key': key,
      'keyCode': keyCode,
      'characters': characters,
    });
  }

  @override
  Future<MacOSPrintJobController?> printCurrentPage({
    PrintJobSettings? settings,
  }) async {
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent("settings", () => settings?.toJson());
    String? jobId = await _channel.invokeMethod<String?>(
      'printCurrentPage',
      args,
    );
    if (jobId != null) {
      return MacOSPrintJobController(
        PlatformPrintJobControllerCreationParams(id: jobId),
      );
    }
    return null;
  }

  @override
  Future<void> addUserScript({required UserScript userScript}) async {
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('userScript', () => userScript.toJson());
    if (!(_userScripts[userScript.injectionTime]?.contains(userScript) ??
        false)) {
      _userScripts[userScript.injectionTime]?.add(userScript);
      await _channel.invokeMethod('addUserScript', args);
    }
  }

  @override
  Future<void> addUserScripts({required List<UserScript> userScripts}) async {
    for (var i = 0; i < userScripts.length; i++) {
      await addUserScript(userScript: userScripts[i]);
    }
  }

  @override
  Future<bool> removeUserScript({required UserScript userScript}) async {
    var index = _userScripts[userScript.injectionTime]?.indexOf(userScript);
    if (index == null || index == -1) {
      return false;
    }

    _userScripts[userScript.injectionTime]?.remove(userScript);
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('userScript', () => userScript.toJson());
    args.putIfAbsent('index', () => index);
    await _channel.invokeMethod('removeUserScript', args);

    return true;
  }

  @override
  Future<void> removeUserScriptsByGroupName({required String groupName}) async {
    for (final injectionTime in UserScriptInjectionTime.values) {
      final userScripts = _userScripts[injectionTime];
      if (userScripts == null) continue;
      userScripts.removeWhere(
        (userScript) => userScript.groupName == groupName,
      );
    }

    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('groupName', () => groupName);
    await _channel.invokeMethod('removeUserScriptsByGroupName', args);
  }

  @override
  Future<void> removeUserScripts({
    required List<UserScript> userScripts,
  }) async {
    for (final userScript in userScripts) {
      await removeUserScript(userScript: userScript);
    }
  }

  @override
  Future<void> removeAllUserScripts() async {
    for (final injectionTime in UserScriptInjectionTime.values) {
      _userScripts[injectionTime]?.clear();
    }

    await _channel.invokeMethod('removeAllUserScripts', <String, dynamic>{});
  }

  @override
  Future<void> setContextMenu(ContextMenu? contextMenu) async {
    // Keep the Dart-side reference in sync so subsequent onCreateContextMenu /
    // onHideContextMenu / onContextMenuActionItemClicked events route to the
    // new menu's callbacks (the construction-time webviewParams.contextMenu
    // is final and cannot be updated).
    _contextMenu = contextMenu;
    // Mark that setContextMenu was explicitly called. Without this, an
    // explicit setContextMenu(null) could not clear a construction-time
    // menu — see _contextMenuSet docs above.
    _contextMenuSet = true;
    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent("contextMenu", () => contextMenu?.toJson());
    await _channel.invokeMethod('setContextMenu', args);
  }

  @override
  void dispose({bool isKeepAlive = false}) {
    if (!isKeepAlive) {
      _channel.setMethodCallHandler(null);
      _javaScriptHandlersMap.clear();
      _injectedScriptsFromURL.clear();
    }
  }
}
