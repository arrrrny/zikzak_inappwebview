import 'package:flutter_test/flutter_test.dart';
import 'package:webview_windows/webview_windows.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';
import 'package:zikzak_inappwebview_windows/src/in_app_webview_windows_controller.dart';

/// Constructs a Windows controller backed by a real (but uninitialized)
/// [WebviewController]. The cache operations exercised below never touch the
/// platform channel, so this is safe to run on the Dart VM.
InAppWebViewWindowsController _buildController() {
  final params = PlatformInAppWebViewControllerCreationParams(id: 0);
  return InAppWebViewWindowsController(params, WebviewController());
}

void main() {
  group('Windows sync getters serve the widget-pushed cache', () {
    test('getUrl() reports the cached URL, and null before any push', () async {
      final controller = _buildController();
      addTearDown(controller.dispose);

      // `webview_windows`' url stream is single-subscription, so the platform
      // cannot re-read it: before the widget pushes a value there is nothing
      // to report, and reporting a guess would be worse than reporting null.
      expect(await controller.getUrl(), isNull);

      controller.cacheUrl('https://example.com/page');
      expect(controller.currentUrl, 'https://example.com/page');
      expect(
        (await controller.getUrl()).toString(),
        'https://example.com/page',
      );
    });

    test(
      'getProgress() is not stuck at 100 and follows the load state',
      () async {
        final controller = _buildController();
        addTearDown(controller.dispose);

        controller.cacheLoadingState(LoadingState.loading);
        expect(controller.isLoadInFlight, true);
        expect(await controller.getProgress(), 0);

        controller.cacheLoadingState(LoadingState.navigationCompleted);
        expect(controller.isLoadInFlight, false);
        expect(await controller.getProgress(), 100);

        // `none` is the idle state, not a finished load: it must not report
        // 100 the way "anything that is not loading" used to.
        controller.cacheLoadingState(LoadingState.none);
        expect(controller.isLoadInFlight, false);
        expect(await controller.getProgress(), 0);
      },
    );

    test('getTitle() reports null until a document title is pushed', () async {
      final controller = _buildController();
      addTearDown(controller.dispose);

      expect(controller.currentTitle, isNull);
      expect(await controller.getTitle(), isNull);
    });

    test(
      'refreshDocumentTitle() never leaks an async error when the webview '
      'cannot serve the script',
      () async {
        final controller = _buildController();
        addTearDown(controller.dispose);

        // The backing [WebviewController] is uninitialized, so the title read
        // fails. The caller fires this via `unawaited(...)`, so the guard must
        // swallow the failure and leave the title unset rather than surfacing
        // an unhandled async error on a normal lifecycle path.
        await expectLater(controller.refreshDocumentTitle(), completes);
        expect(controller.currentTitle, isNull);
        expect(await controller.getTitle(), isNull);
      },
    );
  });
}
