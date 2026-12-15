import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../web_uri.dart';

part 'request_image_ref_result.zorphy.dart';

///Class that represents the result used by the [PlatformInAppWebViewController.requestImageRef] method.
abstract interface class _$RequestImageRefResultRich {
  WebUri? get url;
}

@ZorphyValue()
abstract class $RequestImageRefResult implements _$RequestImageRefResultRich {
  ///The image's url.
  @ZorphyField(wireName: 'url')
  Object? get urlWire;

  @override
  WebUri? get url => _urlFromJson(urlWire);
}

WebUri? _urlFromJson(Object? value) =>
    value == null ? null : WebUri(value as String);

