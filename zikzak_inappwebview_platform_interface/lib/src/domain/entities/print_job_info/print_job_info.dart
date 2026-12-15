import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../print_job_attributes/print_job_attributes.dart';
import '../enums/print_job_rendering_quality.dart';
import '../enums/print_job_state.dart';
import '../enums/print_job_page_order.dart';
import '../printer/printer.dart';

part 'print_job_info.zorphy.dart';

///Class representing the description of a [PlatformPrintJobController].
///Note that the print jobs state may change over time and this class represents a snapshot of this state.
abstract interface class _$PrintJobInfoRich {
  PrintJobState? get state;
  Printer? get printer;
  PrintJobPageOrder? get pageOrder;
  PrintJobAttributes? get attributes;
}

@ZorphyValue()
abstract class $PrintJobInfo implements _$PrintJobInfoRich {
  ///The state of the print job.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- Android native WebView
  ///- iOS
  ///- MacOS
  @ZorphyField(wireName: 'state')
  Object? get stateWire;

  @override
  PrintJobState? get state => _stateFromJson(stateWire);

  ///How many copies to print.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- Android native WebView
  ///- MacOS
  int? get copies;

  ///The number of pages to print.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- Android native WebView
  ///- iOS
  ///- MacOS
  int? get numberOfPages;

  ///The timestamp when the print job was created.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- Android native WebView
  ///- iOS
  ///- MacOS
  int? get creationTime;

  ///The human readable print job label.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- Android native WebView
  ///- iOS
  ///- MacOS
  String? get label;

  ///The printer object to be used for printing.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- Android native WebView
  ///- iOS
  ///- MacOS
  @ZorphyField(wireName: 'printer')
  Object? get printerWire;

  @override
  Printer? get printer => _printerFromJson(printerWire);

  ///The page order that will be used to generate the pages in this job.
  ///This is the physical page order of the pages.
  ///It depends on the stacking order of the printer, the capability of the app to reverse page order, etc.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- MacOS
  @ZorphyField(wireName: 'pageOrder')
  Object? get pageOrderWire;

  @override
  PrintJobPageOrder? get pageOrder => _pageOrderFromJson(pageOrderWire);

  ///The printing quality.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- MacOS
  PrintJobRenderingQuality? get preferredRenderingQuality;

  ///Whether the progress panel is shown during the operation.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- MacOS
  bool? get showsProgressPanel;

  ///Whether the print panel is shown during the operation.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- MacOS
  bool? get showsPrintPanel;

  ///Whether the print operation should spawn a separate thread in which to run itself.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- MacOS
  bool? get canSpawnSeparateThread;

  ///A Boolean value that indicates whether the print operation is an EPS or PDF copy operation.
  ///It's `true` if the receiver is an EPS or PDF copy operation; otherwise, `false`.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- MacOS
  bool? get isCopyingOperation;

  ///The current page number being previewed or printed.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- MacOS
  int? get currentPage;

  ///An integer value that specifies the first page in the print job.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- MacOS
  int? get firstPage;

  ///An integer value that specifies the last page in the print job.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- MacOS
  int? get lastPage;

  ///The attributes of a print job.
  ///
  ///**Officially Supported Platforms/Implementations**:
  ///- Android native WebView
  ///- iOS
  ///- MacOS
  @ZorphyField(wireName: 'attributes')
  Object? get attributesWire;

  @override
  PrintJobAttributes? get attributes => _attributesFromJson(attributesWire);
}

PrintJobState? _stateFromJson(Object? value) =>
    printJobStateFromWire(value as int?);

Printer? _printerFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : Printer.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

PrintJobPageOrder? _pageOrderFromJson(Object? value) =>
    printJobPageOrderFromWire(value as int?);

PrintJobAttributes? _attributesFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : PrintJobAttributes.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

