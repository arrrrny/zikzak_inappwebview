// Issue #478 — Web Notifications permission resource + tap payload.
//
// Pins the CONSUMER-VISIBLE contract the app side (zuraffa_browser#1214 /
// #1228) consumes:
//   - PermissionResourceType.NOTIFICATIONS exists and round-trips through the
//     platform-aware native-value mapping (Android resource name, iOS/macOS
//     "notifications" string).
//   - NotificationTap carries everything a host needs to route a tap back to
//     the originating tab: the source origin, the web notification tag, the
//     page-supplied `data` payload, and the click action id.
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

void withPlatform(TargetPlatform platform, void Function() fn) {
  debugDefaultTargetPlatformOverride = platform;
  try {
    fn();
  } finally {
    debugDefaultTargetPlatformOverride = null;
  }
}

void main() {
  group('PermissionResourceType.NOTIFICATIONS (issue #478)', () {
    test('is a distinct enum value', () {
      expect(PermissionResourceType.NOTIFICATIONS, isNotNull);
      expect(
        PermissionResourceType.values.contains(PermissionResourceType.NOTIFICATIONS),
        isTrue,
      );
    });

    test('Android maps to the notifications resource name', () {
      withPlatform(TargetPlatform.android, () {
        final r = PermissionResponse.fromTrusted(
          resourcesWire: const [PermissionResourceType.NOTIFICATIONS],
          actionWire: PermissionResponseAction.GRANT,
        );
        expect(r.toJson()['resources'], ['android.webkit.resource.NOTIFICATIONS']);
        final back = PermissionResponse.fromWire(r.toJson()).getOrThrow();
        expect(back.resources, const [PermissionResourceType.NOTIFICATIONS]);
      });
    });

    test('iOS/macOS map to the "notifications" native string', () {
      withPlatform(TargetPlatform.macOS, () {
        final r = PermissionResponse.fromTrusted(
          resourcesWire: const [PermissionResourceType.NOTIFICATIONS],
          actionWire: PermissionResponseAction.GRANT,
        );
        expect(r.toJson()['resources'], ['notifications']);
        final back = PermissionResponse.fromWire(r.toJson()).getOrThrow();
        expect(back.resources, const [PermissionResourceType.NOTIFICATIONS]);
      });
    });
  });

  group('NotificationTap (issue #478)', () {
    test('carries origin, tag, data and actionId to the host', () {
      final tap = NotificationTap(
        origin: WebUri('https://example.com'),
        tag: 'chat-done',
        data: const {'tabId': 'tab-42', 'unread': 3},
        actionId: 'open',
      );
      expect(tap.origin?.toString(), 'https://example.com');
      expect(tap.tag, 'chat-done');
      expect(tap.data, {'tabId': 'tab-42', 'unread': 3});
      expect(tap.actionId, 'open');
    });

    test('toJson/fromJson round-trips', () {
      final tap = NotificationTap(
        origin: WebUri('https://example.com'),
        tag: 'chat-done',
        data: const {'tabId': 'tab-42'},
        actionId: 'open',
      );
      final back = NotificationTap.fromJson(tap.toJson());
      expect(back.origin?.toString(), 'https://example.com');
      expect(back.tag, 'chat-done');
      expect(back.data, {'tabId': 'tab-42'});
      expect(back.actionId, 'open');
    });

    test('fromJson is null/missing-key tolerant', () {
      final tap = NotificationTap.fromJson({});
      expect(tap.origin, isNull);
      expect(tap.tag, isNull);
      expect(tap.data, isNull);
      expect(tap.actionId, isNull);
    });
  });
}