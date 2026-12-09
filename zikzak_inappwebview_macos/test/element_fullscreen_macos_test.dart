// Issue #502 regression contract (macOS). `isElementFullscreenEnabled` was
// declared (default true), read back from WebKit in `getRealSettings()`, and
// never applied to `WKWebViewConfiguration.preferences` on macOS. Apple's
// default is `false`, so every embedded macOS WKWebView had the Fullscreen API
// disabled (`document.documentElement.requestFullscreen` is `undefined`) no
// matter what the consumer requested. iOS applies the same flag at creation;
// this pins the macOS parity port.
//
// Executable on any host (no Xcode required) — these read the Swift sources as
// text, the #316/#327/#328/#331 source-contract precedent. They are evidence
// about code shape; the CI build-macos job is what proves the package
// compiles.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'support/swift_source.dart';

/// Index of the `}` matching the `{` at [open], or -1 when unterminated.
int matchingBrace(String code, int open) {
  var depth = 0;
  for (var i = open; i < code.length; i++) {
    if (code[i] == '{') {
      depth++;
    } else if (code[i] == '}') {
      depth--;
      if (depth == 0) return i;
    }
  }
  return -1;
}

/// The text between the `{` that opens the block at or after [start] and its
/// matching `}`. Empty when unterminated, so a caller's lookup fails loudly
/// instead of silently passing.
String blockBody(String code, int start) {
  final open = code.indexOf('{', start);
  if (open == -1) return '';
  final close = matchingBrace(code, open);
  return close == -1 ? '' : code.substring(open + 1, close);
}

void main() {
  group('macOS element fullscreen (bug #502)', () {
    late String webViewSource;
    late String settingsSource;
    late String initCode;
    late String setSettingsBody;

    setUp(() {
      final sources =
          '${packageMacosDir().path}/Sources/zikzak_inappwebview_macos';
      webViewSource = File('$sources/InAppWebView.swift').readAsStringSync();
      settingsSource = File('$sources/InAppWebViewSettings.swift')
          .readAsStringSync();

      // The designated creation initializer that builds the
      // WKWebViewConfiguration, before the next top-level member.
      initCode = functionBody(webViewSource, '\n    init(');
      setSettingsBody = functionBody(
        webViewSource,
        'func setSettings(newSettings:',
      );
    });

    test('AC1: the creation path applies the requested value to '
        'WKPreferences inside the macOS 12.3 availability gate', () {
      final code = stripSwiftNonCode(initCode);
      expect(
        RegExp(r'configuration\.preferences\.isElementFullscreenEnabled\s*=')
            .hasMatch(code),
        isTrue,
        reason:
            'The macOS creation path must write '
            'configuration.preferences.isElementFullscreenEnabled. It only '
            'ever read the value back before this fix (issue #502).',
      );

      // The write must live inside `#available(macOS 12.3, *)`: the
      // preference exists since macOS 12.3, while the package floor is 12.0.
      var gated = false;
      final gate = RegExp(r'#available\(macOS 12\.3, \*\)');
      for (final match in gate.allMatches(code)) {
        if (blockBody(
          code,
          match.start,
        ).contains('configuration.preferences.isElementFullscreenEnabled')) {
          gated = true;
          break;
        }
      }
      expect(
        gated,
        isTrue,
        reason:
            'isElementFullscreenEnabled is a macOS 12.3+ WKPreferences '
            'property; a 13.3 gate skips 12.3-13.2 and an unguarded write '
            'breaks the macOS 12.0-12.2 build.',
      );
    });

    test('AC2: the write happens before super.init, while the configuration '
        'is still mutable', () {
      final code = stripSwiftNonCode(initCode);
      final write = code.indexOf(
        'configuration.preferences.isElementFullscreenEnabled',
      );
      final superInit = code.indexOf('super.init(');
      expect(write, greaterThanOrEqualTo(0));
      expect(superInit, greaterThanOrEqualTo(0));
      expect(
        write,
        lessThan(superInit),
        reason:
            'WKWebView copies its configuration at init: a write after '
            'super.init is a silent no-op (the exact bug class of #502).',
      );
    });

    test('AC3: the requested value is what creation writes (not a hardcoded '
        'constant)', () {
      // String literals survive in the raw body, so the key is visible here.
      expect(
        RegExp(r'settingsMap\["isElementFullscreenEnabled"\]')
            .hasMatch(initCode),
        isTrue,
        reason:
            'The creation path must read the consumer-requested '
            'isElementFullscreenEnabled out of the settings map.',
      );
    });

    test('AC3b: the default-true write is not nested in the settings-map '
        'unwrap (initialSettings may be null)', () {
      final code = stripSwiftNonCode(initCode);
      final write = code.indexOf(
        'configuration.preferences.isElementFullscreenEnabled',
      );
      // The data-store unwrap (with its brace), not the nested optional
      // binding the fullscreen read itself uses.
      final unwrap = code.indexOf('if let settingsMap = settingsMap {');
      expect(write, greaterThanOrEqualTo(0));
      expect(unwrap, greaterThanOrEqualTo(0));
      expect(
        write,
        lessThan(unwrap),
        reason:
            '`initialSettings` is optional on the Dart widget and the '
            'platform view forwards null for it; a write nested in `if let '
            'settingsMap` is skipped then, leaving WebKit\'s false default '
            'instead of the Dart-facing true.',
      );
    });

    test('AC4: a requested true is read back as true', () {
      final readBack = functionBody(settingsSource, 'func getRealSettings(');
      expect(
        RegExp(
          r'realSettings\["isElementFullscreenEnabled"\]\s*=\s*'
          r'configuration\.preferences\.isElementFullscreenEnabled',
        ).hasMatch(readBack),
        isTrue,
        reason:
            'getRealSettings() must report the APPLIED preference. With the '
            'creation write from AC1 in place this returns the requested '
            'true; without it, WebKit\'s default false (issue #502).',
      );
    });

    test('AC5: changing the setting at runtime is reported as '
        'creation-time only, not silently dropped', () {
      expect(
        RegExp(r'newSettingsMap\["isElementFullscreenEnabled"\]')
            .hasMatch(setSettingsBody),
        isTrue,
        reason:
            'setSettings must notice a runtime isElementFullscreenEnabled '
            'change.',
      );
      expect(
        setSettingsBody.contains('newSettings.isElementFullscreenEnabled'),
        isTrue,
        reason:
            'The runtime guard must compare the old and new '
            'isElementFullscreenEnabled values.',
      );
      expect(
        stripSwiftNonCode(setSettingsBody).contains(
          'configuration.preferences.isElementFullscreenEnabled',
        ),
        isTrue,
        reason:
            'The runtime guard must compare against the APPLIED preference, '
            'not the last requested settings value: `settings` is nil until '
            'the first call and equals the last request afterwards, so it '
            'misses a change after a null initial map and a repeated one '
            'after a warning.',
      );
      // Locate in the raw body (string-literal keys survive there), then
      // strip just that segment: the earlier webAuthenticationSupport guard
      // legitimately still uses `settings != nil`.
      final guardStart = setSettingsBody.indexOf(
        'newSettingsMap["isElementFullscreenEnabled"]',
      );
      final guardEnd = setSettingsBody.indexOf('if newSettingsMap["userAgent"]');
      expect(guardStart, greaterThanOrEqualTo(0));
      expect(guardEnd, greaterThan(guardStart));
      final guard = stripSwiftNonCode(
        setSettingsBody.substring(guardStart, guardEnd),
      );
      expect(
        RegExp(r'settings != nil').hasMatch(guard),
        isFalse,
        reason:
            'Comparing against the applied preference already stays silent '
            'during creation (the creation write made them equal); a '
            'settings != nil guard would make the warning dead after a null '
            'initial map.',
      );
      final warning = RegExp(
        r'print\(\s*"[^"]*isElementFullscreenEnabled[^"]*"',
      ).firstMatch(setSettingsBody);
      expect(
        warning,
        isNotNull,
        reason:
            'A runtime change cannot reach the immutable '
            'WKWebViewConfiguration; it must be reported (the '
            'webAuthenticationSupport precedent), not dropped in silence.',
      );
    });

    test('AC6: the fullscreen callback exception is documented next to '
        'isInFullscreen', () {
      final at = webViewSource.indexOf('case "isInFullscreen":');
      expect(
        at,
        greaterThanOrEqualTo(0),
        reason: 'isInFullscreen handler not found',
      );
      final handler = webViewSource.substring(
        at,
        at + 900 > webViewSource.length ? webViewSource.length : at + 900,
      );
      expect(
        handler.contains('onEnterFullscreen') &&
            handler.contains('onExitFullscreen'),
        isTrue,
        reason:
            'onEnterFullscreen / onExitFullscreen have no emitter in the '
            'macOS Swift, while the Dart docs claim '
            'NSWindow.didEnterFullScreenNotification. Document the '
            'exception where isInFullscreen is documented, so a consumer '
            'does not attach a callback that can never run (issue #502).',
      );
    });
  });
}
