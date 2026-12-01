// Large-`initialData` load dispatch contract (issue #480).
//
// `loadInitialData` used to pick the load API on UTF-8 validity alone: a
// valid-UTF-8 payload took `load(_:mimeType:characterEncodingName:baseURL:)`
// (loadData), and only a non-UTF-8 payload fell back to `loadHTMLString`.
// WKWebView's `loadData` is documented for small in-memory data and renders a
// blank page for large payloads (~575 KB text/html, zuraffa_browser#1215), so
// a large document that is perfectly valid UTF-8 took the unreliable branch.
//
// This file pins the converged shape as a source scan (executable on any host,
// no Xcode required, like the other source-contract tests in this suite): a
// large `text/html` payload must be routed through `loadHTMLString` regardless
// of UTF-8 validity, and the non-UTF-8 fallback must remain.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'support/swift_source.dart';

void main() {
  late String inAppWebViewSwift;

  setUpAll(() {
    final sourcesDir = Directory(
      '${packageMacosDir().path}/Sources/zikzak_inappwebview_macos',
    );
    expect(
      sourcesDir.existsSync(),
      isTrue,
      reason:
          'Swift sources dir not found relative to package root '
          '(cwd: ${Directory.current.path})',
    );
    final inAppWebViewFile = File('${sourcesDir.path}/InAppWebView.swift');
    expect(
      inAppWebViewFile.existsSync(),
      isTrue,
      reason: 'missing ${inAppWebViewFile.path}',
    );
    inAppWebViewSwift = stripSwiftNonCode(inAppWebViewFile.readAsStringSync());
  });

  test('AC1: a large text/html initialData routes to loadHTMLString', () {
    final body = functionBody(inAppWebViewSwift, 'func loadInitialData(');
    expect(
      body,
      contains('largeInitialDataThreshold'),
      reason:
          'loadInitialData must gate the load API on payload size for '
          'text/html — a large valid-UTF-8 document that takes loadData '
          'renders a blank page (#480, zuraffa_browser#1215)',
    );
    // The size branch must be selected by the text/html mime type, not by
    // UTF-8 validity: that is the wrong discriminator the issue names.
    final thresholdIdx = body.indexOf('largeInitialDataThreshold');
    final utf8Idx = body.indexOf('data(using: .utf8)');
    expect(thresholdIdx, greaterThanOrEqualTo(0));
    expect(
      thresholdIdx,
      lessThan(utf8Idx == -1 ? body.length : utf8Idx),
      reason:
          'the size check must be evaluated before the UTF-8 validity branch '
          'so a large valid-UTF-8 payload never reaches loadData',
    );
    // The size branch's body must issue loadHTMLString. Anchor the slice to
    // the FIRST branch only — between the size guard and the next `} else` —
    // so the trailing non-UTF-8 `else`'s own loadHTMLString cannot satisfy
    // this assertion (a bare substring(thresholdIdx) spans both).
    final branchEnd = body.indexOf('} else', thresholdIdx);
    expect(
      branchEnd,
      greaterThan(thresholdIdx),
      reason: 'the size branch must be followed by an else branch',
    );
    final branch = body.substring(thresholdIdx, branchEnd);
    expect(
      branch,
      contains('loadHTMLString'),
      reason:
          'the large-payload branch must call loadHTMLString, the reliable '
          'API for large in-memory HTML',
    );
  });

  test('AC2: the non-UTF-8 fallback to loadHTMLString remains', () {
    final body = functionBody(inAppWebViewSwift, 'func loadInitialData(');
    expect(
      body,
      contains('data(using: .utf8)'),
      reason:
          'the original non-UTF-8 fallback must stay: a payload that is not '
          'valid UTF-8 still cannot ride loadData',
    );
    expect(
      'loadHTMLString'.allMatches(body).length,
      greaterThanOrEqualTo(1),
      reason: 'loadHTMLString must remain reachable from loadInitialData',
    );
  });
}
