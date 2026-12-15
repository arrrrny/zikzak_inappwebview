// Regression test for #505: a getSettings() channel result decodes to
// Map<Object?, Object?> with nested maps of the same shape. A shallow cast
// leaves the nested maps dynamic and InAppWebViewSettings.fromJson throws
// CheckedFromJsonException on e.g. rendererPriorityPolicy.
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_android/src/in_app_webview/in_app_webview_controller.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const int controllerId = 98766;
  late AndroidInAppWebViewController controller;
  late Map<String, dynamic> settingsPayload;

  setUp(() {
    settingsPayload = InAppWebViewSettings.fromTrusted(
      javaScriptEnabled: true,
      rendererPriorityPolicy: RendererPriorityPolicy.fromTrusted(
        rendererRequestedPriorityWire:
            RendererPriority.RENDERER_PRIORITY_IMPORTANT.index,
        waivedWhenNotVisible: true,
      ),
    ).toJson();

    MethodChannel('wtf.zikzak/zikzak_inappwebview_$controllerId')
        .setMockMethodCallHandler((call) async {
          switch (call.method) {
            case 'getSettings':
              return settingsPayload;
            case 'getUrl':
              return 'https://example.com/';
            case 'evaluateJavascript':
              final source = (call.arguments as Map)['source'] as String;
              return source.contains('outerHTML')
                  ? '<html><body>hi</body></html>'
                  : <Object?>[];
          }
          return null;
        });

    controller = AndroidInAppWebViewController(
      PlatformInAppWebViewControllerCreationParams(
        id: controllerId,
        webviewParams: PlatformInAppWebViewWidgetCreationParams(
          controllerFromPlatform: (c) => c,
        ),
      ),
    );
  });

  tearDown(() {
    MethodChannel('wtf.zikzak/zikzak_inappwebview_$controllerId')
        .setMockMethodCallHandler(null);
  });

  test('getSettings() deep-deserializes nested channel maps', () async {
    final settings = await controller.getSettings();

    expect(settings, isNotNull);
    expect(settings!.rendererPriorityPolicy, isNotNull);
    expect(
      settings.rendererPriorityPolicy!.rendererRequestedPriority,
      RendererPriority.RENDERER_PRIORITY_IMPORTANT,
    );
    expect(settings.rendererPriorityPolicy!.waivedWhenNotVisible, isTrue);
  });

  test(
    'getHtml() and getFavicons() succeed with a nested settings result',
    () async {
      expect(await controller.getHtml(), '<html><body>hi</body></html>');
      expect(await controller.getFavicons(), isEmpty);
    },
  );
}
