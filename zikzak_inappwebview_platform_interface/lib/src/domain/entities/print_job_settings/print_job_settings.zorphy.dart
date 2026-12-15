// dart format width=80
part of 'print_job_settings.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class PrintJobSettings
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$PrintJobSettingsRich {
  const PrintJobSettings.fromTrusted({
    this.handledByClient,
    this.jobName,
    this.detailedErrorReporting,
    this.showsPrintPanel,
    this.showsProgressPanel,
    this.jobSavingURLWire,
    this.jobDispositionWire,
    this.paperName,
    this.horizontalPaginationWire,
    this.verticalPaginationWire,
    this.isHorizontallyCentered,
    this.isVerticallyCentered,
    this.maximumContentHeight,
    this.maximumContentWidth,
    this.marginsWire,
    this.firstPage,
    this.lastPage,
    this.headerAndFooter,
    this.headerHeight,
    this.footerHeight,
    this.time,
    this.orientationWire,
    this.colorModeWire,
    this.duplexModeWire,
    this.mediaSizeWire,
    this.resolutionWire,
    this.faxNumber,
    this.copies,
    this.numberOfPages,
    this.mustCollate,
    this.pagesAcross,
    this.pagesDown,
    this.showsPreview,
    this.showsPrintSelection,
    this.showsPageRange,
    this.showsNumberOfCopies,
    this.showsPaperOrientation,
    this.showsPaperSelectionForLoadedPapers,
    this.showsPaperSize,
    this.showsScaling,
    this.showsPageSetupAccessory,
    this.scalingFactor,
    this.forceRenderingQualityWire,
    this.animated,
    this.canSpawnSeparateThread,
    this.outputTypeWire,
    this.pageOrderWire,
  });

  final bool? handledByClient;

  final String? jobName;

  final bool? detailedErrorReporting;

  final bool? showsPrintPanel;

  final bool? showsProgressPanel;

  final Object? jobSavingURLWire;

  final Object? jobDispositionWire;

  final String? paperName;

  final Object? horizontalPaginationWire;

  final Object? verticalPaginationWire;

  final bool? isHorizontallyCentered;

  final bool? isVerticallyCentered;

  final double? maximumContentHeight;

  final double? maximumContentWidth;

  final Object? marginsWire;

  final int? firstPage;

  final int? lastPage;

  final bool? headerAndFooter;

  final double? headerHeight;

  final double? footerHeight;

  final int? time;

  final Object? orientationWire;

  final Object? colorModeWire;

  final Object? duplexModeWire;

  final Object? mediaSizeWire;

  final Object? resolutionWire;

  final String? faxNumber;

  final int? copies;

  final int? numberOfPages;

  final bool? mustCollate;

  final String? pagesAcross;

  final String? pagesDown;

  final bool? showsPreview;

  final bool? showsPrintSelection;

  final bool? showsPageRange;

  final bool? showsNumberOfCopies;

  final bool? showsPaperOrientation;

  final bool? showsPaperSelectionForLoadedPapers;

  final bool? showsPaperSize;

  final bool? showsScaling;

  final bool? showsPageSetupAccessory;

  final double? scalingFactor;

  final Object? forceRenderingQualityWire;

  final bool? animated;

  final bool? canSpawnSeparateThread;

  final Object? outputTypeWire;

  final Object? pageOrderWire;

  static const PrintJobSettingsLenses lenses = PrintJobSettingsLenses();

  static const String handledByClientPointer = '/handledByClient';

  static const String jobNamePointer = '/jobName';

  static const String detailedErrorReportingPointer = '/detailedErrorReporting';

  static const String showsPrintPanelPointer = '/showsPrintPanel';

  static const String showsProgressPanelPointer = '/showsProgressPanel';

  static const String jobSavingURLWirePointer = '/jobSavingURL';

  static const String jobDispositionWirePointer = '/jobDisposition';

  static const String paperNamePointer = '/paperName';

  static const String horizontalPaginationWirePointer = '/horizontalPagination';

  static const String verticalPaginationWirePointer = '/verticalPagination';

  static const String isHorizontallyCenteredPointer = '/isHorizontallyCentered';

  static const String isVerticallyCenteredPointer = '/isVerticallyCentered';

  static const String maximumContentHeightPointer = '/maximumContentHeight';

  static const String maximumContentWidthPointer = '/maximumContentWidth';

  static const String marginsWirePointer = '/margins';

  static const String firstPagePointer = '/firstPage';

  static const String lastPagePointer = '/lastPage';

  static const String headerAndFooterPointer = '/headerAndFooter';

  static const String headerHeightPointer = '/headerHeight';

  static const String footerHeightPointer = '/footerHeight';

  static const String timePointer = '/time';

  static const String orientationWirePointer = '/orientation';

  static const String colorModeWirePointer = '/colorMode';

  static const String duplexModeWirePointer = '/duplexMode';

  static const String mediaSizeWirePointer = '/mediaSize';

  static const String resolutionWirePointer = '/resolution';

  static const String faxNumberPointer = '/faxNumber';

  static const String copiesPointer = '/copies';

  static const String numberOfPagesPointer = '/numberOfPages';

  static const String mustCollatePointer = '/mustCollate';

  static const String pagesAcrossPointer = '/pagesAcross';

  static const String pagesDownPointer = '/pagesDown';

  static const String showsPreviewPointer = '/showsPreview';

  static const String showsPrintSelectionPointer = '/showsPrintSelection';

  static const String showsPageRangePointer = '/showsPageRange';

  static const String showsNumberOfCopiesPointer = '/showsNumberOfCopies';

  static const String showsPaperOrientationPointer = '/showsPaperOrientation';

  static const String showsPaperSelectionForLoadedPapersPointer =
      '/showsPaperSelectionForLoadedPapers';

  static const String showsPaperSizePointer = '/showsPaperSize';

  static const String showsScalingPointer = '/showsScaling';

  static const String showsPageSetupAccessoryPointer =
      '/showsPageSetupAccessory';

  static const String scalingFactorPointer = '/scalingFactor';

  static const String forceRenderingQualityWirePointer =
      '/forceRenderingQuality';

  static const String animatedPointer = '/animated';

  static const String canSpawnSeparateThreadPointer = '/canSpawnSeparateThread';

  static const String outputTypeWirePointer = '/outputType';

  static const String pageOrderWirePointer = '/pageOrder';

  PrintJobSettingsCopyWith get copyWith => _PrintJobSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJobSettings &&
        this.handledByClient == other.handledByClient &&
        this.jobName == other.jobName &&
        this.detailedErrorReporting == other.detailedErrorReporting &&
        this.showsPrintPanel == other.showsPrintPanel &&
        this.showsProgressPanel == other.showsProgressPanel &&
        this.jobSavingURLWire == other.jobSavingURLWire &&
        this.jobDispositionWire == other.jobDispositionWire &&
        this.paperName == other.paperName &&
        this.horizontalPaginationWire == other.horizontalPaginationWire &&
        this.verticalPaginationWire == other.verticalPaginationWire &&
        this.isHorizontallyCentered == other.isHorizontallyCentered &&
        this.isVerticallyCentered == other.isVerticallyCentered &&
        this.maximumContentHeight == other.maximumContentHeight &&
        this.maximumContentWidth == other.maximumContentWidth &&
        this.marginsWire == other.marginsWire &&
        this.firstPage == other.firstPage &&
        this.lastPage == other.lastPage &&
        this.headerAndFooter == other.headerAndFooter &&
        this.headerHeight == other.headerHeight &&
        this.footerHeight == other.footerHeight &&
        this.time == other.time &&
        this.orientationWire == other.orientationWire &&
        this.colorModeWire == other.colorModeWire &&
        this.duplexModeWire == other.duplexModeWire &&
        this.mediaSizeWire == other.mediaSizeWire &&
        this.resolutionWire == other.resolutionWire &&
        this.faxNumber == other.faxNumber &&
        this.copies == other.copies &&
        this.numberOfPages == other.numberOfPages &&
        this.mustCollate == other.mustCollate &&
        this.pagesAcross == other.pagesAcross &&
        this.pagesDown == other.pagesDown &&
        this.showsPreview == other.showsPreview &&
        this.showsPrintSelection == other.showsPrintSelection &&
        this.showsPageRange == other.showsPageRange &&
        this.showsNumberOfCopies == other.showsNumberOfCopies &&
        this.showsPaperOrientation == other.showsPaperOrientation &&
        this.showsPaperSelectionForLoadedPapers ==
            other.showsPaperSelectionForLoadedPapers &&
        this.showsPaperSize == other.showsPaperSize &&
        this.showsScaling == other.showsScaling &&
        this.showsPageSetupAccessory == other.showsPageSetupAccessory &&
        this.scalingFactor == other.scalingFactor &&
        this.forceRenderingQualityWire == other.forceRenderingQualityWire &&
        this.animated == other.animated &&
        this.canSpawnSeparateThread == other.canSpawnSeparateThread &&
        this.outputTypeWire == other.outputTypeWire &&
        this.pageOrderWire == other.pageOrderWire;
  }

  @override
  int get hashCode => Object.hashAll([
    handledByClient,
    jobName,
    detailedErrorReporting,
    showsPrintPanel,
    showsProgressPanel,
    jobSavingURLWire,
    jobDispositionWire,
    paperName,
    horizontalPaginationWire,
    verticalPaginationWire,
    isHorizontallyCentered,
    isVerticallyCentered,
    maximumContentHeight,
    maximumContentWidth,
    marginsWire,
    firstPage,
    lastPage,
    headerAndFooter,
    headerHeight,
    footerHeight,
    time,
    orientationWire,
    colorModeWire,
    duplexModeWire,
    mediaSizeWire,
    resolutionWire,
    faxNumber,
    copies,
    numberOfPages,
    mustCollate,
    pagesAcross,
    pagesDown,
    showsPreview,
    showsPrintSelection,
    showsPageRange,
    showsNumberOfCopies,
    showsPaperOrientation,
    showsPaperSelectionForLoadedPapers,
    showsPaperSize,
    showsScaling,
    showsPageSetupAccessory,
    scalingFactor,
    forceRenderingQualityWire,
    animated,
    canSpawnSeparateThread,
    outputTypeWire,
    pageOrderWire,
  ]);

  @override
  String toString() =>
      'PrintJobSettings(handledByClient: ${handledByClient}, jobName: ${jobName}, detailedErrorReporting: ${detailedErrorReporting}, showsPrintPanel: ${showsPrintPanel}, showsProgressPanel: ${showsProgressPanel}, jobSavingURLWire: ${jobSavingURLWire}, jobDispositionWire: ${jobDispositionWire}, paperName: ${paperName}, horizontalPaginationWire: ${horizontalPaginationWire}, verticalPaginationWire: ${verticalPaginationWire}, isHorizontallyCentered: ${isHorizontallyCentered}, isVerticallyCentered: ${isVerticallyCentered}, maximumContentHeight: ${maximumContentHeight}, maximumContentWidth: ${maximumContentWidth}, marginsWire: ${marginsWire}, firstPage: ${firstPage}, lastPage: ${lastPage}, headerAndFooter: ${headerAndFooter}, headerHeight: ${headerHeight}, footerHeight: ${footerHeight}, time: ${time}, orientationWire: ${orientationWire}, colorModeWire: ${colorModeWire}, duplexModeWire: ${duplexModeWire}, mediaSizeWire: ${mediaSizeWire}, resolutionWire: ${resolutionWire}, faxNumber: ${faxNumber}, copies: ${copies}, numberOfPages: ${numberOfPages}, mustCollate: ${mustCollate}, pagesAcross: ${pagesAcross}, pagesDown: ${pagesDown}, showsPreview: ${showsPreview}, showsPrintSelection: ${showsPrintSelection}, showsPageRange: ${showsPageRange}, showsNumberOfCopies: ${showsNumberOfCopies}, showsPaperOrientation: ${showsPaperOrientation}, showsPaperSelectionForLoadedPapers: ${showsPaperSelectionForLoadedPapers}, showsPaperSize: ${showsPaperSize}, showsScaling: ${showsScaling}, showsPageSetupAccessory: ${showsPageSetupAccessory}, scalingFactor: ${scalingFactor}, forceRenderingQualityWire: ${forceRenderingQualityWire}, animated: ${animated}, canSpawnSeparateThread: ${canSpawnSeparateThread}, outputTypeWire: ${outputTypeWire}, pageOrderWire: ${pageOrderWire})';

  WebUri? get jobSavingURL => _jobSavingURLFromJson(jobSavingURLWire);

  PrintJobDisposition? get jobDisposition =>
      _jobDispositionFromJson(jobDispositionWire);

  PrintJobPaginationMode? get horizontalPagination =>
      _horizontalPaginationFromJson(horizontalPaginationWire);

  PrintJobPaginationMode? get verticalPagination =>
      _verticalPaginationFromJson(verticalPaginationWire);

  EdgeInsets? get margins => _marginsFromJson(marginsWire);

  PrintJobOrientation? get orientation => _orientationFromJson(orientationWire);

  PrintJobColorMode? get colorMode => _colorModeFromJson(colorModeWire);

  PrintJobDuplexMode? get duplexMode => _duplexModeFromJson(duplexModeWire);

  PrintJobMediaSize? get mediaSize => _mediaSizeFromJson(mediaSizeWire);

  PrintJobResolution? get resolution => _resolutionFromJson(resolutionWire);

  PrintJobRenderingQuality? get forceRenderingQuality =>
      _forceRenderingQualityFromJson(forceRenderingQualityWire);

  PrintJobOutputType? get outputType => _outputTypeFromJson(outputTypeWire);

  PrintJobPageOrder? get pageOrder => _pageOrderFromJson(pageOrderWire);

  static ZorphyBoundaryResult<PrintJobSettings> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final violations = <FieldViolation>[];
    var rawMap = raw;
    final persistedVersion = rawMap['schemaVersion'] ?? 1;
    if (persistedVersion is! int) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion > 1) {
      violations.add(
        FieldViolation(
          path: '/schemaVersion',
          expected: 'int <= 1',
          actual: _boundaryDescribe(persistedVersion),
        ),
      );
    } else if (persistedVersion < 1) {
      rawMap = rawMap;
    }
    if (rawMap.containsKey('schemaVersion')) {
      rawMap = Map<String, Object?>.of(rawMap)..remove('schemaVersion');
    }
    if (depth > maxDepth) {
      return BoundaryErr<PrintJobSettings>(
        targetType: 'PrintJobSettings',
        violations: <FieldViolation>[
          FieldViolation(
            path: '',
            expected: 'depth <= $maxDepth',
            actual: 'depth $depth',
            code: 'max_depth_exceeded',
          ),
        ],
      );
    }
    if (mode == ZorphyWireMode.strict) {
      for (final key in rawMap.keys) {
        if (!<String>{
          'handledByClient',
          'jobName',
          'detailedErrorReporting',
          'showsPrintPanel',
          'showsProgressPanel',
          'jobSavingURL',
          'jobDisposition',
          'paperName',
          'horizontalPagination',
          'verticalPagination',
          'isHorizontallyCentered',
          'isVerticallyCentered',
          'maximumContentHeight',
          'maximumContentWidth',
          'margins',
          'firstPage',
          'lastPage',
          'headerAndFooter',
          'headerHeight',
          'footerHeight',
          'time',
          'orientation',
          'colorMode',
          'duplexMode',
          'mediaSize',
          'resolution',
          'faxNumber',
          'copies',
          'numberOfPages',
          'mustCollate',
          'pagesAcross',
          'pagesDown',
          'showsPreview',
          'showsPrintSelection',
          'showsPageRange',
          'showsNumberOfCopies',
          'showsPaperOrientation',
          'showsPaperSelectionForLoadedPapers',
          'showsPaperSize',
          'showsScaling',
          'showsPageSetupAccessory',
          'scalingFactor',
          'forceRenderingQuality',
          'animated',
          'canSpawnSeparateThread',
          'outputType',
          'pageOrder',
        }.contains(key)) {
          violations.add(
            FieldViolation(
              path: '/${ZorphyPatchWire.pointerToken(key)}',
              expected: 'a declared field',
              actual: 'unknown key',
              code: 'unknown_field',
            ),
          );
        }
      }
    }
    final Object? raw_handledByClient = rawMap['handledByClient'];
    bool? _handledByClient;
    if (raw_handledByClient != null) {
      _handledByClient = _boundaryAs<bool>(
        raw_handledByClient,
        handledByClientPointer,
        violations,
      );
    }
    final Object? raw_jobName = rawMap['jobName'];
    String? _jobName;
    if (raw_jobName != null) {
      _jobName = _boundaryAs<String>(raw_jobName, jobNamePointer, violations);
    }
    final Object? raw_detailedErrorReporting = rawMap['detailedErrorReporting'];
    bool? _detailedErrorReporting;
    if (raw_detailedErrorReporting != null) {
      _detailedErrorReporting = _boundaryAs<bool>(
        raw_detailedErrorReporting,
        detailedErrorReportingPointer,
        violations,
      );
    }
    final Object? raw_showsPrintPanel = rawMap['showsPrintPanel'];
    bool? _showsPrintPanel;
    if (raw_showsPrintPanel != null) {
      _showsPrintPanel = _boundaryAs<bool>(
        raw_showsPrintPanel,
        showsPrintPanelPointer,
        violations,
      );
    }
    final Object? raw_showsProgressPanel = rawMap['showsProgressPanel'];
    bool? _showsProgressPanel;
    if (raw_showsProgressPanel != null) {
      _showsProgressPanel = _boundaryAs<bool>(
        raw_showsProgressPanel,
        showsProgressPanelPointer,
        violations,
      );
    }
    final Object? raw_jobSavingURLWire = rawMap['jobSavingURL'];
    Object? _jobSavingURLWire;
    if (raw_jobSavingURLWire != null) {
      _jobSavingURLWire = _boundaryAs<Object>(
        raw_jobSavingURLWire,
        jobSavingURLWirePointer,
        violations,
      );
    }
    final Object? raw_jobDispositionWire = rawMap['jobDisposition'];
    Object? _jobDispositionWire;
    if (raw_jobDispositionWire != null) {
      _jobDispositionWire = _boundaryAs<Object>(
        raw_jobDispositionWire,
        jobDispositionWirePointer,
        violations,
      );
    }
    final Object? raw_paperName = rawMap['paperName'];
    String? _paperName;
    if (raw_paperName != null) {
      _paperName = _boundaryAs<String>(
        raw_paperName,
        paperNamePointer,
        violations,
      );
    }
    final Object? raw_horizontalPaginationWire = rawMap['horizontalPagination'];
    Object? _horizontalPaginationWire;
    if (raw_horizontalPaginationWire != null) {
      _horizontalPaginationWire = _boundaryAs<Object>(
        raw_horizontalPaginationWire,
        horizontalPaginationWirePointer,
        violations,
      );
    }
    final Object? raw_verticalPaginationWire = rawMap['verticalPagination'];
    Object? _verticalPaginationWire;
    if (raw_verticalPaginationWire != null) {
      _verticalPaginationWire = _boundaryAs<Object>(
        raw_verticalPaginationWire,
        verticalPaginationWirePointer,
        violations,
      );
    }
    final Object? raw_isHorizontallyCentered = rawMap['isHorizontallyCentered'];
    bool? _isHorizontallyCentered;
    if (raw_isHorizontallyCentered != null) {
      _isHorizontallyCentered = _boundaryAs<bool>(
        raw_isHorizontallyCentered,
        isHorizontallyCenteredPointer,
        violations,
      );
    }
    final Object? raw_isVerticallyCentered = rawMap['isVerticallyCentered'];
    bool? _isVerticallyCentered;
    if (raw_isVerticallyCentered != null) {
      _isVerticallyCentered = _boundaryAs<bool>(
        raw_isVerticallyCentered,
        isVerticallyCenteredPointer,
        violations,
      );
    }
    final Object? raw_maximumContentHeight = rawMap['maximumContentHeight'];
    double? _maximumContentHeight;
    if (raw_maximumContentHeight != null) {
      _maximumContentHeight = _boundaryDouble(
        raw_maximumContentHeight,
        maximumContentHeightPointer,
        violations,
      );
    }
    final Object? raw_maximumContentWidth = rawMap['maximumContentWidth'];
    double? _maximumContentWidth;
    if (raw_maximumContentWidth != null) {
      _maximumContentWidth = _boundaryDouble(
        raw_maximumContentWidth,
        maximumContentWidthPointer,
        violations,
      );
    }
    final Object? raw_marginsWire = rawMap['margins'];
    Object? _marginsWire;
    if (raw_marginsWire != null) {
      _marginsWire = _boundaryAs<Object>(
        raw_marginsWire,
        marginsWirePointer,
        violations,
      );
    }
    final Object? raw_firstPage = rawMap['firstPage'];
    int? _firstPage;
    if (raw_firstPage != null) {
      _firstPage = _boundaryAs<int>(
        raw_firstPage,
        firstPagePointer,
        violations,
      );
    }
    final Object? raw_lastPage = rawMap['lastPage'];
    int? _lastPage;
    if (raw_lastPage != null) {
      _lastPage = _boundaryAs<int>(raw_lastPage, lastPagePointer, violations);
    }
    final Object? raw_headerAndFooter = rawMap['headerAndFooter'];
    bool? _headerAndFooter;
    if (raw_headerAndFooter != null) {
      _headerAndFooter = _boundaryAs<bool>(
        raw_headerAndFooter,
        headerAndFooterPointer,
        violations,
      );
    }
    final Object? raw_headerHeight = rawMap['headerHeight'];
    double? _headerHeight;
    if (raw_headerHeight != null) {
      _headerHeight = _boundaryDouble(
        raw_headerHeight,
        headerHeightPointer,
        violations,
      );
    }
    final Object? raw_footerHeight = rawMap['footerHeight'];
    double? _footerHeight;
    if (raw_footerHeight != null) {
      _footerHeight = _boundaryDouble(
        raw_footerHeight,
        footerHeightPointer,
        violations,
      );
    }
    final Object? raw_time = rawMap['time'];
    int? _time;
    if (raw_time != null) {
      _time = _boundaryAs<int>(raw_time, timePointer, violations);
    }
    final Object? raw_orientationWire = rawMap['orientation'];
    Object? _orientationWire;
    if (raw_orientationWire != null) {
      _orientationWire = _boundaryAs<Object>(
        raw_orientationWire,
        orientationWirePointer,
        violations,
      );
    }
    final Object? raw_colorModeWire = rawMap['colorMode'];
    Object? _colorModeWire;
    if (raw_colorModeWire != null) {
      _colorModeWire = _boundaryAs<Object>(
        raw_colorModeWire,
        colorModeWirePointer,
        violations,
      );
    }
    final Object? raw_duplexModeWire = rawMap['duplexMode'];
    Object? _duplexModeWire;
    if (raw_duplexModeWire != null) {
      _duplexModeWire = _boundaryAs<Object>(
        raw_duplexModeWire,
        duplexModeWirePointer,
        violations,
      );
    }
    final Object? raw_mediaSizeWire = rawMap['mediaSize'];
    Object? _mediaSizeWire;
    if (raw_mediaSizeWire != null) {
      _mediaSizeWire = _boundaryAs<Object>(
        raw_mediaSizeWire,
        mediaSizeWirePointer,
        violations,
      );
    }
    final Object? raw_resolutionWire = rawMap['resolution'];
    Object? _resolutionWire;
    if (raw_resolutionWire != null) {
      _resolutionWire = _boundaryAs<Object>(
        raw_resolutionWire,
        resolutionWirePointer,
        violations,
      );
    }
    final Object? raw_faxNumber = rawMap['faxNumber'];
    String? _faxNumber;
    if (raw_faxNumber != null) {
      _faxNumber = _boundaryAs<String>(
        raw_faxNumber,
        faxNumberPointer,
        violations,
      );
    }
    final Object? raw_copies = rawMap['copies'];
    int? _copies;
    if (raw_copies != null) {
      _copies = _boundaryAs<int>(raw_copies, copiesPointer, violations);
    }
    final Object? raw_numberOfPages = rawMap['numberOfPages'];
    int? _numberOfPages;
    if (raw_numberOfPages != null) {
      _numberOfPages = _boundaryAs<int>(
        raw_numberOfPages,
        numberOfPagesPointer,
        violations,
      );
    }
    final Object? raw_mustCollate = rawMap['mustCollate'];
    bool? _mustCollate;
    if (raw_mustCollate != null) {
      _mustCollate = _boundaryAs<bool>(
        raw_mustCollate,
        mustCollatePointer,
        violations,
      );
    }
    final Object? raw_pagesAcross = rawMap['pagesAcross'];
    String? _pagesAcross;
    if (raw_pagesAcross != null) {
      _pagesAcross = _boundaryAs<String>(
        raw_pagesAcross,
        pagesAcrossPointer,
        violations,
      );
    }
    final Object? raw_pagesDown = rawMap['pagesDown'];
    String? _pagesDown;
    if (raw_pagesDown != null) {
      _pagesDown = _boundaryAs<String>(
        raw_pagesDown,
        pagesDownPointer,
        violations,
      );
    }
    final Object? raw_showsPreview = rawMap['showsPreview'];
    bool? _showsPreview;
    if (raw_showsPreview != null) {
      _showsPreview = _boundaryAs<bool>(
        raw_showsPreview,
        showsPreviewPointer,
        violations,
      );
    }
    final Object? raw_showsPrintSelection = rawMap['showsPrintSelection'];
    bool? _showsPrintSelection;
    if (raw_showsPrintSelection != null) {
      _showsPrintSelection = _boundaryAs<bool>(
        raw_showsPrintSelection,
        showsPrintSelectionPointer,
        violations,
      );
    }
    final Object? raw_showsPageRange = rawMap['showsPageRange'];
    bool? _showsPageRange;
    if (raw_showsPageRange != null) {
      _showsPageRange = _boundaryAs<bool>(
        raw_showsPageRange,
        showsPageRangePointer,
        violations,
      );
    }
    final Object? raw_showsNumberOfCopies = rawMap['showsNumberOfCopies'];
    bool? _showsNumberOfCopies;
    if (raw_showsNumberOfCopies != null) {
      _showsNumberOfCopies = _boundaryAs<bool>(
        raw_showsNumberOfCopies,
        showsNumberOfCopiesPointer,
        violations,
      );
    }
    final Object? raw_showsPaperOrientation = rawMap['showsPaperOrientation'];
    bool? _showsPaperOrientation;
    if (raw_showsPaperOrientation != null) {
      _showsPaperOrientation = _boundaryAs<bool>(
        raw_showsPaperOrientation,
        showsPaperOrientationPointer,
        violations,
      );
    }
    final Object? raw_showsPaperSelectionForLoadedPapers =
        rawMap['showsPaperSelectionForLoadedPapers'];
    bool? _showsPaperSelectionForLoadedPapers;
    if (raw_showsPaperSelectionForLoadedPapers != null) {
      _showsPaperSelectionForLoadedPapers = _boundaryAs<bool>(
        raw_showsPaperSelectionForLoadedPapers,
        showsPaperSelectionForLoadedPapersPointer,
        violations,
      );
    }
    final Object? raw_showsPaperSize = rawMap['showsPaperSize'];
    bool? _showsPaperSize;
    if (raw_showsPaperSize != null) {
      _showsPaperSize = _boundaryAs<bool>(
        raw_showsPaperSize,
        showsPaperSizePointer,
        violations,
      );
    }
    final Object? raw_showsScaling = rawMap['showsScaling'];
    bool? _showsScaling;
    if (raw_showsScaling != null) {
      _showsScaling = _boundaryAs<bool>(
        raw_showsScaling,
        showsScalingPointer,
        violations,
      );
    }
    final Object? raw_showsPageSetupAccessory =
        rawMap['showsPageSetupAccessory'];
    bool? _showsPageSetupAccessory;
    if (raw_showsPageSetupAccessory != null) {
      _showsPageSetupAccessory = _boundaryAs<bool>(
        raw_showsPageSetupAccessory,
        showsPageSetupAccessoryPointer,
        violations,
      );
    }
    final Object? raw_scalingFactor = rawMap['scalingFactor'];
    double? _scalingFactor;
    if (raw_scalingFactor != null) {
      _scalingFactor = _boundaryDouble(
        raw_scalingFactor,
        scalingFactorPointer,
        violations,
      );
    }
    final Object? raw_forceRenderingQualityWire =
        rawMap['forceRenderingQuality'];
    Object? _forceRenderingQualityWire;
    if (raw_forceRenderingQualityWire != null) {
      _forceRenderingQualityWire = _boundaryAs<Object>(
        raw_forceRenderingQualityWire,
        forceRenderingQualityWirePointer,
        violations,
      );
    }
    final Object? raw_animated = rawMap['animated'];
    bool? _animated;
    if (raw_animated != null) {
      _animated = _boundaryAs<bool>(raw_animated, animatedPointer, violations);
    }
    final Object? raw_canSpawnSeparateThread = rawMap['canSpawnSeparateThread'];
    bool? _canSpawnSeparateThread;
    if (raw_canSpawnSeparateThread != null) {
      _canSpawnSeparateThread = _boundaryAs<bool>(
        raw_canSpawnSeparateThread,
        canSpawnSeparateThreadPointer,
        violations,
      );
    }
    final Object? raw_outputTypeWire = rawMap['outputType'];
    Object? _outputTypeWire;
    if (raw_outputTypeWire != null) {
      _outputTypeWire = _boundaryAs<Object>(
        raw_outputTypeWire,
        outputTypeWirePointer,
        violations,
      );
    }
    final Object? raw_pageOrderWire = rawMap['pageOrder'];
    Object? _pageOrderWire;
    if (raw_pageOrderWire != null) {
      _pageOrderWire = _boundaryAs<Object>(
        raw_pageOrderWire,
        pageOrderWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobSettings>(
        targetType: 'PrintJobSettings',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobSettings>(
      PrintJobSettings.fromTrusted(
        handledByClient: _handledByClient,
        jobName: _jobName,
        detailedErrorReporting: _detailedErrorReporting,
        showsPrintPanel: _showsPrintPanel,
        showsProgressPanel: _showsProgressPanel,
        jobSavingURLWire: _jobSavingURLWire,
        jobDispositionWire: _jobDispositionWire,
        paperName: _paperName,
        horizontalPaginationWire: _horizontalPaginationWire,
        verticalPaginationWire: _verticalPaginationWire,
        isHorizontallyCentered: _isHorizontallyCentered,
        isVerticallyCentered: _isVerticallyCentered,
        maximumContentHeight: _maximumContentHeight,
        maximumContentWidth: _maximumContentWidth,
        marginsWire: _marginsWire,
        firstPage: _firstPage,
        lastPage: _lastPage,
        headerAndFooter: _headerAndFooter,
        headerHeight: _headerHeight,
        footerHeight: _footerHeight,
        time: _time,
        orientationWire: _orientationWire,
        colorModeWire: _colorModeWire,
        duplexModeWire: _duplexModeWire,
        mediaSizeWire: _mediaSizeWire,
        resolutionWire: _resolutionWire,
        faxNumber: _faxNumber,
        copies: _copies,
        numberOfPages: _numberOfPages,
        mustCollate: _mustCollate,
        pagesAcross: _pagesAcross,
        pagesDown: _pagesDown,
        showsPreview: _showsPreview,
        showsPrintSelection: _showsPrintSelection,
        showsPageRange: _showsPageRange,
        showsNumberOfCopies: _showsNumberOfCopies,
        showsPaperOrientation: _showsPaperOrientation,
        showsPaperSelectionForLoadedPapers: _showsPaperSelectionForLoadedPapers,
        showsPaperSize: _showsPaperSize,
        showsScaling: _showsScaling,
        showsPageSetupAccessory: _showsPageSetupAccessory,
        scalingFactor: _scalingFactor,
        forceRenderingQualityWire: _forceRenderingQualityWire,
        animated: _animated,
        canSpawnSeparateThread: _canSpawnSeparateThread,
        outputTypeWire: _outputTypeWire,
        pageOrderWire: _pageOrderWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJobSettings',
      );
    }
    final map = <String, Object?>{};
    final _handledByClient = this.handledByClient;
    if (_handledByClient != null) {
      map['handledByClient'] = _handledByClient;
    }
    final _jobName = this.jobName;
    if (_jobName != null) {
      map['jobName'] = _jobName;
    }
    final _detailedErrorReporting = this.detailedErrorReporting;
    if (_detailedErrorReporting != null) {
      map['detailedErrorReporting'] = _detailedErrorReporting;
    }
    final _showsPrintPanel = this.showsPrintPanel;
    if (_showsPrintPanel != null) {
      map['showsPrintPanel'] = _showsPrintPanel;
    }
    final _showsProgressPanel = this.showsProgressPanel;
    if (_showsProgressPanel != null) {
      map['showsProgressPanel'] = _showsProgressPanel;
    }
    final _jobSavingURLWire = this.jobSavingURLWire;
    if (_jobSavingURLWire != null) {
      map['jobSavingURL'] = _jobSavingURLWire;
    }
    final _jobDispositionWire = this.jobDispositionWire;
    if (_jobDispositionWire != null) {
      map['jobDisposition'] = _jobDispositionWire;
    }
    final _paperName = this.paperName;
    if (_paperName != null) {
      map['paperName'] = _paperName;
    }
    final _horizontalPaginationWire = this.horizontalPaginationWire;
    if (_horizontalPaginationWire != null) {
      map['horizontalPagination'] = _horizontalPaginationWire;
    }
    final _verticalPaginationWire = this.verticalPaginationWire;
    if (_verticalPaginationWire != null) {
      map['verticalPagination'] = _verticalPaginationWire;
    }
    final _isHorizontallyCentered = this.isHorizontallyCentered;
    if (_isHorizontallyCentered != null) {
      map['isHorizontallyCentered'] = _isHorizontallyCentered;
    }
    final _isVerticallyCentered = this.isVerticallyCentered;
    if (_isVerticallyCentered != null) {
      map['isVerticallyCentered'] = _isVerticallyCentered;
    }
    final _maximumContentHeight = this.maximumContentHeight;
    if (_maximumContentHeight != null) {
      map['maximumContentHeight'] = _maximumContentHeight;
    }
    final _maximumContentWidth = this.maximumContentWidth;
    if (_maximumContentWidth != null) {
      map['maximumContentWidth'] = _maximumContentWidth;
    }
    final _marginsWire = this.marginsWire;
    if (_marginsWire != null) {
      map['margins'] = _marginsWire;
    }
    final _firstPage = this.firstPage;
    if (_firstPage != null) {
      map['firstPage'] = _firstPage;
    }
    final _lastPage = this.lastPage;
    if (_lastPage != null) {
      map['lastPage'] = _lastPage;
    }
    final _headerAndFooter = this.headerAndFooter;
    if (_headerAndFooter != null) {
      map['headerAndFooter'] = _headerAndFooter;
    }
    final _headerHeight = this.headerHeight;
    if (_headerHeight != null) {
      map['headerHeight'] = _headerHeight;
    }
    final _footerHeight = this.footerHeight;
    if (_footerHeight != null) {
      map['footerHeight'] = _footerHeight;
    }
    final _time = this.time;
    if (_time != null) {
      map['time'] = _time;
    }
    final _orientationWire = this.orientationWire;
    if (_orientationWire != null) {
      map['orientation'] = _orientationWire;
    }
    final _colorModeWire = this.colorModeWire;
    if (_colorModeWire != null) {
      map['colorMode'] = _colorModeWire;
    }
    final _duplexModeWire = this.duplexModeWire;
    if (_duplexModeWire != null) {
      map['duplexMode'] = _duplexModeWire;
    }
    final _mediaSizeWire = this.mediaSizeWire;
    if (_mediaSizeWire != null) {
      map['mediaSize'] = _mediaSizeWire;
    }
    final _resolutionWire = this.resolutionWire;
    if (_resolutionWire != null) {
      map['resolution'] = _resolutionWire;
    }
    final _faxNumber = this.faxNumber;
    if (_faxNumber != null) {
      map['faxNumber'] = _faxNumber;
    }
    final _copies = this.copies;
    if (_copies != null) {
      map['copies'] = _copies;
    }
    final _numberOfPages = this.numberOfPages;
    if (_numberOfPages != null) {
      map['numberOfPages'] = _numberOfPages;
    }
    final _mustCollate = this.mustCollate;
    if (_mustCollate != null) {
      map['mustCollate'] = _mustCollate;
    }
    final _pagesAcross = this.pagesAcross;
    if (_pagesAcross != null) {
      map['pagesAcross'] = _pagesAcross;
    }
    final _pagesDown = this.pagesDown;
    if (_pagesDown != null) {
      map['pagesDown'] = _pagesDown;
    }
    final _showsPreview = this.showsPreview;
    if (_showsPreview != null) {
      map['showsPreview'] = _showsPreview;
    }
    final _showsPrintSelection = this.showsPrintSelection;
    if (_showsPrintSelection != null) {
      map['showsPrintSelection'] = _showsPrintSelection;
    }
    final _showsPageRange = this.showsPageRange;
    if (_showsPageRange != null) {
      map['showsPageRange'] = _showsPageRange;
    }
    final _showsNumberOfCopies = this.showsNumberOfCopies;
    if (_showsNumberOfCopies != null) {
      map['showsNumberOfCopies'] = _showsNumberOfCopies;
    }
    final _showsPaperOrientation = this.showsPaperOrientation;
    if (_showsPaperOrientation != null) {
      map['showsPaperOrientation'] = _showsPaperOrientation;
    }
    final _showsPaperSelectionForLoadedPapers =
        this.showsPaperSelectionForLoadedPapers;
    if (_showsPaperSelectionForLoadedPapers != null) {
      map['showsPaperSelectionForLoadedPapers'] =
          _showsPaperSelectionForLoadedPapers;
    }
    final _showsPaperSize = this.showsPaperSize;
    if (_showsPaperSize != null) {
      map['showsPaperSize'] = _showsPaperSize;
    }
    final _showsScaling = this.showsScaling;
    if (_showsScaling != null) {
      map['showsScaling'] = _showsScaling;
    }
    final _showsPageSetupAccessory = this.showsPageSetupAccessory;
    if (_showsPageSetupAccessory != null) {
      map['showsPageSetupAccessory'] = _showsPageSetupAccessory;
    }
    final _scalingFactor = this.scalingFactor;
    if (_scalingFactor != null) {
      map['scalingFactor'] = _scalingFactor;
    }
    final _forceRenderingQualityWire = this.forceRenderingQualityWire;
    if (_forceRenderingQualityWire != null) {
      map['forceRenderingQuality'] = _forceRenderingQualityWire;
    }
    final _animated = this.animated;
    if (_animated != null) {
      map['animated'] = _animated;
    }
    final _canSpawnSeparateThread = this.canSpawnSeparateThread;
    if (_canSpawnSeparateThread != null) {
      map['canSpawnSeparateThread'] = _canSpawnSeparateThread;
    }
    final _outputTypeWire = this.outputTypeWire;
    if (_outputTypeWire != null) {
      map['outputType'] = _outputTypeWire;
    }
    final _pageOrderWire = this.pageOrderWire;
    if (_pageOrderWire != null) {
      map['pageOrder'] = _pageOrderWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<PrintJobSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobSettings, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      handledByClientPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: handledByClientPointer,
        get: (root) => root.handledByClient,
        set: (root, value) => root.copyWith(handledByClient: value as bool?),
      ),
      jobNamePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: jobNamePointer,
        get: (root) => root.jobName,
        set: (root, value) => root.copyWith(jobName: value as String?),
      ),
      detailedErrorReportingPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: detailedErrorReportingPointer,
        get: (root) => root.detailedErrorReporting,
        set: (root, value) =>
            root.copyWith(detailedErrorReporting: value as bool?),
      ),
      showsPrintPanelPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: showsPrintPanelPointer,
        get: (root) => root.showsPrintPanel,
        set: (root, value) => root.copyWith(showsPrintPanel: value as bool?),
      ),
      showsProgressPanelPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: showsProgressPanelPointer,
        get: (root) => root.showsProgressPanel,
        set: (root, value) => root.copyWith(showsProgressPanel: value as bool?),
      ),
      jobSavingURLWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: jobSavingURLWirePointer,
        get: (root) => root.jobSavingURLWire,
        set: (root, value) => root.copyWith(jobSavingURLWire: value as Object?),
      ),
      jobDispositionWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: jobDispositionWirePointer,
        get: (root) => root.jobDispositionWire,
        set: (root, value) =>
            root.copyWith(jobDispositionWire: value as Object?),
      ),
      paperNamePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: paperNamePointer,
        get: (root) => root.paperName,
        set: (root, value) => root.copyWith(paperName: value as String?),
      ),
      horizontalPaginationWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: horizontalPaginationWirePointer,
        get: (root) => root.horizontalPaginationWire,
        set: (root, value) =>
            root.copyWith(horizontalPaginationWire: value as Object?),
      ),
      verticalPaginationWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: verticalPaginationWirePointer,
        get: (root) => root.verticalPaginationWire,
        set: (root, value) =>
            root.copyWith(verticalPaginationWire: value as Object?),
      ),
      isHorizontallyCenteredPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: isHorizontallyCenteredPointer,
        get: (root) => root.isHorizontallyCentered,
        set: (root, value) =>
            root.copyWith(isHorizontallyCentered: value as bool?),
      ),
      isVerticallyCenteredPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: isVerticallyCenteredPointer,
        get: (root) => root.isVerticallyCentered,
        set: (root, value) =>
            root.copyWith(isVerticallyCentered: value as bool?),
      ),
      maximumContentHeightPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: maximumContentHeightPointer,
        get: (root) => root.maximumContentHeight,
        set: (root, value) =>
            root.copyWith(maximumContentHeight: value as double?),
      ),
      maximumContentWidthPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: maximumContentWidthPointer,
        get: (root) => root.maximumContentWidth,
        set: (root, value) =>
            root.copyWith(maximumContentWidth: value as double?),
      ),
      marginsWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: marginsWirePointer,
        get: (root) => root.marginsWire,
        set: (root, value) => root.copyWith(marginsWire: value as Object?),
      ),
      firstPagePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: firstPagePointer,
        get: (root) => root.firstPage,
        set: (root, value) => root.copyWith(firstPage: value as int?),
      ),
      lastPagePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: lastPagePointer,
        get: (root) => root.lastPage,
        set: (root, value) => root.copyWith(lastPage: value as int?),
      ),
      headerAndFooterPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: headerAndFooterPointer,
        get: (root) => root.headerAndFooter,
        set: (root, value) => root.copyWith(headerAndFooter: value as bool?),
      ),
      headerHeightPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: headerHeightPointer,
        get: (root) => root.headerHeight,
        set: (root, value) => root.copyWith(headerHeight: value as double?),
      ),
      footerHeightPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: footerHeightPointer,
        get: (root) => root.footerHeight,
        set: (root, value) => root.copyWith(footerHeight: value as double?),
      ),
      timePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: timePointer,
        get: (root) => root.time,
        set: (root, value) => root.copyWith(time: value as int?),
      ),
      orientationWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: orientationWirePointer,
        get: (root) => root.orientationWire,
        set: (root, value) => root.copyWith(orientationWire: value as Object?),
      ),
      colorModeWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: colorModeWirePointer,
        get: (root) => root.colorModeWire,
        set: (root, value) => root.copyWith(colorModeWire: value as Object?),
      ),
      duplexModeWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: duplexModeWirePointer,
        get: (root) => root.duplexModeWire,
        set: (root, value) => root.copyWith(duplexModeWire: value as Object?),
      ),
      mediaSizeWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: mediaSizeWirePointer,
        get: (root) => root.mediaSizeWire,
        set: (root, value) => root.copyWith(mediaSizeWire: value as Object?),
      ),
      resolutionWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: resolutionWirePointer,
        get: (root) => root.resolutionWire,
        set: (root, value) => root.copyWith(resolutionWire: value as Object?),
      ),
      faxNumberPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: faxNumberPointer,
        get: (root) => root.faxNumber,
        set: (root, value) => root.copyWith(faxNumber: value as String?),
      ),
      copiesPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: copiesPointer,
        get: (root) => root.copies,
        set: (root, value) => root.copyWith(copies: value as int?),
      ),
      numberOfPagesPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: numberOfPagesPointer,
        get: (root) => root.numberOfPages,
        set: (root, value) => root.copyWith(numberOfPages: value as int?),
      ),
      mustCollatePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: mustCollatePointer,
        get: (root) => root.mustCollate,
        set: (root, value) => root.copyWith(mustCollate: value as bool?),
      ),
      pagesAcrossPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: pagesAcrossPointer,
        get: (root) => root.pagesAcross,
        set: (root, value) => root.copyWith(pagesAcross: value as String?),
      ),
      pagesDownPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: pagesDownPointer,
        get: (root) => root.pagesDown,
        set: (root, value) => root.copyWith(pagesDown: value as String?),
      ),
      showsPreviewPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: showsPreviewPointer,
        get: (root) => root.showsPreview,
        set: (root, value) => root.copyWith(showsPreview: value as bool?),
      ),
      showsPrintSelectionPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: showsPrintSelectionPointer,
        get: (root) => root.showsPrintSelection,
        set: (root, value) =>
            root.copyWith(showsPrintSelection: value as bool?),
      ),
      showsPageRangePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: showsPageRangePointer,
        get: (root) => root.showsPageRange,
        set: (root, value) => root.copyWith(showsPageRange: value as bool?),
      ),
      showsNumberOfCopiesPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: showsNumberOfCopiesPointer,
        get: (root) => root.showsNumberOfCopies,
        set: (root, value) =>
            root.copyWith(showsNumberOfCopies: value as bool?),
      ),
      showsPaperOrientationPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: showsPaperOrientationPointer,
        get: (root) => root.showsPaperOrientation,
        set: (root, value) =>
            root.copyWith(showsPaperOrientation: value as bool?),
      ),
      showsPaperSelectionForLoadedPapersPointer =>
        ZorphyLens<PrintJobSettings, Object?>(
          path: showsPaperSelectionForLoadedPapersPointer,
          get: (root) => root.showsPaperSelectionForLoadedPapers,
          set: (root, value) =>
              root.copyWith(showsPaperSelectionForLoadedPapers: value as bool?),
        ),
      showsPaperSizePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: showsPaperSizePointer,
        get: (root) => root.showsPaperSize,
        set: (root, value) => root.copyWith(showsPaperSize: value as bool?),
      ),
      showsScalingPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: showsScalingPointer,
        get: (root) => root.showsScaling,
        set: (root, value) => root.copyWith(showsScaling: value as bool?),
      ),
      showsPageSetupAccessoryPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: showsPageSetupAccessoryPointer,
        get: (root) => root.showsPageSetupAccessory,
        set: (root, value) =>
            root.copyWith(showsPageSetupAccessory: value as bool?),
      ),
      scalingFactorPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: scalingFactorPointer,
        get: (root) => root.scalingFactor,
        set: (root, value) => root.copyWith(scalingFactor: value as double?),
      ),
      forceRenderingQualityWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: forceRenderingQualityWirePointer,
        get: (root) => root.forceRenderingQualityWire,
        set: (root, value) =>
            root.copyWith(forceRenderingQualityWire: value as Object?),
      ),
      animatedPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: animatedPointer,
        get: (root) => root.animated,
        set: (root, value) => root.copyWith(animated: value as bool?),
      ),
      canSpawnSeparateThreadPointer => ZorphyLens<PrintJobSettings, Object?>(
        path: canSpawnSeparateThreadPointer,
        get: (root) => root.canSpawnSeparateThread,
        set: (root, value) =>
            root.copyWith(canSpawnSeparateThread: value as bool?),
      ),
      outputTypeWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: outputTypeWirePointer,
        get: (root) => root.outputTypeWire,
        set: (root, value) => root.copyWith(outputTypeWire: value as Object?),
      ),
      pageOrderWirePointer => ZorphyLens<PrintJobSettings, Object?>(
        path: pageOrderWirePointer,
        get: (root) => root.pageOrderWire,
        set: (root, value) => root.copyWith(pageOrderWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class PrintJobSettingsCopyWith {
  PrintJobSettings call({
    bool? handledByClient,
    String? jobName,
    bool? detailedErrorReporting,
    bool? showsPrintPanel,
    bool? showsProgressPanel,
    Object? jobSavingURLWire,
    Object? jobDispositionWire,
    String? paperName,
    Object? horizontalPaginationWire,
    Object? verticalPaginationWire,
    bool? isHorizontallyCentered,
    bool? isVerticallyCentered,
    double? maximumContentHeight,
    double? maximumContentWidth,
    Object? marginsWire,
    int? firstPage,
    int? lastPage,
    bool? headerAndFooter,
    double? headerHeight,
    double? footerHeight,
    int? time,
    Object? orientationWire,
    Object? colorModeWire,
    Object? duplexModeWire,
    Object? mediaSizeWire,
    Object? resolutionWire,
    String? faxNumber,
    int? copies,
    int? numberOfPages,
    bool? mustCollate,
    String? pagesAcross,
    String? pagesDown,
    bool? showsPreview,
    bool? showsPrintSelection,
    bool? showsPageRange,
    bool? showsNumberOfCopies,
    bool? showsPaperOrientation,
    bool? showsPaperSelectionForLoadedPapers,
    bool? showsPaperSize,
    bool? showsScaling,
    bool? showsPageSetupAccessory,
    double? scalingFactor,
    Object? forceRenderingQualityWire,
    bool? animated,
    bool? canSpawnSeparateThread,
    Object? outputTypeWire,
    Object? pageOrderWire,
  });
}

final class _PrintJobSettingsCopyWith implements PrintJobSettingsCopyWith {
  const _PrintJobSettingsCopyWith(this._value);

  final PrintJobSettings _value;

  @override
  PrintJobSettings call({
    Object? handledByClient = _sentinel,
    Object? jobName = _sentinel,
    Object? detailedErrorReporting = _sentinel,
    Object? showsPrintPanel = _sentinel,
    Object? showsProgressPanel = _sentinel,
    Object? jobSavingURLWire = _sentinel,
    Object? jobDispositionWire = _sentinel,
    Object? paperName = _sentinel,
    Object? horizontalPaginationWire = _sentinel,
    Object? verticalPaginationWire = _sentinel,
    Object? isHorizontallyCentered = _sentinel,
    Object? isVerticallyCentered = _sentinel,
    Object? maximumContentHeight = _sentinel,
    Object? maximumContentWidth = _sentinel,
    Object? marginsWire = _sentinel,
    Object? firstPage = _sentinel,
    Object? lastPage = _sentinel,
    Object? headerAndFooter = _sentinel,
    Object? headerHeight = _sentinel,
    Object? footerHeight = _sentinel,
    Object? time = _sentinel,
    Object? orientationWire = _sentinel,
    Object? colorModeWire = _sentinel,
    Object? duplexModeWire = _sentinel,
    Object? mediaSizeWire = _sentinel,
    Object? resolutionWire = _sentinel,
    Object? faxNumber = _sentinel,
    Object? copies = _sentinel,
    Object? numberOfPages = _sentinel,
    Object? mustCollate = _sentinel,
    Object? pagesAcross = _sentinel,
    Object? pagesDown = _sentinel,
    Object? showsPreview = _sentinel,
    Object? showsPrintSelection = _sentinel,
    Object? showsPageRange = _sentinel,
    Object? showsNumberOfCopies = _sentinel,
    Object? showsPaperOrientation = _sentinel,
    Object? showsPaperSelectionForLoadedPapers = _sentinel,
    Object? showsPaperSize = _sentinel,
    Object? showsScaling = _sentinel,
    Object? showsPageSetupAccessory = _sentinel,
    Object? scalingFactor = _sentinel,
    Object? forceRenderingQualityWire = _sentinel,
    Object? animated = _sentinel,
    Object? canSpawnSeparateThread = _sentinel,
    Object? outputTypeWire = _sentinel,
    Object? pageOrderWire = _sentinel,
  }) {
    _value;
    return PrintJobSettings.fromTrusted(
      handledByClient: _zorphyCopyWithIdentical(handledByClient, _sentinel)
          ? _value.handledByClient
          : handledByClient as bool?,
      jobName: _zorphyCopyWithIdentical(jobName, _sentinel)
          ? _value.jobName
          : jobName as String?,
      detailedErrorReporting:
          _zorphyCopyWithIdentical(detailedErrorReporting, _sentinel)
          ? _value.detailedErrorReporting
          : detailedErrorReporting as bool?,
      showsPrintPanel: _zorphyCopyWithIdentical(showsPrintPanel, _sentinel)
          ? _value.showsPrintPanel
          : showsPrintPanel as bool?,
      showsProgressPanel:
          _zorphyCopyWithIdentical(showsProgressPanel, _sentinel)
          ? _value.showsProgressPanel
          : showsProgressPanel as bool?,
      jobSavingURLWire: _zorphyCopyWithIdentical(jobSavingURLWire, _sentinel)
          ? _value.jobSavingURLWire
          : jobSavingURLWire as Object?,
      jobDispositionWire:
          _zorphyCopyWithIdentical(jobDispositionWire, _sentinel)
          ? _value.jobDispositionWire
          : jobDispositionWire as Object?,
      paperName: _zorphyCopyWithIdentical(paperName, _sentinel)
          ? _value.paperName
          : paperName as String?,
      horizontalPaginationWire:
          _zorphyCopyWithIdentical(horizontalPaginationWire, _sentinel)
          ? _value.horizontalPaginationWire
          : horizontalPaginationWire as Object?,
      verticalPaginationWire:
          _zorphyCopyWithIdentical(verticalPaginationWire, _sentinel)
          ? _value.verticalPaginationWire
          : verticalPaginationWire as Object?,
      isHorizontallyCentered:
          _zorphyCopyWithIdentical(isHorizontallyCentered, _sentinel)
          ? _value.isHorizontallyCentered
          : isHorizontallyCentered as bool?,
      isVerticallyCentered:
          _zorphyCopyWithIdentical(isVerticallyCentered, _sentinel)
          ? _value.isVerticallyCentered
          : isVerticallyCentered as bool?,
      maximumContentHeight:
          _zorphyCopyWithIdentical(maximumContentHeight, _sentinel)
          ? _value.maximumContentHeight
          : maximumContentHeight as double?,
      maximumContentWidth:
          _zorphyCopyWithIdentical(maximumContentWidth, _sentinel)
          ? _value.maximumContentWidth
          : maximumContentWidth as double?,
      marginsWire: _zorphyCopyWithIdentical(marginsWire, _sentinel)
          ? _value.marginsWire
          : marginsWire as Object?,
      firstPage: _zorphyCopyWithIdentical(firstPage, _sentinel)
          ? _value.firstPage
          : firstPage as int?,
      lastPage: _zorphyCopyWithIdentical(lastPage, _sentinel)
          ? _value.lastPage
          : lastPage as int?,
      headerAndFooter: _zorphyCopyWithIdentical(headerAndFooter, _sentinel)
          ? _value.headerAndFooter
          : headerAndFooter as bool?,
      headerHeight: _zorphyCopyWithIdentical(headerHeight, _sentinel)
          ? _value.headerHeight
          : headerHeight as double?,
      footerHeight: _zorphyCopyWithIdentical(footerHeight, _sentinel)
          ? _value.footerHeight
          : footerHeight as double?,
      time: _zorphyCopyWithIdentical(time, _sentinel)
          ? _value.time
          : time as int?,
      orientationWire: _zorphyCopyWithIdentical(orientationWire, _sentinel)
          ? _value.orientationWire
          : orientationWire as Object?,
      colorModeWire: _zorphyCopyWithIdentical(colorModeWire, _sentinel)
          ? _value.colorModeWire
          : colorModeWire as Object?,
      duplexModeWire: _zorphyCopyWithIdentical(duplexModeWire, _sentinel)
          ? _value.duplexModeWire
          : duplexModeWire as Object?,
      mediaSizeWire: _zorphyCopyWithIdentical(mediaSizeWire, _sentinel)
          ? _value.mediaSizeWire
          : mediaSizeWire as Object?,
      resolutionWire: _zorphyCopyWithIdentical(resolutionWire, _sentinel)
          ? _value.resolutionWire
          : resolutionWire as Object?,
      faxNumber: _zorphyCopyWithIdentical(faxNumber, _sentinel)
          ? _value.faxNumber
          : faxNumber as String?,
      copies: _zorphyCopyWithIdentical(copies, _sentinel)
          ? _value.copies
          : copies as int?,
      numberOfPages: _zorphyCopyWithIdentical(numberOfPages, _sentinel)
          ? _value.numberOfPages
          : numberOfPages as int?,
      mustCollate: _zorphyCopyWithIdentical(mustCollate, _sentinel)
          ? _value.mustCollate
          : mustCollate as bool?,
      pagesAcross: _zorphyCopyWithIdentical(pagesAcross, _sentinel)
          ? _value.pagesAcross
          : pagesAcross as String?,
      pagesDown: _zorphyCopyWithIdentical(pagesDown, _sentinel)
          ? _value.pagesDown
          : pagesDown as String?,
      showsPreview: _zorphyCopyWithIdentical(showsPreview, _sentinel)
          ? _value.showsPreview
          : showsPreview as bool?,
      showsPrintSelection:
          _zorphyCopyWithIdentical(showsPrintSelection, _sentinel)
          ? _value.showsPrintSelection
          : showsPrintSelection as bool?,
      showsPageRange: _zorphyCopyWithIdentical(showsPageRange, _sentinel)
          ? _value.showsPageRange
          : showsPageRange as bool?,
      showsNumberOfCopies:
          _zorphyCopyWithIdentical(showsNumberOfCopies, _sentinel)
          ? _value.showsNumberOfCopies
          : showsNumberOfCopies as bool?,
      showsPaperOrientation:
          _zorphyCopyWithIdentical(showsPaperOrientation, _sentinel)
          ? _value.showsPaperOrientation
          : showsPaperOrientation as bool?,
      showsPaperSelectionForLoadedPapers:
          _zorphyCopyWithIdentical(
            showsPaperSelectionForLoadedPapers,
            _sentinel,
          )
          ? _value.showsPaperSelectionForLoadedPapers
          : showsPaperSelectionForLoadedPapers as bool?,
      showsPaperSize: _zorphyCopyWithIdentical(showsPaperSize, _sentinel)
          ? _value.showsPaperSize
          : showsPaperSize as bool?,
      showsScaling: _zorphyCopyWithIdentical(showsScaling, _sentinel)
          ? _value.showsScaling
          : showsScaling as bool?,
      showsPageSetupAccessory:
          _zorphyCopyWithIdentical(showsPageSetupAccessory, _sentinel)
          ? _value.showsPageSetupAccessory
          : showsPageSetupAccessory as bool?,
      scalingFactor: _zorphyCopyWithIdentical(scalingFactor, _sentinel)
          ? _value.scalingFactor
          : scalingFactor as double?,
      forceRenderingQualityWire:
          _zorphyCopyWithIdentical(forceRenderingQualityWire, _sentinel)
          ? _value.forceRenderingQualityWire
          : forceRenderingQualityWire as Object?,
      animated: _zorphyCopyWithIdentical(animated, _sentinel)
          ? _value.animated
          : animated as bool?,
      canSpawnSeparateThread:
          _zorphyCopyWithIdentical(canSpawnSeparateThread, _sentinel)
          ? _value.canSpawnSeparateThread
          : canSpawnSeparateThread as bool?,
      outputTypeWire: _zorphyCopyWithIdentical(outputTypeWire, _sentinel)
          ? _value.outputTypeWire
          : outputTypeWire as Object?,
      pageOrderWire: _zorphyCopyWithIdentical(pageOrderWire, _sentinel)
          ? _value.pageOrderWire
          : pageOrderWire as Object?,
    );
  }
}

class PrintJobSettingsMockData {
  PrintJobSettingsMockData._();

  static PrintJobSettings single({int seed = 0, int depth = 0}) {
    return PrintJobSettings.fromTrusted(
      handledByClient: seed.isEven,
      jobName: 'jobname-${seed}',
      detailedErrorReporting: seed.isEven,
      showsPrintPanel: (seed + 245) % 2 == 0,
      showsProgressPanel: (seed + 673) % 2 == 0,
      paperName: 'papername-${seed}',
      isHorizontallyCentered: (seed + 215) % 2 == 0,
      isVerticallyCentered: (seed + 25) % 2 == 0,
      maximumContentHeight: (seed % 97 + 968).toDouble() + 0.5,
      maximumContentWidth: (seed % 97 + 669).toDouble() + 0.5,
      firstPage: seed % 97 + 863,
      lastPage: seed % 97 + 637,
      headerAndFooter: (seed + 285) % 2 == 0,
      headerHeight: (seed % 97 + 228).toDouble() + 0.5,
      footerHeight: (seed % 97 + 26).toDouble() + 0.5,
      time: seed % 97 + 141,
      faxNumber: 'faxnumber-${seed}',
      copies: seed % 97 + 523,
      numberOfPages: seed % 97 + 36,
      mustCollate: (seed + 405) % 2 == 0,
      pagesAcross: 'pagesacross-${seed}',
      pagesDown: 'pagesdown-${seed}',
      showsPreview: seed.isEven,
      showsPrintSelection: (seed + 573) % 2 == 0,
      showsPageRange: seed.isEven,
      showsNumberOfCopies: (seed + 113) % 2 == 0,
      showsPaperOrientation: seed.isEven,
      showsPaperSelectionForLoadedPapers: (seed + 111) % 2 == 0,
      showsPaperSize: (seed + 239) % 2 == 0,
      showsScaling: (seed + 449) % 2 == 0,
      showsPageSetupAccessory: seed.isEven,
      scalingFactor: (seed % 97 + 54).toDouble() + 0.5,
      animated: (seed + 755) % 2 == 0,
      canSpawnSeparateThread: seed.isEven,
    );
  }

  static PrintJobSettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobSettings> list({int count = 10}) {
    return List<PrintJobSettings>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

String _boundaryDescribe(Object? value) {
  if (value == null) return 'null';
  final text = value.toString();
  final clipped = text.length > 60 ? '${text.substring(0, 60)}…' : text;
  return '${value.runtimeType} ("$clipped")';
}

T? _boundaryAs<T>(Object? value, String path, List<FieldViolation> violations) {
  if (value is T) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: '$T',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

double? _boundaryDouble(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is double) return value;
  if (value is num) return value.toDouble();
  violations.add(
    FieldViolation(
      path: path,
      expected: 'double',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [PrintJobSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintJobSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintJobSettingsLenses {
  const PrintJobSettingsLenses();

  ZorphyLens<PrintJobSettings, bool?> get handledByClient =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.handledByClientPointer,
        get: _getHandledByClient,
        set: _setHandledByClient,
      );

  static bool? _getHandledByClient(PrintJobSettings root) =>
      root.handledByClient;

  static PrintJobSettings _setHandledByClient(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(handledByClient: value);

  ZorphyLens<PrintJobSettings, String?> get jobName =>
      const ZorphyLens<PrintJobSettings, String?>(
        path: PrintJobSettings.jobNamePointer,
        get: _getJobName,
        set: _setJobName,
      );

  static String? _getJobName(PrintJobSettings root) => root.jobName;

  static PrintJobSettings _setJobName(PrintJobSettings root, String? value) =>
      root.copyWith(jobName: value);

  ZorphyLens<PrintJobSettings, bool?> get detailedErrorReporting =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.detailedErrorReportingPointer,
        get: _getDetailedErrorReporting,
        set: _setDetailedErrorReporting,
      );

  static bool? _getDetailedErrorReporting(PrintJobSettings root) =>
      root.detailedErrorReporting;

  static PrintJobSettings _setDetailedErrorReporting(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(detailedErrorReporting: value);

  ZorphyLens<PrintJobSettings, bool?> get showsPrintPanel =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.showsPrintPanelPointer,
        get: _getShowsPrintPanel,
        set: _setShowsPrintPanel,
      );

  static bool? _getShowsPrintPanel(PrintJobSettings root) =>
      root.showsPrintPanel;

  static PrintJobSettings _setShowsPrintPanel(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPrintPanel: value);

  ZorphyLens<PrintJobSettings, bool?> get showsProgressPanel =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.showsProgressPanelPointer,
        get: _getShowsProgressPanel,
        set: _setShowsProgressPanel,
      );

  static bool? _getShowsProgressPanel(PrintJobSettings root) =>
      root.showsProgressPanel;

  static PrintJobSettings _setShowsProgressPanel(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsProgressPanel: value);

  ZorphyLens<PrintJobSettings, Object?> get jobSavingURLWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.jobSavingURLWirePointer,
        get: _getJobSavingURLWire,
        set: _setJobSavingURLWire,
      );

  static Object? _getJobSavingURLWire(PrintJobSettings root) =>
      root.jobSavingURLWire;

  static PrintJobSettings _setJobSavingURLWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(jobSavingURLWire: value);

  ZorphyLens<PrintJobSettings, Object?> get jobDispositionWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.jobDispositionWirePointer,
        get: _getJobDispositionWire,
        set: _setJobDispositionWire,
      );

  static Object? _getJobDispositionWire(PrintJobSettings root) =>
      root.jobDispositionWire;

  static PrintJobSettings _setJobDispositionWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(jobDispositionWire: value);

  ZorphyLens<PrintJobSettings, String?> get paperName =>
      const ZorphyLens<PrintJobSettings, String?>(
        path: PrintJobSettings.paperNamePointer,
        get: _getPaperName,
        set: _setPaperName,
      );

  static String? _getPaperName(PrintJobSettings root) => root.paperName;

  static PrintJobSettings _setPaperName(PrintJobSettings root, String? value) =>
      root.copyWith(paperName: value);

  ZorphyLens<PrintJobSettings, Object?> get horizontalPaginationWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.horizontalPaginationWirePointer,
        get: _getHorizontalPaginationWire,
        set: _setHorizontalPaginationWire,
      );

  static Object? _getHorizontalPaginationWire(PrintJobSettings root) =>
      root.horizontalPaginationWire;

  static PrintJobSettings _setHorizontalPaginationWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(horizontalPaginationWire: value);

  ZorphyLens<PrintJobSettings, Object?> get verticalPaginationWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.verticalPaginationWirePointer,
        get: _getVerticalPaginationWire,
        set: _setVerticalPaginationWire,
      );

  static Object? _getVerticalPaginationWire(PrintJobSettings root) =>
      root.verticalPaginationWire;

  static PrintJobSettings _setVerticalPaginationWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(verticalPaginationWire: value);

  ZorphyLens<PrintJobSettings, bool?> get isHorizontallyCentered =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.isHorizontallyCenteredPointer,
        get: _getIsHorizontallyCentered,
        set: _setIsHorizontallyCentered,
      );

  static bool? _getIsHorizontallyCentered(PrintJobSettings root) =>
      root.isHorizontallyCentered;

  static PrintJobSettings _setIsHorizontallyCentered(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(isHorizontallyCentered: value);

  ZorphyLens<PrintJobSettings, bool?> get isVerticallyCentered =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.isVerticallyCenteredPointer,
        get: _getIsVerticallyCentered,
        set: _setIsVerticallyCentered,
      );

  static bool? _getIsVerticallyCentered(PrintJobSettings root) =>
      root.isVerticallyCentered;

  static PrintJobSettings _setIsVerticallyCentered(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(isVerticallyCentered: value);

  ZorphyLens<PrintJobSettings, double?> get maximumContentHeight =>
      const ZorphyLens<PrintJobSettings, double?>(
        path: PrintJobSettings.maximumContentHeightPointer,
        get: _getMaximumContentHeight,
        set: _setMaximumContentHeight,
      );

  static double? _getMaximumContentHeight(PrintJobSettings root) =>
      root.maximumContentHeight;

  static PrintJobSettings _setMaximumContentHeight(
    PrintJobSettings root,
    double? value,
  ) => root.copyWith(maximumContentHeight: value);

  ZorphyLens<PrintJobSettings, double?> get maximumContentWidth =>
      const ZorphyLens<PrintJobSettings, double?>(
        path: PrintJobSettings.maximumContentWidthPointer,
        get: _getMaximumContentWidth,
        set: _setMaximumContentWidth,
      );

  static double? _getMaximumContentWidth(PrintJobSettings root) =>
      root.maximumContentWidth;

  static PrintJobSettings _setMaximumContentWidth(
    PrintJobSettings root,
    double? value,
  ) => root.copyWith(maximumContentWidth: value);

  ZorphyLens<PrintJobSettings, Object?> get marginsWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.marginsWirePointer,
        get: _getMarginsWire,
        set: _setMarginsWire,
      );

  static Object? _getMarginsWire(PrintJobSettings root) => root.marginsWire;

  static PrintJobSettings _setMarginsWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(marginsWire: value);

  ZorphyLens<PrintJobSettings, int?> get firstPage =>
      const ZorphyLens<PrintJobSettings, int?>(
        path: PrintJobSettings.firstPagePointer,
        get: _getFirstPage,
        set: _setFirstPage,
      );

  static int? _getFirstPage(PrintJobSettings root) => root.firstPage;

  static PrintJobSettings _setFirstPage(PrintJobSettings root, int? value) =>
      root.copyWith(firstPage: value);

  ZorphyLens<PrintJobSettings, int?> get lastPage =>
      const ZorphyLens<PrintJobSettings, int?>(
        path: PrintJobSettings.lastPagePointer,
        get: _getLastPage,
        set: _setLastPage,
      );

  static int? _getLastPage(PrintJobSettings root) => root.lastPage;

  static PrintJobSettings _setLastPage(PrintJobSettings root, int? value) =>
      root.copyWith(lastPage: value);

  ZorphyLens<PrintJobSettings, bool?> get headerAndFooter =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.headerAndFooterPointer,
        get: _getHeaderAndFooter,
        set: _setHeaderAndFooter,
      );

  static bool? _getHeaderAndFooter(PrintJobSettings root) =>
      root.headerAndFooter;

  static PrintJobSettings _setHeaderAndFooter(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(headerAndFooter: value);

  ZorphyLens<PrintJobSettings, double?> get headerHeight =>
      const ZorphyLens<PrintJobSettings, double?>(
        path: PrintJobSettings.headerHeightPointer,
        get: _getHeaderHeight,
        set: _setHeaderHeight,
      );

  static double? _getHeaderHeight(PrintJobSettings root) => root.headerHeight;

  static PrintJobSettings _setHeaderHeight(
    PrintJobSettings root,
    double? value,
  ) => root.copyWith(headerHeight: value);

  ZorphyLens<PrintJobSettings, double?> get footerHeight =>
      const ZorphyLens<PrintJobSettings, double?>(
        path: PrintJobSettings.footerHeightPointer,
        get: _getFooterHeight,
        set: _setFooterHeight,
      );

  static double? _getFooterHeight(PrintJobSettings root) => root.footerHeight;

  static PrintJobSettings _setFooterHeight(
    PrintJobSettings root,
    double? value,
  ) => root.copyWith(footerHeight: value);

  ZorphyLens<PrintJobSettings, int?> get time =>
      const ZorphyLens<PrintJobSettings, int?>(
        path: PrintJobSettings.timePointer,
        get: _getTime,
        set: _setTime,
      );

  static int? _getTime(PrintJobSettings root) => root.time;

  static PrintJobSettings _setTime(PrintJobSettings root, int? value) =>
      root.copyWith(time: value);

  ZorphyLens<PrintJobSettings, Object?> get orientationWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.orientationWirePointer,
        get: _getOrientationWire,
        set: _setOrientationWire,
      );

  static Object? _getOrientationWire(PrintJobSettings root) =>
      root.orientationWire;

  static PrintJobSettings _setOrientationWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(orientationWire: value);

  ZorphyLens<PrintJobSettings, Object?> get colorModeWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.colorModeWirePointer,
        get: _getColorModeWire,
        set: _setColorModeWire,
      );

  static Object? _getColorModeWire(PrintJobSettings root) => root.colorModeWire;

  static PrintJobSettings _setColorModeWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(colorModeWire: value);

  ZorphyLens<PrintJobSettings, Object?> get duplexModeWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.duplexModeWirePointer,
        get: _getDuplexModeWire,
        set: _setDuplexModeWire,
      );

  static Object? _getDuplexModeWire(PrintJobSettings root) =>
      root.duplexModeWire;

  static PrintJobSettings _setDuplexModeWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(duplexModeWire: value);

  ZorphyLens<PrintJobSettings, Object?> get mediaSizeWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.mediaSizeWirePointer,
        get: _getMediaSizeWire,
        set: _setMediaSizeWire,
      );

  static Object? _getMediaSizeWire(PrintJobSettings root) => root.mediaSizeWire;

  static PrintJobSettings _setMediaSizeWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(mediaSizeWire: value);

  ZorphyLens<PrintJobSettings, Object?> get resolutionWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.resolutionWirePointer,
        get: _getResolutionWire,
        set: _setResolutionWire,
      );

  static Object? _getResolutionWire(PrintJobSettings root) =>
      root.resolutionWire;

  static PrintJobSettings _setResolutionWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(resolutionWire: value);

  ZorphyLens<PrintJobSettings, String?> get faxNumber =>
      const ZorphyLens<PrintJobSettings, String?>(
        path: PrintJobSettings.faxNumberPointer,
        get: _getFaxNumber,
        set: _setFaxNumber,
      );

  static String? _getFaxNumber(PrintJobSettings root) => root.faxNumber;

  static PrintJobSettings _setFaxNumber(PrintJobSettings root, String? value) =>
      root.copyWith(faxNumber: value);

  ZorphyLens<PrintJobSettings, int?> get copies =>
      const ZorphyLens<PrintJobSettings, int?>(
        path: PrintJobSettings.copiesPointer,
        get: _getCopies,
        set: _setCopies,
      );

  static int? _getCopies(PrintJobSettings root) => root.copies;

  static PrintJobSettings _setCopies(PrintJobSettings root, int? value) =>
      root.copyWith(copies: value);

  ZorphyLens<PrintJobSettings, int?> get numberOfPages =>
      const ZorphyLens<PrintJobSettings, int?>(
        path: PrintJobSettings.numberOfPagesPointer,
        get: _getNumberOfPages,
        set: _setNumberOfPages,
      );

  static int? _getNumberOfPages(PrintJobSettings root) => root.numberOfPages;

  static PrintJobSettings _setNumberOfPages(
    PrintJobSettings root,
    int? value,
  ) => root.copyWith(numberOfPages: value);

  ZorphyLens<PrintJobSettings, bool?> get mustCollate =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.mustCollatePointer,
        get: _getMustCollate,
        set: _setMustCollate,
      );

  static bool? _getMustCollate(PrintJobSettings root) => root.mustCollate;

  static PrintJobSettings _setMustCollate(PrintJobSettings root, bool? value) =>
      root.copyWith(mustCollate: value);

  ZorphyLens<PrintJobSettings, String?> get pagesAcross =>
      const ZorphyLens<PrintJobSettings, String?>(
        path: PrintJobSettings.pagesAcrossPointer,
        get: _getPagesAcross,
        set: _setPagesAcross,
      );

  static String? _getPagesAcross(PrintJobSettings root) => root.pagesAcross;

  static PrintJobSettings _setPagesAcross(
    PrintJobSettings root,
    String? value,
  ) => root.copyWith(pagesAcross: value);

  ZorphyLens<PrintJobSettings, String?> get pagesDown =>
      const ZorphyLens<PrintJobSettings, String?>(
        path: PrintJobSettings.pagesDownPointer,
        get: _getPagesDown,
        set: _setPagesDown,
      );

  static String? _getPagesDown(PrintJobSettings root) => root.pagesDown;

  static PrintJobSettings _setPagesDown(PrintJobSettings root, String? value) =>
      root.copyWith(pagesDown: value);

  ZorphyLens<PrintJobSettings, bool?> get showsPreview =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.showsPreviewPointer,
        get: _getShowsPreview,
        set: _setShowsPreview,
      );

  static bool? _getShowsPreview(PrintJobSettings root) => root.showsPreview;

  static PrintJobSettings _setShowsPreview(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPreview: value);

  ZorphyLens<PrintJobSettings, bool?> get showsPrintSelection =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.showsPrintSelectionPointer,
        get: _getShowsPrintSelection,
        set: _setShowsPrintSelection,
      );

  static bool? _getShowsPrintSelection(PrintJobSettings root) =>
      root.showsPrintSelection;

  static PrintJobSettings _setShowsPrintSelection(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPrintSelection: value);

  ZorphyLens<PrintJobSettings, bool?> get showsPageRange =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.showsPageRangePointer,
        get: _getShowsPageRange,
        set: _setShowsPageRange,
      );

  static bool? _getShowsPageRange(PrintJobSettings root) => root.showsPageRange;

  static PrintJobSettings _setShowsPageRange(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPageRange: value);

  ZorphyLens<PrintJobSettings, bool?> get showsNumberOfCopies =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.showsNumberOfCopiesPointer,
        get: _getShowsNumberOfCopies,
        set: _setShowsNumberOfCopies,
      );

  static bool? _getShowsNumberOfCopies(PrintJobSettings root) =>
      root.showsNumberOfCopies;

  static PrintJobSettings _setShowsNumberOfCopies(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsNumberOfCopies: value);

  ZorphyLens<PrintJobSettings, bool?> get showsPaperOrientation =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.showsPaperOrientationPointer,
        get: _getShowsPaperOrientation,
        set: _setShowsPaperOrientation,
      );

  static bool? _getShowsPaperOrientation(PrintJobSettings root) =>
      root.showsPaperOrientation;

  static PrintJobSettings _setShowsPaperOrientation(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPaperOrientation: value);

  ZorphyLens<PrintJobSettings, bool?> get showsPaperSelectionForLoadedPapers =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.showsPaperSelectionForLoadedPapersPointer,
        get: _getShowsPaperSelectionForLoadedPapers,
        set: _setShowsPaperSelectionForLoadedPapers,
      );

  static bool? _getShowsPaperSelectionForLoadedPapers(PrintJobSettings root) =>
      root.showsPaperSelectionForLoadedPapers;

  static PrintJobSettings _setShowsPaperSelectionForLoadedPapers(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPaperSelectionForLoadedPapers: value);

  ZorphyLens<PrintJobSettings, bool?> get showsPaperSize =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.showsPaperSizePointer,
        get: _getShowsPaperSize,
        set: _setShowsPaperSize,
      );

  static bool? _getShowsPaperSize(PrintJobSettings root) => root.showsPaperSize;

  static PrintJobSettings _setShowsPaperSize(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPaperSize: value);

  ZorphyLens<PrintJobSettings, bool?> get showsScaling =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.showsScalingPointer,
        get: _getShowsScaling,
        set: _setShowsScaling,
      );

  static bool? _getShowsScaling(PrintJobSettings root) => root.showsScaling;

  static PrintJobSettings _setShowsScaling(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsScaling: value);

  ZorphyLens<PrintJobSettings, bool?> get showsPageSetupAccessory =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.showsPageSetupAccessoryPointer,
        get: _getShowsPageSetupAccessory,
        set: _setShowsPageSetupAccessory,
      );

  static bool? _getShowsPageSetupAccessory(PrintJobSettings root) =>
      root.showsPageSetupAccessory;

  static PrintJobSettings _setShowsPageSetupAccessory(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPageSetupAccessory: value);

  ZorphyLens<PrintJobSettings, double?> get scalingFactor =>
      const ZorphyLens<PrintJobSettings, double?>(
        path: PrintJobSettings.scalingFactorPointer,
        get: _getScalingFactor,
        set: _setScalingFactor,
      );

  static double? _getScalingFactor(PrintJobSettings root) => root.scalingFactor;

  static PrintJobSettings _setScalingFactor(
    PrintJobSettings root,
    double? value,
  ) => root.copyWith(scalingFactor: value);

  ZorphyLens<PrintJobSettings, Object?> get forceRenderingQualityWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.forceRenderingQualityWirePointer,
        get: _getForceRenderingQualityWire,
        set: _setForceRenderingQualityWire,
      );

  static Object? _getForceRenderingQualityWire(PrintJobSettings root) =>
      root.forceRenderingQualityWire;

  static PrintJobSettings _setForceRenderingQualityWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(forceRenderingQualityWire: value);

  ZorphyLens<PrintJobSettings, bool?> get animated =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.animatedPointer,
        get: _getAnimated,
        set: _setAnimated,
      );

  static bool? _getAnimated(PrintJobSettings root) => root.animated;

  static PrintJobSettings _setAnimated(PrintJobSettings root, bool? value) =>
      root.copyWith(animated: value);

  ZorphyLens<PrintJobSettings, bool?> get canSpawnSeparateThread =>
      const ZorphyLens<PrintJobSettings, bool?>(
        path: PrintJobSettings.canSpawnSeparateThreadPointer,
        get: _getCanSpawnSeparateThread,
        set: _setCanSpawnSeparateThread,
      );

  static bool? _getCanSpawnSeparateThread(PrintJobSettings root) =>
      root.canSpawnSeparateThread;

  static PrintJobSettings _setCanSpawnSeparateThread(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(canSpawnSeparateThread: value);

  ZorphyLens<PrintJobSettings, Object?> get outputTypeWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.outputTypeWirePointer,
        get: _getOutputTypeWire,
        set: _setOutputTypeWire,
      );

  static Object? _getOutputTypeWire(PrintJobSettings root) =>
      root.outputTypeWire;

  static PrintJobSettings _setOutputTypeWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(outputTypeWire: value);

  ZorphyLens<PrintJobSettings, Object?> get pageOrderWire =>
      const ZorphyLens<PrintJobSettings, Object?>(
        path: PrintJobSettings.pageOrderWirePointer,
        get: _getPageOrderWire,
        set: _setPageOrderWire,
      );

  static Object? _getPageOrderWire(PrintJobSettings root) => root.pageOrderWire;

  static PrintJobSettings _setPageOrderWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(pageOrderWire: value);
}

/// Typed field descriptors over [PrintJobSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrintJobSettingsFields.all`.
abstract final class PrintJobSettingsFields {
  static const ZorphyField<PrintJobSettings, bool?> handledByClient =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'handledByClient',
        jsonKey: 'handledByClient',
        pointer: PrintJobSettings.handledByClientPointer,
        get: _getHandledByClient,
        set: _setHandledByClient,
      );

  static const ZorphyField<PrintJobSettings, String?> jobName =
      ZorphyField<PrintJobSettings, String?>(
        name: 'jobName',
        jsonKey: 'jobName',
        pointer: PrintJobSettings.jobNamePointer,
        get: _getJobName,
        set: _setJobName,
      );

  static const ZorphyField<PrintJobSettings, bool?> detailedErrorReporting =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'detailedErrorReporting',
        jsonKey: 'detailedErrorReporting',
        pointer: PrintJobSettings.detailedErrorReportingPointer,
        get: _getDetailedErrorReporting,
        set: _setDetailedErrorReporting,
      );

  static const ZorphyField<PrintJobSettings, bool?> showsPrintPanel =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'showsPrintPanel',
        jsonKey: 'showsPrintPanel',
        pointer: PrintJobSettings.showsPrintPanelPointer,
        get: _getShowsPrintPanel,
        set: _setShowsPrintPanel,
      );

  static const ZorphyField<PrintJobSettings, bool?> showsProgressPanel =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'showsProgressPanel',
        jsonKey: 'showsProgressPanel',
        pointer: PrintJobSettings.showsProgressPanelPointer,
        get: _getShowsProgressPanel,
        set: _setShowsProgressPanel,
      );

  static const ZorphyField<PrintJobSettings, Object?> jobSavingURLWire =
      ZorphyField<PrintJobSettings, Object?>(
        name: 'jobSavingURLWire',
        jsonKey: 'jobSavingURL',
        pointer: PrintJobSettings.jobSavingURLWirePointer,
        wireName: 'jobSavingURL',
        get: _getJobSavingURLWire,
        set: _setJobSavingURLWire,
      );

  static const ZorphyField<PrintJobSettings, Object?> jobDispositionWire =
      ZorphyField<PrintJobSettings, Object?>(
        name: 'jobDispositionWire',
        jsonKey: 'jobDisposition',
        pointer: PrintJobSettings.jobDispositionWirePointer,
        wireName: 'jobDisposition',
        get: _getJobDispositionWire,
        set: _setJobDispositionWire,
      );

  static const ZorphyField<PrintJobSettings, String?> paperName =
      ZorphyField<PrintJobSettings, String?>(
        name: 'paperName',
        jsonKey: 'paperName',
        pointer: PrintJobSettings.paperNamePointer,
        get: _getPaperName,
        set: _setPaperName,
      );

  static const ZorphyField<PrintJobSettings, Object?> horizontalPaginationWire =
      ZorphyField<PrintJobSettings, Object?>(
        name: 'horizontalPaginationWire',
        jsonKey: 'horizontalPagination',
        pointer: PrintJobSettings.horizontalPaginationWirePointer,
        wireName: 'horizontalPagination',
        get: _getHorizontalPaginationWire,
        set: _setHorizontalPaginationWire,
      );

  static const ZorphyField<PrintJobSettings, Object?> verticalPaginationWire =
      ZorphyField<PrintJobSettings, Object?>(
        name: 'verticalPaginationWire',
        jsonKey: 'verticalPagination',
        pointer: PrintJobSettings.verticalPaginationWirePointer,
        wireName: 'verticalPagination',
        get: _getVerticalPaginationWire,
        set: _setVerticalPaginationWire,
      );

  static const ZorphyField<PrintJobSettings, bool?> isHorizontallyCentered =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'isHorizontallyCentered',
        jsonKey: 'isHorizontallyCentered',
        pointer: PrintJobSettings.isHorizontallyCenteredPointer,
        get: _getIsHorizontallyCentered,
        set: _setIsHorizontallyCentered,
      );

  static const ZorphyField<PrintJobSettings, bool?> isVerticallyCentered =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'isVerticallyCentered',
        jsonKey: 'isVerticallyCentered',
        pointer: PrintJobSettings.isVerticallyCenteredPointer,
        get: _getIsVerticallyCentered,
        set: _setIsVerticallyCentered,
      );

  static const ZorphyField<PrintJobSettings, double?> maximumContentHeight =
      ZorphyField<PrintJobSettings, double?>(
        name: 'maximumContentHeight',
        jsonKey: 'maximumContentHeight',
        pointer: PrintJobSettings.maximumContentHeightPointer,
        get: _getMaximumContentHeight,
        set: _setMaximumContentHeight,
      );

  static const ZorphyField<PrintJobSettings, double?> maximumContentWidth =
      ZorphyField<PrintJobSettings, double?>(
        name: 'maximumContentWidth',
        jsonKey: 'maximumContentWidth',
        pointer: PrintJobSettings.maximumContentWidthPointer,
        get: _getMaximumContentWidth,
        set: _setMaximumContentWidth,
      );

  static const ZorphyField<PrintJobSettings, Object?> marginsWire =
      ZorphyField<PrintJobSettings, Object?>(
        name: 'marginsWire',
        jsonKey: 'margins',
        pointer: PrintJobSettings.marginsWirePointer,
        wireName: 'margins',
        get: _getMarginsWire,
        set: _setMarginsWire,
      );

  static const ZorphyField<PrintJobSettings, int?> firstPage =
      ZorphyField<PrintJobSettings, int?>(
        name: 'firstPage',
        jsonKey: 'firstPage',
        pointer: PrintJobSettings.firstPagePointer,
        get: _getFirstPage,
        set: _setFirstPage,
      );

  static const ZorphyField<PrintJobSettings, int?> lastPage =
      ZorphyField<PrintJobSettings, int?>(
        name: 'lastPage',
        jsonKey: 'lastPage',
        pointer: PrintJobSettings.lastPagePointer,
        get: _getLastPage,
        set: _setLastPage,
      );

  static const ZorphyField<PrintJobSettings, bool?> headerAndFooter =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'headerAndFooter',
        jsonKey: 'headerAndFooter',
        pointer: PrintJobSettings.headerAndFooterPointer,
        get: _getHeaderAndFooter,
        set: _setHeaderAndFooter,
      );

  static const ZorphyField<PrintJobSettings, double?> headerHeight =
      ZorphyField<PrintJobSettings, double?>(
        name: 'headerHeight',
        jsonKey: 'headerHeight',
        pointer: PrintJobSettings.headerHeightPointer,
        get: _getHeaderHeight,
        set: _setHeaderHeight,
      );

  static const ZorphyField<PrintJobSettings, double?> footerHeight =
      ZorphyField<PrintJobSettings, double?>(
        name: 'footerHeight',
        jsonKey: 'footerHeight',
        pointer: PrintJobSettings.footerHeightPointer,
        get: _getFooterHeight,
        set: _setFooterHeight,
      );

  static const ZorphyField<PrintJobSettings, int?> time =
      ZorphyField<PrintJobSettings, int?>(
        name: 'time',
        jsonKey: 'time',
        pointer: PrintJobSettings.timePointer,
        get: _getTime,
        set: _setTime,
      );

  static const ZorphyField<PrintJobSettings, Object?> orientationWire =
      ZorphyField<PrintJobSettings, Object?>(
        name: 'orientationWire',
        jsonKey: 'orientation',
        pointer: PrintJobSettings.orientationWirePointer,
        wireName: 'orientation',
        get: _getOrientationWire,
        set: _setOrientationWire,
      );

  static const ZorphyField<PrintJobSettings, Object?> colorModeWire =
      ZorphyField<PrintJobSettings, Object?>(
        name: 'colorModeWire',
        jsonKey: 'colorMode',
        pointer: PrintJobSettings.colorModeWirePointer,
        wireName: 'colorMode',
        get: _getColorModeWire,
        set: _setColorModeWire,
      );

  static const ZorphyField<PrintJobSettings, Object?> duplexModeWire =
      ZorphyField<PrintJobSettings, Object?>(
        name: 'duplexModeWire',
        jsonKey: 'duplexMode',
        pointer: PrintJobSettings.duplexModeWirePointer,
        wireName: 'duplexMode',
        get: _getDuplexModeWire,
        set: _setDuplexModeWire,
      );

  static const ZorphyField<PrintJobSettings, Object?> mediaSizeWire =
      ZorphyField<PrintJobSettings, Object?>(
        name: 'mediaSizeWire',
        jsonKey: 'mediaSize',
        pointer: PrintJobSettings.mediaSizeWirePointer,
        wireName: 'mediaSize',
        get: _getMediaSizeWire,
        set: _setMediaSizeWire,
      );

  static const ZorphyField<PrintJobSettings, Object?> resolutionWire =
      ZorphyField<PrintJobSettings, Object?>(
        name: 'resolutionWire',
        jsonKey: 'resolution',
        pointer: PrintJobSettings.resolutionWirePointer,
        wireName: 'resolution',
        get: _getResolutionWire,
        set: _setResolutionWire,
      );

  static const ZorphyField<PrintJobSettings, String?> faxNumber =
      ZorphyField<PrintJobSettings, String?>(
        name: 'faxNumber',
        jsonKey: 'faxNumber',
        pointer: PrintJobSettings.faxNumberPointer,
        get: _getFaxNumber,
        set: _setFaxNumber,
      );

  static const ZorphyField<PrintJobSettings, int?> copies =
      ZorphyField<PrintJobSettings, int?>(
        name: 'copies',
        jsonKey: 'copies',
        pointer: PrintJobSettings.copiesPointer,
        get: _getCopies,
        set: _setCopies,
      );

  static const ZorphyField<PrintJobSettings, int?> numberOfPages =
      ZorphyField<PrintJobSettings, int?>(
        name: 'numberOfPages',
        jsonKey: 'numberOfPages',
        pointer: PrintJobSettings.numberOfPagesPointer,
        get: _getNumberOfPages,
        set: _setNumberOfPages,
      );

  static const ZorphyField<PrintJobSettings, bool?> mustCollate =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'mustCollate',
        jsonKey: 'mustCollate',
        pointer: PrintJobSettings.mustCollatePointer,
        get: _getMustCollate,
        set: _setMustCollate,
      );

  static const ZorphyField<PrintJobSettings, String?> pagesAcross =
      ZorphyField<PrintJobSettings, String?>(
        name: 'pagesAcross',
        jsonKey: 'pagesAcross',
        pointer: PrintJobSettings.pagesAcrossPointer,
        get: _getPagesAcross,
        set: _setPagesAcross,
      );

  static const ZorphyField<PrintJobSettings, String?> pagesDown =
      ZorphyField<PrintJobSettings, String?>(
        name: 'pagesDown',
        jsonKey: 'pagesDown',
        pointer: PrintJobSettings.pagesDownPointer,
        get: _getPagesDown,
        set: _setPagesDown,
      );

  static const ZorphyField<PrintJobSettings, bool?> showsPreview =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'showsPreview',
        jsonKey: 'showsPreview',
        pointer: PrintJobSettings.showsPreviewPointer,
        get: _getShowsPreview,
        set: _setShowsPreview,
      );

  static const ZorphyField<PrintJobSettings, bool?> showsPrintSelection =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'showsPrintSelection',
        jsonKey: 'showsPrintSelection',
        pointer: PrintJobSettings.showsPrintSelectionPointer,
        get: _getShowsPrintSelection,
        set: _setShowsPrintSelection,
      );

  static const ZorphyField<PrintJobSettings, bool?> showsPageRange =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'showsPageRange',
        jsonKey: 'showsPageRange',
        pointer: PrintJobSettings.showsPageRangePointer,
        get: _getShowsPageRange,
        set: _setShowsPageRange,
      );

  static const ZorphyField<PrintJobSettings, bool?> showsNumberOfCopies =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'showsNumberOfCopies',
        jsonKey: 'showsNumberOfCopies',
        pointer: PrintJobSettings.showsNumberOfCopiesPointer,
        get: _getShowsNumberOfCopies,
        set: _setShowsNumberOfCopies,
      );

  static const ZorphyField<PrintJobSettings, bool?> showsPaperOrientation =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'showsPaperOrientation',
        jsonKey: 'showsPaperOrientation',
        pointer: PrintJobSettings.showsPaperOrientationPointer,
        get: _getShowsPaperOrientation,
        set: _setShowsPaperOrientation,
      );

  static const ZorphyField<PrintJobSettings, bool?>
  showsPaperSelectionForLoadedPapers = ZorphyField<PrintJobSettings, bool?>(
    name: 'showsPaperSelectionForLoadedPapers',
    jsonKey: 'showsPaperSelectionForLoadedPapers',
    pointer: PrintJobSettings.showsPaperSelectionForLoadedPapersPointer,
    get: _getShowsPaperSelectionForLoadedPapers,
    set: _setShowsPaperSelectionForLoadedPapers,
  );

  static const ZorphyField<PrintJobSettings, bool?> showsPaperSize =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'showsPaperSize',
        jsonKey: 'showsPaperSize',
        pointer: PrintJobSettings.showsPaperSizePointer,
        get: _getShowsPaperSize,
        set: _setShowsPaperSize,
      );

  static const ZorphyField<PrintJobSettings, bool?> showsScaling =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'showsScaling',
        jsonKey: 'showsScaling',
        pointer: PrintJobSettings.showsScalingPointer,
        get: _getShowsScaling,
        set: _setShowsScaling,
      );

  static const ZorphyField<PrintJobSettings, bool?> showsPageSetupAccessory =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'showsPageSetupAccessory',
        jsonKey: 'showsPageSetupAccessory',
        pointer: PrintJobSettings.showsPageSetupAccessoryPointer,
        get: _getShowsPageSetupAccessory,
        set: _setShowsPageSetupAccessory,
      );

  static const ZorphyField<PrintJobSettings, double?> scalingFactor =
      ZorphyField<PrintJobSettings, double?>(
        name: 'scalingFactor',
        jsonKey: 'scalingFactor',
        pointer: PrintJobSettings.scalingFactorPointer,
        get: _getScalingFactor,
        set: _setScalingFactor,
      );

  static const ZorphyField<PrintJobSettings, Object?>
  forceRenderingQualityWire = ZorphyField<PrintJobSettings, Object?>(
    name: 'forceRenderingQualityWire',
    jsonKey: 'forceRenderingQuality',
    pointer: PrintJobSettings.forceRenderingQualityWirePointer,
    wireName: 'forceRenderingQuality',
    get: _getForceRenderingQualityWire,
    set: _setForceRenderingQualityWire,
  );

  static const ZorphyField<PrintJobSettings, bool?> animated =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'animated',
        jsonKey: 'animated',
        pointer: PrintJobSettings.animatedPointer,
        get: _getAnimated,
        set: _setAnimated,
      );

  static const ZorphyField<PrintJobSettings, bool?> canSpawnSeparateThread =
      ZorphyField<PrintJobSettings, bool?>(
        name: 'canSpawnSeparateThread',
        jsonKey: 'canSpawnSeparateThread',
        pointer: PrintJobSettings.canSpawnSeparateThreadPointer,
        get: _getCanSpawnSeparateThread,
        set: _setCanSpawnSeparateThread,
      );

  static const ZorphyField<PrintJobSettings, Object?> outputTypeWire =
      ZorphyField<PrintJobSettings, Object?>(
        name: 'outputTypeWire',
        jsonKey: 'outputType',
        pointer: PrintJobSettings.outputTypeWirePointer,
        wireName: 'outputType',
        get: _getOutputTypeWire,
        set: _setOutputTypeWire,
      );

  static const ZorphyField<PrintJobSettings, Object?> pageOrderWire =
      ZorphyField<PrintJobSettings, Object?>(
        name: 'pageOrderWire',
        jsonKey: 'pageOrder',
        pointer: PrintJobSettings.pageOrderWirePointer,
        wireName: 'pageOrder',
        get: _getPageOrderWire,
        set: _setPageOrderWire,
      );

  static final List<ZorphyField<PrintJobSettings, Object?>> all =
      List.unmodifiable([
        handledByClient.asObject,
        jobName.asObject,
        detailedErrorReporting.asObject,
        showsPrintPanel.asObject,
        showsProgressPanel.asObject,
        jobSavingURLWire.asObject,
        jobDispositionWire.asObject,
        paperName.asObject,
        horizontalPaginationWire.asObject,
        verticalPaginationWire.asObject,
        isHorizontallyCentered.asObject,
        isVerticallyCentered.asObject,
        maximumContentHeight.asObject,
        maximumContentWidth.asObject,
        marginsWire.asObject,
        firstPage.asObject,
        lastPage.asObject,
        headerAndFooter.asObject,
        headerHeight.asObject,
        footerHeight.asObject,
        time.asObject,
        orientationWire.asObject,
        colorModeWire.asObject,
        duplexModeWire.asObject,
        mediaSizeWire.asObject,
        resolutionWire.asObject,
        faxNumber.asObject,
        copies.asObject,
        numberOfPages.asObject,
        mustCollate.asObject,
        pagesAcross.asObject,
        pagesDown.asObject,
        showsPreview.asObject,
        showsPrintSelection.asObject,
        showsPageRange.asObject,
        showsNumberOfCopies.asObject,
        showsPaperOrientation.asObject,
        showsPaperSelectionForLoadedPapers.asObject,
        showsPaperSize.asObject,
        showsScaling.asObject,
        showsPageSetupAccessory.asObject,
        scalingFactor.asObject,
        forceRenderingQualityWire.asObject,
        animated.asObject,
        canSpawnSeparateThread.asObject,
        outputTypeWire.asObject,
        pageOrderWire.asObject,
      ]);

  static bool? _getHandledByClient(PrintJobSettings root) =>
      root.handledByClient;

  static PrintJobSettings _setHandledByClient(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(handledByClient: value);

  static String? _getJobName(PrintJobSettings root) => root.jobName;

  static PrintJobSettings _setJobName(PrintJobSettings root, String? value) =>
      root.copyWith(jobName: value);

  static bool? _getDetailedErrorReporting(PrintJobSettings root) =>
      root.detailedErrorReporting;

  static PrintJobSettings _setDetailedErrorReporting(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(detailedErrorReporting: value);

  static bool? _getShowsPrintPanel(PrintJobSettings root) =>
      root.showsPrintPanel;

  static PrintJobSettings _setShowsPrintPanel(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPrintPanel: value);

  static bool? _getShowsProgressPanel(PrintJobSettings root) =>
      root.showsProgressPanel;

  static PrintJobSettings _setShowsProgressPanel(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsProgressPanel: value);

  static Object? _getJobSavingURLWire(PrintJobSettings root) =>
      root.jobSavingURLWire;

  static PrintJobSettings _setJobSavingURLWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(jobSavingURLWire: value);

  static Object? _getJobDispositionWire(PrintJobSettings root) =>
      root.jobDispositionWire;

  static PrintJobSettings _setJobDispositionWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(jobDispositionWire: value);

  static String? _getPaperName(PrintJobSettings root) => root.paperName;

  static PrintJobSettings _setPaperName(PrintJobSettings root, String? value) =>
      root.copyWith(paperName: value);

  static Object? _getHorizontalPaginationWire(PrintJobSettings root) =>
      root.horizontalPaginationWire;

  static PrintJobSettings _setHorizontalPaginationWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(horizontalPaginationWire: value);

  static Object? _getVerticalPaginationWire(PrintJobSettings root) =>
      root.verticalPaginationWire;

  static PrintJobSettings _setVerticalPaginationWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(verticalPaginationWire: value);

  static bool? _getIsHorizontallyCentered(PrintJobSettings root) =>
      root.isHorizontallyCentered;

  static PrintJobSettings _setIsHorizontallyCentered(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(isHorizontallyCentered: value);

  static bool? _getIsVerticallyCentered(PrintJobSettings root) =>
      root.isVerticallyCentered;

  static PrintJobSettings _setIsVerticallyCentered(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(isVerticallyCentered: value);

  static double? _getMaximumContentHeight(PrintJobSettings root) =>
      root.maximumContentHeight;

  static PrintJobSettings _setMaximumContentHeight(
    PrintJobSettings root,
    double? value,
  ) => root.copyWith(maximumContentHeight: value);

  static double? _getMaximumContentWidth(PrintJobSettings root) =>
      root.maximumContentWidth;

  static PrintJobSettings _setMaximumContentWidth(
    PrintJobSettings root,
    double? value,
  ) => root.copyWith(maximumContentWidth: value);

  static Object? _getMarginsWire(PrintJobSettings root) => root.marginsWire;

  static PrintJobSettings _setMarginsWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(marginsWire: value);

  static int? _getFirstPage(PrintJobSettings root) => root.firstPage;

  static PrintJobSettings _setFirstPage(PrintJobSettings root, int? value) =>
      root.copyWith(firstPage: value);

  static int? _getLastPage(PrintJobSettings root) => root.lastPage;

  static PrintJobSettings _setLastPage(PrintJobSettings root, int? value) =>
      root.copyWith(lastPage: value);

  static bool? _getHeaderAndFooter(PrintJobSettings root) =>
      root.headerAndFooter;

  static PrintJobSettings _setHeaderAndFooter(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(headerAndFooter: value);

  static double? _getHeaderHeight(PrintJobSettings root) => root.headerHeight;

  static PrintJobSettings _setHeaderHeight(
    PrintJobSettings root,
    double? value,
  ) => root.copyWith(headerHeight: value);

  static double? _getFooterHeight(PrintJobSettings root) => root.footerHeight;

  static PrintJobSettings _setFooterHeight(
    PrintJobSettings root,
    double? value,
  ) => root.copyWith(footerHeight: value);

  static int? _getTime(PrintJobSettings root) => root.time;

  static PrintJobSettings _setTime(PrintJobSettings root, int? value) =>
      root.copyWith(time: value);

  static Object? _getOrientationWire(PrintJobSettings root) =>
      root.orientationWire;

  static PrintJobSettings _setOrientationWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(orientationWire: value);

  static Object? _getColorModeWire(PrintJobSettings root) => root.colorModeWire;

  static PrintJobSettings _setColorModeWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(colorModeWire: value);

  static Object? _getDuplexModeWire(PrintJobSettings root) =>
      root.duplexModeWire;

  static PrintJobSettings _setDuplexModeWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(duplexModeWire: value);

  static Object? _getMediaSizeWire(PrintJobSettings root) => root.mediaSizeWire;

  static PrintJobSettings _setMediaSizeWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(mediaSizeWire: value);

  static Object? _getResolutionWire(PrintJobSettings root) =>
      root.resolutionWire;

  static PrintJobSettings _setResolutionWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(resolutionWire: value);

  static String? _getFaxNumber(PrintJobSettings root) => root.faxNumber;

  static PrintJobSettings _setFaxNumber(PrintJobSettings root, String? value) =>
      root.copyWith(faxNumber: value);

  static int? _getCopies(PrintJobSettings root) => root.copies;

  static PrintJobSettings _setCopies(PrintJobSettings root, int? value) =>
      root.copyWith(copies: value);

  static int? _getNumberOfPages(PrintJobSettings root) => root.numberOfPages;

  static PrintJobSettings _setNumberOfPages(
    PrintJobSettings root,
    int? value,
  ) => root.copyWith(numberOfPages: value);

  static bool? _getMustCollate(PrintJobSettings root) => root.mustCollate;

  static PrintJobSettings _setMustCollate(PrintJobSettings root, bool? value) =>
      root.copyWith(mustCollate: value);

  static String? _getPagesAcross(PrintJobSettings root) => root.pagesAcross;

  static PrintJobSettings _setPagesAcross(
    PrintJobSettings root,
    String? value,
  ) => root.copyWith(pagesAcross: value);

  static String? _getPagesDown(PrintJobSettings root) => root.pagesDown;

  static PrintJobSettings _setPagesDown(PrintJobSettings root, String? value) =>
      root.copyWith(pagesDown: value);

  static bool? _getShowsPreview(PrintJobSettings root) => root.showsPreview;

  static PrintJobSettings _setShowsPreview(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPreview: value);

  static bool? _getShowsPrintSelection(PrintJobSettings root) =>
      root.showsPrintSelection;

  static PrintJobSettings _setShowsPrintSelection(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPrintSelection: value);

  static bool? _getShowsPageRange(PrintJobSettings root) => root.showsPageRange;

  static PrintJobSettings _setShowsPageRange(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPageRange: value);

  static bool? _getShowsNumberOfCopies(PrintJobSettings root) =>
      root.showsNumberOfCopies;

  static PrintJobSettings _setShowsNumberOfCopies(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsNumberOfCopies: value);

  static bool? _getShowsPaperOrientation(PrintJobSettings root) =>
      root.showsPaperOrientation;

  static PrintJobSettings _setShowsPaperOrientation(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPaperOrientation: value);

  static bool? _getShowsPaperSelectionForLoadedPapers(PrintJobSettings root) =>
      root.showsPaperSelectionForLoadedPapers;

  static PrintJobSettings _setShowsPaperSelectionForLoadedPapers(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPaperSelectionForLoadedPapers: value);

  static bool? _getShowsPaperSize(PrintJobSettings root) => root.showsPaperSize;

  static PrintJobSettings _setShowsPaperSize(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPaperSize: value);

  static bool? _getShowsScaling(PrintJobSettings root) => root.showsScaling;

  static PrintJobSettings _setShowsScaling(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsScaling: value);

  static bool? _getShowsPageSetupAccessory(PrintJobSettings root) =>
      root.showsPageSetupAccessory;

  static PrintJobSettings _setShowsPageSetupAccessory(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(showsPageSetupAccessory: value);

  static double? _getScalingFactor(PrintJobSettings root) => root.scalingFactor;

  static PrintJobSettings _setScalingFactor(
    PrintJobSettings root,
    double? value,
  ) => root.copyWith(scalingFactor: value);

  static Object? _getForceRenderingQualityWire(PrintJobSettings root) =>
      root.forceRenderingQualityWire;

  static PrintJobSettings _setForceRenderingQualityWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(forceRenderingQualityWire: value);

  static bool? _getAnimated(PrintJobSettings root) => root.animated;

  static PrintJobSettings _setAnimated(PrintJobSettings root, bool? value) =>
      root.copyWith(animated: value);

  static bool? _getCanSpawnSeparateThread(PrintJobSettings root) =>
      root.canSpawnSeparateThread;

  static PrintJobSettings _setCanSpawnSeparateThread(
    PrintJobSettings root,
    bool? value,
  ) => root.copyWith(canSpawnSeparateThread: value);

  static Object? _getOutputTypeWire(PrintJobSettings root) =>
      root.outputTypeWire;

  static PrintJobSettings _setOutputTypeWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(outputTypeWire: value);

  static Object? _getPageOrderWire(PrintJobSettings root) => root.pageOrderWire;

  static PrintJobSettings _setPageOrderWire(
    PrintJobSettings root,
    Object? value,
  ) => root.copyWith(pageOrderWire: value);
}
