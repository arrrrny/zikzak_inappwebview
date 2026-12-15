import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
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

  group('setContextMenu', () {
    setUp(() {
      // Mock the method channel so invokeMethod doesn't throw
      // MissingPluginException.
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('dev.zuzu/zikzak_inappwebview_12345'),
            (MethodCall call) async {
              if (call.method == 'setContextMenu') {
                return true;
              }
              return null;
            },
          );
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('dev.zuzu/zikzak_inappwebview_12345'),
            null,
          );
    });

    test('is overridden and does not throw', () async {
      // The method should exist and be callable without throwing.
      await controller.setContextMenu(null);
    });

    test('accepts a ContextMenu with menu items', () async {
      final contextMenu = ContextMenu(
        menuItems: [
          ContextMenuItem(id: 10, title: 'Item 1', action: () {}),
          ContextMenuItem(id: 42, title: 'Item 2', action: () {}),
        ],
      );
      // Should not throw — the native channel will receive the call.
      await controller.setContextMenu(contextMenu);
    });

    test('setContextMenu updates the menu used by subsequent events', () async {
      // Regression: previously setContextMenu only invoked the native channel
      // and did not update the Dart-side reference, so subsequent
      // onContextMenuActionItemClicked events still routed to the construction-
      // time menu (or to no menu at all).
      var originalActionCalled = false;
      var newActionCalled = false;

      final originalMenu = ContextMenu(
        menuItems: [
          ContextMenuItem(
            id: 1,
            title: 'Original',
            action: () {
              originalActionCalled = true;
            },
          ),
        ],
      );

      // Build a controller whose construction-time contextMenu is originalMenu.
      controller.dispose();
      final widgetParams = PlatformInAppWebViewWidgetCreationParams(
        controllerFromPlatform: (c) => c,
        contextMenu: originalMenu,
      );
      final controllerParams = PlatformInAppWebViewControllerCreationParams(
        id: 77777,
        webviewParams: widgetParams,
      );
      controller = MacOSInAppWebViewController(controllerParams);

      // Re-bind the mock channel for the new controller id.
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('dev.zuzu/zikzak_inappwebview_77777'),
            (MethodCall call) async => true,
          );

      // Swap to a new menu via setContextMenu.
      final newMenu = ContextMenu(
        menuItems: [
          ContextMenuItem(
            id: 2,
            title: 'New',
            action: () {
              newActionCalled = true;
            },
          ),
        ],
        onContextMenuActionItemClicked: (_) {},
      );
      await controller.setContextMenu(newMenu);

      // Simulate the native side firing onContextMenuActionItemClicked with
      // id=2 (an item that exists only in newMenu, not in originalMenu).
      await controller.handleMethod(
        const MethodCall('onContextMenuActionItemClicked', {
          'id': 2,
          'title': 'New',
        }),
      );

      expect(
        originalActionCalled,
        isFalse,
        reason: 'original menu action must not fire after setContextMenu',
      );
      expect(
        newActionCalled,
        isTrue,
        reason: 'new menu action should fire after setContextMenu',
      );

      // Cleanup the mock handler we installed.
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('dev.zuzu/zikzak_inappwebview_77777'),
            null,
          );
    });

    test('setContextMenu(null) suppresses construction-time contextMenu', () async {
      // Regression: previously _contextMenu ?? webviewParams?.contextMenu
      // would fall back to the construction-time menu after setContextMenu(null),
      // so the original menu's onCreateContextMenu would still fire.
      var originalCreateCalled = false;

      final originalMenu = ContextMenu(
        menuItems: [],
        onCreateContextMenu: (_) {
          originalCreateCalled = true;
        },
      );

      // Build a controller whose construction-time contextMenu is originalMenu.
      controller.dispose();
      final widgetParams = PlatformInAppWebViewWidgetCreationParams(
        controllerFromPlatform: (c) => c,
        contextMenu: originalMenu,
      );
      final controllerParams = PlatformInAppWebViewControllerCreationParams(
        id: 88888,
        webviewParams: widgetParams,
      );
      controller = MacOSInAppWebViewController(controllerParams);

      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('dev.zuzu/zikzak_inappwebview_88888'),
            (MethodCall call) async => true,
          );

      // Explicitly clear the menu.
      await controller.setContextMenu(null);

      // Simulate the native side firing onCreateContextMenu.
      await controller.handleMethod(
        const MethodCall('onCreateContextMenu', {
          'type': 7,
          'extra': 'https://example.com',
        }),
      );

      expect(
        originalCreateCalled,
        isFalse,
        reason:
            'construction-time menu onCreateContextMenu must not fire after '
            'setContextMenu(null)',
      );

      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('dev.zuzu/zikzak_inappwebview_88888'),
            null,
          );
    });
  });

  group('onCreateContextMenu event', () {
    test(
      'fires contextMenu.onCreateContextMenu when event is received',
      () async {
        var createCalled = false;
        InAppWebViewHitTestResult? receivedHitTestResult;

        final contextMenu = ContextMenu(
          menuItems: [],
          onCreateContextMenu: (hitTestResult) {
            createCalled = true;
            receivedHitTestResult = hitTestResult;
          },
        );

        // Recreate controller with contextMenu set
        controller.dispose();
        final widgetParams = PlatformInAppWebViewWidgetCreationParams(
          controllerFromPlatform: (c) => c,
          contextMenu: contextMenu,
        );
        final controllerParams = PlatformInAppWebViewControllerCreationParams(
          id: 54321,
          webviewParams: widgetParams,
        );
        controller = MacOSInAppWebViewController(controllerParams);

        // Simulate the native side sending onCreateContextMenu
        await controller.handleMethod(
          const MethodCall('onCreateContextMenu', {
            'type': 7,
            'extra': 'https://example.com',
          }),
        );

        expect(createCalled, isTrue);
        expect(receivedHitTestResult, isNotNull);
        expect(
          receivedHitTestResult!.type,
          InAppWebViewHitTestResultType.SRC_ANCHOR_TYPE,
        );
        expect(receivedHitTestResult!.extra, 'https://example.com');
      },
    );

    test('does nothing when no contextMenu is set', () async {
      // Controller with no contextMenu — should not throw
      await controller.handleMethod(
        const MethodCall('onCreateContextMenu', {'type': 0, 'extra': null}),
      );
    });

    test(
      'does nothing when contextMenu has no onCreateContextMenu callback',
      () async {
        final contextMenu = ContextMenu(menuItems: []);
        controller.dispose();
        final widgetParams = PlatformInAppWebViewWidgetCreationParams(
          controllerFromPlatform: (c) => c,
          contextMenu: contextMenu,
        );
        final controllerParams = PlatformInAppWebViewControllerCreationParams(
          id: 11111,
          webviewParams: widgetParams,
        );
        controller = MacOSInAppWebViewController(controllerParams);

        // Should not throw even without the callback
        await controller.handleMethod(
          const MethodCall('onCreateContextMenu', {'type': 0, 'extra': null}),
        );
      },
    );
  });

  group('onHideContextMenu event', () {
    test(
      'fires contextMenu.onHideContextMenu when event is received',
      () async {
        var hideCalled = false;
        final contextMenu = ContextMenu(
          menuItems: [],
          onHideContextMenu: () {
            hideCalled = true;
          },
        );

        controller.dispose();
        final widgetParams = PlatformInAppWebViewWidgetCreationParams(
          controllerFromPlatform: (c) => c,
          contextMenu: contextMenu,
        );
        final controllerParams = PlatformInAppWebViewControllerCreationParams(
          id: 22222,
          webviewParams: widgetParams,
        );
        controller = MacOSInAppWebViewController(controllerParams);

        await controller.handleMethod(
          const MethodCall('onHideContextMenu', {}),
        );

        expect(hideCalled, isTrue);
      },
    );

    test('does nothing when no contextMenu is set', () async {
      await controller.handleMethod(const MethodCall('onHideContextMenu', {}));
    });
  });

  group('onContextMenuActionItemClicked event', () {
    test('fires callback and item action when item is clicked', () async {
      var itemActionCalled = false;
      ContextMenuItem? clickedItem;

      final menuItem = ContextMenuItem(
        id: 1,
        title: 'Custom Action',
        action: () {
          itemActionCalled = true;
        },
      );

      final contextMenu = ContextMenu(
        menuItems: [menuItem],
        onContextMenuActionItemClicked: (item) {
          clickedItem = item;
        },
      );

      controller.dispose();
      final widgetParams = PlatformInAppWebViewWidgetCreationParams(
        controllerFromPlatform: (c) => c,
        contextMenu: contextMenu,
      );
      final controllerParams = PlatformInAppWebViewControllerCreationParams(
        id: 33333,
        webviewParams: widgetParams,
      );
      controller = MacOSInAppWebViewController(controllerParams);

      await controller.handleMethod(
        const MethodCall('onContextMenuActionItemClicked', {
          'id': 1,
          'title': 'Custom Action',
        }),
      );

      expect(itemActionCalled, isTrue, reason: 'item action should be called');
      expect(
        clickedItem,
        isNotNull,
        reason: 'onContextMenuActionItemClicked should fire',
      );
      expect(clickedItem!.id, 1);
      expect(clickedItem!.title, 'Custom Action');
    });

    test(
      'fires onContextMenuActionItemClicked even for unknown item id',
      () async {
        ContextMenuItem? clickedItem;

        final contextMenu = ContextMenu(
          menuItems: [],
          onContextMenuActionItemClicked: (item) {
            clickedItem = item;
          },
        );

        controller.dispose();
        final widgetParams = PlatformInAppWebViewWidgetCreationParams(
          controllerFromPlatform: (c) => c,
          contextMenu: contextMenu,
        );
        final controllerParams = PlatformInAppWebViewControllerCreationParams(
          id: 44444,
          webviewParams: widgetParams,
        );
        controller = MacOSInAppWebViewController(controllerParams);

        await controller.handleMethod(
          const MethodCall('onContextMenuActionItemClicked', {
            'id': 99,
            'title': 'Unknown',
          }),
        );

        expect(clickedItem, isNotNull);
        expect(clickedItem!.id, 99);
        expect(clickedItem!.title, 'Unknown');
      },
    );

    test('does nothing when no contextMenu is set', () async {
      await controller.handleMethod(
        const MethodCall('onContextMenuActionItemClicked', {
          'id': 'test',
          'title': 'Test',
        }),
      );
    });
  });

  group('InAppWebViewSettings context menu fields', () {
    test('disableContextMenu defaults to false and is serializable', () {
      final settings = InAppWebViewSettings.fromTrusted();
      expect(settings.disableContextMenu, false);
      final map = settings.toJson();
      expect(map.containsKey('disableContextMenu'), isTrue);
      expect(map['disableContextMenu'], false);
    });

    test(
      'disableLongPressContextMenuOnLinks defaults to false and is serializable',
      () {
        final settings = InAppWebViewSettings.fromTrusted();
        expect(settings.disableLongPressContextMenuOnLinks, false);
        final map = settings.toJson();
        expect(map.containsKey('disableLongPressContextMenuOnLinks'), isTrue);
        expect(map['disableLongPressContextMenuOnLinks'], false);
      },
    );

    test(
      'settings round-trip through fromMap preserves context menu fields',
      () {
        final settings = InAppWebViewSettings.fromTrusted(
          disableContextMenu: true,
          disableLongPressContextMenuOnLinks: true,
        );
        final map = settings.toJson();
        final restored = InAppWebViewSettings.fromJson(map).getOrThrow();
        expect(restored.disableContextMenu, isTrue);
        expect(restored.disableLongPressContextMenuOnLinks, isTrue);
      },
    );
  });

  group('ContextMenuSettings', () {
    test('hideDefaultSystemContextMenuItems defaults to false', () {
      final settings = ContextMenuSettings();
      expect(settings.hideDefaultSystemContextMenuItems, false);
    });

    test('hideDefaultSystemContextMenuItems can be set to true', () {
      final settings = ContextMenuSettings(
        hideDefaultSystemContextMenuItems: true,
      );
      expect(settings.hideDefaultSystemContextMenuItems, isTrue);
    });
  });

  group('HitTestResult', () {
    test('can be created with type and extra', () {
      final result = InAppWebViewHitTestResult.fromTrusted(
        typeWire: inAppWebViewHitTestResultTypeToWire(InAppWebViewHitTestResultType.SRC_ANCHOR_TYPE),
        extra: 'https://example.com',
      );
      expect(result.type, InAppWebViewHitTestResultType.SRC_ANCHOR_TYPE);
      expect(result.extra, 'https://example.com');
    });

    test('can be created from a map', () {
      final result = InAppWebViewHitTestResult.fromJson({
        'type': 5,
        'extra': 'https://example.com/image.png',
      }).getOrThrow();
      expect(result.type, InAppWebViewHitTestResultType.IMAGE_TYPE);
      expect(result.extra, 'https://example.com/image.png');
    });

    test('fromJson handles unknown type gracefully', () {
      final result = InAppWebViewHitTestResult.fromJson({
        'type': 999,
        'extra': null,
      }).getOrThrow();
      // Invalid type values map to null on the Dart side (the native side
      // falls back to unknownType, but the fromJson wire lookup returns
      // null for unrecognized values).
      expect(result.type, isNull);
      expect(result.extra, isNull);
    });
  });
}
