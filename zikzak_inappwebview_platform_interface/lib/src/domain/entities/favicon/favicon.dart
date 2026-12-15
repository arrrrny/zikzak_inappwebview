import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../web_uri.dart';

part 'favicon.zorphy.dart';

///Class that represents a favicon of a website. It is used by [PlatformInAppWebViewController.getFavicons] method.
abstract interface class _$FaviconRich {
  WebUri get url;
}

@ZorphyValue()
abstract class $Favicon implements _$FaviconRich {
  ///The url of the favicon image.
  @ZorphyField(wireName: 'url')
  Object? get urlWire;

  @override
  WebUri get url => _urlFromJson(urlWire);

  ///The relationship between the current web page and the favicon image.
  String? get rel;

  ///The width of the favicon image.
  int? get width;

  ///The height of the favicon image.
  int? get height;
}

WebUri _urlFromJson(Object? value) => WebUri(value as String);

