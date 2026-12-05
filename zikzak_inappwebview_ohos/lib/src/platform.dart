import 'dart:async';
import 'dart:convert';

import 'package:flutter/rendering.dart' show PlatformViewHitTestBehavior;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

import 'controller.dart';
import 'cookie_manager.dart';

/// Registers ArkWeb behind the same public factories as the other platforms.
class OhosInAppWebViewPlatform extends InAppWebViewPlatform {
  static void registerWith() {
    InAppWebViewPlatform.instance = OhosInAppWebViewPlatform();
  }

  @override
  PlatformInAppWebViewWidget createPlatformInAppWebViewWidget(
    PlatformInAppWebViewWidgetCreationParams params,
  ) => OhosInAppWebViewWidget(params);

  @override
  PlatformInAppWebViewController createPlatformInAppWebViewController(
    PlatformInAppWebViewControllerCreationParams params,
  ) => OhosInAppWebViewController(params);

  @override
  PlatformInAppWebViewController createPlatformInAppWebViewControllerStatic() =>
      OhosInAppWebViewController(
        const PlatformInAppWebViewControllerCreationParams(id: 'static'),
      );

  @override
  PlatformCookieManager createPlatformCookieManager(
    PlatformCookieManagerCreationParams params,
  ) => OhosCookieManager(params);
}

class OhosInAppWebViewWidget extends PlatformInAppWebViewWidget {
  OhosInAppWebViewWidget(super.params) : super.implementation();

  OhosInAppWebViewController? _controller;

  @override
  T controllerFromPlatform<T>(dynamic platformController) =>
      platformController as T;

  @override
  Widget build(BuildContext context) {
    if (params.headlessWebView != null ||
        params.keepAlive != null ||
        params.windowId != null) {
      throw UnsupportedError(
        'ArkWeb does not support adopting another WebView',
      );
    }
    const viewType = 'wtf.zikzak/arkweb';
    return PlatformViewLink(
      key: params.key,
      viewType: viewType,
      surfaceFactory: (context, controller) => OhosViewSurface(
        controller: controller as OhosViewController,
        gestureRecognizers: params.gestureRecognizers ?? const {},
        hitTestBehavior: PlatformViewHitTestBehavior.opaque,
      ),
      onCreatePlatformView: (view) {
        // ArkWeb needs the native view surface. Texture composition can
        // initialize its Chromium window at 1×1 and fail before attachment.
        return PlatformViewsService.initExpensiveOhosView(
            id: view.id,
            viewType: viewType,
            layoutDirection:
                params.layoutDirection ?? Directionality.of(context),
            creationParamsCodec: const StandardMessageCodec(),
            creationParams: jsonEncode({
              'settings': params.initialSettings?.toJson() ?? {},
              'scripts':
                  params.initialUserScripts
                      ?.map((script) => script.toJson())
                      .toList() ??
                  [],
              'initialUrlRequest': params.initialUrlRequest?.toJson(),
              'initialData': params.initialData?.toJson(),
              'initialFile': params.initialFile,
              'interceptNavigation': params.shouldOverrideUrlLoading != null,
            }),
          )
          ..addOnPlatformViewCreatedListener(view.onPlatformViewCreated)
          ..addOnPlatformViewCreatedListener(_onPlatformViewCreated)
          ..create();
      },
    );
  }

  void _onPlatformViewCreated(int id) {
    final controller = OhosInAppWebViewController(
      PlatformInAppWebViewControllerCreationParams(
        id: id,
        webviewParams: params,
      ),
    );
    _controller = controller;
    params.onWebViewCreated?.call(
      params.controllerFromPlatform?.call(controller) ?? controller,
    );
    if (params.initialUrlRequest != null ||
        params.initialData != null ||
        params.initialFile != null) {
      unawaited(controller.startInitialLoad());
    }
  }

  @override
  void dispose({bool isKeepAlive = false}) {
    _controller?.dispose();
    _controller = null;
  }
}
