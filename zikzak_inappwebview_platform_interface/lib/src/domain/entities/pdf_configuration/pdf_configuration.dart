import 'dart:ui';

import 'package:flutter/rendering.dart';
import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../util.dart';
import '../enums/print_job_orientation.dart';
import '../in_app_webview_rect/in_app_webview_rect.dart';

part 'pdf_configuration.zorphy.dart';

///Class that represents the configuration data to use when generating a PDF representation of a web view’s contents.
abstract interface class _$PDFConfigurationRich {
  InAppWebViewRect? get rect;
  Size? get pageSize;
  EdgeInsets? get margins;
  PrintJobOrientation? get orientation;
}

@ZorphyValue()
abstract class $PDFConfiguration implements _$PDFConfigurationRich {
  ///The portion of your web view to capture, specified as a rectangle in the view’s coordinate system.
  ///The default value of this property is `null`, which captures everything in the view’s bounds rectangle.
  ///If you specify a custom rectangle, it must lie within the bounds rectangle of the `WebView` object.
  @ZorphyField(wireName: 'rect')
  Object? get rectWire;

  @override
  InAppWebViewRect? get rect => _rectFromJson(rectWire);

  ///The size of each PDF page, in points (1 point = 1/72 inch).
  ///When set, the generated PDF uses this page size and paginates the web
  ///content across pages. When `null`, the platform uses its default page size.
  @ZorphyField(wireName: 'pageSize')
  Object? get pageSizeWire;

  @override
  Size? get pageSize => _pageSizeFromJson(pageSizeWire);

  ///The margins to apply around the content on each page, in points.
  @ZorphyField(wireName: 'margins')
  Object? get marginsWire;

  @override
  EdgeInsets? get margins => _marginsFromJson(marginsWire);

  ///The orientation of the generated PDF pages.
  @ZorphyField(wireName: 'orientation')
  Object? get orientationWire;

  @override
  PrintJobOrientation? get orientation => _orientationFromJson(orientationWire);
}

InAppWebViewRect? _rectFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : InAppWebViewRect.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

Size? _pageSizeFromJson(Object? value) {
  if (value == null) return null;
  final map = (value as Map).cast<String, dynamic>();
  final width = (map['width'] as num?)?.toDouble();
  final height = (map['height'] as num?)?.toDouble();
  if (width == null || height == null) return null;
  return Size(width, height);
}

EdgeInsets? _marginsFromJson(Object? value) => value == null
    ? null
    : MapEdgeInsets.fromMap((value as Map).cast<String, dynamic>());

PrintJobOrientation? _orientationFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < PrintJobOrientation.values.length
      ? PrintJobOrientation.values[value]
      : null;
}

