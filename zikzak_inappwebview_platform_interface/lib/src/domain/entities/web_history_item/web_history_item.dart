import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../web_uri.dart';
import '../web_history/web_history.dart';

part 'web_history_item.zorphy.dart';

///A convenience class for accessing fields in an entry in the back/forward list of a `WebView`.
///Each [WebHistoryItem] is a snapshot of the requested history item.
abstract interface class _$WebHistoryItemRich {
  WebUri? get originalUrl;
  WebUri? get url;
}

@ZorphyValue()
abstract class $WebHistoryItem implements _$WebHistoryItemRich {
  ///Original url of this history item.
  @ZorphyField(wireName: 'originalUrl')
  Object? get originalUrlWire;

  @override
  WebUri? get originalUrl => _originalUrlFromJson(originalUrlWire);

  ///Document title of this history item.
  String? get title;

  ///Url of this history item.
  @ZorphyField(wireName: 'url')
  Object? get urlWire;

  @override
  WebUri? get url => _urlFromJson(urlWire);

  ///0-based position index in the back-forward [WebHistory.list].
  int? get index;

  ///Position offset respect to the currentIndex of the back-forward [WebHistory.list].
  int? get offset;

  ///Unique id of the navigation history entry.
  int? get entryId;
}

WebUri? _originalUrlFromJson(Object? value) =>
    value == null ? null : WebUri(value as String);

WebUri? _urlFromJson(Object? value) =>
    value == null ? null : WebUri(value as String);

