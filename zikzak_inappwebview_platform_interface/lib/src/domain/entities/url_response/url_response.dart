// Migrated from @ExchangeableObject codegen by zorphy_migrator — post-processed
// for zikzak_inappwebview: WebUri + Map<String,String> wire glue.

import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../web_uri.dart';

part 'url_response.zorphy.dart';

///The metadata associated with the response to a URL load request, independent of protocol and URL scheme.
abstract interface class _$URLResponseRich {
  WebUri? get url;
  Map<String, String>? get headers;
}

@ZorphyValue()
abstract class $URLResponse implements _$URLResponseRich {
  ///The URL for the response.
  @ZorphyField(wireName: 'url')
  Object? get urlWire;

  @override
  WebUri? get url => _urlFromJson(urlWire);

  ///The expected length of the response’s content.
  int get expectedContentLength;

  ///The MIME type of the response.
  String? get mimeType;

  ///A suggested filename for the response data.
  String? get suggestedFilename;

  ///The name of the text encoding provided by the response’s originating source.
  String? get textEncodingName;

  ///All HTTP header fields of the response.
  @ZorphyField(wireName: 'headers')
  Object? get headersWire;

  @override
  Map<String, String>? get headers => _headersFromJson(headersWire);

  ///The response’s HTTP status code.
  int? get statusCode;
}

WebUri? _urlFromJson(Object? value) =>
    value == null ? null : WebUri(value as String);

Map<String, String>? _headersFromJson(Object? value) =>
    value == null ? null : (value as Map).cast<String, String>();

