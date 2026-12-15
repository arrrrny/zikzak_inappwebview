// dart format width=80
part of 'print_job_attributes.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class PrintJobAttributes
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$PrintJobAttributesRich {
  const PrintJobAttributes.fromTrusted({
    this.colorModeWire,
    this.duplexModeWire,
    this.orientationWire,
    this.mediaSizeWire,
    this.resolutionWire,
    this.marginsWire,
    this.footerHeight,
    this.headerHeight,
    this.paperName,
    this.localizedPaperName,
    this.printableRectWire,
    this.paperRectWire,
    this.detailedErrorReporting,
    this.faxNumber,
    this.headerAndFooter,
    this.horizontalPaginationWire,
    this.isHorizontallyCentered,
    this.isVerticallyCentered,
    this.jobDispositionWire,
    this.jobSavingURLWire,
    this.verticalPaginationWire,
    this.maximumContentHeight,
    this.maximumContentWidth,
    this.firstPage,
    this.lastPage,
  });

  final Object? colorModeWire;

  final Object? duplexModeWire;

  final Object? orientationWire;

  final Object? mediaSizeWire;

  final Object? resolutionWire;

  final Object? marginsWire;

  final double? footerHeight;

  final double? headerHeight;

  final String? paperName;

  final String? localizedPaperName;

  final Object? printableRectWire;

  final Object? paperRectWire;

  final bool? detailedErrorReporting;

  final String? faxNumber;

  final bool? headerAndFooter;

  final Object? horizontalPaginationWire;

  final bool? isHorizontallyCentered;

  final bool? isVerticallyCentered;

  final Object? jobDispositionWire;

  final Object? jobSavingURLWire;

  final Object? verticalPaginationWire;

  final double? maximumContentHeight;

  final double? maximumContentWidth;

  final int? firstPage;

  final int? lastPage;

  static const PrintJobAttributesLenses lenses = PrintJobAttributesLenses();

  static const String colorModeWirePointer = '/colorMode';

  static const String duplexModeWirePointer = '/duplexMode';

  static const String orientationWirePointer = '/orientation';

  static const String mediaSizeWirePointer = '/mediaSize';

  static const String resolutionWirePointer = '/resolution';

  static const String marginsWirePointer = '/margins';

  static const String footerHeightPointer = '/footerHeight';

  static const String headerHeightPointer = '/headerHeight';

  static const String paperNamePointer = '/paperName';

  static const String localizedPaperNamePointer = '/localizedPaperName';

  static const String printableRectWirePointer = '/printableRect';

  static const String paperRectWirePointer = '/paperRect';

  static const String detailedErrorReportingPointer = '/detailedErrorReporting';

  static const String faxNumberPointer = '/faxNumber';

  static const String headerAndFooterPointer = '/headerAndFooter';

  static const String horizontalPaginationWirePointer = '/horizontalPagination';

  static const String isHorizontallyCenteredPointer = '/isHorizontallyCentered';

  static const String isVerticallyCenteredPointer = '/isVerticallyCentered';

  static const String jobDispositionWirePointer = '/jobDisposition';

  static const String jobSavingURLWirePointer = '/jobSavingURL';

  static const String verticalPaginationWirePointer = '/verticalPagination';

  static const String maximumContentHeightPointer = '/maximumContentHeight';

  static const String maximumContentWidthPointer = '/maximumContentWidth';

  static const String firstPagePointer = '/firstPage';

  static const String lastPagePointer = '/lastPage';

  PrintJobAttributesCopyWith get copyWith => _PrintJobAttributesCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJobAttributes &&
        this.colorModeWire == other.colorModeWire &&
        this.duplexModeWire == other.duplexModeWire &&
        this.orientationWire == other.orientationWire &&
        this.mediaSizeWire == other.mediaSizeWire &&
        this.resolutionWire == other.resolutionWire &&
        this.marginsWire == other.marginsWire &&
        this.footerHeight == other.footerHeight &&
        this.headerHeight == other.headerHeight &&
        this.paperName == other.paperName &&
        this.localizedPaperName == other.localizedPaperName &&
        this.printableRectWire == other.printableRectWire &&
        this.paperRectWire == other.paperRectWire &&
        this.detailedErrorReporting == other.detailedErrorReporting &&
        this.faxNumber == other.faxNumber &&
        this.headerAndFooter == other.headerAndFooter &&
        this.horizontalPaginationWire == other.horizontalPaginationWire &&
        this.isHorizontallyCentered == other.isHorizontallyCentered &&
        this.isVerticallyCentered == other.isVerticallyCentered &&
        this.jobDispositionWire == other.jobDispositionWire &&
        this.jobSavingURLWire == other.jobSavingURLWire &&
        this.verticalPaginationWire == other.verticalPaginationWire &&
        this.maximumContentHeight == other.maximumContentHeight &&
        this.maximumContentWidth == other.maximumContentWidth &&
        this.firstPage == other.firstPage &&
        this.lastPage == other.lastPage;
  }

  @override
  int get hashCode => Object.hashAll([
    colorModeWire,
    duplexModeWire,
    orientationWire,
    mediaSizeWire,
    resolutionWire,
    marginsWire,
    footerHeight,
    headerHeight,
    paperName,
    localizedPaperName,
    printableRectWire,
    paperRectWire,
    detailedErrorReporting,
    faxNumber,
    headerAndFooter,
    horizontalPaginationWire,
    isHorizontallyCentered,
    isVerticallyCentered,
    jobDispositionWire,
    jobSavingURLWire,
    verticalPaginationWire,
    maximumContentHeight,
    maximumContentWidth,
    firstPage,
    lastPage,
  ]);

  @override
  String toString() =>
      'PrintJobAttributes(colorModeWire: ${colorModeWire}, duplexModeWire: ${duplexModeWire}, orientationWire: ${orientationWire}, mediaSizeWire: ${mediaSizeWire}, resolutionWire: ${resolutionWire}, marginsWire: ${marginsWire}, footerHeight: ${footerHeight}, headerHeight: ${headerHeight}, paperName: ${paperName}, localizedPaperName: ${localizedPaperName}, printableRectWire: ${printableRectWire}, paperRectWire: ${paperRectWire}, detailedErrorReporting: ${detailedErrorReporting}, faxNumber: ${faxNumber}, headerAndFooter: ${headerAndFooter}, horizontalPaginationWire: ${horizontalPaginationWire}, isHorizontallyCentered: ${isHorizontallyCentered}, isVerticallyCentered: ${isVerticallyCentered}, jobDispositionWire: ${jobDispositionWire}, jobSavingURLWire: ${jobSavingURLWire}, verticalPaginationWire: ${verticalPaginationWire}, maximumContentHeight: ${maximumContentHeight}, maximumContentWidth: ${maximumContentWidth}, firstPage: ${firstPage}, lastPage: ${lastPage})';

  PrintJobColorMode? get colorMode => _colorModeFromJson(colorModeWire);

  PrintJobDuplexMode? get duplexMode => _duplexModeFromJson(duplexModeWire);

  PrintJobOrientation? get orientation => _orientationFromJson(orientationWire);

  PrintJobMediaSize? get mediaSize => _mediaSizeFromJson(mediaSizeWire);

  PrintJobResolution? get resolution => _resolutionFromJson(resolutionWire);

  EdgeInsets? get margins => _marginsFromJson(marginsWire);

  InAppWebViewRect? get printableRect =>
      _printableRectFromJson(printableRectWire);

  InAppWebViewRect? get paperRect => _paperRectFromJson(paperRectWire);

  PrintJobPaginationMode? get horizontalPagination =>
      _horizontalPaginationFromJson(horizontalPaginationWire);

  PrintJobDisposition? get jobDisposition =>
      _jobDispositionFromJson(jobDispositionWire);

  WebUri? get jobSavingURL => _jobSavingURLFromJson(jobSavingURLWire);

  PrintJobPaginationMode? get verticalPagination =>
      _verticalPaginationFromJson(verticalPaginationWire);

  static ZorphyBoundaryResult<PrintJobAttributes> fromWire(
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
      return BoundaryErr<PrintJobAttributes>(
        targetType: 'PrintJobAttributes',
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
          'colorMode',
          'duplexMode',
          'orientation',
          'mediaSize',
          'resolution',
          'margins',
          'footerHeight',
          'headerHeight',
          'paperName',
          'localizedPaperName',
          'printableRect',
          'paperRect',
          'detailedErrorReporting',
          'faxNumber',
          'headerAndFooter',
          'horizontalPagination',
          'isHorizontallyCentered',
          'isVerticallyCentered',
          'jobDisposition',
          'jobSavingURL',
          'verticalPagination',
          'maximumContentHeight',
          'maximumContentWidth',
          'firstPage',
          'lastPage',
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
    final Object? raw_orientationWire = rawMap['orientation'];
    Object? _orientationWire;
    if (raw_orientationWire != null) {
      _orientationWire = _boundaryAs<Object>(
        raw_orientationWire,
        orientationWirePointer,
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
    final Object? raw_marginsWire = rawMap['margins'];
    Object? _marginsWire;
    if (raw_marginsWire != null) {
      _marginsWire = _boundaryAs<Object>(
        raw_marginsWire,
        marginsWirePointer,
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
    final Object? raw_headerHeight = rawMap['headerHeight'];
    double? _headerHeight;
    if (raw_headerHeight != null) {
      _headerHeight = _boundaryDouble(
        raw_headerHeight,
        headerHeightPointer,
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
    final Object? raw_localizedPaperName = rawMap['localizedPaperName'];
    String? _localizedPaperName;
    if (raw_localizedPaperName != null) {
      _localizedPaperName = _boundaryAs<String>(
        raw_localizedPaperName,
        localizedPaperNamePointer,
        violations,
      );
    }
    final Object? raw_printableRectWire = rawMap['printableRect'];
    Object? _printableRectWire;
    if (raw_printableRectWire != null) {
      _printableRectWire = _boundaryAs<Object>(
        raw_printableRectWire,
        printableRectWirePointer,
        violations,
      );
    }
    final Object? raw_paperRectWire = rawMap['paperRect'];
    Object? _paperRectWire;
    if (raw_paperRectWire != null) {
      _paperRectWire = _boundaryAs<Object>(
        raw_paperRectWire,
        paperRectWirePointer,
        violations,
      );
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
    final Object? raw_faxNumber = rawMap['faxNumber'];
    String? _faxNumber;
    if (raw_faxNumber != null) {
      _faxNumber = _boundaryAs<String>(
        raw_faxNumber,
        faxNumberPointer,
        violations,
      );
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
    final Object? raw_horizontalPaginationWire = rawMap['horizontalPagination'];
    Object? _horizontalPaginationWire;
    if (raw_horizontalPaginationWire != null) {
      _horizontalPaginationWire = _boundaryAs<Object>(
        raw_horizontalPaginationWire,
        horizontalPaginationWirePointer,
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
    final Object? raw_jobDispositionWire = rawMap['jobDisposition'];
    Object? _jobDispositionWire;
    if (raw_jobDispositionWire != null) {
      _jobDispositionWire = _boundaryAs<Object>(
        raw_jobDispositionWire,
        jobDispositionWirePointer,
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
    final Object? raw_verticalPaginationWire = rawMap['verticalPagination'];
    Object? _verticalPaginationWire;
    if (raw_verticalPaginationWire != null) {
      _verticalPaginationWire = _boundaryAs<Object>(
        raw_verticalPaginationWire,
        verticalPaginationWirePointer,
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
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobAttributes>(
        targetType: 'PrintJobAttributes',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobAttributes>(
      PrintJobAttributes.fromTrusted(
        colorModeWire: _colorModeWire,
        duplexModeWire: _duplexModeWire,
        orientationWire: _orientationWire,
        mediaSizeWire: _mediaSizeWire,
        resolutionWire: _resolutionWire,
        marginsWire: _marginsWire,
        footerHeight: _footerHeight,
        headerHeight: _headerHeight,
        paperName: _paperName,
        localizedPaperName: _localizedPaperName,
        printableRectWire: _printableRectWire,
        paperRectWire: _paperRectWire,
        detailedErrorReporting: _detailedErrorReporting,
        faxNumber: _faxNumber,
        headerAndFooter: _headerAndFooter,
        horizontalPaginationWire: _horizontalPaginationWire,
        isHorizontallyCentered: _isHorizontallyCentered,
        isVerticallyCentered: _isVerticallyCentered,
        jobDispositionWire: _jobDispositionWire,
        jobSavingURLWire: _jobSavingURLWire,
        verticalPaginationWire: _verticalPaginationWire,
        maximumContentHeight: _maximumContentHeight,
        maximumContentWidth: _maximumContentWidth,
        firstPage: _firstPage,
        lastPage: _lastPage,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJobAttributes',
      );
    }
    final map = <String, Object?>{};
    final _colorModeWire = this.colorModeWire;
    if (_colorModeWire != null) {
      map['colorMode'] = _colorModeWire;
    }
    final _duplexModeWire = this.duplexModeWire;
    if (_duplexModeWire != null) {
      map['duplexMode'] = _duplexModeWire;
    }
    final _orientationWire = this.orientationWire;
    if (_orientationWire != null) {
      map['orientation'] = _orientationWire;
    }
    final _mediaSizeWire = this.mediaSizeWire;
    if (_mediaSizeWire != null) {
      map['mediaSize'] = _mediaSizeWire;
    }
    final _resolutionWire = this.resolutionWire;
    if (_resolutionWire != null) {
      map['resolution'] = _resolutionWire;
    }
    final _marginsWire = this.marginsWire;
    if (_marginsWire != null) {
      map['margins'] = _marginsWire;
    }
    final _footerHeight = this.footerHeight;
    if (_footerHeight != null) {
      map['footerHeight'] = _footerHeight;
    }
    final _headerHeight = this.headerHeight;
    if (_headerHeight != null) {
      map['headerHeight'] = _headerHeight;
    }
    final _paperName = this.paperName;
    if (_paperName != null) {
      map['paperName'] = _paperName;
    }
    final _localizedPaperName = this.localizedPaperName;
    if (_localizedPaperName != null) {
      map['localizedPaperName'] = _localizedPaperName;
    }
    final _printableRectWire = this.printableRectWire;
    if (_printableRectWire != null) {
      map['printableRect'] = _printableRectWire;
    }
    final _paperRectWire = this.paperRectWire;
    if (_paperRectWire != null) {
      map['paperRect'] = _paperRectWire;
    }
    final _detailedErrorReporting = this.detailedErrorReporting;
    if (_detailedErrorReporting != null) {
      map['detailedErrorReporting'] = _detailedErrorReporting;
    }
    final _faxNumber = this.faxNumber;
    if (_faxNumber != null) {
      map['faxNumber'] = _faxNumber;
    }
    final _headerAndFooter = this.headerAndFooter;
    if (_headerAndFooter != null) {
      map['headerAndFooter'] = _headerAndFooter;
    }
    final _horizontalPaginationWire = this.horizontalPaginationWire;
    if (_horizontalPaginationWire != null) {
      map['horizontalPagination'] = _horizontalPaginationWire;
    }
    final _isHorizontallyCentered = this.isHorizontallyCentered;
    if (_isHorizontallyCentered != null) {
      map['isHorizontallyCentered'] = _isHorizontallyCentered;
    }
    final _isVerticallyCentered = this.isVerticallyCentered;
    if (_isVerticallyCentered != null) {
      map['isVerticallyCentered'] = _isVerticallyCentered;
    }
    final _jobDispositionWire = this.jobDispositionWire;
    if (_jobDispositionWire != null) {
      map['jobDisposition'] = _jobDispositionWire;
    }
    final _jobSavingURLWire = this.jobSavingURLWire;
    if (_jobSavingURLWire != null) {
      map['jobSavingURL'] = _jobSavingURLWire;
    }
    final _verticalPaginationWire = this.verticalPaginationWire;
    if (_verticalPaginationWire != null) {
      map['verticalPagination'] = _verticalPaginationWire;
    }
    final _maximumContentHeight = this.maximumContentHeight;
    if (_maximumContentHeight != null) {
      map['maximumContentHeight'] = _maximumContentHeight;
    }
    final _maximumContentWidth = this.maximumContentWidth;
    if (_maximumContentWidth != null) {
      map['maximumContentWidth'] = _maximumContentWidth;
    }
    final _firstPage = this.firstPage;
    if (_firstPage != null) {
      map['firstPage'] = _firstPage;
    }
    final _lastPage = this.lastPage;
    if (_lastPage != null) {
      map['lastPage'] = _lastPage;
    }
    return map;
  }

  static ZorphyBoundaryResult<PrintJobAttributes> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobAttributes.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobAttributes].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobAttributes, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      colorModeWirePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: colorModeWirePointer,
        get: (root) => root.colorModeWire,
        set: (root, value) => root.copyWith(colorModeWire: value as Object?),
      ),
      duplexModeWirePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: duplexModeWirePointer,
        get: (root) => root.duplexModeWire,
        set: (root, value) => root.copyWith(duplexModeWire: value as Object?),
      ),
      orientationWirePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: orientationWirePointer,
        get: (root) => root.orientationWire,
        set: (root, value) => root.copyWith(orientationWire: value as Object?),
      ),
      mediaSizeWirePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: mediaSizeWirePointer,
        get: (root) => root.mediaSizeWire,
        set: (root, value) => root.copyWith(mediaSizeWire: value as Object?),
      ),
      resolutionWirePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: resolutionWirePointer,
        get: (root) => root.resolutionWire,
        set: (root, value) => root.copyWith(resolutionWire: value as Object?),
      ),
      marginsWirePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: marginsWirePointer,
        get: (root) => root.marginsWire,
        set: (root, value) => root.copyWith(marginsWire: value as Object?),
      ),
      footerHeightPointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: footerHeightPointer,
        get: (root) => root.footerHeight,
        set: (root, value) => root.copyWith(footerHeight: value as double?),
      ),
      headerHeightPointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: headerHeightPointer,
        get: (root) => root.headerHeight,
        set: (root, value) => root.copyWith(headerHeight: value as double?),
      ),
      paperNamePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: paperNamePointer,
        get: (root) => root.paperName,
        set: (root, value) => root.copyWith(paperName: value as String?),
      ),
      localizedPaperNamePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: localizedPaperNamePointer,
        get: (root) => root.localizedPaperName,
        set: (root, value) =>
            root.copyWith(localizedPaperName: value as String?),
      ),
      printableRectWirePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: printableRectWirePointer,
        get: (root) => root.printableRectWire,
        set: (root, value) =>
            root.copyWith(printableRectWire: value as Object?),
      ),
      paperRectWirePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: paperRectWirePointer,
        get: (root) => root.paperRectWire,
        set: (root, value) => root.copyWith(paperRectWire: value as Object?),
      ),
      detailedErrorReportingPointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: detailedErrorReportingPointer,
        get: (root) => root.detailedErrorReporting,
        set: (root, value) =>
            root.copyWith(detailedErrorReporting: value as bool?),
      ),
      faxNumberPointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: faxNumberPointer,
        get: (root) => root.faxNumber,
        set: (root, value) => root.copyWith(faxNumber: value as String?),
      ),
      headerAndFooterPointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: headerAndFooterPointer,
        get: (root) => root.headerAndFooter,
        set: (root, value) => root.copyWith(headerAndFooter: value as bool?),
      ),
      horizontalPaginationWirePointer =>
        ZorphyLens<PrintJobAttributes, Object?>(
          path: horizontalPaginationWirePointer,
          get: (root) => root.horizontalPaginationWire,
          set: (root, value) =>
              root.copyWith(horizontalPaginationWire: value as Object?),
        ),
      isHorizontallyCenteredPointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: isHorizontallyCenteredPointer,
        get: (root) => root.isHorizontallyCentered,
        set: (root, value) =>
            root.copyWith(isHorizontallyCentered: value as bool?),
      ),
      isVerticallyCenteredPointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: isVerticallyCenteredPointer,
        get: (root) => root.isVerticallyCentered,
        set: (root, value) =>
            root.copyWith(isVerticallyCentered: value as bool?),
      ),
      jobDispositionWirePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: jobDispositionWirePointer,
        get: (root) => root.jobDispositionWire,
        set: (root, value) =>
            root.copyWith(jobDispositionWire: value as Object?),
      ),
      jobSavingURLWirePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: jobSavingURLWirePointer,
        get: (root) => root.jobSavingURLWire,
        set: (root, value) => root.copyWith(jobSavingURLWire: value as Object?),
      ),
      verticalPaginationWirePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: verticalPaginationWirePointer,
        get: (root) => root.verticalPaginationWire,
        set: (root, value) =>
            root.copyWith(verticalPaginationWire: value as Object?),
      ),
      maximumContentHeightPointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: maximumContentHeightPointer,
        get: (root) => root.maximumContentHeight,
        set: (root, value) =>
            root.copyWith(maximumContentHeight: value as double?),
      ),
      maximumContentWidthPointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: maximumContentWidthPointer,
        get: (root) => root.maximumContentWidth,
        set: (root, value) =>
            root.copyWith(maximumContentWidth: value as double?),
      ),
      firstPagePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: firstPagePointer,
        get: (root) => root.firstPage,
        set: (root, value) => root.copyWith(firstPage: value as int?),
      ),
      lastPagePointer => ZorphyLens<PrintJobAttributes, Object?>(
        path: lastPagePointer,
        get: (root) => root.lastPage,
        set: (root, value) => root.copyWith(lastPage: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class PrintJobAttributesCopyWith {
  PrintJobAttributes call({
    Object? colorModeWire,
    Object? duplexModeWire,
    Object? orientationWire,
    Object? mediaSizeWire,
    Object? resolutionWire,
    Object? marginsWire,
    double? footerHeight,
    double? headerHeight,
    String? paperName,
    String? localizedPaperName,
    Object? printableRectWire,
    Object? paperRectWire,
    bool? detailedErrorReporting,
    String? faxNumber,
    bool? headerAndFooter,
    Object? horizontalPaginationWire,
    bool? isHorizontallyCentered,
    bool? isVerticallyCentered,
    Object? jobDispositionWire,
    Object? jobSavingURLWire,
    Object? verticalPaginationWire,
    double? maximumContentHeight,
    double? maximumContentWidth,
    int? firstPage,
    int? lastPage,
  });
}

final class _PrintJobAttributesCopyWith implements PrintJobAttributesCopyWith {
  const _PrintJobAttributesCopyWith(this._value);

  final PrintJobAttributes _value;

  @override
  PrintJobAttributes call({
    Object? colorModeWire = _sentinel,
    Object? duplexModeWire = _sentinel,
    Object? orientationWire = _sentinel,
    Object? mediaSizeWire = _sentinel,
    Object? resolutionWire = _sentinel,
    Object? marginsWire = _sentinel,
    Object? footerHeight = _sentinel,
    Object? headerHeight = _sentinel,
    Object? paperName = _sentinel,
    Object? localizedPaperName = _sentinel,
    Object? printableRectWire = _sentinel,
    Object? paperRectWire = _sentinel,
    Object? detailedErrorReporting = _sentinel,
    Object? faxNumber = _sentinel,
    Object? headerAndFooter = _sentinel,
    Object? horizontalPaginationWire = _sentinel,
    Object? isHorizontallyCentered = _sentinel,
    Object? isVerticallyCentered = _sentinel,
    Object? jobDispositionWire = _sentinel,
    Object? jobSavingURLWire = _sentinel,
    Object? verticalPaginationWire = _sentinel,
    Object? maximumContentHeight = _sentinel,
    Object? maximumContentWidth = _sentinel,
    Object? firstPage = _sentinel,
    Object? lastPage = _sentinel,
  }) {
    _value;
    return PrintJobAttributes.fromTrusted(
      colorModeWire: _zorphyCopyWithIdentical(colorModeWire, _sentinel)
          ? _value.colorModeWire
          : colorModeWire as Object?,
      duplexModeWire: _zorphyCopyWithIdentical(duplexModeWire, _sentinel)
          ? _value.duplexModeWire
          : duplexModeWire as Object?,
      orientationWire: _zorphyCopyWithIdentical(orientationWire, _sentinel)
          ? _value.orientationWire
          : orientationWire as Object?,
      mediaSizeWire: _zorphyCopyWithIdentical(mediaSizeWire, _sentinel)
          ? _value.mediaSizeWire
          : mediaSizeWire as Object?,
      resolutionWire: _zorphyCopyWithIdentical(resolutionWire, _sentinel)
          ? _value.resolutionWire
          : resolutionWire as Object?,
      marginsWire: _zorphyCopyWithIdentical(marginsWire, _sentinel)
          ? _value.marginsWire
          : marginsWire as Object?,
      footerHeight: _zorphyCopyWithIdentical(footerHeight, _sentinel)
          ? _value.footerHeight
          : footerHeight as double?,
      headerHeight: _zorphyCopyWithIdentical(headerHeight, _sentinel)
          ? _value.headerHeight
          : headerHeight as double?,
      paperName: _zorphyCopyWithIdentical(paperName, _sentinel)
          ? _value.paperName
          : paperName as String?,
      localizedPaperName:
          _zorphyCopyWithIdentical(localizedPaperName, _sentinel)
          ? _value.localizedPaperName
          : localizedPaperName as String?,
      printableRectWire: _zorphyCopyWithIdentical(printableRectWire, _sentinel)
          ? _value.printableRectWire
          : printableRectWire as Object?,
      paperRectWire: _zorphyCopyWithIdentical(paperRectWire, _sentinel)
          ? _value.paperRectWire
          : paperRectWire as Object?,
      detailedErrorReporting:
          _zorphyCopyWithIdentical(detailedErrorReporting, _sentinel)
          ? _value.detailedErrorReporting
          : detailedErrorReporting as bool?,
      faxNumber: _zorphyCopyWithIdentical(faxNumber, _sentinel)
          ? _value.faxNumber
          : faxNumber as String?,
      headerAndFooter: _zorphyCopyWithIdentical(headerAndFooter, _sentinel)
          ? _value.headerAndFooter
          : headerAndFooter as bool?,
      horizontalPaginationWire:
          _zorphyCopyWithIdentical(horizontalPaginationWire, _sentinel)
          ? _value.horizontalPaginationWire
          : horizontalPaginationWire as Object?,
      isHorizontallyCentered:
          _zorphyCopyWithIdentical(isHorizontallyCentered, _sentinel)
          ? _value.isHorizontallyCentered
          : isHorizontallyCentered as bool?,
      isVerticallyCentered:
          _zorphyCopyWithIdentical(isVerticallyCentered, _sentinel)
          ? _value.isVerticallyCentered
          : isVerticallyCentered as bool?,
      jobDispositionWire:
          _zorphyCopyWithIdentical(jobDispositionWire, _sentinel)
          ? _value.jobDispositionWire
          : jobDispositionWire as Object?,
      jobSavingURLWire: _zorphyCopyWithIdentical(jobSavingURLWire, _sentinel)
          ? _value.jobSavingURLWire
          : jobSavingURLWire as Object?,
      verticalPaginationWire:
          _zorphyCopyWithIdentical(verticalPaginationWire, _sentinel)
          ? _value.verticalPaginationWire
          : verticalPaginationWire as Object?,
      maximumContentHeight:
          _zorphyCopyWithIdentical(maximumContentHeight, _sentinel)
          ? _value.maximumContentHeight
          : maximumContentHeight as double?,
      maximumContentWidth:
          _zorphyCopyWithIdentical(maximumContentWidth, _sentinel)
          ? _value.maximumContentWidth
          : maximumContentWidth as double?,
      firstPage: _zorphyCopyWithIdentical(firstPage, _sentinel)
          ? _value.firstPage
          : firstPage as int?,
      lastPage: _zorphyCopyWithIdentical(lastPage, _sentinel)
          ? _value.lastPage
          : lastPage as int?,
    );
  }
}

class PrintJobAttributesMockData {
  PrintJobAttributesMockData._();

  static PrintJobAttributes single({int seed = 0, int depth = 0}) {
    return PrintJobAttributes.fromTrusted(
      footerHeight: (seed % 97 + 26).toDouble() + 0.5,
      headerHeight: (seed % 97 + 228).toDouble() + 0.5,
      paperName: 'papername-${seed}',
      localizedPaperName: 'localizedpapername-${seed}',
      detailedErrorReporting: seed.isEven,
      faxNumber: 'faxnumber-${seed}',
      headerAndFooter: (seed + 285) % 2 == 0,
      isHorizontallyCentered: (seed + 215) % 2 == 0,
      isVerticallyCentered: (seed + 25) % 2 == 0,
      maximumContentHeight: (seed % 97 + 968).toDouble() + 0.5,
      maximumContentWidth: (seed % 97 + 669).toDouble() + 0.5,
      firstPage: seed % 97 + 863,
      lastPage: seed % 97 + 637,
    );
  }

  static PrintJobAttributes? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobAttributes> list({int count = 10}) {
    return List<PrintJobAttributes>.generate(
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

/// Typed lenses over [PrintJobAttributes] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintJobAttributes.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintJobAttributesLenses {
  const PrintJobAttributesLenses();

  ZorphyLens<PrintJobAttributes, Object?> get colorModeWire =>
      const ZorphyLens<PrintJobAttributes, Object?>(
        path: PrintJobAttributes.colorModeWirePointer,
        get: _getColorModeWire,
        set: _setColorModeWire,
      );

  static Object? _getColorModeWire(PrintJobAttributes root) =>
      root.colorModeWire;

  static PrintJobAttributes _setColorModeWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(colorModeWire: value);

  ZorphyLens<PrintJobAttributes, Object?> get duplexModeWire =>
      const ZorphyLens<PrintJobAttributes, Object?>(
        path: PrintJobAttributes.duplexModeWirePointer,
        get: _getDuplexModeWire,
        set: _setDuplexModeWire,
      );

  static Object? _getDuplexModeWire(PrintJobAttributes root) =>
      root.duplexModeWire;

  static PrintJobAttributes _setDuplexModeWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(duplexModeWire: value);

  ZorphyLens<PrintJobAttributes, Object?> get orientationWire =>
      const ZorphyLens<PrintJobAttributes, Object?>(
        path: PrintJobAttributes.orientationWirePointer,
        get: _getOrientationWire,
        set: _setOrientationWire,
      );

  static Object? _getOrientationWire(PrintJobAttributes root) =>
      root.orientationWire;

  static PrintJobAttributes _setOrientationWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(orientationWire: value);

  ZorphyLens<PrintJobAttributes, Object?> get mediaSizeWire =>
      const ZorphyLens<PrintJobAttributes, Object?>(
        path: PrintJobAttributes.mediaSizeWirePointer,
        get: _getMediaSizeWire,
        set: _setMediaSizeWire,
      );

  static Object? _getMediaSizeWire(PrintJobAttributes root) =>
      root.mediaSizeWire;

  static PrintJobAttributes _setMediaSizeWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(mediaSizeWire: value);

  ZorphyLens<PrintJobAttributes, Object?> get resolutionWire =>
      const ZorphyLens<PrintJobAttributes, Object?>(
        path: PrintJobAttributes.resolutionWirePointer,
        get: _getResolutionWire,
        set: _setResolutionWire,
      );

  static Object? _getResolutionWire(PrintJobAttributes root) =>
      root.resolutionWire;

  static PrintJobAttributes _setResolutionWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(resolutionWire: value);

  ZorphyLens<PrintJobAttributes, Object?> get marginsWire =>
      const ZorphyLens<PrintJobAttributes, Object?>(
        path: PrintJobAttributes.marginsWirePointer,
        get: _getMarginsWire,
        set: _setMarginsWire,
      );

  static Object? _getMarginsWire(PrintJobAttributes root) => root.marginsWire;

  static PrintJobAttributes _setMarginsWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(marginsWire: value);

  ZorphyLens<PrintJobAttributes, double?> get footerHeight =>
      const ZorphyLens<PrintJobAttributes, double?>(
        path: PrintJobAttributes.footerHeightPointer,
        get: _getFooterHeight,
        set: _setFooterHeight,
      );

  static double? _getFooterHeight(PrintJobAttributes root) => root.footerHeight;

  static PrintJobAttributes _setFooterHeight(
    PrintJobAttributes root,
    double? value,
  ) => root.copyWith(footerHeight: value);

  ZorphyLens<PrintJobAttributes, double?> get headerHeight =>
      const ZorphyLens<PrintJobAttributes, double?>(
        path: PrintJobAttributes.headerHeightPointer,
        get: _getHeaderHeight,
        set: _setHeaderHeight,
      );

  static double? _getHeaderHeight(PrintJobAttributes root) => root.headerHeight;

  static PrintJobAttributes _setHeaderHeight(
    PrintJobAttributes root,
    double? value,
  ) => root.copyWith(headerHeight: value);

  ZorphyLens<PrintJobAttributes, String?> get paperName =>
      const ZorphyLens<PrintJobAttributes, String?>(
        path: PrintJobAttributes.paperNamePointer,
        get: _getPaperName,
        set: _setPaperName,
      );

  static String? _getPaperName(PrintJobAttributes root) => root.paperName;

  static PrintJobAttributes _setPaperName(
    PrintJobAttributes root,
    String? value,
  ) => root.copyWith(paperName: value);

  ZorphyLens<PrintJobAttributes, String?> get localizedPaperName =>
      const ZorphyLens<PrintJobAttributes, String?>(
        path: PrintJobAttributes.localizedPaperNamePointer,
        get: _getLocalizedPaperName,
        set: _setLocalizedPaperName,
      );

  static String? _getLocalizedPaperName(PrintJobAttributes root) =>
      root.localizedPaperName;

  static PrintJobAttributes _setLocalizedPaperName(
    PrintJobAttributes root,
    String? value,
  ) => root.copyWith(localizedPaperName: value);

  ZorphyLens<PrintJobAttributes, Object?> get printableRectWire =>
      const ZorphyLens<PrintJobAttributes, Object?>(
        path: PrintJobAttributes.printableRectWirePointer,
        get: _getPrintableRectWire,
        set: _setPrintableRectWire,
      );

  static Object? _getPrintableRectWire(PrintJobAttributes root) =>
      root.printableRectWire;

  static PrintJobAttributes _setPrintableRectWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(printableRectWire: value);

  ZorphyLens<PrintJobAttributes, Object?> get paperRectWire =>
      const ZorphyLens<PrintJobAttributes, Object?>(
        path: PrintJobAttributes.paperRectWirePointer,
        get: _getPaperRectWire,
        set: _setPaperRectWire,
      );

  static Object? _getPaperRectWire(PrintJobAttributes root) =>
      root.paperRectWire;

  static PrintJobAttributes _setPaperRectWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(paperRectWire: value);

  ZorphyLens<PrintJobAttributes, bool?> get detailedErrorReporting =>
      const ZorphyLens<PrintJobAttributes, bool?>(
        path: PrintJobAttributes.detailedErrorReportingPointer,
        get: _getDetailedErrorReporting,
        set: _setDetailedErrorReporting,
      );

  static bool? _getDetailedErrorReporting(PrintJobAttributes root) =>
      root.detailedErrorReporting;

  static PrintJobAttributes _setDetailedErrorReporting(
    PrintJobAttributes root,
    bool? value,
  ) => root.copyWith(detailedErrorReporting: value);

  ZorphyLens<PrintJobAttributes, String?> get faxNumber =>
      const ZorphyLens<PrintJobAttributes, String?>(
        path: PrintJobAttributes.faxNumberPointer,
        get: _getFaxNumber,
        set: _setFaxNumber,
      );

  static String? _getFaxNumber(PrintJobAttributes root) => root.faxNumber;

  static PrintJobAttributes _setFaxNumber(
    PrintJobAttributes root,
    String? value,
  ) => root.copyWith(faxNumber: value);

  ZorphyLens<PrintJobAttributes, bool?> get headerAndFooter =>
      const ZorphyLens<PrintJobAttributes, bool?>(
        path: PrintJobAttributes.headerAndFooterPointer,
        get: _getHeaderAndFooter,
        set: _setHeaderAndFooter,
      );

  static bool? _getHeaderAndFooter(PrintJobAttributes root) =>
      root.headerAndFooter;

  static PrintJobAttributes _setHeaderAndFooter(
    PrintJobAttributes root,
    bool? value,
  ) => root.copyWith(headerAndFooter: value);

  ZorphyLens<PrintJobAttributes, Object?> get horizontalPaginationWire =>
      const ZorphyLens<PrintJobAttributes, Object?>(
        path: PrintJobAttributes.horizontalPaginationWirePointer,
        get: _getHorizontalPaginationWire,
        set: _setHorizontalPaginationWire,
      );

  static Object? _getHorizontalPaginationWire(PrintJobAttributes root) =>
      root.horizontalPaginationWire;

  static PrintJobAttributes _setHorizontalPaginationWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(horizontalPaginationWire: value);

  ZorphyLens<PrintJobAttributes, bool?> get isHorizontallyCentered =>
      const ZorphyLens<PrintJobAttributes, bool?>(
        path: PrintJobAttributes.isHorizontallyCenteredPointer,
        get: _getIsHorizontallyCentered,
        set: _setIsHorizontallyCentered,
      );

  static bool? _getIsHorizontallyCentered(PrintJobAttributes root) =>
      root.isHorizontallyCentered;

  static PrintJobAttributes _setIsHorizontallyCentered(
    PrintJobAttributes root,
    bool? value,
  ) => root.copyWith(isHorizontallyCentered: value);

  ZorphyLens<PrintJobAttributes, bool?> get isVerticallyCentered =>
      const ZorphyLens<PrintJobAttributes, bool?>(
        path: PrintJobAttributes.isVerticallyCenteredPointer,
        get: _getIsVerticallyCentered,
        set: _setIsVerticallyCentered,
      );

  static bool? _getIsVerticallyCentered(PrintJobAttributes root) =>
      root.isVerticallyCentered;

  static PrintJobAttributes _setIsVerticallyCentered(
    PrintJobAttributes root,
    bool? value,
  ) => root.copyWith(isVerticallyCentered: value);

  ZorphyLens<PrintJobAttributes, Object?> get jobDispositionWire =>
      const ZorphyLens<PrintJobAttributes, Object?>(
        path: PrintJobAttributes.jobDispositionWirePointer,
        get: _getJobDispositionWire,
        set: _setJobDispositionWire,
      );

  static Object? _getJobDispositionWire(PrintJobAttributes root) =>
      root.jobDispositionWire;

  static PrintJobAttributes _setJobDispositionWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(jobDispositionWire: value);

  ZorphyLens<PrintJobAttributes, Object?> get jobSavingURLWire =>
      const ZorphyLens<PrintJobAttributes, Object?>(
        path: PrintJobAttributes.jobSavingURLWirePointer,
        get: _getJobSavingURLWire,
        set: _setJobSavingURLWire,
      );

  static Object? _getJobSavingURLWire(PrintJobAttributes root) =>
      root.jobSavingURLWire;

  static PrintJobAttributes _setJobSavingURLWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(jobSavingURLWire: value);

  ZorphyLens<PrintJobAttributes, Object?> get verticalPaginationWire =>
      const ZorphyLens<PrintJobAttributes, Object?>(
        path: PrintJobAttributes.verticalPaginationWirePointer,
        get: _getVerticalPaginationWire,
        set: _setVerticalPaginationWire,
      );

  static Object? _getVerticalPaginationWire(PrintJobAttributes root) =>
      root.verticalPaginationWire;

  static PrintJobAttributes _setVerticalPaginationWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(verticalPaginationWire: value);

  ZorphyLens<PrintJobAttributes, double?> get maximumContentHeight =>
      const ZorphyLens<PrintJobAttributes, double?>(
        path: PrintJobAttributes.maximumContentHeightPointer,
        get: _getMaximumContentHeight,
        set: _setMaximumContentHeight,
      );

  static double? _getMaximumContentHeight(PrintJobAttributes root) =>
      root.maximumContentHeight;

  static PrintJobAttributes _setMaximumContentHeight(
    PrintJobAttributes root,
    double? value,
  ) => root.copyWith(maximumContentHeight: value);

  ZorphyLens<PrintJobAttributes, double?> get maximumContentWidth =>
      const ZorphyLens<PrintJobAttributes, double?>(
        path: PrintJobAttributes.maximumContentWidthPointer,
        get: _getMaximumContentWidth,
        set: _setMaximumContentWidth,
      );

  static double? _getMaximumContentWidth(PrintJobAttributes root) =>
      root.maximumContentWidth;

  static PrintJobAttributes _setMaximumContentWidth(
    PrintJobAttributes root,
    double? value,
  ) => root.copyWith(maximumContentWidth: value);

  ZorphyLens<PrintJobAttributes, int?> get firstPage =>
      const ZorphyLens<PrintJobAttributes, int?>(
        path: PrintJobAttributes.firstPagePointer,
        get: _getFirstPage,
        set: _setFirstPage,
      );

  static int? _getFirstPage(PrintJobAttributes root) => root.firstPage;

  static PrintJobAttributes _setFirstPage(
    PrintJobAttributes root,
    int? value,
  ) => root.copyWith(firstPage: value);

  ZorphyLens<PrintJobAttributes, int?> get lastPage =>
      const ZorphyLens<PrintJobAttributes, int?>(
        path: PrintJobAttributes.lastPagePointer,
        get: _getLastPage,
        set: _setLastPage,
      );

  static int? _getLastPage(PrintJobAttributes root) => root.lastPage;

  static PrintJobAttributes _setLastPage(PrintJobAttributes root, int? value) =>
      root.copyWith(lastPage: value);
}

/// Typed field descriptors over [PrintJobAttributes] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrintJobAttributesFields.all`.
abstract final class PrintJobAttributesFields {
  static const ZorphyField<PrintJobAttributes, Object?> colorModeWire =
      ZorphyField<PrintJobAttributes, Object?>(
        name: 'colorModeWire',
        jsonKey: 'colorMode',
        pointer: PrintJobAttributes.colorModeWirePointer,
        wireName: 'colorMode',
        get: _getColorModeWire,
        set: _setColorModeWire,
      );

  static const ZorphyField<PrintJobAttributes, Object?> duplexModeWire =
      ZorphyField<PrintJobAttributes, Object?>(
        name: 'duplexModeWire',
        jsonKey: 'duplexMode',
        pointer: PrintJobAttributes.duplexModeWirePointer,
        wireName: 'duplexMode',
        get: _getDuplexModeWire,
        set: _setDuplexModeWire,
      );

  static const ZorphyField<PrintJobAttributes, Object?> orientationWire =
      ZorphyField<PrintJobAttributes, Object?>(
        name: 'orientationWire',
        jsonKey: 'orientation',
        pointer: PrintJobAttributes.orientationWirePointer,
        wireName: 'orientation',
        get: _getOrientationWire,
        set: _setOrientationWire,
      );

  static const ZorphyField<PrintJobAttributes, Object?> mediaSizeWire =
      ZorphyField<PrintJobAttributes, Object?>(
        name: 'mediaSizeWire',
        jsonKey: 'mediaSize',
        pointer: PrintJobAttributes.mediaSizeWirePointer,
        wireName: 'mediaSize',
        get: _getMediaSizeWire,
        set: _setMediaSizeWire,
      );

  static const ZorphyField<PrintJobAttributes, Object?> resolutionWire =
      ZorphyField<PrintJobAttributes, Object?>(
        name: 'resolutionWire',
        jsonKey: 'resolution',
        pointer: PrintJobAttributes.resolutionWirePointer,
        wireName: 'resolution',
        get: _getResolutionWire,
        set: _setResolutionWire,
      );

  static const ZorphyField<PrintJobAttributes, Object?> marginsWire =
      ZorphyField<PrintJobAttributes, Object?>(
        name: 'marginsWire',
        jsonKey: 'margins',
        pointer: PrintJobAttributes.marginsWirePointer,
        wireName: 'margins',
        get: _getMarginsWire,
        set: _setMarginsWire,
      );

  static const ZorphyField<PrintJobAttributes, double?> footerHeight =
      ZorphyField<PrintJobAttributes, double?>(
        name: 'footerHeight',
        jsonKey: 'footerHeight',
        pointer: PrintJobAttributes.footerHeightPointer,
        get: _getFooterHeight,
        set: _setFooterHeight,
      );

  static const ZorphyField<PrintJobAttributes, double?> headerHeight =
      ZorphyField<PrintJobAttributes, double?>(
        name: 'headerHeight',
        jsonKey: 'headerHeight',
        pointer: PrintJobAttributes.headerHeightPointer,
        get: _getHeaderHeight,
        set: _setHeaderHeight,
      );

  static const ZorphyField<PrintJobAttributes, String?> paperName =
      ZorphyField<PrintJobAttributes, String?>(
        name: 'paperName',
        jsonKey: 'paperName',
        pointer: PrintJobAttributes.paperNamePointer,
        get: _getPaperName,
        set: _setPaperName,
      );

  static const ZorphyField<PrintJobAttributes, String?> localizedPaperName =
      ZorphyField<PrintJobAttributes, String?>(
        name: 'localizedPaperName',
        jsonKey: 'localizedPaperName',
        pointer: PrintJobAttributes.localizedPaperNamePointer,
        get: _getLocalizedPaperName,
        set: _setLocalizedPaperName,
      );

  static const ZorphyField<PrintJobAttributes, Object?> printableRectWire =
      ZorphyField<PrintJobAttributes, Object?>(
        name: 'printableRectWire',
        jsonKey: 'printableRect',
        pointer: PrintJobAttributes.printableRectWirePointer,
        wireName: 'printableRect',
        get: _getPrintableRectWire,
        set: _setPrintableRectWire,
      );

  static const ZorphyField<PrintJobAttributes, Object?> paperRectWire =
      ZorphyField<PrintJobAttributes, Object?>(
        name: 'paperRectWire',
        jsonKey: 'paperRect',
        pointer: PrintJobAttributes.paperRectWirePointer,
        wireName: 'paperRect',
        get: _getPaperRectWire,
        set: _setPaperRectWire,
      );

  static const ZorphyField<PrintJobAttributes, bool?> detailedErrorReporting =
      ZorphyField<PrintJobAttributes, bool?>(
        name: 'detailedErrorReporting',
        jsonKey: 'detailedErrorReporting',
        pointer: PrintJobAttributes.detailedErrorReportingPointer,
        get: _getDetailedErrorReporting,
        set: _setDetailedErrorReporting,
      );

  static const ZorphyField<PrintJobAttributes, String?> faxNumber =
      ZorphyField<PrintJobAttributes, String?>(
        name: 'faxNumber',
        jsonKey: 'faxNumber',
        pointer: PrintJobAttributes.faxNumberPointer,
        get: _getFaxNumber,
        set: _setFaxNumber,
      );

  static const ZorphyField<PrintJobAttributes, bool?> headerAndFooter =
      ZorphyField<PrintJobAttributes, bool?>(
        name: 'headerAndFooter',
        jsonKey: 'headerAndFooter',
        pointer: PrintJobAttributes.headerAndFooterPointer,
        get: _getHeaderAndFooter,
        set: _setHeaderAndFooter,
      );

  static const ZorphyField<PrintJobAttributes, Object?>
  horizontalPaginationWire = ZorphyField<PrintJobAttributes, Object?>(
    name: 'horizontalPaginationWire',
    jsonKey: 'horizontalPagination',
    pointer: PrintJobAttributes.horizontalPaginationWirePointer,
    wireName: 'horizontalPagination',
    get: _getHorizontalPaginationWire,
    set: _setHorizontalPaginationWire,
  );

  static const ZorphyField<PrintJobAttributes, bool?> isHorizontallyCentered =
      ZorphyField<PrintJobAttributes, bool?>(
        name: 'isHorizontallyCentered',
        jsonKey: 'isHorizontallyCentered',
        pointer: PrintJobAttributes.isHorizontallyCenteredPointer,
        get: _getIsHorizontallyCentered,
        set: _setIsHorizontallyCentered,
      );

  static const ZorphyField<PrintJobAttributes, bool?> isVerticallyCentered =
      ZorphyField<PrintJobAttributes, bool?>(
        name: 'isVerticallyCentered',
        jsonKey: 'isVerticallyCentered',
        pointer: PrintJobAttributes.isVerticallyCenteredPointer,
        get: _getIsVerticallyCentered,
        set: _setIsVerticallyCentered,
      );

  static const ZorphyField<PrintJobAttributes, Object?> jobDispositionWire =
      ZorphyField<PrintJobAttributes, Object?>(
        name: 'jobDispositionWire',
        jsonKey: 'jobDisposition',
        pointer: PrintJobAttributes.jobDispositionWirePointer,
        wireName: 'jobDisposition',
        get: _getJobDispositionWire,
        set: _setJobDispositionWire,
      );

  static const ZorphyField<PrintJobAttributes, Object?> jobSavingURLWire =
      ZorphyField<PrintJobAttributes, Object?>(
        name: 'jobSavingURLWire',
        jsonKey: 'jobSavingURL',
        pointer: PrintJobAttributes.jobSavingURLWirePointer,
        wireName: 'jobSavingURL',
        get: _getJobSavingURLWire,
        set: _setJobSavingURLWire,
      );

  static const ZorphyField<PrintJobAttributes, Object?> verticalPaginationWire =
      ZorphyField<PrintJobAttributes, Object?>(
        name: 'verticalPaginationWire',
        jsonKey: 'verticalPagination',
        pointer: PrintJobAttributes.verticalPaginationWirePointer,
        wireName: 'verticalPagination',
        get: _getVerticalPaginationWire,
        set: _setVerticalPaginationWire,
      );

  static const ZorphyField<PrintJobAttributes, double?> maximumContentHeight =
      ZorphyField<PrintJobAttributes, double?>(
        name: 'maximumContentHeight',
        jsonKey: 'maximumContentHeight',
        pointer: PrintJobAttributes.maximumContentHeightPointer,
        get: _getMaximumContentHeight,
        set: _setMaximumContentHeight,
      );

  static const ZorphyField<PrintJobAttributes, double?> maximumContentWidth =
      ZorphyField<PrintJobAttributes, double?>(
        name: 'maximumContentWidth',
        jsonKey: 'maximumContentWidth',
        pointer: PrintJobAttributes.maximumContentWidthPointer,
        get: _getMaximumContentWidth,
        set: _setMaximumContentWidth,
      );

  static const ZorphyField<PrintJobAttributes, int?> firstPage =
      ZorphyField<PrintJobAttributes, int?>(
        name: 'firstPage',
        jsonKey: 'firstPage',
        pointer: PrintJobAttributes.firstPagePointer,
        get: _getFirstPage,
        set: _setFirstPage,
      );

  static const ZorphyField<PrintJobAttributes, int?> lastPage =
      ZorphyField<PrintJobAttributes, int?>(
        name: 'lastPage',
        jsonKey: 'lastPage',
        pointer: PrintJobAttributes.lastPagePointer,
        get: _getLastPage,
        set: _setLastPage,
      );

  static final List<ZorphyField<PrintJobAttributes, Object?>> all =
      List.unmodifiable([
        colorModeWire.asObject,
        duplexModeWire.asObject,
        orientationWire.asObject,
        mediaSizeWire.asObject,
        resolutionWire.asObject,
        marginsWire.asObject,
        footerHeight.asObject,
        headerHeight.asObject,
        paperName.asObject,
        localizedPaperName.asObject,
        printableRectWire.asObject,
        paperRectWire.asObject,
        detailedErrorReporting.asObject,
        faxNumber.asObject,
        headerAndFooter.asObject,
        horizontalPaginationWire.asObject,
        isHorizontallyCentered.asObject,
        isVerticallyCentered.asObject,
        jobDispositionWire.asObject,
        jobSavingURLWire.asObject,
        verticalPaginationWire.asObject,
        maximumContentHeight.asObject,
        maximumContentWidth.asObject,
        firstPage.asObject,
        lastPage.asObject,
      ]);

  static Object? _getColorModeWire(PrintJobAttributes root) =>
      root.colorModeWire;

  static PrintJobAttributes _setColorModeWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(colorModeWire: value);

  static Object? _getDuplexModeWire(PrintJobAttributes root) =>
      root.duplexModeWire;

  static PrintJobAttributes _setDuplexModeWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(duplexModeWire: value);

  static Object? _getOrientationWire(PrintJobAttributes root) =>
      root.orientationWire;

  static PrintJobAttributes _setOrientationWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(orientationWire: value);

  static Object? _getMediaSizeWire(PrintJobAttributes root) =>
      root.mediaSizeWire;

  static PrintJobAttributes _setMediaSizeWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(mediaSizeWire: value);

  static Object? _getResolutionWire(PrintJobAttributes root) =>
      root.resolutionWire;

  static PrintJobAttributes _setResolutionWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(resolutionWire: value);

  static Object? _getMarginsWire(PrintJobAttributes root) => root.marginsWire;

  static PrintJobAttributes _setMarginsWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(marginsWire: value);

  static double? _getFooterHeight(PrintJobAttributes root) => root.footerHeight;

  static PrintJobAttributes _setFooterHeight(
    PrintJobAttributes root,
    double? value,
  ) => root.copyWith(footerHeight: value);

  static double? _getHeaderHeight(PrintJobAttributes root) => root.headerHeight;

  static PrintJobAttributes _setHeaderHeight(
    PrintJobAttributes root,
    double? value,
  ) => root.copyWith(headerHeight: value);

  static String? _getPaperName(PrintJobAttributes root) => root.paperName;

  static PrintJobAttributes _setPaperName(
    PrintJobAttributes root,
    String? value,
  ) => root.copyWith(paperName: value);

  static String? _getLocalizedPaperName(PrintJobAttributes root) =>
      root.localizedPaperName;

  static PrintJobAttributes _setLocalizedPaperName(
    PrintJobAttributes root,
    String? value,
  ) => root.copyWith(localizedPaperName: value);

  static Object? _getPrintableRectWire(PrintJobAttributes root) =>
      root.printableRectWire;

  static PrintJobAttributes _setPrintableRectWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(printableRectWire: value);

  static Object? _getPaperRectWire(PrintJobAttributes root) =>
      root.paperRectWire;

  static PrintJobAttributes _setPaperRectWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(paperRectWire: value);

  static bool? _getDetailedErrorReporting(PrintJobAttributes root) =>
      root.detailedErrorReporting;

  static PrintJobAttributes _setDetailedErrorReporting(
    PrintJobAttributes root,
    bool? value,
  ) => root.copyWith(detailedErrorReporting: value);

  static String? _getFaxNumber(PrintJobAttributes root) => root.faxNumber;

  static PrintJobAttributes _setFaxNumber(
    PrintJobAttributes root,
    String? value,
  ) => root.copyWith(faxNumber: value);

  static bool? _getHeaderAndFooter(PrintJobAttributes root) =>
      root.headerAndFooter;

  static PrintJobAttributes _setHeaderAndFooter(
    PrintJobAttributes root,
    bool? value,
  ) => root.copyWith(headerAndFooter: value);

  static Object? _getHorizontalPaginationWire(PrintJobAttributes root) =>
      root.horizontalPaginationWire;

  static PrintJobAttributes _setHorizontalPaginationWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(horizontalPaginationWire: value);

  static bool? _getIsHorizontallyCentered(PrintJobAttributes root) =>
      root.isHorizontallyCentered;

  static PrintJobAttributes _setIsHorizontallyCentered(
    PrintJobAttributes root,
    bool? value,
  ) => root.copyWith(isHorizontallyCentered: value);

  static bool? _getIsVerticallyCentered(PrintJobAttributes root) =>
      root.isVerticallyCentered;

  static PrintJobAttributes _setIsVerticallyCentered(
    PrintJobAttributes root,
    bool? value,
  ) => root.copyWith(isVerticallyCentered: value);

  static Object? _getJobDispositionWire(PrintJobAttributes root) =>
      root.jobDispositionWire;

  static PrintJobAttributes _setJobDispositionWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(jobDispositionWire: value);

  static Object? _getJobSavingURLWire(PrintJobAttributes root) =>
      root.jobSavingURLWire;

  static PrintJobAttributes _setJobSavingURLWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(jobSavingURLWire: value);

  static Object? _getVerticalPaginationWire(PrintJobAttributes root) =>
      root.verticalPaginationWire;

  static PrintJobAttributes _setVerticalPaginationWire(
    PrintJobAttributes root,
    Object? value,
  ) => root.copyWith(verticalPaginationWire: value);

  static double? _getMaximumContentHeight(PrintJobAttributes root) =>
      root.maximumContentHeight;

  static PrintJobAttributes _setMaximumContentHeight(
    PrintJobAttributes root,
    double? value,
  ) => root.copyWith(maximumContentHeight: value);

  static double? _getMaximumContentWidth(PrintJobAttributes root) =>
      root.maximumContentWidth;

  static PrintJobAttributes _setMaximumContentWidth(
    PrintJobAttributes root,
    double? value,
  ) => root.copyWith(maximumContentWidth: value);

  static int? _getFirstPage(PrintJobAttributes root) => root.firstPage;

  static PrintJobAttributes _setFirstPage(
    PrintJobAttributes root,
    int? value,
  ) => root.copyWith(firstPage: value);

  static int? _getLastPage(PrintJobAttributes root) => root.lastPage;

  static PrintJobAttributes _setLastPage(PrintJobAttributes root, int? value) =>
      root.copyWith(lastPage: value);
}
