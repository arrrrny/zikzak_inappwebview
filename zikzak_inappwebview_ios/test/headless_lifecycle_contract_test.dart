// Issue #371 — the headless WebView lifecycle contract, iOS side.
//
// The Dart half drives the real [IOSHeadlessInAppWebView] against a mocked
// method channel and asserts that disposal now goes through the SHARED
// manager channel (the only channel the native manager routes on), and that
// a failing native dispose is recorded instead of swallowed.
//
// The second group is a SOURCE-SHAPE regression guard, NOT a behavioural
// contract: it greps the Swift sources for the shapes the fix removed
// (`as! String`, `arguments!`, `insertSubview(view, at: 0)`). It cannot
// observe the shared `dispose` case actually running, the cap actually
// enforcing, or the container actually being reached — this repo already saw
// 73 green source-contract tests while the macOS package did not compile at
// all. Behaviour over the Swift sources lives in
// `example/integration_test/headless_lifecycle_test.dart`, which runs on the
// iOS Simulator.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_ios/src/in_app_webview/headless_in_app_webview.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

const _sharedChannelName = 'wtf.zikzak/flutter_headless_inappwebview';

/// Records the method calls that reach the shared headless manager channel.
class _SharedChannelProbe {
  final calls = <MethodCall>[];

  void install() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel(_sharedChannelName), (
          call,
        ) async {
          calls.add(call);
          return true;
        });
  }

  void uninstall() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel(_sharedChannelName),
          null,
        );
  }
}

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

Map<String, String> managerSources() {
  final sources = swiftSources();
  return {
    for (final entry in sources.entries)
      if (entry.key.contains('/HeadlessInAppWebView/')) entry.key: entry.value,
  };
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('IOSHeadlessInAppWebView disposal (issue #371 R1/R6)', () {
    late _SharedChannelProbe probe;

    setUp(() {
      probe = _SharedChannelProbe()..install();
    });

    tearDown(() {
      probe.uninstall();
    });

    IOSHeadlessInAppWebView buildHeadless() => IOSHeadlessInAppWebView(
      PlatformHeadlessInAppWebViewCreationParams(
        initialUrlRequest: URLRequest.fromTrusted(urlWire: WebUri('https://example.com').toString()),
      ),
    );

    test(
      'dispose is sent on the shared manager channel with the instance id',
      () async {
        final headless = buildHeadless();
        await headless.run();
        probe.calls.clear();

        await headless.dispose();

        final disposeCalls = probe.calls.where((c) => c.method == 'dispose');
        expect(
          disposeCalls,
          hasLength(1),
          reason:
              'R1: the shared manager channel must be the dispose path '
              '(the per-instance channel is not routed by the native manager)',
        );
        expect(
          (disposeCalls.single.arguments as Map)['id'],
          headless.id,
          reason: 'the shared channel routes on the id argument',
        );
      },
    );

    test('a failing native dispose is recorded, not swallowed', () async {
      final headless = buildHeadless();
      await headless.run();
      probe.uninstall();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(const MethodChannel(_sharedChannelName), (
            call,
          ) async {
            if (call.method == 'dispose') {
              throw PlatformException(code: 'dispose_failed');
            }
            return true;
          });

      await headless.dispose();

      expect(
        headless.lastDisposeError,
        isA<PlatformException>(),
        reason: 'R6: a failed native dispose must be inspectable by the caller',
      );
      probe.install();
    });

    test('lastDisposeError is null after a successful dispose', () async {
      final headless = buildHeadless();
      await headless.run();

      await headless.dispose();

      expect(headless.lastDisposeError, isNull);
    });

    test('the live cap is propagated through the shared manager channel',
        () async {
      await IOSHeadlessInAppWebView.setMaxLiveWebViews(6);

      expect(probe.calls, hasLength(1));
      expect(probe.calls.single.method, 'setMaxLiveWebViews');
      expect((probe.calls.single.arguments as Map)['maxLiveWebViews'], 6);
    });
  });

  group('iOS native headless lifecycle (issue #371 source contract)', () {
    test('the manager routes dispose and reads the id defensively', () {
      final managers = managerSources();
      expect(managers, isNotEmpty, reason: 'no HeadlessInAppWebView sources');

      final managerPath = managers.keys.firstWhere(
        (p) => p.endsWith('HeadlessInAppWebViewManager.swift'),
      );
      final manager = managers[managerPath]!;

      expect(
        manager,
        contains('case "dispose"'),
        reason: 'R1: the shared manager channel must accept dispose',
      );
      expect(
        manager,
        isNot(contains('as! String')),
        reason: 'R2: a shared-channel call without an id must not trap',
      );
      expect(
        manager,
        isNot(contains('arguments!')),
        reason: 'R2: channel arguments must not be force-unwrapped',
      );
      expect(
        manager,
        contains('maxLiveWebViews'),
        reason: 'R4: the manager must cap live headless WebViews',
      );
      expect(
        manager,
        contains('FlutterError'),
        reason: 'R4: exceeding the cap must fail loudly, not silently grow',
      );
    });

    test('the native cap is mutable and set through the manager channel', () {
      final managers = managerSources();
      final managerPath = managers.keys.firstWhere(
        (p) => p.endsWith('HeadlessInAppWebViewManager.swift'),
      );
      final manager = managers[managerPath]!;

      expect(manager, contains('static var maxLiveWebViews = 3'));
      expect(manager, contains('case "setMaxLiveWebViews":'));
      expect(manager, contains('value >= 1'));
      expect(
        manager,
        contains('HeadlessInAppWebViewManager.maxLiveWebViews = value'),
      );
    });

    test(
      'a create at the cap recycles the least-recently-used live instance '
      '(cap queue)',
      () {
        final managers = managerSources();
        final managerPath = managers.keys.firstWhere(
          (p) => p.endsWith('HeadlessInAppWebViewManager.swift'),
        );
        final manager = managers[managerPath]!;

        expect(
          manager,
          contains('leastRecentlyUsedId()'),
          reason: 'cap queue: a create at the cap evicts the LRU live id, '
              'not the longest-lived one',
        );
        expect(
          manager,
          contains('dispose(id: victim)'),
          reason: 'cap queue: eviction tears down the native WebView, '
              'not only the map entry',
        );
        expect(
          manager.indexOf('leastRecentlyUsedId()'),
          lessThan(manager.indexOf('"headless_cap_exceeded"')),
          reason: 'cap queue: eviction is attempted before the hard failure',
        );
        expect(
          manager,
          contains('notifyEvicted()'),
          reason: 'cap queue: the Dart owner is told of the eviction before '
              'the per-instance handler is cleared',
        );
      },
    );

    test('headless views are hosted in a dedicated off-screen container', () {
      final sources = swiftSources();
      final headlessPath = sources.keys.firstWhere(
        (p) => p.endsWith('HeadlessInAppWebView/HeadlessInAppWebView.swift'),
      );
      final headless = sources[headlessPath]!;

      expect(
        headless,
        isNot(contains('insertSubview(view, at: 0)')),
        reason: 'R3: a headless view must never be parked in the key window',
      );
      expect(
        headless,
        contains('HeadlessWebViewContainer'),
        reason: 'R3: the view is hosted by the dedicated container',
      );
      expect(
        sources.keys.any((p) => p.endsWith('HeadlessWebViewContainer.swift')),
        isTrue,
        reason: 'R3: the container must exist as its own source file',
      );
    });
  });
}
