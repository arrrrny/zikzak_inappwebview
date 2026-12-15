import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../web_uri.dart';

part 'in_app_webview_initial_data.zorphy.dart';

///Initial [data] as a content for an `WebView` instance, using [baseUrl] as the base URL for it.
abstract interface class _$InAppWebViewInitialDataRich {
  WebUri? get baseUrl;
  WebUri? get historyUrl;
}

@ZorphyValue()
abstract class $InAppWebViewInitialData implements _$InAppWebViewInitialDataRich {
  const $InAppWebViewInitialData({this.mimeType = "text/html", this.encoding = "utf8"});

  ///A String of data in the given encoding.
  String get data;

  ///The MIME type of the data, e.g. "text/html". The default value is `"text/html"`.
  final String mimeType;

  ///The encoding of the data. The default value is `"utf8"`.
  final String encoding;

  ///The URL to use as the page's base URL. If `null` defaults to `about:blank`.
  @ZorphyField(wireName: 'baseUrl')
  Object? get baseUrlWire;

  @override
  WebUri? get baseUrl => _baseUrlFromJson(baseUrlWire);

  ///The URL to use as the history entry. If `null` defaults to `about:blank`. If non-null, this must be a valid URL.
  @ZorphyField(wireName: 'historyUrl')
  Object? get historyUrlWire;

  @override
  WebUri? get historyUrl => _historyUrlFromJson(historyUrlWire);
}

WebUri? _baseUrlFromJson(Object? value) =>
    value == null ? null : WebUri(value as String);

WebUri? _historyUrlFromJson(Object? value) =>
    value == null ? null : WebUri(value as String);

