// Issue #371 — the headless WebView lifecycle contract, Android side.
//
// Mirrors the iOS contract test: the Dart half drives the real
// [AndroidHeadlessInAppWebView] against a mocked shared channel, the Java half
// is a source contract over the native manager and the headless view.
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_android/src/in_app_webview/headless_in_app_webview.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

const _sharedChannelName = 'wtf.zikzak/flutter_headless_inappwebview';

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

Map<String, String> javaSources() {
  final root = Directory(
    'android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/'
    'headless_in_app_webview',
  );
  final out = <String, String>{};
  for (final entity in root.listSync(recursive: true)) {
    if (entity is! File || !entity.path.endsWith('.java')) continue;
    out[entity.path] = entity.readAsStringSync();
  }
  return out;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('AndroidHeadlessInAppWebView disposal (issue #371 R1/R6)', () {
    late _SharedChannelProbe probe;

    setUp(() {
      probe = _SharedChannelProbe()..install();
    });

    tearDown(() {
      probe.uninstall();
    });

    AndroidHeadlessInAppWebView buildHeadless() => AndroidHeadlessInAppWebView(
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
    });

    test('the live cap is propagated through the shared manager channel',
        () async {
      await AndroidHeadlessInAppWebView.setMaxLiveWebViews(6);

      expect(probe.calls, hasLength(1));
      expect(probe.calls.single.method, 'setMaxLiveWebViews');
      expect((probe.calls.single.arguments as Map)['maxLiveWebViews'], 6);
    });
  });

  group('Android native headless lifecycle (issue #371 source contract)', () {
    test(
      'the manager routes dispose, reads the id defensively and caps live views',
      () {
        final sources = javaSources();
        final managerPath = sources.keys.firstWhere(
          (p) => p.endsWith('HeadlessInAppWebViewManager.java'),
        );
        final manager = sources[managerPath]!;

        expect(manager, contains('case "dispose"'), reason: 'R1');
        expect(
          manager,
          isNot(contains('(String) call.argument("id")')),
          reason: 'R2: the id must be read without an unchecked cast throwing',
        );
        expect(manager, contains('call.argument("id")'), reason: 'R2');
        expect(manager, contains('maxLiveWebViews'), reason: 'R4');
        expect(manager, contains('result.error('), reason: 'R4: fail loudly');
      },
    );

    test('the native cap is mutable and set through the manager channel', () {
      final sources = javaSources();
      final managerPath = sources.keys.firstWhere(
        (p) => p.endsWith('HeadlessInAppWebViewManager.java'),
      );
      final manager = sources[managerPath]!;

      expect(manager, contains('public static volatile int maxLiveWebViews = 3'));
      expect(manager, contains('case "setMaxLiveWebViews":'));
      expect(manager, contains('value < 1'));
      expect(manager, contains('maxLiveWebViews = (int) value;'));
    });

    test(
      'a create at the cap recycles the least-recently-used live instance '
      '(cap queue)',
      () {
        final sources = javaSources();
        final managerPath = sources.keys.firstWhere(
          (p) => p.endsWith('HeadlessInAppWebViewManager.java'),
        );
        final manager = sources[managerPath]!;

        expect(
          manager,
          contains('leastRecentlyUsedId()'),
          reason: 'cap queue: a create at the cap evicts the LRU live id, '
              'not the longest-lived one',
        );
        expect(
          manager,
          contains('dispose(victim)'),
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

    test('the headless view lives in a dedicated off-screen container', () {
      final sources = javaSources();
      final viewPath = sources.keys.firstWhere(
        (p) => p.endsWith('HeadlessInAppWebView.java'),
      );
      final view = sources[viewPath]!;

      expect(
        view,
        isNot(contains('mainView.addView(view, 0)')),
        reason: 'R3: never a child of the activity content view',
      );
      expect(
        view,
        contains('HeadlessWebViewContainer'),
        reason: 'R3: the dedicated container hosts the view',
      );
      expect(
        sources.keys.any((p) => p.endsWith('HeadlessWebViewContainer.java')),
        isTrue,
        reason: 'R3: the container must exist as its own source file',
      );
    });
  });
}
