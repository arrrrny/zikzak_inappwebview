// Migrated from @ExchangeableObject codegen by zorphy_migrator — hand-written
// entity (the migrator flagged the ctor-less field-bag class as manual).
// Wire matches the old codegen: enums as their wire ints (colorMode 1-based,
// pageOrder -1/0/1/2, others .index), mediaSize/resolution nested, EdgeInsets
// via the fork's MapEdgeInsets, WebUri as string.

import 'package:flutter/rendering.dart';
import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../types/main.dart';
import '../../../util.dart';
import '../../../web_uri.dart';
import '../enums/print_job_color_mode.dart';
import '../enums/print_job_disposition.dart';
import '../enums/print_job_duplex_mode.dart';
import '../enums/print_job_orientation.dart';
import '../enums/print_job_output_type.dart';
import '../enums/print_job_page_order.dart';
import '../enums/print_job_pagination_mode.dart';
import '../enums/print_job_rendering_quality.dart';
import '../print_job_media_size/print_job_media_size.dart';
import '../print_job_resolution/print_job_resolution.dart';

part 'print_job_settings.zorphy.dart';

///Class that represents the settings of a print job.
abstract interface class _$PrintJobSettingsRich {
  WebUri? get jobSavingURL;
  PrintJobDisposition? get jobDisposition;
  EdgeInsets? get margins;
  PrintJobOrientation? get orientation;
  PrintJobColorMode? get colorMode;
  PrintJobDuplexMode? get duplexMode;
  PrintJobMediaSize? get mediaSize;
  PrintJobResolution? get resolution;
  PrintJobOutputType? get outputType;
  PrintJobPageOrder? get pageOrder;
  PrintJobPaginationMode? get horizontalPagination;
  PrintJobPaginationMode? get verticalPagination;
  PrintJobRenderingQuality? get forceRenderingQuality;
}


@ZorphyValue()
abstract class $PrintJobSettings implements _$PrintJobSettingsRich {
  bool? get handledByClient;
  String? get jobName;
  bool? get detailedErrorReporting;
  bool? get showsPrintPanel;
  bool? get showsProgressPanel;
  @ZorphyField(wireName: 'jobSavingURL')
  Object? get jobSavingURLWire;

  @override
  WebUri? get jobSavingURL => _jobSavingURLFromJson(jobSavingURLWire);
  @ZorphyField(wireName: 'jobDisposition')
  Object? get jobDispositionWire;

  @override
  PrintJobDisposition? get jobDisposition => _jobDispositionFromJson(jobDispositionWire);
  String? get paperName;
  @ZorphyField(wireName: 'horizontalPagination')
  Object? get horizontalPaginationWire;

  @override
  PrintJobPaginationMode? get horizontalPagination => _horizontalPaginationFromJson(horizontalPaginationWire);
  @ZorphyField(wireName: 'verticalPagination')
  Object? get verticalPaginationWire;

  @override
  PrintJobPaginationMode? get verticalPagination => _verticalPaginationFromJson(verticalPaginationWire);
  bool? get isHorizontallyCentered;
  bool? get isVerticallyCentered;
  double? get maximumContentHeight;
  double? get maximumContentWidth;
  @ZorphyField(wireName: 'margins')
  Object? get marginsWire;

  @override
  EdgeInsets? get margins => _marginsFromJson(marginsWire);
  int? get firstPage;
  int? get lastPage;
  bool? get headerAndFooter;
  double? get headerHeight;
  double? get footerHeight;
  int? get time;
  @ZorphyField(wireName: 'orientation')
  Object? get orientationWire;

  @override
  PrintJobOrientation? get orientation => _orientationFromJson(orientationWire);
  @ZorphyField(wireName: 'colorMode')
  Object? get colorModeWire;

  @override
  PrintJobColorMode? get colorMode => _colorModeFromJson(colorModeWire);
  @ZorphyField(wireName: 'duplexMode')
  Object? get duplexModeWire;

  @override
  PrintJobDuplexMode? get duplexMode => _duplexModeFromJson(duplexModeWire);
  @ZorphyField(wireName: 'mediaSize')
  Object? get mediaSizeWire;

  @override
  PrintJobMediaSize? get mediaSize => _mediaSizeFromJson(mediaSizeWire);
  @ZorphyField(wireName: 'resolution')
  Object? get resolutionWire;

  @override
  PrintJobResolution? get resolution => _resolutionFromJson(resolutionWire);
  String? get faxNumber;
  int? get copies;
  int? get numberOfPages;
  bool? get mustCollate;
  String? get pagesAcross;
  String? get pagesDown;
  bool? get showsPreview;
  bool? get showsPrintSelection;
  bool? get showsPageRange;
  bool? get showsNumberOfCopies;
  bool? get showsPaperOrientation;
  bool? get showsPaperSelectionForLoadedPapers;
  bool? get showsPaperSize;
  bool? get showsScaling;
  bool? get showsPageSetupAccessory;
  double? get scalingFactor;
  @ZorphyField(wireName: 'forceRenderingQuality')
  Object? get forceRenderingQualityWire;

  @override
  PrintJobRenderingQuality? get forceRenderingQuality => _forceRenderingQualityFromJson(forceRenderingQualityWire);
  bool? get animated;
  bool? get canSpawnSeparateThread;
  @ZorphyField(wireName: 'outputType')
  Object? get outputTypeWire;

  @override
  PrintJobOutputType? get outputType => _outputTypeFromJson(outputTypeWire);
  @ZorphyField(wireName: 'pageOrder')
  Object? get pageOrderWire;

  @override
  PrintJobPageOrder? get pageOrder => _pageOrderFromJson(pageOrderWire);
}

WebUri? _jobSavingURLFromJson(Object? value) =>
    value == null ? null : WebUri(value as String);

PrintJobDisposition? _jobDispositionFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < PrintJobDisposition.values.length
      ? PrintJobDisposition.values[value]
      : null;
}

PrintJobPaginationMode? _horizontalPaginationFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < PrintJobPaginationMode.values.length
      ? PrintJobPaginationMode.values[value]
      : null;
}

PrintJobPaginationMode? _verticalPaginationFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < PrintJobPaginationMode.values.length
      ? PrintJobPaginationMode.values[value]
      : null;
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

PrintJobColorMode? _colorModeFromJson(Object? value) =>
    printJobColorModeFromWire(value as int?);

PrintJobDuplexMode? _duplexModeFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < PrintJobDuplexMode.values.length
      ? PrintJobDuplexMode.values[value]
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

PrintJobRenderingQuality? _forceRenderingQualityFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < PrintJobRenderingQuality.values.length
      ? PrintJobRenderingQuality.values[value]
      : null;
}

PrintJobOutputType? _outputTypeFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < PrintJobOutputType.values.length
      ? PrintJobOutputType.values[value]
      : null;
}

PrintJobPageOrder? _pageOrderFromJson(Object? value) =>
    printJobPageOrderFromWire(value as int?);

