import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';
import 'package:zikzak_inappwebview_macos/src/in_app_webview/in_app_webview_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MacOSInAppWebViewController controller;

  setUp(() {
    final widgetParams = PlatformInAppWebViewWidgetCreationParams(
      controllerFromPlatform: (c) => c,
    );
    final controllerParams = PlatformInAppWebViewControllerCreationParams(
      id: 12345,
      webviewParams: widgetParams,
    );
    controller = MacOSInAppWebViewController(controllerParams);
  });

  tearDown(() {
    controller.dispose();
  });

  group('addJavaScriptHandler', () {
    test('stores a handler that can be checked with hasJavaScriptHandler', () {
      controller.addJavaScriptHandler(
        handlerName: 'testHandler',
        callback: (args) async => 'result',
      );
      expect(
        controller.hasJavaScriptHandler(handlerName: 'testHandler'),
        isTrue,
      );
    });

    test('handler returns the correct result via removeJavaScriptHandler', () {
      controller.addJavaScriptHandler(
        handlerName: 'anotherHandler',
        callback: (args) async => 42,
      );
      final removed = controller.removeJavaScriptHandler(
        handlerName: 'anotherHandler',
      );
      expect(removed, isNotNull);
      expect(
        controller.hasJavaScriptHandler(handlerName: 'anotherHandler'),
        isFalse,
      );
    });

    test('replacing an existing handler overwrites it', () {
      controller.addJavaScriptHandler(
        handlerName: 'overwrite',
        callback: (args) async => 'first',
      );
      controller.addJavaScriptHandler(
        handlerName: 'overwrite',
        callback: (args) async => 'second',
      );
      expect(controller.hasJavaScriptHandler(handlerName: 'overwrite'), isTrue);
    });
  });

  group('callHandler channel contract', () {
    Future<dynamic> invokeHandler(dynamic callbackResult) {
      controller.addJavaScriptHandler(
        handlerName: 'channelContract',
        callback: (args) async => callbackResult,
      );
      return controller.handleMethod(
        const MethodCall('callHandler', {
          'handlerName': 'channelContract',
          'args': '[]',
        }),
      );
    }

    test('returns null as JSON text for the native bridge', () async {
      expect(await invokeHandler(null), 'null');
    });

    test('returns strings as JSON text for the native bridge', () async {
      expect(await invokeHandler('ready'), '"ready"');
    });

    test('returns objects as JSON text for the native bridge', () async {
      expect(await invokeHandler({'ready': true}), '{"ready":true}');
    });
  });

  group('removeJavaScriptHandler', () {
    test('returns null when handler does not exist', () {
      final result = controller.removeJavaScriptHandler(
        handlerName: 'nonExistent',
      );
      expect(result, isNull);
    });

    test('returns the callback when handler exists', () {
      controller.addJavaScriptHandler(
        handlerName: 'removable',
        callback: (args) async => true,
      );
      final removed = controller.removeJavaScriptHandler(
        handlerName: 'removable',
      );
      expect(removed, isNotNull);
      expect(removed!, isA<JavaScriptHandlerCallback>());
    });

    test('handler no longer exists after removal', () {
      controller.addJavaScriptHandler(
        handlerName: 'temp',
        callback: (args) async => 'value',
      );
      controller.removeJavaScriptHandler(handlerName: 'temp');
      expect(controller.hasJavaScriptHandler(handlerName: 'temp'), isFalse);
    });
  });

  group('hasJavaScriptHandler', () {
    test('returns false for never-added handler', () {
      expect(
        controller.hasJavaScriptHandler(handlerName: 'neverAdded'),
        isFalse,
      );
    });

    test('returns true after adding, false after removing', () {
      controller.addJavaScriptHandler(
        handlerName: 'toggle',
        callback: (args) async => 'on',
      );
      expect(controller.hasJavaScriptHandler(handlerName: 'toggle'), isTrue);
      controller.removeJavaScriptHandler(handlerName: 'toggle');
      expect(controller.hasJavaScriptHandler(handlerName: 'toggle'), isFalse);
    });
  });

  group('dispose', () {
    test('clears all handlers', () {
      controller.addJavaScriptHandler(
        handlerName: 'persist',
        callback: (args) async => 'value',
      );
      controller.addJavaScriptHandler(
        handlerName: 'persist2',
        callback: (args) async => 'value2',
      );
      controller.dispose();
      expect(controller.hasJavaScriptHandler(handlerName: 'persist'), isFalse);
      expect(controller.hasJavaScriptHandler(handlerName: 'persist2'), isFalse);
    });
  });

  group('onWebContentProcessDidTerminate', () {
    test(
      'invokes the callback when the method is dispatched (issue #194)',
      () async {
        var invoked = false;
        final widgetParams = PlatformInAppWebViewWidgetCreationParams(
          controllerFromPlatform: (c) => c,
          onWebContentProcessDidTerminate: (c) {
            invoked = true;
          },
        );
        final controllerParams = PlatformInAppWebViewControllerCreationParams(
          id: 12345,
          webviewParams: widgetParams,
        );
        final ctl = MacOSInAppWebViewController(controllerParams);

        await ctl.handleMethod(
          const MethodCall('onWebContentProcessDidTerminate'),
        );

        expect(invoked, isTrue);
        ctl.dispose();
      },
    );

    test('does not throw when no callback is registered', () async {
      // controller in setUp has no onWebContentProcessDidTerminate callback
      await controller.handleMethod(
        const MethodCall('onWebContentProcessDidTerminate'),
      );
      // reaching here without throwing is the assertion
    });
  });

  // Regression test for issue #192:
  // https://github.com/arrrrny/zikzak_inappwebview/issues/192
  //
  // On macOS, `InAppWebView.swift` `decidePolicyFor navigationAction:` used
  // to invoke `shouldOverrideUrlLoading` on the method channel fire-and-
  // forget and then unconditionally call `decisionHandler(.allow)`. The fix
  // awaits the Dart-side response and maps the returned
  // `NavigationActionPolicy` int (0=cancel, 1=allow, 2=download) to the
  // `WKNavigationActionPolicy` handed to `decisionHandler`.
  //
  // These tests pin the *Dart-side* channel contract that the Swift fix
  // relies on: the integer returned by `handleMethod('shouldOverrideUrlLoading')`
  // must match `NavigationActionPolicy.*.toNativeValue()` so the native side
  // can decode it correctly.
  group('shouldOverrideUrlLoading channel contract (issue #192)', () {
    /// Build a `MethodCall` that mirrors the payload the macOS
    /// `InAppWebView.swift` sends to Dart when a navigation action is about
    /// to occur. Only the fields consumed by `NavigationAction.fromMap` are
    /// populated; the rest default to `null` on the Dart side.
    MethodCall shouldOverrideUrlLoadingCall(String url) {
      return MethodCall('shouldOverrideUrlLoading', {
        'navigationAction': {
          'request': {'url': url},
          'isForMainFrame': true,
        },
      });
    }

    test('returns ALLOW (1) when no callback is registered', () async {
      // `controller` from setUp has no `shouldOverrideUrlLoading` wired up.
      final result = await controller.handleMethod(
        shouldOverrideUrlLoadingCall('https://example.com'),
      );
      expect(result, NavigationActionPolicy.ALLOW.index);
    });

    test(
      'returns CANCEL (0) when the callback blocks a non-allowed scheme (intent:)',
      () async {
        final widgetParams = PlatformInAppWebViewWidgetCreationParams(
          controllerFromPlatform: (c) => c,
          shouldOverrideUrlLoading: (c, navigationAction) async {
            final url = navigationAction.request.url;
            if (url != null && url.scheme == 'intent') {
              return NavigationActionPolicy.CANCEL;
            }
            return NavigationActionPolicy.ALLOW;
          },
        );
        final controllerParams = PlatformInAppWebViewControllerCreationParams(
          id: 54321,
          webviewParams: widgetParams,
        );
        final ctrl = MacOSInAppWebViewController(controllerParams);
        addTearDown(ctrl.dispose);

        final blockedResult = await ctrl.handleMethod(
          shouldOverrideUrlLoadingCall('intent://example.com#Intent;end;'),
        );
        expect(
          blockedResult,
          NavigationActionPolicy.CANCEL.index,
          reason:
              'A blocked scheme must surface as CANCEL (0) so the macOS '
              'native side calls `decisionHandler(.cancel)` and stops the '
              'navigation. This is the exact regression from issue #192.',
        );

        final allowedResult = await ctrl.handleMethod(
          shouldOverrideUrlLoadingCall('https://example.com'),
        );
        expect(
          allowedResult,
          NavigationActionPolicy.ALLOW.index,
          reason: 'Allowed schemes must surface as ALLOW (1).',
        );
      },
    );

    test(
      'returns CANCEL (0) when the callback returns null (safe default)',
      () async {
        final widgetParams = PlatformInAppWebViewWidgetCreationParams(
          controllerFromPlatform: (c) => c,
          shouldOverrideUrlLoading: (c, navigationAction) async => null,
        );
        final controllerParams = PlatformInAppWebViewControllerCreationParams(
          id: 67890,
          webviewParams: widgetParams,
        );
        final ctrl = MacOSInAppWebViewController(controllerParams);
        addTearDown(ctrl.dispose);

        final result = await ctrl.handleMethod(
          shouldOverrideUrlLoadingCall('https://example.com'),
        );
        expect(
          result,
          NavigationActionPolicy.CANCEL.index,
          reason:
              'When the callback is registered but returns null, the Dart '
              'side must default to CANCEL so the native side never silently '
              'allows a navigation the user did not explicitly approve.',
        );
      },
    );
  });

  // Regression test for issue #197 / macOS scroll callbacks:
  // the native side emits onScrollChanged / onContentSizeChanged /
  // onOverScrolled, but the Dart dispatcher previously had no case arms and
  // fell through to `default:` throwing UnimplementedError. These tests pin the
  // Dart-side channel contract so a future refactor cannot silently re-break it.
  group('scroll callbacks (issue #197)', () {
    test('onScrollChanged invokes the callback with decoded x/y', () async {
      int? receivedX;
      int? receivedY;
      final widgetParams = PlatformInAppWebViewWidgetCreationParams(
        controllerFromPlatform: (c) => c,
        onScrollChanged: (c, x, y) {
          receivedX = x;
          receivedY = y;
        },
      );
      final controllerParams = PlatformInAppWebViewControllerCreationParams(
        id: 11111,
        webviewParams: widgetParams,
      );
      final ctl = MacOSInAppWebViewController(controllerParams);
      addTearDown(ctl.dispose);

      await ctl.handleMethod(MethodCall('onScrollChanged', {'x': 12, 'y': 34}));

      expect(receivedX, 12);
      expect(receivedY, 34);
    });

    test(
      'onContentSizeChanged invokes the callback with decoded sizes',
      () async {
        Size? oldSize;
        Size? newSize;
        final widgetParams = PlatformInAppWebViewWidgetCreationParams(
          controllerFromPlatform: (c) => c,
          onContentSizeChanged: (c, oldContentSize, newContentSize) {
            oldSize = oldContentSize;
            newSize = newContentSize;
          },
        );
        final controllerParams = PlatformInAppWebViewControllerCreationParams(
          id: 22222,
          webviewParams: widgetParams,
        );
        final ctl = MacOSInAppWebViewController(controllerParams);
        addTearDown(ctl.dispose);

        await ctl.handleMethod(
          MethodCall('onContentSizeChanged', {
            'oldContentSize': {'width': 100.0, 'height': 200.0},
            'newContentSize': {'width': 300.0, 'height': 400.0},
          }),
        );

        expect(oldSize, const Size(100, 200));
        expect(newSize, const Size(300, 400));
      },
    );

    test('onOverScrolled invokes the callback with decoded flags', () async {
      int? x;
      int? y;
      bool? clampedX;
      bool? clampedY;
      final widgetParams = PlatformInAppWebViewWidgetCreationParams(
        controllerFromPlatform: (c) => c,
        onOverScrolled: (c, xv, yv, cx, cy) {
          x = xv;
          y = yv;
          clampedX = cx;
          clampedY = cy;
        },
      );
      final controllerParams = PlatformInAppWebViewControllerCreationParams(
        id: 33333,
        webviewParams: widgetParams,
      );
      final ctl = MacOSInAppWebViewController(controllerParams);
      addTearDown(ctl.dispose);

      await ctl.handleMethod(
        MethodCall('onOverScrolled', {
          'x': 5,
          'y': 6,
          'clampedX': true,
          'clampedY': false,
        }),
      );

      expect(x, 5);
      expect(y, 6);
      expect(clampedX, isTrue);
      expect(clampedY, isFalse);
    });

    test('does not throw when no callback is registered', () async {
      // controller from setUp has no scroll callbacks wired up.
      await controller.handleMethod(
        MethodCall('onScrollChanged', {'x': 0, 'y': 0}),
      );
      await controller.handleMethod(
        MethodCall('onContentSizeChanged', {
          'oldContentSize': {'width': 0.0, 'height': 0.0},
          'newContentSize': {'width': 0.0, 'height': 0.0},
        }),
      );
      await controller.handleMethod(
        MethodCall('onOverScrolled', {
          'x': 0,
          'y': 0,
          'clampedX': false,
          'clampedY': false,
        }),
      );
      // reaching here without throwing is the assertion: the three case arms
      // exist and the default throw is no longer hit for these method names.
    });
  });

  group('onDownloadStartRequest dispatch (issue #339)', () {
    test(
      'routes a native download event to the webview params callback',
      () async {
        DownloadStartRequest? received;
        final widgetParams = PlatformInAppWebViewWidgetCreationParams(
          controllerFromPlatform: (c) => c,
          onDownloadStartRequest: (controller, request) {
            received = request;
          },
        );
        final downloadController = MacOSInAppWebViewController(
          PlatformInAppWebViewControllerCreationParams(
            id: 339,
            webviewParams: widgetParams,
          ),
        );

        addTearDown(downloadController.dispose);

        await downloadController.handleMethod(
          const MethodCall('onDownloadStartRequest', <String, dynamic>{
            'url': 'https://example.com/report.zip',
            'userAgent': null,
            'contentDisposition': 'attachment; filename="report.zip"',
            'mimeType': 'application/zip',
            'contentLength': 1234,
            'suggestedFilename': 'report.zip',
            'textEncodingName': null,
          }),
        );

        expect(received, isNotNull);
        expect(received!.url, WebUri('https://example.com/report.zip'));
        expect(received!.userAgent, isNull);
        expect(
          received!.contentDisposition,
          'attachment; filename="report.zip"',
        );
        expect(received!.mimeType, 'application/zip');
        expect(received!.contentLength, 1234);
        expect(received!.suggestedFilename, 'report.zip');
        expect(received!.textEncodingName, isNull);
      },
    );

    test('does not throw when no callback is registered', () async {
      // controller from setUp has no download callback wired up.
      await controller.handleMethod(
        const MethodCall('onDownloadStartRequest', <String, dynamic>{
          'url': 'https://example.com/report.zip',
          'contentLength': 0,
        }),
      );
      // reaching here without throwing is the assertion: the case arm exists
      // and the default throw is no longer hit for this method name.
    });

    test('drops a malformed event with a null arguments map', () async {
      DownloadStartRequest? received;
      final widgetParams = PlatformInAppWebViewWidgetCreationParams(
        controllerFromPlatform: (c) => c,
        onDownloadStartRequest: (controller, request) {
          received = request;
        },
      );
      final downloadController = MacOSInAppWebViewController(
        PlatformInAppWebViewControllerCreationParams(
          id: 340,
          webviewParams: widgetParams,
        ),
      );

      addTearDown(downloadController.dispose);

      // The entity requires a url, so a url-less event is dropped instead of
      // throwing out of the decoder.
      await downloadController.handleMethod(
        const MethodCall('onDownloadStartRequest', null),
      );
      await downloadController.handleMethod(
        const MethodCall('onDownloadStartRequest', <String, dynamic>{}),
      );

      expect(received, isNull);
    });

    test('drops a malformed event with a non-map payload or unusable url',
        () async {
      DownloadStartRequest? received;
      final widgetParams = PlatformInAppWebViewWidgetCreationParams(
        controllerFromPlatform: (c) => c,
        onDownloadStartRequest: (controller, request) {
          received = request;
        },
      );
      final downloadController = MacOSInAppWebViewController(
        PlatformInAppWebViewControllerCreationParams(
          id: 341,
          webviewParams: widgetParams,
        ),
      );

      addTearDown(downloadController.dispose);

      // A non-map payload fails the guard instead of throwing in the cast;
      // a non-String url fails the entity's required-url decode; an
      // empty-string url would fire the callback with an empty WebUri.
      await downloadController.handleMethod(
        const MethodCall('onDownloadStartRequest', 'not-a-map'),
      );
      await downloadController.handleMethod(
        const MethodCall('onDownloadStartRequest', <String, dynamic>{
          'url': 341,
        }),
      );
      await downloadController.handleMethod(
        const MethodCall('onDownloadStartRequest', <String, dynamic>{
          'url': '',
        }),
      );

      expect(received, isNull);
    });

    test('drops a well-shaped-url payload with a type-mismatched field',
        () async {
      DownloadStartRequest? received;
      final widgetParams = PlatformInAppWebViewWidgetCreationParams(
        controllerFromPlatform: (c) => c,
        onDownloadStartRequest: (controller, request) {
          received = request;
        },
      );
      final downloadController = MacOSInAppWebViewController(
        PlatformInAppWebViewControllerCreationParams(
          id: 342,
          webviewParams: widgetParams,
        ),
      );

      addTearDown(downloadController.dispose);

      // The url guard only inspects `url`, so a payload with a real url but a
      // type-mismatched sibling field still reaches the generated decoder.
      // `contentLength` is decoded as `(v as num).toInt()`, and the checked
      // decoder rethrows the resulting TypeError as a CheckedFromJsonException
      // — an Exception, not an Error, so the channel wrapper's `on Error` does
      // not catch it. handleMethod must drop the event rather than propagate.
      await downloadController.handleMethod(
        const MethodCall('onDownloadStartRequest', <String, dynamic>{
          'url': 'https://example.com/f.zip',
          'contentLength': 'oops',
        }),
      );
      await downloadController.handleMethod(
        const MethodCall('onDownloadStartRequest', <String, dynamic>{
          'url': 'https://example.com/f.zip',
          'suggestedFilename': 342,
        }),
      );

      expect(received, isNull);
    });
  });

  group('reloadFromOrigin (issue #397)', () {
    test(
        'invokes the reloadFromOrigin method-channel call instead of throwing '
        'UnimplementedError', () async {
      final calls = <MethodCall>[];
      const channel = MethodChannel('dev.zuzu/zikzak_inappwebview_12345');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return null;
      });
      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null);
      });

      // The platform-interface default throws UnimplementedError before any
      // method-channel call; the macOS override must reach the native
      // dispatch case (InAppWebView.swift case "reloadFromOrigin"), which
      // calls the official WKWebView.reloadFromOrigin().
      await controller.reloadFromOrigin();

      expect(calls, hasLength(1));
      expect(calls.single.method, 'reloadFromOrigin');
    });
  });

  // The four user-script overrides. The platform-interface defaults throw
  // UnimplementedError, and macOS shipped without them: the Swift side has
  // always handled `addUserScript` / `removeUserScript` /
  // `removeUserScriptsByGroupName` / `removeAllUserScripts`
  // (InAppWebView.swift), so every Dart-side call died at the first await
  // with the native capability already in place. zuraffa_browser's live
  // time-zone switch is the caller that made it visible.
  group('user script overrides', () {
    late List<MethodCall> calls;

    setUp(() {
      calls = <MethodCall>[];
      const channel = MethodChannel('dev.zuzu/zikzak_inappwebview_12345');
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return true;
      });
      addTearDown(() {
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
            .setMockMethodCallHandler(channel, null);
      });
    });

    UserScript script({
      String source = 'console.log(1);',
      UserScriptInjectionTime injectionTime = UserScriptInjectionTime.AT_DOCUMENT_START,
      String? groupName,
    }) => UserScript.fromTrusted(
      source: source,
      injectionTimeWire: injectionTime.index,
      groupName: groupName,
    );

    test('addUserScript reaches the native dispatch case instead of throwing', () async {
      await controller.addUserScript(userScript: script(source: 'a();'));

      expect(calls, hasLength(1));
      expect(calls.single.method, 'addUserScript');
      expect((await (calls.single.arguments as Map)['userScript'] as Map)['source'], 'a();');
    });

    test('a repeated addUserScript is a no-op — the native side would stack it', () async {
      final userScript = script(source: 'a();');
      await controller.addUserScript(userScript: userScript);
      await controller.addUserScript(userScript: userScript);

      expect(calls, hasLength(1), reason: 'the second add must not reach the native side');
    });

    test('addUserScripts adds each script in order', () async {
      await controller.addUserScripts(
        userScripts: <UserScript>[script(source: 'a();'), script(source: 'b();')],
      );

      expect(calls.map((c) => c.method), <String>['addUserScript', 'addUserScript']);
    });

    test('removeUserScriptsByGroupName reaches the native dispatch case', () async {
      await controller.addUserScript(userScript: script(groupName: 'zone'));
      calls.clear();

      await controller.removeUserScriptsByGroupName(groupName: 'zone');

      expect(calls, hasLength(1));
      expect(calls.single.method, 'removeUserScriptsByGroupName');
      expect((calls.single.arguments as Map)['groupName'], 'zone');
    });

    test('removeUserScript answers false for a script it never added', () async {
      final removed = await controller.removeUserScript(userScript: script(source: 'never-added();'));

      expect(removed, isFalse);
      expect(calls, isEmpty, reason: 'nothing to remove — no native call');
    });

    test('removeUserScript removes a tracked script and passes its index natively', () async {
      final first = script(source: 'a();');
      final second = script(source: 'b();');
      await controller.addUserScript(userScript: first);
      await controller.addUserScript(userScript: second);
      calls.clear();

      final removed = await controller.removeUserScript(userScript: second);

      expect(removed, isTrue);
      expect(calls.single.method, 'removeUserScript');
      expect((calls.single.arguments as Map)['index'], 1);
    });
  });
}
