import 'package:zorphy_annotation/zorphy_annotation.dart';

import 'dart:typed_data';

part 'custom_scheme_response.zorphy.dart';

///Class representing the response returned by the [PlatformWebViewCreationParams.onLoadResourceWithCustomScheme] event.
///It allows to load a specific resource. The resource data must be encoded to `base64`.
abstract interface class _$CustomSchemeResponseRich {
  Uint8List get data;
}

@ZorphyValue()
abstract class $CustomSchemeResponse implements _$CustomSchemeResponseRich {
  const $CustomSchemeResponse({this.contentEncoding = 'utf-8'});

  ///Data enconded to 'base64'.
  @ZorphyField(wireName: 'data')
  Object? get dataWire;

  @override
  Uint8List get data => _dataFromJson(dataWire);

  ///Content-Type of the data, such as `image/png`.
  String get contentType;

  ///Content-Encoding of the data, such as `utf-8`.
  final String contentEncoding;
}

Uint8List _dataFromJson(Object? value) {
  if (value is Uint8List) return value;
  if (value is List) {
    return Uint8List.fromList(value.cast<int>());
  }
  throw ArgumentError('expected a Uint8List or List<int>');
}

