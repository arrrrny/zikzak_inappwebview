import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../ui_image/ui_image.dart';

part 'activity_button.zorphy.dart';

///Class that represents a custom button to show in `SFSafariViewController`'s toolbar.
///When tapped, it will invoke a Share or Action Extension bundled with your app.
///The default VoiceOver description of this button is the `CFBundleDisplayName` set in the extension's `Info.plist`.
///
///Check [Official Apple App Extensions](https://developer.apple.com/app-extensions/) for more details.
///
///**Officially Supported Platforms/Implementations**:
///iOS
abstract interface class _$ActivityButtonRich {
  UIImage get templateImage;
}

@ZorphyValue()
abstract class $ActivityButton implements _$ActivityButtonRich {
  ///The name of the image asset or file.
  @ZorphyField(wireName: 'templateImage')
  Object? get templateImageWire;

  @override
  UIImage get templateImage => _templateImageFromJson(templateImageWire);

  ///The name of the App or Share Extension to be called.
  String get extensionIdentifier;
}

UIImage _templateImageFromJson(Object? value) =>
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    UIImage.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

