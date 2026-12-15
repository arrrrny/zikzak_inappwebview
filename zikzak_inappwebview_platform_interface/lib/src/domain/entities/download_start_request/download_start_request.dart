import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../web_uri.dart';

part 'download_start_request.zorphy.dart';

///Class representing a download request of the WebView used by the event [PlatformWebViewCreationParams.onDownloadStartRequest].
abstract interface class _$DownloadStartRequestRich {
  WebUri get url;
}

@ZorphyValue()
abstract class $DownloadStartRequest implements _$DownloadStartRequestRich {
  ///The full url to the content that should be downloaded.
  @ZorphyField(wireName: 'url')
  Object? get urlWire;

  @override
  WebUri get url => _urlFromJson(urlWire);

  ///the user agent to be used for the download.
  String? get userAgent;

  ///Content-disposition http header, if present.
  String? get contentDisposition;

  ///The mimetype of the content reported by the server.
  String? get mimeType;

  ///The file size reported by the server.
  int get contentLength;

  ///A suggested filename to use if saving the resource to disk.
  String? get suggestedFilename;

  ///The name of the text encoding of the receiver, or `null` if no text encoding was specified.
  String? get textEncodingName;
}

WebUri _urlFromJson(Object? value) => WebUri(value as String);

