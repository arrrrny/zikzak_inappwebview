import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Source-contract test for the shared Flutter SDK floor (issue #498).
///
/// OpenHarmony Flutter lags upstream by ~3 minor versions (upstream 3.50 ≈
/// OH 3.47). A single shared floor of 3.50 made the published OHOS package
/// (`zikzak_inappwebview_ohos`, declared `>=3.47.0`) unresolvable against its
/// own dependency chain on OH Flutter, because pub rejects the stack before a
/// line compiles. A split floor is impossible: the umbrella directly depends
/// on `zikzak_inappwebview_ios` and pub resolves regular dependencies
/// regardless of target platform, so the shared chain must sit at 3.47 and the
/// iOS rendering-path minimum (#331) is documented and CI-gated instead.
const _sharedFloorPackages = <String>[
  'zikzak_inappwebview',
  'zikzak_inappwebview_platform_interface',
  'zikzak_inappwebview_android',
  'zikzak_inappwebview_ios',
  'zikzak_inappwebview_macos',
  'zikzak_inappwebview_linux',
  'zikzak_inappwebview_web',
  'zikzak_inappwebview_windows',
  'zikzak_webview_windows',
];

bool _isRoot(String dir) =>
    Directory('$dir/zikzak_inappwebview_ohos').existsSync() &&
    Directory('$dir/.github').existsSync();

String? _walkUp(String start) {
  var dir = start;
  while (true) {
    if (_isRoot(dir)) return dir;
    final parent = Directory(dir).parent.path;
    if (parent == dir) return null;
    dir = parent;
  }
}

String _repoRoot(Uri testUri) {
  // flutter test runs with the package root as the working directory.
  return _walkUp(Directory.current.path) ??
      _walkUp(testUri.toFilePath()) ??
      fail('could not locate the monorepo root from $testUri');
}

String _flutterFloor(String packageDir) {
  final pubspec = File('$packageDir/pubspec.yaml').readAsStringSync();
  final match = RegExp(
    r'''^\s*flutter:\s*['"]?>=([0-9.]+)''',
    multiLine: true,
  ).firstMatch(pubspec);
  if (match == null) {
    fail('no `flutter:` floor declared in $packageDir/pubspec.yaml');
  }
  return match.group(1)!;
}

void main() {
  group('shared Flutter SDK floor (FR-498)', () {
    test('every shared-chain package declares the 3.47.0 floor', () {
      final root = _repoRoot(Platform.script);
      for (final package in _sharedFloorPackages) {
        expect(
          _flutterFloor('$root/$package'),
          '3.47.0',
          reason:
              '$package must keep the shared floor at 3.47.0 so the '
              'OHOS consumer resolves on OH Flutter 3.47.x',
        );
      }
    });

    test('the OHOS package floor matches the shared floor', () {
      final root = _repoRoot(Platform.script);
      expect(_flutterFloor('$root/zikzak_inappwebview_ohos'), '3.47.0');
    });
  });

  group('iOS rendering-path 3.50 requirement is documented (FR-498)', () {
    test('README names 3.50.0 for the iOS platform-view rendering path', () {
      final root = _repoRoot(Platform.script);
      final readme = File('$root/README.md').readAsStringSync();
      expect(readme, contains('3.50.0'));
      expect(
        readme.toLowerCase(),
        contains('ios'),
        reason: 'README must tie the 3.50.0 note to the iOS rendering path',
      );
    });

    test('iOS CI job pins Flutter 3.50.0 for the rendering path', () {
      final root = _repoRoot(Platform.script);
      final ci = File('$root/.github/workflows/ci.yml').readAsStringSync();
      final buildIso = RegExp(r'build-ios:[\s\S]*?flutter-version:\s*3\.50\.0')
          .hasMatch(ci);
      expect(
        buildIso,
        isTrue,
        reason:
            'the iOS build job must stay on Flutter 3.50.0 — the first '
            'stable with the #331 platform-view rendering fix',
      );
    });
  });
}
