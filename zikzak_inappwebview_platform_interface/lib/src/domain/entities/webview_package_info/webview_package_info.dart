import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'webview_package_info.zorphy.dart';

///Class that represents a `WebView` package info.
@ZorphyValue()
abstract class $WebViewPackageInfo {
  ///The version name of this WebView package.
  String? get versionName;

  ///The name of this WebView package.
  String? get packageName;
}
