import 'package:zorphy_annotation/zorphy_annotation.dart';

import 'dart:typed_data';

part 'ui_image.zorphy.dart';

///Class that represents an object that manages iOS and MacOS image data in your app.
///
///Check iOS [UIKit.UIImage](https://developer.apple.com/documentation/uikit/uiimage) for more details.
///Check MacOS [AppKit.NSImage](https://developer.apple.com/documentation/appkit/nsimage) for more details.
///
///**Officially Supported Platforms/Implementations**:
///iOS
///MacOS
abstract interface class _$UIImageRich {
  Uint8List? get data;
}

@ZorphyValue()
abstract class $UIImage implements _$UIImageRich {
  ///The name of the image asset or file.
  String? get name;

  ///The name of the system symbol image.
  String? get systemName;

  ///The data object containing the image data.
  @ZorphyField(wireName: 'data')
  Object? get dataWire;

  @override
  Uint8List? get data => _dataFromJson(dataWire);
}

Uint8List? _dataFromJson(Object? value) =>
    value == null ? null : Uint8List.fromList((value as List).cast<int>());

