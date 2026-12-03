// Bug #492 regression contract: the macOS WKWebView KVO observers were
// registered, removed, and matched with raw Objective-C key-path strings
// ("url", "estimatedProgress", "title", "pageZoom"). KVO key paths use the
// Objective-C *property* name, and WKWebView's URL property is `URL`, so the
// change notification is posted for "URL" — the "url" observer never fired and
// `onUpdateVisitedHistory` was dead end-to-end on macOS. The fix moves every
// observer to the compiler-checked `#keyPath(WKWebView.<prop>)`, which
// evaluates to the correct property name and would have caught this at compile
// time (the iOS port already does this and works).
//
// This test encodes that rule as a source scan (the macOS package's tests read
// the Swift sources as text — they are a shape contract, not a type-check), so
// the bug class cannot silently return. Executable on any host, no Xcode.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Strips line/block comments and string literals so only real code tokens
/// are scanned. Ported from swift_sourceframe_kvc_test; handles Swift
/// block-comment nesting and triple-quoted strings.
String stripSwiftNonCode(String source) {
  final out = StringBuffer();
  var i = 0;
  var blockDepth = 0;
  while (i < source.length) {
    final rest = source.substring(i);
    if (blockDepth > 0) {
      if (rest.startsWith('/*')) {
        blockDepth++;
        i += 2;
      } else if (rest.startsWith('*/')) {
        blockDepth--;
        i += 2;
      } else {
        if (source[i] == '\n') out.write('\n');
        i++;
      }
      continue;
    }
    if (rest.startsWith('/*')) {
      blockDepth++;
      i += 2;
      out.write('  ');
      continue;
    }
    if (rest.startsWith('//')) {
      final end = source.indexOf('\n', i);
      i = end == -1 ? source.length : end;
      continue;
    }
    if (rest.startsWith('"""')) {
      final end = source.indexOf('"""', i + 3);
      i = end == -1 ? source.length : end + 3;
      out.write('""');
      continue;
    }
    if (source[i] == '"') {
      var j = i + 1;
      while (j < source.length) {
        if (source[j] == r'\') {
          j += 2;
          continue;
        }
        if (source[j] == '"' || source[j] == '\n') break;
        j++;
      }
      i = j + 1 > source.length ? source.length : j + 1;
      out.write('""');
      continue;
    }
    out.write(source[i]);
    i++;
  }
  return out.toString();
}

/// Locates the macOS package root (`macos/zikzak_inappwebview_macos`) relative
/// to the current working directory, walking up a few levels.
Directory packageMacosDir() {
  var dir = Directory.current;
  for (var hop = 0; hop < 5; hop++) {
    final candidate = Directory('${dir.path}/macos/zikzak_inappwebview_macos');
    if (candidate.existsSync()) return candidate;
    final parent = dir.parent;
    if (parent.path == dir.path) break;
    dir = parent;
  }
  fail(
    'Could not locate macos/zikzak_inappwebview_macos under or above '
    '${Directory.current.path}',
  );
}

File inAppWebViewSwift() {
  final macosDir = packageMacosDir();
  final file = File(
    '${macosDir.path}/Sources/zikzak_inappwebview_macos/InAppWebView.swift',
  );
  expect(
    file.existsSync(),
    isTrue,
    reason: 'InAppWebView.swift missing: ${file.path}',
  );
  return file;
}

void main() {
  // The four WKWebView properties observed via KVO. The raw-string bug keyed
  // the URL observer on "url" while WebKit posts "URL".
  const observed = <String, String>{
    'estimatedProgress': 'estimatedProgress',
    'url': 'URL',
    'title': 'title',
    'pageZoom': 'pageZoom',
  };

  group('KVO key-path contract (bug #492)', () {
    test('AC1: observers are registered via #keyPath(WKWebView.<prop>), not a '
        'raw string', () {
      final code = stripSwiftNonCode(inAppWebViewSwift().readAsStringSync());
      for (final entry in observed.entries) {
        final keyPath = '#keyPath(WKWebView.${entry.key})';
        final registered = code.contains(
          'addObserver(self, forKeyPath: $keyPath',
        );
        expect(
          registered,
          isTrue,
          reason:
              'expected addObserver(self, forKeyPath: $keyPath) — the '
              'compiler-checked key path evaluates to "${entry.value}", '
              'the property name WebKit actually posts; a raw '
              '"${entry.key}" string never fires for url',
        );
      }
    }, timeout: const Timeout(Duration(minutes: 2)));

    test(
      'AC2: observers are removed via the same #keyPath(WKWebView.<prop>)',
      () {
        final code = stripSwiftNonCode(inAppWebViewSwift().readAsStringSync());
        for (final key in observed.keys) {
          final keyPath = '#keyPath(WKWebView.$key)';
          final removed = code.contains(
            'removeObserver(self, forKeyPath: $keyPath',
          );
          expect(
            removed,
            isTrue,
            reason:
                'expected removeObserver(self, forKeyPath: $keyPath) so '
                'add/remove stay symmetric and leak-free',
          );
        }
      },
      timeout: const Timeout(Duration(minutes: 2)),
    );

    test(
      'AC3: observeValue matches each change via #keyPath(WKWebView.<prop>)',
      () {
        final code = stripSwiftNonCode(inAppWebViewSwift().readAsStringSync());
        for (final key in observed.keys) {
          final keyPath = '#keyPath(WKWebView.$key)';
          final matched = code.contains('keyPath == $keyPath');
          expect(
            matched,
            isTrue,
            reason:
                'expected `keyPath == $keyPath` in observeValue so the '
                'branch fires for the notification WebKit posts',
          );
        }
      },
      timeout: const Timeout(Duration(minutes: 2)),
    );

    test(
      'AC4: no raw-string forKeyPath observer remains for the four properties',
      () {
        final code = stripSwiftNonCode(inAppWebViewSwift().readAsStringSync());
        final violations = <String>[];
        for (final key in observed.keys) {
          // A raw string literal "url" / "title" / ... used as a key path.
          final raw = RegExp('forKeyPath: "$key"');
          if (raw.hasMatch(code)) violations.add('forKeyPath: "$key"');
          final rawMatch = RegExp('keyPath == "$key"');
          if (rawMatch.hasMatch(code)) violations.add('keyPath == "$key"');
        }
        expect(
          violations,
          isEmpty,
          reason:
              'raw-string KVO key paths must be gone (they bypass the '
              'compiler check that would have caught the "url" vs "URL" '
              'defect); found: $violations',
        );
      },
      timeout: const Timeout(Duration(minutes: 2)),
    );

    test('AC5: add/remove key paths are symmetric (no observer leak)', () {
      final code = stripSwiftNonCode(inAppWebViewSwift().readAsStringSync());
      for (final key in observed.keys) {
        final keyPath = '#keyPath(WKWebView.$key)';
        final addNeedle = 'addObserver(self, forKeyPath: $keyPath';
        final removeNeedle = 'removeObserver(self, forKeyPath: $keyPath';
        final adds = code.split(addNeedle).length - 1;
        final removes = code.split(removeNeedle).length - 1;
        expect(
          adds,
          1,
          reason: 'exactly one addObserver for $keyPath expected',
        );
        expect(
          removes,
          adds,
          reason:
              'removeObserver count must equal addObserver count for '
              '$keyPath (symmetric, leak-free)',
        );
      }
    }, timeout: const Timeout(Duration(minutes: 2)));
  });
}
