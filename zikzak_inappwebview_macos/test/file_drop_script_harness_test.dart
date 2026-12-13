// Issue #507: the script `deliverDroppedFileURLs` injects is exercised in a
// dependency-free Node DOM harness (the #472 find-interaction precedent)
// instead of only being text-matched, so a broken JS semantic fails here even
// when the source substrings still look right.
//
// Executable on any host (no Xcode required): the Swift source is read as
// text and only the embedded script template is run, under Node.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'support/swift_source.dart';

const _scenarios = [
  'prevent-default-no-consume',
  'consumed-drop-keeps-input',
  'unhandled-drop-falls-back',
  'no-input-no-crash',
  'multi-file-drop',
  'rejected-files-warn',
  'partial-rejection-still-delivers',
  'targets-element-at-point',
  'active-element-fallback',
  'document-input-fallback',
];

void main() {
  late String template;

  setUpAll(() {
    final source = sourceFile().readAsStringSync();
    final function = source.indexOf('func deliverDroppedFileURLs');
    expect(function, isNonNegative, reason: 'deliverDroppedFileURLs not found');
    const marker = 'let script = """';
    final declaration = source.indexOf(marker, function);
    expect(
      declaration,
      isNonNegative,
      reason: 'the injected script template was not found',
    );
    final start = declaration + marker.length;
    final end = source.indexOf('"""', start);
    expect(
      end,
      greaterThan(start),
      reason: 'the injected script template is unterminated',
    );
    template = source.substring(start, end);
  });

  for (final scenario in _scenarios) {
    test('drop delivery script: $scenario', () async {
      final harness = File('test/fixtures/file_drop_harness.js');
      expect(harness.existsSync(), isTrue, reason: 'missing ${harness.path}');
      final temp = await Directory.systemTemp.createTemp('file-drop-507-');
      try {
        final script = File('${temp.path}/drop_template.js');
        await script.writeAsString(template);
        final result = await Process.run('node', [
          harness.absolute.path,
          script.absolute.path,
          scenario,
        ], workingDirectory: Directory.current.path);
        expect(
          result.exitCode,
          0,
          reason:
              'node exited ${result.exitCode}\n'
              '${result.stdout}\n${result.stderr}',
        );
      } finally {
        await temp.delete(recursive: true);
      }
    });
  }
}
