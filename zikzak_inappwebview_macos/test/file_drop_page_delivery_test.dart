// Issue #507 regression contract: a file dropped onto the macOS WebView must
// reach the page at the element under the cursor, carrying real MIME types,
// every file of a multi-file drop, and it must still attach on Gmail-class
// pages that ignore untrusted synthetic drag events.
//
// Executable on any host (no Xcode required): the source contracts scan the
// Swift sources as text, and the point-conversion probe runs the real Swift
// function when a `swift` toolchain is present (it is skipped otherwise). A
// green run here is evidence about code *shape* and the conversion math;
// `flutter build macos` (the build-macos CI job) is what proves it compiles.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'support/swift_source.dart';

void main() {
  const conversionSignature =
      'func cssPoint(fromAppKitPoint point: CGPoint) -> CGPoint';

  late String raw;
  late String code;
  final swift = _which('swift');

  setUpAll(() {
    final source = File(
      '${packageMacosDir().path}/Sources/zikzak_inappwebview_macos/'
      'InAppWebView.swift',
    );
    expect(source.existsSync(), isTrue, reason: 'missing ${source.path}');
    raw = source.readAsStringSync();
    code = stripSwiftNonCode(raw);
  });

  group('drop point conversion (issue #507)', () {
    test('flips AppKit y and divides by pageZoom', () {
      final body = functionBody(code, conversionSignature);
      // AppKit is bottom-left origin, the page is top-left origin:
      // y_page = height - y_appkit.
      expect(body, contains('bounds.height - point.y'));
      // CSS pixels are view points / pageZoom, with a zero-zoom guard.
      expect(body, contains('pageZoom > 0 ? pageZoom : 1'));
      expect(body, contains('point.x / zoom'));
    });

    test('delivery dispatches at the converted point', () {
      final body = functionBody(code, 'func deliverDroppedFileURLs');
      expect(body, contains('cssPoint(fromAppKitPoint: point)'));
      expect(
        raw,
        contains(r'document.elementFromPoint(\(x), \(y))'),
        reason: 'the drop events must target the element under the cursor',
      );
    });

    test(
      'numerically converts AppKit points to page CSS pixels',
      () {
        final body = functionBody(code, conversionSignature);
        final probe =
            '''
import Foundation
#if canImport(CoreGraphics)
import CoreGraphics
#endif

struct Probe {
    var bounds: CGRect
    var pageZoom: CGFloat

    $conversionSignature $body
}

func expectClose(_ actual: CGPoint, _ expectedX: CGFloat, _ expectedY: CGFloat) {
    precondition(
        abs(actual.x - expectedX) < 0.0001,
        "x mismatch: " + String(describing: actual.x) + " vs " + String(describing: expectedX))
    precondition(
        abs(actual.y - expectedY) < 0.0001,
        "y mismatch: " + String(describing: actual.y) + " vs " + String(describing: expectedY))
}

let bounds = CGRect(x: 0, y: 0, width: 200, height: 100)
// Bottom-left AppKit point (40, 30): no zoom -> (40, 100 - 30) = (40, 70).
expectClose(Probe(bounds: bounds, pageZoom: 1)
    .cssPoint(fromAppKitPoint: CGPoint(x: 40, y: 30)), 40, 70)
// 2x page zoom halves the CSS point -> (20, 35).
expectClose(Probe(bounds: bounds, pageZoom: 2)
    .cssPoint(fromAppKitPoint: CGPoint(x: 40, y: 30)), 20, 35)
// A zero pageZoom falls back to 1 instead of dividing by zero -> (10, 90).
expectClose(Probe(bounds: bounds, pageZoom: 0)
    .cssPoint(fromAppKitPoint: CGPoint(x: 10, y: 10)), 10, 90)
print("POINT-CONVERSION-OK")
''';
        final dir = Directory.systemTemp.createTempSync('issue-507-swift-');
        try {
          final file = File('${dir.path}/probe.swift')
            ..writeAsStringSync(probe);
          final result = Process.runSync(swift!, [file.path]);
          expect(
            result.exitCode,
            0,
            reason: 'swift probe failed:\n${result.stdout}\n${result.stderr}',
          );
          expect(result.stdout, contains('POINT-CONVERSION-OK'));
        } finally {
          dir.deleteSync(recursive: true);
        }
      },
      skip: swift == null ? 'requires a Swift toolchain' : null,
      timeout: const Timeout(Duration(minutes: 2)),
    );
  });

  group('drop file metadata (issue #507)', () {
    test('File MIME type is derived from UTType, never the extension', () {
      expect(code, contains('UTType(filenameExtension:'));
      expect(code, contains('preferredMIMEType'));
      expect(code, contains('InAppWebView.mimeType(for: url)'));
      expect(
        raw,
        isNot(contains('"type": url.pathExtension')),
        reason:
            'a bare extension ("png") is not a MIME type: File.type '
            'normalizes it to "" and Gmail never attaches the image',
      );
    });

    test('every file of a multi-file drop is delivered', () {
      expect(raw, contains('const files = items.map('));
      // Whitespace-normalized so a reformat does not break the contract.
      expect(
        _collapsed(raw),
        contains(_collapsed('for (const f of files) { dt.items.add(f); }')),
      );
    });

    test('the file list crosses as a JSON string literal', () {
      // Raw JSON interpolated into JSON.parse(...) is an array literal, and
      // JSON.parse rejects its "[object Object]" coercion: every drop failed
      // silently until the Node harness caught it.
      expect(raw, contains(r'JSON.parse(\(jsonLiteral))'));
      expect(code, contains('jsonStringLiteral(payloads)'));
    });

    test(
      'the input fallback is gated on an empty input, not the drop result',
      () {
        // Gmail ignores untrusted DragEvents; only an input change attaches. A
        // page that only preventDefault()s the drop consumed nothing, so the
        // fallback must not be skipped on the event's return value.
        expect(raw, isNot(contains('const handled =')));
        expect(
          raw,
          contains('if (input.files && input.files.length > 0) { return; }'),
        );
        expect(raw, contains('input.files = '));
        expect(raw, contains('new Event("change"'));
      },
    );

    test('drop payloads are bounded and serialized', () {
      final body = functionBody(code, 'func deliverDroppedFileURLs');
      expect(body, contains('fileDropQueue.async'));
      expect(body, contains('maxFileDropBytes'));
    });
  });
}

/// Collapses every whitespace run to one space, so a formatting change in the
/// generated JS does not fail a source contract.
String _collapsed(String value) => value.replaceAll(RegExp(r'\s+'), ' ');

/// Resolves an executable on PATH, or null when the host has no such tool.
String? _which(String executable) {
  final result = Process.runSync('which', [executable]);
  if (result.exitCode != 0) return null;
  final path = (result.stdout as String).trim();
  return path.isEmpty ? null : path;
}
