import 'dart:async';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

import '../find_interaction/find_interaction_controller.dart';
import '../pull_to_refresh/pull_to_refresh_controller.dart';
import 'in_app_webview_controller.dart';

/// Object specifying creation parameters for creating a [IOSHeadlessInAppWebView].
///
/// When adding additional fields make sure they can be null or have a default
/// value to avoid breaking changes. See [PlatformHeadlessInAppWebViewCreationParams] for
/// more information.
class IOSHeadlessInAppWebViewCreationParams
    extends PlatformHeadlessInAppWebViewCreationParams {
  /// Creates a new [IOSHeadlessInAppWebViewCreationParams] instance.
  IOSHeadlessInAppWebViewCreationParams({
    super.controllerFromPlatform,
    super.initialSize,
    super.windowId,
    super.onWebViewCreated,
    super.onEvicted,
    super.onLoadStart,
    super.onLoadStop,
    super.onReceivedError,
    super.onReceivedHttpError,
    super.onProgressChanged,
    super.onConsoleMessage,
    super.shouldOverrideUrlLoading,
    super.onLoadResource,
    super.onScrollChanged,
    super.onDownloadStartRequest,
    super.onLoadResourceWithCustomScheme,
    super.onCreateWindow,
    super.onCloseWindow,
    super.onJsAlert,
    super.onJsConfirm,
    super.onJsPrompt,
    super.onReceivedHttpAuthRequest,
    super.onReceivedServerTrustAuthRequest,
    super.onReceivedClientCertRequest,
    super.shouldInterceptAjaxRequest,
    super.onAjaxReadyStateChange,
    super.onAjaxProgress,
    super.shouldInterceptFetchRequest,
    super.onUpdateVisitedHistory,
    super.onPrintRequest,
    super.onLongPressHitTestResult,
    super.onEnterFullscreen,
    super.onExitFullscreen,
    super.onPageCommitVisible,
    super.onTitleChanged,
    super.onWindowFocus,
    super.onWindowBlur,
    super.onOverScrolled,
    super.onZoomScaleChanged,
    super.onSafeBrowsingHit,
    super.onPermissionRequest,
    super.onGeolocationPermissionsShowPrompt,
    super.onGeolocationPermissionsHidePrompt,
    super.shouldInterceptRequest,
    super.onRenderProcessGone,
    super.onRenderProcessResponsive,
    super.onRenderProcessUnresponsive,
    super.onFormResubmission,
    super.onReceivedIcon,
    super.onReceivedTouchIconUrl,
    super.onJsBeforeUnload,
    super.onReceivedLoginRequest,
    super.onPermissionRequestCanceled,
    super.onRequestFocus,
    super.onWebContentProcessDidTerminate,
    super.onDidReceiveServerRedirectForProvisionalNavigation,
    super.onNavigationResponse,
    super.shouldAllowDeprecatedTLS,
    super.onCameraCaptureStateChanged,
    super.onMicrophoneCaptureStateChanged,
    super.onContentSizeChanged,
    super.initialUrlRequest,
    super.initialFile,
    super.initialData,
    super.initialSettings,
    super.contextMenu,
    super.initialUserScripts,
    this.pullToRefreshController,
    this.findInteractionController,
  });

  /// Creates a [IOSHeadlessInAppWebViewCreationParams] instance based on [PlatformHeadlessInAppWebViewCreationParams].
  IOSHeadlessInAppWebViewCreationParams.fromPlatformHeadlessInAppWebViewCreationParams(
    PlatformHeadlessInAppWebViewCreationParams params,
  ) : this(
        controllerFromPlatform: params.controllerFromPlatform,
        initialSize: params.initialSize,
        windowId: params.windowId,
        onWebViewCreated: params.onWebViewCreated,
        onEvicted: params.onEvicted,
        onLoadStart: params.onLoadStart,
        onLoadStop: params.onLoadStop,
        onReceivedError: params.onReceivedError,
        onReceivedHttpError: params.onReceivedHttpError,
        onProgressChanged: params.onProgressChanged,
        onConsoleMessage: params.onConsoleMessage,
        shouldOverrideUrlLoading: params.shouldOverrideUrlLoading,
        onLoadResource: params.onLoadResource,
        onScrollChanged: params.onScrollChanged,
        onDownloadStartRequest: params.onDownloadStartRequest,
        onLoadResourceWithCustomScheme: params.onLoadResourceWithCustomScheme,
        onCreateWindow: params.onCreateWindow,
        onCloseWindow: params.onCloseWindow,
        onJsAlert: params.onJsAlert,
        onJsConfirm: params.onJsConfirm,
        onJsPrompt: params.onJsPrompt,
        onReceivedHttpAuthRequest: params.onReceivedHttpAuthRequest,
        onReceivedServerTrustAuthRequest:
            params.onReceivedServerTrustAuthRequest,
        onReceivedClientCertRequest: params.onReceivedClientCertRequest,
        shouldInterceptAjaxRequest: params.shouldInterceptAjaxRequest,
        onAjaxReadyStateChange: params.onAjaxReadyStateChange,
        onAjaxProgress: params.onAjaxProgress,
        shouldInterceptFetchRequest: params.shouldInterceptFetchRequest,
        onUpdateVisitedHistory: params.onUpdateVisitedHistory,
        onPrintRequest: params.onPrintRequest,
        onLongPressHitTestResult: params.onLongPressHitTestResult,
        onEnterFullscreen: params.onEnterFullscreen,
        onExitFullscreen: params.onExitFullscreen,
        onPageCommitVisible: params.onPageCommitVisible,
        onTitleChanged: params.onTitleChanged,
        onWindowFocus: params.onWindowFocus,
        onWindowBlur: params.onWindowBlur,
        onOverScrolled: params.onOverScrolled,
        onZoomScaleChanged: params.onZoomScaleChanged,
        onSafeBrowsingHit: params.onSafeBrowsingHit,
        onPermissionRequest: params.onPermissionRequest,
        onGeolocationPermissionsShowPrompt:
            params.onGeolocationPermissionsShowPrompt,
        onGeolocationPermissionsHidePrompt:
            params.onGeolocationPermissionsHidePrompt,
        shouldInterceptRequest: params.shouldInterceptRequest,
        onRenderProcessGone: params.onRenderProcessGone,
        onRenderProcessResponsive: params.onRenderProcessResponsive,
        onRenderProcessUnresponsive: params.onRenderProcessUnresponsive,
        onFormResubmission: params.onFormResubmission,
        onReceivedIcon: params.onReceivedIcon,
        onReceivedTouchIconUrl: params.onReceivedTouchIconUrl,
        onJsBeforeUnload: params.onJsBeforeUnload,
        onReceivedLoginRequest: params.onReceivedLoginRequest,
        onPermissionRequestCanceled: params.onPermissionRequestCanceled,
        onRequestFocus: params.onRequestFocus,
        onWebContentProcessDidTerminate: params.onWebContentProcessDidTerminate,
        onDidReceiveServerRedirectForProvisionalNavigation:
            params.onDidReceiveServerRedirectForProvisionalNavigation,
        onNavigationResponse: params.onNavigationResponse,
        shouldAllowDeprecatedTLS: params.shouldAllowDeprecatedTLS,
        onCameraCaptureStateChanged: params.onCameraCaptureStateChanged,
        onMicrophoneCaptureStateChanged: params.onMicrophoneCaptureStateChanged,
        onContentSizeChanged: params.onContentSizeChanged,
        initialUrlRequest: params.initialUrlRequest,
        initialFile: params.initialFile,
        initialData: params.initialData,
        initialSettings: params.initialSettings,
        contextMenu: params.contextMenu,
        initialUserScripts: params.initialUserScripts,
        pullToRefreshController:
            params.pullToRefreshController as IOSPullToRefreshController?,
        findInteractionController:
            params.findInteractionController as IOSFindInteractionController?,
      );

  @override
  final IOSFindInteractionController? findInteractionController;

  @override
  final IOSPullToRefreshController? pullToRefreshController;
}

///{@macro zikzak_inappwebview_platform_interface.PlatformHeadlessInAppWebView}
class IOSHeadlessInAppWebView extends PlatformHeadlessInAppWebView
    with ChannelController {
  @override
  late final String id;

  bool _started = false;
  bool _running = false;

  /// Tracks whether [dispose] has been called.
  ///
  /// Kept separate from [_running] so that a [dispose] call issued while
  /// [run] is still in flight is not silently ignored.
  bool _disposed = false;

  /// Completes when an in-flight [run] finishes, including the deferred
  /// native teardown it performs when [dispose] was called mid-startup.
  ///
  /// [dispose] waits on this so that `await dispose()` only returns once
  /// the native side has been fully released. `null` when no [run] is in
  /// flight.
  Completer<void>? _runCompleter;

  static const MethodChannel _sharedChannel = const MethodChannel(
    'wtf.zikzak/flutter_headless_inappwebview',
  );

  static Future<void> setMaxLiveWebViews(int value) => _sharedChannel
      .invokeMethod<void>('setMaxLiveWebViews', {'maxLiveWebViews': value});

  IOSInAppWebViewController? _webViewController;

  /// Constructs a [IOSHeadlessInAppWebView].
  IOSHeadlessInAppWebView(PlatformHeadlessInAppWebViewCreationParams params)
    : super.implementation(
        params is IOSHeadlessInAppWebViewCreationParams
            ? params
            : IOSHeadlessInAppWebViewCreationParams.fromPlatformHeadlessInAppWebViewCreationParams(
                params,
              ),
      ) {
    id = IdGenerator.generate();
  }

  @override
  IOSInAppWebViewController? get webViewController => _webViewController;

  dynamic _controllerFromPlatform;

  IOSHeadlessInAppWebViewCreationParams get _iosParams =>
      params as IOSHeadlessInAppWebViewCreationParams;

  _init() {
    _webViewController = IOSInAppWebViewController(
      IOSInAppWebViewControllerCreationParams(id: id, webviewParams: params),
    );
    _controllerFromPlatform =
        params.controllerFromPlatform?.call(_webViewController!) ??
        _webViewController!;
    _iosParams.pullToRefreshController?.init(id);
    _iosParams.findInteractionController?.init(id);
    channel = MethodChannel('wtf.zikzak/flutter_headless_inappwebview_$id');
    handler = _handleMethod;
    initMethodCallHandler();
  }

  Future<dynamic> _handleMethod(MethodCall call) async {
    switch (call.method) {
      case "onWebViewCreated":
        if (params.onWebViewCreated != null && _webViewController != null) {
          params.onWebViewCreated!(_controllerFromPlatform);
        }
        break;
      case "onEvicted":
        // The native manager recycled this instance to stay under the
        // live-instance cap (issue #371). Settle the Dart side here so a
        // later setSize/getSize/run targets a dead channel with no handler.
        _handleNativeEviction();
        break;
      default:
        throw UnimplementedError("Unimplemented ${call.method} method");
    }
    return null;
  }

  /// Settles the Dart side after the native manager evicted this instance.
  ///
  /// Mirrors the teardown a normal [dispose] performs (minus the shared
  /// `dispose` round-trip, which the native manager already did) so the
  /// instance stops advertising itself as live: `_disposed` short-circuits a
  /// later [dispose], `_running` guards [setSize]/[getSize], and the
  /// controller/auxiliary controllers are released.
  void _handleNativeEviction() {
    if (_disposed) {
      return;
    }
    _disposed = true;
    _started = false;
    _running = false;
    disposeChannel();
    try {
      _webViewController?.dispose();
    } catch (_) {
      // Ignore controller teardown failures.
    }
    _webViewController = null;
    _controllerFromPlatform = null;
    try {
      _iosParams.pullToRefreshController?.dispose();
      _iosParams.findInteractionController?.dispose();
    } catch (_) {
      // Ignore auxiliary controller teardown failures.
    }
    params.onEvicted?.call();
  }

  Future<void> run() async {
    if (_started || _disposed) {
      return;
    }
    _started = true;
    _init();

    var initialSettings = params.initialSettings ?? InAppWebViewSettings.fromTrusted();
    initialSettings = _inferInitialSettings(initialSettings);

    Map<String, dynamic> settingsMap =
        (params.initialSettings != null ? initialSettings.toJson() : null) ??
        initialSettings.toJson();

    Map<String, dynamic> pullToRefreshSettings =
        _iosParams.pullToRefreshController?.settings?.toJson() ??
        PullToRefreshSettings.fromTrusted(enabled: false).toJson();

    Map<String, dynamic> findInteractionSettings =
        _iosParams.findInteractionController?.onFindResultReceived != null
        ? {}
        : {};

    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('id', () => id);
    args.putIfAbsent(
      'params',
      () => <String, dynamic>{
        'initialUrlRequest': params.initialUrlRequest?.toJson(),
        'initialFile': params.initialFile,
        'initialData': params.initialData?.toJson(),
        'initialSettings': settingsMap,
        'contextMenu': params.contextMenu?.toJson() ?? {},
        'windowId': params.windowId,
        'initialUserScripts':
            params.initialUserScripts?.map((e) => e.toJson()).toList() ?? [],
        'pullToRefreshSettings': pullToRefreshSettings,
        'findInteractionSettings': findInteractionSettings,
        'initialSize': params.initialSize.toJson(),
      },
    );
    final runCompleter = Completer<void>();
    _runCompleter = runCompleter;
    try {
      await _sharedChannel.invokeMethod('run', args);
      _running = true;
      if (_disposed) {
        // dispose() was called while the native WebView was still starting:
        // tear it down now that the native side exists.
        await _disposeNative();
      }
    } finally {
      // Unblock a dispose() call waiting for this in-flight run().
      runCompleter.complete();
      if (identical(_runCompleter, runCompleter)) {
        _runCompleter = null;
      }
    }
  }

  InAppWebViewSettings _inferInitialSettings(InAppWebViewSettings settings) {
    var inferred = settings;
    if (params.shouldOverrideUrlLoading != null &&
        settings.useShouldOverrideUrlLoading == null) {
      inferred = inferred.copyWith(useShouldOverrideUrlLoading: true);
    }
    if (params.onLoadResource != null && settings.useOnLoadResource == null) {
      inferred = inferred.copyWith(useOnLoadResource: true);
    }
    if (params.onDownloadStartRequest != null &&
        settings.useOnDownloadStart == null) {
      inferred = inferred.copyWith(useOnDownloadStart: true);
    }
    if (params.shouldInterceptAjaxRequest != null &&
        settings.useShouldInterceptAjaxRequest == null) {
      inferred = inferred.copyWith(useShouldInterceptAjaxRequest: true);
    }
    if (params.shouldInterceptFetchRequest != null &&
        settings.useShouldInterceptFetchRequest == null) {
      inferred = inferred.copyWith(useShouldInterceptFetchRequest: true);
    }
    if (params.shouldInterceptRequest != null &&
        settings.useShouldInterceptRequest == null) {
      inferred = inferred.copyWith(useShouldInterceptRequest: true);
    }
    if (params.onRenderProcessGone != null &&
        settings.useOnRenderProcessGone == null) {
      inferred = inferred.copyWith(useOnRenderProcessGone: true);
    }
    if (params.onNavigationResponse != null &&
        settings.useOnNavigationResponse == null) {
      inferred = inferred.copyWith(useOnNavigationResponse: true);
    }
    return inferred;
  }

  @override
  bool isRunning() {
    return _running;
  }

  @override
  Future<void> setSize(Size size) async {
    if (!_running) {
      return;
    }

    Map<String, dynamic> args = <String, dynamic>{};
    args.putIfAbsent('size', () => size.toJson());
    await channel?.invokeMethod('setSize', args);
  }

  @override
  Future<Size?> getSize() async {
    if (!_running) {
      return null;
    }

    Map<String, dynamic> args = <String, dynamic>{};
    Map<String, dynamic> sizeMap = (await channel?.invokeMethod(
      'getSize',
      args,
    ))?.cast<String, dynamic>();
    return MapSize.fromMap(sizeMap);
  }

  @override
  Future<void> dispose({bool isKeepAlive = false}) async {
    if (_disposed) {
      return;
    }
    _disposed = true;
    if (!_running) {
      // run() has not completed yet (or was never called). If it is still
      // in flight, wait for it: run() performs the native cleanup itself
      // once the native side is up. Otherwise there is nothing to release.
      await _runCompleter?.future;
      return;
    }
    await _disposeNative();
  }

  Future<void> _disposeNative() async {
    // The shared manager channel is the ONE dispose path (issue #371 R1): the
    // native manager routes `dispose` on the id carried in the arguments, so
    // the per-instance channel is not needed — and was not routable on iOS.
    //
    // Each teardown step stays isolated so a single failure cannot leave the
    // rest undisposed, but a native dispose that failed is recorded and logged
    // instead of vanishing (spec 013 keeps dispose non-throwing, R6 keeps the
    // outcome inspectable through [lastDisposeError]).
    try {
      await _sharedChannel.invokeMethod('dispose', <String, dynamic>{'id': id});
      _lastDisposeError = null;
    } catch (error) {
      _lastDisposeError = error;
      debugPrint(
        '[zikzak_inappwebview] $runtimeType($id) native dispose failed: $error',
      );
    }
    disposeChannel();
    _started = false;
    _running = false;
    try {
      _webViewController?.dispose();
    } catch (_) {
      // Ignore controller teardown failures.
    }
    _webViewController = null;
    _controllerFromPlatform = null;
    try {
      _iosParams.pullToRefreshController?.dispose();
      _iosParams.findInteractionController?.dispose();
    } catch (_) {
      // Ignore auxiliary controller teardown failures.
    }
  }

  /// The failure the last [dispose] hit, or `null` when it succeeded.
  ///
  /// Disposal never throws (spec 013 FR-004), so this is how a caller inspects
  /// whether the native WebView was actually released (issue #371 R6).
  Object? _lastDisposeError;

  @override
  Object? get lastDisposeError => _lastDisposeError;
}

extension InternalHeadlessInAppWebView on IOSHeadlessInAppWebView {
  Future<void> internalDispose() async {
    _started = false;
    _running = false;
  }
}
