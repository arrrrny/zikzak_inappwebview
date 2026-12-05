import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_webview_windows/zikzak_webview_windows.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';
import 'package:zikzak_inappwebview_windows/src/in_app_webview_windows_controller.dart';

/// The document title on Windows has no synchronous source:
/// `webview_windows` exposes it only as a single-subscription `title` stream
/// that the widget already owns, so `getTitle()` cannot subscribe a second
/// time. These tests drive a real, initialized [WebviewController] through the
/// mocked platform channel and assert the read-once-per-navigation path that
/// replaces it.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const pluginChannel = MethodChannel('io.jns.webview.win');
  const textureId = 7;
  // `WebviewController.initialize()` re-points its script/method channel at the
  // texture it was given, so `executeScript` lands here rather than on the
  // plugin channel the `initialize` call itself used.
  const scriptChannel = MethodChannel('io.jns.webview.win/$textureId');
  const eventChannelName = 'io.jns.webview.win/$textureId/events';
  const eventChannel = MethodChannel(eventChannelName);

  late InAppWebViewWindowsController controller;
  late List<String?> reportedTitles;
  var controllerDisposed = false;

  /// What the mocked `executeScript('document.title')` answers with.
  ///
  /// `WebviewController.executeScript` JSON-decodes the raw channel value, so a
  /// title is staged here already encoded, exactly as the native side sends it.
  String? stagedTitle;
  Object? stagedError;

  Future<void> disposeController() async {
    if (controllerDisposed) return;
    controllerDisposed = true;
    controller.dispose();
    await pumpEventQueue();
  }

  setUp(() async {
    controllerDisposed = false;
    reportedTitles = [];
    stagedTitle = null;
    stagedError = null;

    Future<Object?> handler(MethodCall call) async {
      switch (call.method) {
        case 'initialize':
          return {'textureId': textureId};
        case 'executeScript':
          final error = stagedError;
          if (error != null) throw error;
          return stagedTitle;
      }
      return null;
    }

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(pluginChannel, handler);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(scriptChannel, handler);
    // Answer the EventChannel's own `listen`/`cancel` calls.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(eventChannel, (call) async => null);

    final widgetParams = PlatformInAppWebViewWidgetCreationParams(
      onTitleChanged: (dynamic c, String? title) => reportedTitles.add(title),
    );
    final webview = WebviewController();
    await webview.initialize();
    controller = InAppWebViewWindowsController(
      PlatformInAppWebViewControllerCreationParams(
        id: 0,
        webviewParams: widgetParams,
      ),
      webview,
    );
  });

  tearDown(() async {
    await disposeController();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(pluginChannel, null);
    messenger.setMockMethodCallHandler(scriptChannel, null);
    messenger.setMockMethodCallHandler(eventChannel, null);
  });

  group('getTitle before any navigation completes', () {
    test('is null and does not subscribe to the single-subscription '
        '`title` stream', () async {
      // The implementation this replaces did `_controller.title.first`, which
      // throws once the widget owns that stream. Reaching the assertion at all
      // is the regression guard; the value is null because nothing has loaded.
      expect(await controller.getTitle(), isNull);
      expect(controller.currentTitle, isNull);
    });
  });

  group('refreshDocumentTitle', () {
    test('reads document.title and caches what getTitle reports', () async {
      stagedTitle = jsonEncode('Example Domain');

      await controller.refreshDocumentTitle();

      expect(controller.currentTitle, 'Example Domain');
      expect(await controller.getTitle(), 'Example Domain');
    });

    test(
      'reports the title once and stays quiet when it is unchanged',
      () async {
        stagedTitle = jsonEncode('Example Domain');

        await controller.refreshDocumentTitle();
        await controller.refreshDocumentTitle();

        expect(
          reportedTitles,
          ['Example Domain'],
          reason:
              'a reload of the same document must not re-fire '
              'onTitleChanged with an identical title',
        );
      },
    );

    test('reports again when the navigation lands on a new title', () async {
      stagedTitle = jsonEncode('First Page');
      await controller.refreshDocumentTitle();

      stagedTitle = jsonEncode('Second Page');
      await controller.refreshDocumentTitle();

      expect(reportedTitles, ['First Page', 'Second Page']);
      expect(await controller.getTitle(), 'Second Page');
    });

    test('does not report an empty or non-string document title', () async {
      stagedTitle = jsonEncode('');
      await controller.refreshDocumentTitle();
      expect(reportedTitles, isEmpty);

      // A page with no <title> yields null from executeScript.
      stagedTitle = null;
      await controller.refreshDocumentTitle();
      expect(reportedTitles, isEmpty);
      expect(controller.currentTitle, isNull);
    });

    test('swallows a failed read instead of leaking an unhandled async error', () async {
      // The widget calls this unawaited from the load listener, so a rejection
      // here would surface as an unhandled async error with no caller left to
      // catch it. A throwing channel also covers the assertion raised when the
      // webview is not initialized.
      stagedError = PlatformException(code: 'E_SCRIPT', message: 'boom');

      await expectLater(controller.refreshDocumentTitle(), completes);
      expect(controller.currentTitle, isNull);
      expect(reportedTitles, isEmpty);
    });

    test('keeps the previous title when a later read fails', () async {
      stagedTitle = jsonEncode('Stable Page');
      await controller.refreshDocumentTitle();

      stagedError = PlatformException(code: 'E_SCRIPT', message: 'boom');
      await controller.refreshDocumentTitle();

      expect(
        await controller.getTitle(),
        'Stable Page',
        reason: 'a failed refresh must not clear a title already reported',
      );
    });
  });
}
