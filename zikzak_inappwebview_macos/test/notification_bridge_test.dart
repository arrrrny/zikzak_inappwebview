import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'support/swift_source.dart';

/// Issue #478 — Web Notifications permission, delivery, and tap bridge (macOS).
///
/// A web page calls `Notification.requestPermission()` and then
/// `new Notification(...)`. WebKit's WKWebView does not surface web
/// notifications to `UNUserNotificationCenter` on its own, so the fix mirrors
/// the passkey bridge (issue #358): a JS shim overrides the page's
/// `Notification` constructor + `requestPermission`, forwards the request over
/// the plugin's JS-handler channel to a native `NotificationBridge` that
/// delivers through `UNUserNotificationCenter`, and emits a tap callback back
/// to Dart carrying the data needed to route the tap to the originating tab.
///
/// The macOS package tests cannot compile Swift (they read the sources as text
/// and assert on their shape — `build-macos` CI is the compile gate), so these
/// tests pin the bridge contract: the shim source, the native bridge source,
/// the NOTIFICATIONS permission resource, and the InAppWebView wiring between
/// them.
void main() {
  final bridgeSwift = File(
    'macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/'
    'NotificationBridge.swift',
  );
  final shimSwift = File(
    'macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/'
    'PluginScriptsJS/NotificationsJS.swift',
  );

  group('NotificationBridge.swift native bridge (issue #478)', () {
    late String source;

    setUpAll(() {
      expect(
        bridgeSwift.existsSync(),
        isTrue,
        reason:
            'NotificationBridge.swift not found relative to package root '
            '(cwd: ${Directory.current.path})',
      );
      source = bridgeSwift.readAsStringSync();
    });

    test('imports UserNotifications and drives UNUserNotificationCenter', () {
      expect(source, contains('import UserNotifications'));
      expect(source, contains('UNUserNotificationCenter'));
      expect(source, contains('UNMutableNotificationContent'));
      expect(source, contains('UNNotificationRequest'));
    });

    test('delivers a notification from a web Notification payload', () {
      expect(source, contains('func handleCall'));
      // The web `new Notification(title, options)` payload carries the title
      // and the options map (body, tag, data, ...).
      expect(source, contains('title'));
      expect(source, contains('body'));
      expect(source, contains('tag'));
      expect(source, contains('data'));
    });

    test('bridges Notification.requestPermission() to a permission result', () {
      // The shim asks the native side for the current authorization status and
      // the bridge answers with the web `Notification.permission` string.
      expect(source, contains('requestPermission'));
      expect(source, contains('authorizationStatus'));
      expect(source, contains('granted'));
      expect(source, contains('denied'));
    });

    test('emits a notification-tap callback carrying the originating tab data', () {
      // Tap routing: the native side invokes a channel method that the Dart
      // host receives as onNotificationTap, including the page `data` map so a
      // host can route the tap back to the originating tab.
      expect(source, contains('onNotificationTap'));
      expect(source, contains('UNUserNotificationCenterDelegate'));
      expect(source, contains('didReceive'));
    });
  });

  group('NotificationsJS.swift shim (issue #478)', () {
    late String source;

    setUpAll(() {
      expect(
        shimSwift.existsSync(),
        isTrue,
        reason:
            'NotificationsJS.swift not found relative to package root '
            '(cwd: ${Directory.current.path})',
      );
      source = shimSwift.readAsStringSync();
    });

    test('overrides the page Notification constructor and requestPermission', () {
      expect(source, contains('Notification'));
      expect(source, contains('requestPermission'));
    });

    test('forwards delivery over the plugin JS-handler channel', () {
      expect(source, contains('NotificationBridge'));
      expect(source, contains('callHandler'));
    });
  });

  group('InAppWebView.swift notification wiring (issue #478)', () {
    late String source;

    setUpAll(() {
      source = sourceFile().readAsStringSync();
    });

    test('injects the notifications shim at document start', () {
      expect(source, contains('NOTIFICATIONS_JS_SOURCE'));
    });

    test('dispatches the NotificationBridge script message', () {
      expect(source, contains('NotificationBridge'));
    });

    test('routes notifications through the dedicated NotificationBridge path', () {
      // macOS does NOT grant web notifications through the media-capture
      // onPermissionRequest flow (that delegate only fires for camera/mic).
      // Notifications are handled by the dedicated NotificationBridge script
      // message, which creates a per-origin bridge. Assert on that actual
      // wiring so this test can fail if the path is removed — not on a bare
      // `notifications` substring that the shim identifier already satisfies.
      expect(source, contains('notificationBridge(forOrigin'));
      expect(source, contains('handlerName == "NotificationBridge"'));
    });
  });
}
