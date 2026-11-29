// Issue #478 — Web Notifications tap payload (hand-written entity).
//
// Delivered to the host when a native web notification is tapped. Carries
// everything a host needs to route the tap back to the originating tab:
//   - [origin]  the web origin that created the notification
//   - [tag]     the web notification tag (Notification.tag)
//   - [data]    the page-supplied Notification.data payload (arbitrary map)
//   - [actionId] the clicked notification action id ('' for the body tap)
//
// Hand-written (not Zorphy-generated) because [data] is an arbitrary
// `Map<String, dynamic>?` payload the generator cannot type — the same reason
// ContextMenu is hand-written (see PROGRESS.md migration map). The wire format
// is a plain map so it round-trips over the method channel unchanged.

import '../../../web_uri.dart';

///Represents a tap on a native web notification, delivered to the host so it
///can route the tap back to the originating tab.
class NotificationTap {
  ///The web origin that created the notification.
  final WebUri? origin;

  ///The web notification tag (`Notification.tag`).
  final String? tag;

  ///The page-supplied `Notification.data` payload.
  final Map<String, dynamic>? data;

  ///The clicked notification action id (`''` for a plain body tap).
  final String? actionId;

  NotificationTap({this.origin, this.tag, this.data, this.actionId});

  ///Gets a [NotificationTap] instance from a [Map] value.
  static NotificationTap? fromMap(Map<String, dynamic>? map) {
    if (map == null) {
      return null;
    }
    return NotificationTap(
      origin: map['origin'] == null ? null : WebUri(map['origin'] as String),
      tag: map['tag'] as String?,
      data: (map['data'] as Map?)?.cast<String, dynamic>(),
      actionId: map['actionId'] as String?,
    );
  }

  ///Converts instance to a map.
  Map<String, dynamic> toMap() {
    return {
      'origin': origin?.toString(),
      'tag': tag,
      'data': data,
      'actionId': actionId,
    };
  }

  ///Gets a [NotificationTap] instance from a JSON map.
  factory NotificationTap.fromJson(Map<String, dynamic> json) =>
      fromMap(json) ?? NotificationTap();

  ///Converts instance to a JSON map.
  Map<String, dynamic> toJson() => toMap();

  @override
  String toString() =>
      'NotificationTap(origin: $origin, tag: $tag, data: $data, '
      'actionId: $actionId)';
}
