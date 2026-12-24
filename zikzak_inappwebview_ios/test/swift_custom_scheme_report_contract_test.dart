// Issue #519 source contract: when a main-frame navigation to a custom scheme
// is deferred to the host and no host policy handles it, the WebView must still
// tell the host app about the blocked navigation via onLoadStart +
// onReceivedError (URLError.unsupportedURL) instead of dropping it silently.
//
// The iOS package has no native Swift test target, so (like
// swift_popup_fallback_navigation_policy_test.dart) this is a source-scan test:
// executable on any host, no Xcode required.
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

/// Strips line/block comments and string literals so only real code tokens are
/// scanned. Block comments nest, matching Swift's grammar. String literals are
/// skipped in every Swift form: single-line, multiline (`"""`), raw
/// (`#"..."#`, any number of `#`s) and raw multiline.
String stripSwiftNonCode(String source) {
  final out = StringBuffer();
  var i = 0;
  var blockDepth = 0;
  while (i < source.length) {
    if (blockDepth > 0) {
      if (source.startsWith('/*', i)) {
        blockDepth++;
        i += 2;
      } else if (source.startsWith('*/', i)) {
        blockDepth--;
        i += 2;
      } else {
        if (source[i] == '\n') out.write('\n');
        i++;
      }
      continue;
    }
    if (source.startsWith('/*', i)) {
      blockDepth++;
      i += 2;
    } else if (source.startsWith('//', i)) {
      while (i < source.length && source[i] != '\n') {
        i++;
      }
    } else if (source[i] == '"') {
      i = source.startsWith('"""', i)
          ? _skipMultilineString(source, i)
          : _skipSingleLineString(source, i);
    } else if (source[i] == '#') {
      final hashes = _rawStringHashes(source, i);
      if (hashes > 0) {
        i = _skipRawString(source, i, hashes);
      } else {
        out.write(source[i]);
        i++;
      }
    } else {
      out.write(source[i]);
      i++;
    }
  }
  return out.toString();
}

int _rawStringHashes(String source, int i) {
  var hashes = 0;
  while (source.startsWith('#', i + hashes)) {
    hashes++;
  }
  return source.startsWith('"', i + hashes) ? hashes : 0;
}

bool _hasHashes(String source, int i, int count) {
  for (var h = 0; h < count; h++) {
    if (!source.startsWith('#', i + h)) {
      return false;
    }
  }
  return true;
}

int _skipSingleLineString(String source, int i) {
  i++;
  while (i < source.length && source[i] != '"') {
    i += source[i] == '\\' ? 2 : 1;
  }
  return i + 1;
}

int _skipMultilineString(String source, int i) {
  i += 3;
  while (i < source.length && !source.startsWith('"""', i)) {
    i += source[i] == '\\' ? 2 : 1;
  }
  return i + 3;
}

int _skipRawString(String source, int i, int hashes) {
  final multiline = source.startsWith('"""', i + hashes);
  i += hashes + (multiline ? 3 : 1);
  while (i < source.length) {
    if (source[i] == '\\') {
      i += _hasHashes(source, i + 1, hashes) &&
              source.startsWith('"', i + 1 + hashes)
          ? 1 + hashes + 1
          : 1;
    } else if (multiline
        ? source.startsWith('"""', i) && _hasHashes(source, i + 3, hashes)
        : source[i] == '"' && _hasHashes(source, i + 1, hashes)) {
      return i + (multiline ? 3 : 1) + hashes;
    } else {
      i++;
    }
  }
  return source.length;
}

/// Returns the brace-balanced block that opens at the first `{` at or after
/// the first match of [start] in [source], starting from [from].
String _block(String source, Pattern start, {int from = 0}) {
  final declIndex = source.indexOf(start, from);
  if (declIndex < 0) {
    fail('pattern not found: $start');
  }
  final open = source.indexOf('{', declIndex);
  if (open < 0) {
    fail('no opening brace after pattern: $start');
  }
  var depth = 0;
  for (var i = open; i < source.length; i++) {
    if (source[i] == '{') {
      depth++;
    } else if (source[i] == '}') {
      depth--;
      if (depth == 0) {
        return source.substring(declIndex, i + 1);
      }
    }
  }
  fail('unbalanced braces for pattern: $start');
}

String collapseWhitespace(String source) =>
    source.replaceAll(RegExp(r'\s+'), ' ').trim();

void main() {
  final sources = swiftSources();
  final viewEntry = sources.entries
      .singleWhere((e) => e.key.endsWith('InAppWebView/InAppWebView.swift'));
  final view = collapseWhitespace(stripSwiftNonCode(viewEntry.value));

  group('issue #519 — blocked custom-scheme report wiring', () {
    test(
        'decidePolicyFor defaultBehaviour reports a main-frame custom scheme '
        'that no host policy handled', () {
      expect(
          view,
          contains(
              'self.reportUnhandledCustomScheme(navigationAction.request)'));
      // The report is guarded by the deferToHost decision AND the main frame,
      // so sub-frame navigations and host-handled schemes are not reported.
      final block = _block(view, 'preDelegateDecision == .deferToHost');
      expect(block, contains('navigationAction.targetFrame?.isMainFrame'));
      expect(block, contains('self.reportUnhandledCustomScheme(navigationAction.request)'));
    });

    test(
        'reportUnhandledCustomScheme fires onLoadStart and '
        'onReceivedError(URLError.unsupportedURL)', () {
      final report = _block(view, 'func reportUnhandledCustomScheme');
      expect(report, contains('channelDelegate?.onLoadStart(url: request.url?.absoluteString)'));
      expect(report, contains('channelDelegate?.onReceivedError('));
      expect(report, contains('URLError.unsupportedURL.rawValue'));
    });
  });
}