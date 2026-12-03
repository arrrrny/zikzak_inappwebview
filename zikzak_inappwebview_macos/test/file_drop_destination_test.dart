// Issue #490 regression contract: a file dropped onto the macOS WebView must
// reach the page. The Flutter platform-view container is the NSView actually in
// the responder chain for an embedded WKWebView, and WebKit's own file-drop
// path is bypassed for a platform-view-embedded web view. If that container is
// not registered as a dragging destination for `.fileURL`, AppKit's drag
// session (begun by the host app with real file URLs on the pasteboard) has
// nowhere to land: the page's dragover/drop handlers fire but
// `event.dataTransfer.files` is empty and nothing is ever uploaded.
//
// Executable on any host (no Xcode required) — the #316/#328 source-contract
// precedent. A green run here is evidence about code *shape*; `flutter build
// macos` (the build-macos CI job) is what proves it compiles.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'support/swift_source.dart';

void main() {
  test('platform-view container is a file-drop destination that feeds the page '
      '(issue #490)', () {
    final root = packageMacosDir().path;
    final container = File(
      '$root/Sources/zikzak_inappwebview_macos/'
      'FileDropContainerView.swift',
    );
    final factory = File(
      '$root/Sources/zikzak_inappwebview_macos/'
      'InAppWebViewFactory.swift',
    );
    final controller = File(
      '$root/Sources/zikzak_inappwebview_macos/'
      'FlutterWebViewController.swift',
    );
    expect(container.existsSync(), isTrue, reason: 'missing ${container.path}');
    expect(factory.existsSync(), isTrue, reason: 'missing ${factory.path}');
    expect(
      controller.existsSync(),
      isTrue,
      reason: 'missing ${controller.path}',
    );

    final containerCode = stripSwiftNonCode(container.readAsStringSync());
    final factoryCode = stripSwiftNonCode(factory.readAsStringSync());
    final controllerCode = stripSwiftNonCode(controller.readAsStringSync());

    // 1. The container view must register itself for .fileURL so AppKit
    //    delivers a dropped file as a file URL. Pin the registration on a
    //    whole trimmed statement so an unrelated type cannot satisfy it.
    final containerLines = containerCode
        .split('\n')
        .map((l) => l.trim())
        .map((l) => l.endsWith(';') ? l.substring(0, l.length - 1).trim() : l)
        .toList();
    expect(
      containerLines.any(
        (l) => l.contains('registerForDraggedTypes') && l.contains('.fileURL'),
      ),
      isTrue,
      reason:
          'FileDropContainerView must call registerForDraggedTypes with '
          '.fileURL so a dropped file is delivered as a file URL (issue #490).',
    );

    // 2. The container must implement the NSDraggingDestination callbacks
    //    that accept the copy and hand the dropped URLs to the page.
    expect(
      containerCode.contains('func draggingEntered'),
      isTrue,
      reason:
          'FileDropContainerView must implement draggingEntered returning '
          '.copy (issue #490).',
    );
    expect(
      containerCode.contains('func performDragOperation'),
      isTrue,
      reason:
          'FileDropContainerView must implement performDragOperation to read '
          'the dropped file URLs (issue #490).',
    );

    // 3. Both platform-view paths must build a FileDropContainerView and
    //    wire its webView — otherwise the container is never in the hierarchy
    //    or never forwards to the page.
    expect(
      factoryCode.contains('FileDropContainerView('),
      isTrue,
      reason:
          'InAppWebViewFactory must build a FileDropContainerView so the '
          'platform-view container is a drop destination (issue #490).',
    );
    expect(
      controllerCode.contains('FileDropContainerView('),
      isTrue,
      reason:
          'FlutterWebViewController must build a FileDropContainerView so '
          'the fresh (non-popup) platform-view path is also a drop '
          'destination (issue #490).',
    );
    expect(
      factoryCode.contains('.webView = webView'),
      isTrue,
      reason:
          'InAppWebViewFactory must wire the reparented web view into the '
          'container so dropped files reach the page (issue #490).',
    );
    expect(
      controllerCode.contains('.webView = webView'),
      isTrue,
      reason:
          'FlutterWebViewController must wire its web view into the container '
          'so dropped files reach the page (issue #490).',
    );

    // 4. The dropped URLs must be bridged into the page as a DataTransfer so
    //    the page's own drop handlers see real files.
    final webViewRaw = File(
      '$root/Sources/zikzak_inappwebview_macos/InAppWebView.swift',
    ).readAsStringSync();
    final webViewSource = stripSwiftNonCode(webViewRaw);
    expect(
      webViewSource.contains('func deliverDroppedFileURLs'),
      isTrue,
      reason:
          'InAppWebView must expose deliverDroppedFileURLs to feed dropped '
          'files into the page (issue #490).',
    );
    expect(
      webViewRaw.contains('DataTransfer'),
      isTrue,
      reason:
          'the drop bridge must build a DataTransfer so dataTransfer.files '
          'is populated in the page (issue #490).',
    );
  }, timeout: const Timeout(Duration(minutes: 2)));
}
