import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../web_uri.dart';

part 'request_focus_node_href_result.zorphy.dart';

///Class that represents the result used by the [PlatformInAppWebViewController.requestFocusNodeHref] method.
abstract interface class _$RequestFocusNodeHrefResultRich {
  WebUri? get url;
}

@ZorphyValue()
abstract class $RequestFocusNodeHrefResult implements _$RequestFocusNodeHrefResultRich {
  ///The anchor's href attribute.
  @ZorphyField(wireName: 'url')
  Object? get urlWire;

  @override
  WebUri? get url => _urlFromJson(urlWire);

  ///The anchor's text.
  String? get title;

  ///The image's src attribute.
  String? get src;
}

WebUri? _urlFromJson(Object? value) =>
    value == null ? null : WebUri(value as String);

