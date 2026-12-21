// Issue #515 source contract: disposing a headless WebView must detach it
// from HeadlessWebViewContainer, and a scene-activation re-attach must skip
// views whose web view is already disposed.
//
// The crash: `HeadlessInAppWebView.dispose()` tears the WKWebView down but
// never calls `HeadlessWebViewContainer.shared.detach(view)`, so the view
// stays in `pendingViews`; when the scene activates 2-3s later,
// `attachPendingViews()` re-attaches the already-disposed view and WebKit /
// ScreenTime KVO observer teardown throws NSInternalInconsistencyException.
//
// This test encodes the two guards as a source scan; it is executable on any
// host (no Xcode required), mirroring the headless_lifecycle_contract_test.dart
// style. Behaviour over the Swift sources lives in
// `example/integration_test/headless_lifecycle_test.dart`, which runs on the
// iOS Simulator.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The package's Swift sources, as `relative path → file contents`.
Map<String, String> swiftSources() {
  final root = Directory('ios/zikzak_inappwebview_ios/Sources');
  final out = <String, String>{};
  for (final entity in root.listSync(recursive: true)) {
    if (entity is! File || !entity.path.endsWith('.swift')) continue;
    out[entity.path] = entity.readAsStringSync();
  }
  return out;
}

/// The function body starting at [marker], up to the next line at the same
/// brace depth (heuristic: next `private func` / `public func` at column 0).
String sliceFunction(String source, String marker) {
  final start = source.indexOf(marker);
  expect(start, isNot(lessThan(0)), reason: 'marker not found: $marker');
  final after = source.indexOf('\n    private func', start);
  final afterPublic = source.indexOf('\n    public func', start);
  final ends = <int>[
    after,
    afterPublic,
  ].where((e) => e > start).fold(source.length, (a, b) => a < b ? a : b);
  return source.substring(start, ends);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('iOS headless dispose detach (issue #515)', () {
    test('dispose detaches the hosted view from the container', () {
      final sources = swiftSources();
      final headlessPath = sources.keys.firstWhere(
        (p) => p.endsWith('HeadlessInAppWebView/HeadlessInAppWebView.swift'),
      );
      final headless = sources[headlessPath]!;

      final dispose = sliceFunction(
        headless,
        'public func dispose(disposeWebView: Bool)',
      );
      expect(
        dispose,
        contains('HeadlessWebViewContainer.shared.detach('),
        reason:
            '#515 R1: disposal must detach the view from the container so '
            'a disposed view cannot stay in pendingViews',
      );
      expect(
        dispose.indexOf('HeadlessWebViewContainer.shared.detach('),
        lessThan(dispose.indexOf('dispose(removeFromSuperview: true)')),
        reason:
            '#515 R1: the detach must happen before the underlying '
            'WebView teardown',
      );
    });

    test('attachPendingViews skips web views that are already disposed', () {
      final sources = swiftSources();
      final containerPath = sources.keys.firstWhere(
        (p) => p.endsWith('HeadlessWebViewContainer.swift'),
      );
      final container = sources[containerPath]!;

      final attach = sliceFunction(
        container,
        'private func attachPendingViews()',
      );
      final disposedCheck = RegExp(r'[Ii]s[Dd]isposed');
      expect(
        attach.contains(disposedCheck),
        isTrue,
        reason:
            '#515 R2: attachPendingViews must check the disposed state '
            'before re-attaching',
      );
      // Slice the attach loop out of attachPendingViews first: the no-host
      // fallback filter also calls hostViewIsDisposed, and it precedes
      // host.addSubview no matter where the loop check sits, so asserting over
      // the whole function stays green even if the loop re-attaches before
      // checking (issue #516 review).
      final loopStart = attach.indexOf('for view in views');
      expect(loopStart, isNot(lessThan(0)), reason: 'attach loop not found');
      final loop = attach.substring(loopStart);
      expect(
        loop.indexOf(disposedCheck.firstMatch(loop)!.group(0)!),
        lessThan(loop.indexOf('host.addSubview(view)')),
        reason:
            '#515 R2: a disposed web view must be skipped before the '
            'pending view is re-attached to the host',
      );
      expect(
        loop,
        contains('continue'),
        reason: '#515 R2: the disposed branch skips the attach',
      );
    });

    test('a view torn down before the scene activates stays disposed', () {
      final sources = swiftSources();
      final containerPath = sources.keys.firstWhere(
        (p) => p.endsWith('HeadlessWebViewContainer.swift'),
      );
      final container = sources[containerPath]!;
      final helper = sliceFunction(
        container,
        'private func hostViewIsDisposed(',
      );
      expect(
        helper,
        contains('disposedViews.contains(view)'),
        reason:
            '#515 R2: teardown removes the web view from its host, so the '
            'subview lookup is empty and the weak disposed set must answer',
      );

      final headlessPath = sources.keys.firstWhere(
        (p) => p.endsWith('HeadlessInAppWebView/HeadlessInAppWebView.swift'),
      );
      final dispose = sliceFunction(
        sources[headlessPath]!,
        'public func dispose(disposeWebView: Bool)',
      );
      expect(
        dispose,
        contains('markDisposed('),
        reason:
            '#515 R2: disposal must record the view so the container still '
            'recognizes it after teardown',
      );
    });

    test('detach clears a pending view queued before any scene existed', () {
      final sources = swiftSources();
      final containerPath = sources.keys.firstWhere(
        (p) => p.endsWith('HeadlessWebViewContainer.swift'),
      );
      final container = sources[containerPath]!;

      final detach = sliceFunction(
        container,
        'public func detach(_ view: UIView)',
      );
      expect(
        detach,
        contains(r'pendingViews.removeAll { $0.view === view }'),
        reason:
            '#515 R1: detach must drop the pending queue entry so the '
            'scene-activation re-attach never sees the disposed view',
      );
    });
  });
}
