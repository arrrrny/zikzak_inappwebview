// Migrated from @ExchangeableObject codegen by zorphy_migrator — hand-written
// entity (the migrator flagged the ctor-less field-bag class as manual).
// Wire matches the old codegen: enums as their wire ints (colorMode 1-based,
// others .index), mediaSize/resolution nested, EdgeInsets via the fork's
// MapEdgeInsets, WebUri as string, InAppWebViewRect via its still-codegen
// fromMap/toMap.

import 'package:flutter/rendering.dart';
import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../types/main.dart';
import '../../../util.dart';
import '../../../web_uri.dart';
import '../enums/print_job_color_mode.dart';
import '../enums/print_job_disposition.dart';
import '../enums/print_job_duplex_mode.dart';
import '../enums/print_job_orientation.dart';
import '../enums/print_job_pagination_mode.dart';
import '../print_job_media_size/print_job_media_size.dart';
import '../print_job_resolution/print_job_resolution.dart';

part 'print_job_attributes.zorphy.dart';

///Class that represents the attributes of a print job.
abstract interface class _$PrintJobAttributesRich {
  PrintJobColorMode? get colorMode;
  PrintJobDuplexMode? get duplexMode;
  PrintJobOrientation? get orientation;
  PrintJobMediaSize? get mediaSize;
  PrintJobResolution? get resolution;
  EdgeInsets? get margins;
  InAppWebViewRect? get printableRect;
  InAppWebViewRect? get paperRect;
  PrintJobDisposition? get jobDisposition;
  WebUri? get jobSavingURL;
  PrintJobPaginationMode? get horizontalPagination;
  PrintJobPaginationMode? get verticalPagination;
}


@ZorphyValue()
abstract class $PrintJobAttributes implements _$PrintJobAttributesRich {
  @ZorphyField(wireName: 'colorMode')
  Object? get colorModeWire;

  @override
  PrintJobColorMode? get colorMode => _colorModeFromJson(colorModeWire);
  @ZorphyField(wireName: 'duplexMode')
  Object? get duplexModeWire;

  @override
  PrintJobDuplexMode? get duplexMode => _duplexModeFromJson(duplexModeWire);
  @ZorphyField(wireName: 'orientation')
  Object? get orientationWire;

  @override
  PrintJobOrientation? get orientation => _orientationFromJson(orientationWire);
  @ZorphyField(wireName: 'mediaSize')
  Object? get mediaSizeWire;

  @override
  PrintJobMediaSize? get mediaSize => _mediaSizeFromJson(mediaSizeWire);
  @ZorphyField(wireName: 'resolution')
  Object? get resolutionWire;

  @override
  PrintJobResolution? get resolution => _resolutionFromJson(resolutionWire);
  @ZorphyField(wireName: 'margins')
  Object? get marginsWire;

  @override
  EdgeInsets? get margins => _marginsFromJson(marginsWire);
  double? get footerHeight;
  double? get headerHeight;
  String? get paperName;
  String? get localizedPaperName;
  @ZorphyField(wireName: 'printableRect')
  Object? get printableRectWire;

  @override
  InAppWebViewRect? get printableRect => _printableRectFromJson(printableRectWire);
  @ZorphyField(wireName: 'paperRect')
  Object? get paperRectWire;

  @override
  InAppWebViewRect? get paperRect => _paperRectFromJson(paperRectWire);
  bool? get detailedErrorReporting;
  String? get faxNumber;
  bool? get headerAndFooter;
  @ZorphyField(wireName: 'horizontalPagination')
  Object? get horizontalPaginationWire;

  @override
  PrintJobPaginationMode? get horizontalPagination => _horizontalPaginationFromJson(horizontalPaginationWire);
  bool? get isHorizontallyCentered;
  bool? get isVerticallyCentered;
  @ZorphyField(wireName: 'jobDisposition')
  Object? get jobDispositionWire;

  @override
  PrintJobDisposition? get jobDisposition => _jobDispositionFromJson(jobDispositionWire);
  @ZorphyField(wireName: 'jobSavingURL')
  Object? get jobSavingURLWire;

  @override
  WebUri? get jobSavingURL => _jobSavingURLFromJson(jobSavingURLWire);
  @ZorphyField(wireName: 'verticalPagination')
  Object? get verticalPaginationWire;

  @override
  PrintJobPaginationMode? get verticalPagination => _verticalPaginationFromJson(verticalPaginationWire);
  double? get maximumContentHeight;
  double? get maximumContentWidth;
  int? get firstPage;
  int? get lastPage;
}

PrintJobColorMode? _colorModeFromJson(Object? value) =>
    printJobColorModeFromWire(value as int?);

PrintJobDuplexMode? _duplexModeFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < PrintJobDuplexMode.values.length
      ? PrintJobDuplexMode.values[value]
      : null;
}

PrintJobOrientation? _orientationFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < PrintJobOrientation.values.length
      ? PrintJobOrientation.values[value]
      : null;
}

PrintJobMediaSize? _mediaSizeFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : PrintJobMediaSize.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

PrintJobResolution? _resolutionFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : PrintJobResolution.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

EdgeInsets? _marginsFromJson(Object? value) => value == null
    ? null
    : MapEdgeInsets.fromMap((value as Map).cast<String, dynamic>());

InAppWebViewRect? _printableRectFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : InAppWebViewRect.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

InAppWebViewRect? _paperRectFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : InAppWebViewRect.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

PrintJobPaginationMode? _horizontalPaginationFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < PrintJobPaginationMode.values.length
      ? PrintJobPaginationMode.values[value]
      : null;
}

PrintJobDisposition? _jobDispositionFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < PrintJobDisposition.values.length
      ? PrintJobDisposition.values[value]
      : null;
}

WebUri? _jobSavingURLFromJson(Object? value) =>
    value == null ? null : WebUri(value as String);

PrintJobPaginationMode? _verticalPaginationFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < PrintJobPaginationMode.values.length
      ? PrintJobPaginationMode.values[value]
      : null;
}

