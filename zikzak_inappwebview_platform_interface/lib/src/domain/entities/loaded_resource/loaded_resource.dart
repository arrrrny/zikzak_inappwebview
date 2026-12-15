import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../web_uri.dart';

part 'loaded_resource.zorphy.dart';

///Class representing a resource response of the `WebView`.
///It is used by the method [PlatformWebViewCreationParams.onLoadResource].
abstract interface class _$LoadedResourceRich {
  WebUri? get url;
}

@ZorphyValue()
abstract class $LoadedResource implements _$LoadedResourceRich {
  ///A string representing the type of resource.
  String? get initiatorType;

  ///Resource URL.
  @ZorphyField(wireName: 'url')
  Object? get urlWire;

  @override
  WebUri? get url => _urlFromJson(urlWire);

  ///Returns the [DOMHighResTimeStamp](https://developer.mozilla.org/en-US/docs/Web/API/DOMHighResTimeStamp) for the time a resource fetch started.
  double? get startTime;

  ///Returns the [DOMHighResTimeStamp](https://developer.mozilla.org/en-US/docs/Web/API/DOMHighResTimeStamp) duration to fetch a resource.
  double? get duration;
}

WebUri? _urlFromJson(Object? value) =>
    value == null ? null : WebUri(value as String);

