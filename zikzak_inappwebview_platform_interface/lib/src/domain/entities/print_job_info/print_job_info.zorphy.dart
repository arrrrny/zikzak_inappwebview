// dart format width=80
part of 'print_job_info.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class PrintJobInfo
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$PrintJobInfoRich {
  const PrintJobInfo.fromTrusted({
    this.stateWire,
    this.copies,
    this.numberOfPages,
    this.creationTime,
    this.label,
    this.printerWire,
    this.pageOrderWire,
    this.preferredRenderingQuality,
    this.showsProgressPanel,
    this.showsPrintPanel,
    this.canSpawnSeparateThread,
    this.isCopyingOperation,
    this.currentPage,
    this.firstPage,
    this.lastPage,
    this.attributesWire,
  });

  final Object? stateWire;

  final int? copies;

  final int? numberOfPages;

  final int? creationTime;

  final String? label;

  final Object? printerWire;

  final Object? pageOrderWire;

  final PrintJobRenderingQuality? preferredRenderingQuality;

  final bool? showsProgressPanel;

  final bool? showsPrintPanel;

  final bool? canSpawnSeparateThread;

  final bool? isCopyingOperation;

  final int? currentPage;

  final int? firstPage;

  final int? lastPage;

  final Object? attributesWire;

  static const PrintJobInfoLenses lenses = PrintJobInfoLenses();

  static const String stateWirePointer = '/state';

  static const String copiesPointer = '/copies';

  static const String numberOfPagesPointer = '/numberOfPages';

  static const String creationTimePointer = '/creationTime';

  static const String labelPointer = '/label';

  static const String printerWirePointer = '/printer';

  static const String pageOrderWirePointer = '/pageOrder';

  static const String preferredRenderingQualityPointer =
      '/preferredRenderingQuality';

  static const String showsProgressPanelPointer = '/showsProgressPanel';

  static const String showsPrintPanelPointer = '/showsPrintPanel';

  static const String canSpawnSeparateThreadPointer = '/canSpawnSeparateThread';

  static const String isCopyingOperationPointer = '/isCopyingOperation';

  static const String currentPagePointer = '/currentPage';

  static const String firstPagePointer = '/firstPage';

  static const String lastPagePointer = '/lastPage';

  static const String attributesWirePointer = '/attributes';

  PrintJobInfoCopyWith get copyWith => _PrintJobInfoCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJobInfo &&
        this.stateWire == other.stateWire &&
        this.copies == other.copies &&
        this.numberOfPages == other.numberOfPages &&
        this.creationTime == other.creationTime &&
        this.label == other.label &&
        this.printerWire == other.printerWire &&
        this.pageOrderWire == other.pageOrderWire &&
        this.preferredRenderingQuality == other.preferredRenderingQuality &&
        this.showsProgressPanel == other.showsProgressPanel &&
        this.showsPrintPanel == other.showsPrintPanel &&
        this.canSpawnSeparateThread == other.canSpawnSeparateThread &&
        this.isCopyingOperation == other.isCopyingOperation &&
        this.currentPage == other.currentPage &&
        this.firstPage == other.firstPage &&
        this.lastPage == other.lastPage &&
        this.attributesWire == other.attributesWire;
  }

  @override
  int get hashCode => Object.hashAll([
    stateWire,
    copies,
    numberOfPages,
    creationTime,
    label,
    printerWire,
    pageOrderWire,
    preferredRenderingQuality,
    showsProgressPanel,
    showsPrintPanel,
    canSpawnSeparateThread,
    isCopyingOperation,
    currentPage,
    firstPage,
    lastPage,
    attributesWire,
  ]);

  @override
  String toString() =>
      'PrintJobInfo(stateWire: ${stateWire}, copies: ${copies}, numberOfPages: ${numberOfPages}, creationTime: ${creationTime}, label: ${label}, printerWire: ${printerWire}, pageOrderWire: ${pageOrderWire}, preferredRenderingQuality: ${preferredRenderingQuality}, showsProgressPanel: ${showsProgressPanel}, showsPrintPanel: ${showsPrintPanel}, canSpawnSeparateThread: ${canSpawnSeparateThread}, isCopyingOperation: ${isCopyingOperation}, currentPage: ${currentPage}, firstPage: ${firstPage}, lastPage: ${lastPage}, attributesWire: ${attributesWire})';

  PrintJobState? get state => _stateFromJson(stateWire);

  Printer? get printer => _printerFromJson(printerWire);

  PrintJobPageOrder? get pageOrder => _pageOrderFromJson(pageOrderWire);

  PrintJobAttributes? get attributes => _attributesFromJson(attributesWire);

  static ZorphyBoundaryResult<PrintJobInfo> fromWire(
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
      return BoundaryErr<PrintJobInfo>(
        targetType: 'PrintJobInfo',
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
          'state',
          'copies',
          'numberOfPages',
          'creationTime',
          'label',
          'printer',
          'pageOrder',
          'preferredRenderingQuality',
          'showsProgressPanel',
          'showsPrintPanel',
          'canSpawnSeparateThread',
          'isCopyingOperation',
          'currentPage',
          'firstPage',
          'lastPage',
          'attributes',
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
    final Object? raw_stateWire = rawMap['state'];
    Object? _stateWire;
    if (raw_stateWire != null) {
      _stateWire = _boundaryAs<Object>(
        raw_stateWire,
        stateWirePointer,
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
    final Object? raw_creationTime = rawMap['creationTime'];
    int? _creationTime;
    if (raw_creationTime != null) {
      _creationTime = _boundaryAs<int>(
        raw_creationTime,
        creationTimePointer,
        violations,
      );
    }
    final Object? raw_label = rawMap['label'];
    String? _label;
    if (raw_label != null) {
      _label = _boundaryAs<String>(raw_label, labelPointer, violations);
    }
    final Object? raw_printerWire = rawMap['printer'];
    Object? _printerWire;
    if (raw_printerWire != null) {
      _printerWire = _boundaryAs<Object>(
        raw_printerWire,
        printerWirePointer,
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
    final Object? raw_preferredRenderingQuality =
        rawMap['preferredRenderingQuality'];
    PrintJobRenderingQuality? _preferredRenderingQuality;
    if (raw_preferredRenderingQuality != null) {
      _preferredRenderingQuality =
          ZorphyPatchWire.enumByName<PrintJobRenderingQuality>(
            PrintJobRenderingQuality.values,
            raw_preferredRenderingQuality,
            preferredRenderingQualityPointer,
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
    final Object? raw_showsPrintPanel = rawMap['showsPrintPanel'];
    bool? _showsPrintPanel;
    if (raw_showsPrintPanel != null) {
      _showsPrintPanel = _boundaryAs<bool>(
        raw_showsPrintPanel,
        showsPrintPanelPointer,
        violations,
      );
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
    final Object? raw_isCopyingOperation = rawMap['isCopyingOperation'];
    bool? _isCopyingOperation;
    if (raw_isCopyingOperation != null) {
      _isCopyingOperation = _boundaryAs<bool>(
        raw_isCopyingOperation,
        isCopyingOperationPointer,
        violations,
      );
    }
    final Object? raw_currentPage = rawMap['currentPage'];
    int? _currentPage;
    if (raw_currentPage != null) {
      _currentPage = _boundaryAs<int>(
        raw_currentPage,
        currentPagePointer,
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
    final Object? raw_attributesWire = rawMap['attributes'];
    Object? _attributesWire;
    if (raw_attributesWire != null) {
      _attributesWire = _boundaryAs<Object>(
        raw_attributesWire,
        attributesWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobInfo>(
        targetType: 'PrintJobInfo',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobInfo>(
      PrintJobInfo.fromTrusted(
        stateWire: _stateWire,
        copies: _copies,
        numberOfPages: _numberOfPages,
        creationTime: _creationTime,
        label: _label,
        printerWire: _printerWire,
        pageOrderWire: _pageOrderWire,
        preferredRenderingQuality: _preferredRenderingQuality,
        showsProgressPanel: _showsProgressPanel,
        showsPrintPanel: _showsPrintPanel,
        canSpawnSeparateThread: _canSpawnSeparateThread,
        isCopyingOperation: _isCopyingOperation,
        currentPage: _currentPage,
        firstPage: _firstPage,
        lastPage: _lastPage,
        attributesWire: _attributesWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJobInfo',
      );
    }
    final map = <String, Object?>{};
    final _stateWire = this.stateWire;
    if (_stateWire != null) {
      map['state'] = _stateWire;
    }
    final _copies = this.copies;
    if (_copies != null) {
      map['copies'] = _copies;
    }
    final _numberOfPages = this.numberOfPages;
    if (_numberOfPages != null) {
      map['numberOfPages'] = _numberOfPages;
    }
    final _creationTime = this.creationTime;
    if (_creationTime != null) {
      map['creationTime'] = _creationTime;
    }
    final _label = this.label;
    if (_label != null) {
      map['label'] = _label;
    }
    final _printerWire = this.printerWire;
    if (_printerWire != null) {
      map['printer'] = _printerWire;
    }
    final _pageOrderWire = this.pageOrderWire;
    if (_pageOrderWire != null) {
      map['pageOrder'] = _pageOrderWire;
    }
    final _preferredRenderingQuality = this.preferredRenderingQuality;
    if (_preferredRenderingQuality != null) {
      map['preferredRenderingQuality'] = _preferredRenderingQuality.name;
    }
    final _showsProgressPanel = this.showsProgressPanel;
    if (_showsProgressPanel != null) {
      map['showsProgressPanel'] = _showsProgressPanel;
    }
    final _showsPrintPanel = this.showsPrintPanel;
    if (_showsPrintPanel != null) {
      map['showsPrintPanel'] = _showsPrintPanel;
    }
    final _canSpawnSeparateThread = this.canSpawnSeparateThread;
    if (_canSpawnSeparateThread != null) {
      map['canSpawnSeparateThread'] = _canSpawnSeparateThread;
    }
    final _isCopyingOperation = this.isCopyingOperation;
    if (_isCopyingOperation != null) {
      map['isCopyingOperation'] = _isCopyingOperation;
    }
    final _currentPage = this.currentPage;
    if (_currentPage != null) {
      map['currentPage'] = _currentPage;
    }
    final _firstPage = this.firstPage;
    if (_firstPage != null) {
      map['firstPage'] = _firstPage;
    }
    final _lastPage = this.lastPage;
    if (_lastPage != null) {
      map['lastPage'] = _lastPage;
    }
    final _attributesWire = this.attributesWire;
    if (_attributesWire != null) {
      map['attributes'] = _attributesWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<PrintJobInfo> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobInfo.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobInfo].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobInfo, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      stateWirePointer => ZorphyLens<PrintJobInfo, Object?>(
        path: stateWirePointer,
        get: (root) => root.stateWire,
        set: (root, value) => root.copyWith(stateWire: value as Object?),
      ),
      copiesPointer => ZorphyLens<PrintJobInfo, Object?>(
        path: copiesPointer,
        get: (root) => root.copies,
        set: (root, value) => root.copyWith(copies: value as int?),
      ),
      numberOfPagesPointer => ZorphyLens<PrintJobInfo, Object?>(
        path: numberOfPagesPointer,
        get: (root) => root.numberOfPages,
        set: (root, value) => root.copyWith(numberOfPages: value as int?),
      ),
      creationTimePointer => ZorphyLens<PrintJobInfo, Object?>(
        path: creationTimePointer,
        get: (root) => root.creationTime,
        set: (root, value) => root.copyWith(creationTime: value as int?),
      ),
      labelPointer => ZorphyLens<PrintJobInfo, Object?>(
        path: labelPointer,
        get: (root) => root.label,
        set: (root, value) => root.copyWith(label: value as String?),
      ),
      printerWirePointer => ZorphyLens<PrintJobInfo, Object?>(
        path: printerWirePointer,
        get: (root) => root.printerWire,
        set: (root, value) => root.copyWith(printerWire: value as Object?),
      ),
      pageOrderWirePointer => ZorphyLens<PrintJobInfo, Object?>(
        path: pageOrderWirePointer,
        get: (root) => root.pageOrderWire,
        set: (root, value) => root.copyWith(pageOrderWire: value as Object?),
      ),
      preferredRenderingQualityPointer => ZorphyLens<PrintJobInfo, Object?>(
        path: preferredRenderingQualityPointer,
        get: (root) => root.preferredRenderingQuality,
        set: (root, value) => root.copyWith(
          preferredRenderingQuality: value as PrintJobRenderingQuality?,
        ),
      ),
      showsProgressPanelPointer => ZorphyLens<PrintJobInfo, Object?>(
        path: showsProgressPanelPointer,
        get: (root) => root.showsProgressPanel,
        set: (root, value) => root.copyWith(showsProgressPanel: value as bool?),
      ),
      showsPrintPanelPointer => ZorphyLens<PrintJobInfo, Object?>(
        path: showsPrintPanelPointer,
        get: (root) => root.showsPrintPanel,
        set: (root, value) => root.copyWith(showsPrintPanel: value as bool?),
      ),
      canSpawnSeparateThreadPointer => ZorphyLens<PrintJobInfo, Object?>(
        path: canSpawnSeparateThreadPointer,
        get: (root) => root.canSpawnSeparateThread,
        set: (root, value) =>
            root.copyWith(canSpawnSeparateThread: value as bool?),
      ),
      isCopyingOperationPointer => ZorphyLens<PrintJobInfo, Object?>(
        path: isCopyingOperationPointer,
        get: (root) => root.isCopyingOperation,
        set: (root, value) => root.copyWith(isCopyingOperation: value as bool?),
      ),
      currentPagePointer => ZorphyLens<PrintJobInfo, Object?>(
        path: currentPagePointer,
        get: (root) => root.currentPage,
        set: (root, value) => root.copyWith(currentPage: value as int?),
      ),
      firstPagePointer => ZorphyLens<PrintJobInfo, Object?>(
        path: firstPagePointer,
        get: (root) => root.firstPage,
        set: (root, value) => root.copyWith(firstPage: value as int?),
      ),
      lastPagePointer => ZorphyLens<PrintJobInfo, Object?>(
        path: lastPagePointer,
        get: (root) => root.lastPage,
        set: (root, value) => root.copyWith(lastPage: value as int?),
      ),
      attributesWirePointer => ZorphyLens<PrintJobInfo, Object?>(
        path: attributesWirePointer,
        get: (root) => root.attributesWire,
        set: (root, value) => root.copyWith(attributesWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class PrintJobInfoCopyWith {
  PrintJobInfo call({
    Object? stateWire,
    int? copies,
    int? numberOfPages,
    int? creationTime,
    String? label,
    Object? printerWire,
    Object? pageOrderWire,
    PrintJobRenderingQuality? preferredRenderingQuality,
    bool? showsProgressPanel,
    bool? showsPrintPanel,
    bool? canSpawnSeparateThread,
    bool? isCopyingOperation,
    int? currentPage,
    int? firstPage,
    int? lastPage,
    Object? attributesWire,
  });
}

final class _PrintJobInfoCopyWith implements PrintJobInfoCopyWith {
  const _PrintJobInfoCopyWith(this._value);

  final PrintJobInfo _value;

  @override
  PrintJobInfo call({
    Object? stateWire = _sentinel,
    Object? copies = _sentinel,
    Object? numberOfPages = _sentinel,
    Object? creationTime = _sentinel,
    Object? label = _sentinel,
    Object? printerWire = _sentinel,
    Object? pageOrderWire = _sentinel,
    Object? preferredRenderingQuality = _sentinel,
    Object? showsProgressPanel = _sentinel,
    Object? showsPrintPanel = _sentinel,
    Object? canSpawnSeparateThread = _sentinel,
    Object? isCopyingOperation = _sentinel,
    Object? currentPage = _sentinel,
    Object? firstPage = _sentinel,
    Object? lastPage = _sentinel,
    Object? attributesWire = _sentinel,
  }) {
    _value;
    return PrintJobInfo.fromTrusted(
      stateWire: _zorphyCopyWithIdentical(stateWire, _sentinel)
          ? _value.stateWire
          : stateWire as Object?,
      copies: _zorphyCopyWithIdentical(copies, _sentinel)
          ? _value.copies
          : copies as int?,
      numberOfPages: _zorphyCopyWithIdentical(numberOfPages, _sentinel)
          ? _value.numberOfPages
          : numberOfPages as int?,
      creationTime: _zorphyCopyWithIdentical(creationTime, _sentinel)
          ? _value.creationTime
          : creationTime as int?,
      label: _zorphyCopyWithIdentical(label, _sentinel)
          ? _value.label
          : label as String?,
      printerWire: _zorphyCopyWithIdentical(printerWire, _sentinel)
          ? _value.printerWire
          : printerWire as Object?,
      pageOrderWire: _zorphyCopyWithIdentical(pageOrderWire, _sentinel)
          ? _value.pageOrderWire
          : pageOrderWire as Object?,
      preferredRenderingQuality:
          _zorphyCopyWithIdentical(preferredRenderingQuality, _sentinel)
          ? _value.preferredRenderingQuality
          : preferredRenderingQuality as PrintJobRenderingQuality?,
      showsProgressPanel:
          _zorphyCopyWithIdentical(showsProgressPanel, _sentinel)
          ? _value.showsProgressPanel
          : showsProgressPanel as bool?,
      showsPrintPanel: _zorphyCopyWithIdentical(showsPrintPanel, _sentinel)
          ? _value.showsPrintPanel
          : showsPrintPanel as bool?,
      canSpawnSeparateThread:
          _zorphyCopyWithIdentical(canSpawnSeparateThread, _sentinel)
          ? _value.canSpawnSeparateThread
          : canSpawnSeparateThread as bool?,
      isCopyingOperation:
          _zorphyCopyWithIdentical(isCopyingOperation, _sentinel)
          ? _value.isCopyingOperation
          : isCopyingOperation as bool?,
      currentPage: _zorphyCopyWithIdentical(currentPage, _sentinel)
          ? _value.currentPage
          : currentPage as int?,
      firstPage: _zorphyCopyWithIdentical(firstPage, _sentinel)
          ? _value.firstPage
          : firstPage as int?,
      lastPage: _zorphyCopyWithIdentical(lastPage, _sentinel)
          ? _value.lastPage
          : lastPage as int?,
      attributesWire: _zorphyCopyWithIdentical(attributesWire, _sentinel)
          ? _value.attributesWire
          : attributesWire as Object?,
    );
  }
}

class PrintJobInfoMockData {
  PrintJobInfoMockData._();

  static PrintJobInfo single({int seed = 0, int depth = 0}) {
    return PrintJobInfo.fromTrusted(
      copies: seed % 97 + 523,
      numberOfPages: seed % 97 + 36,
      creationTime: seed % 97 + 412,
      label: 'label-${seed}',
      preferredRenderingQuality: PrintJobRenderingQuality
          .values[seed % PrintJobRenderingQuality.values.length],
      showsProgressPanel: (seed + 673) % 2 == 0,
      showsPrintPanel: (seed + 245) % 2 == 0,
      canSpawnSeparateThread: seed.isEven,
      isCopyingOperation: seed.isEven,
      currentPage: seed % 97 + 352,
      firstPage: seed % 97 + 863,
      lastPage: seed % 97 + 637,
    );
  }

  static PrintJobInfo? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobInfo> list({int count = 10}) {
    return List<PrintJobInfo>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [PrintJobInfo] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintJobInfo.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintJobInfoLenses {
  const PrintJobInfoLenses();

  ZorphyLens<PrintJobInfo, Object?> get stateWire =>
      const ZorphyLens<PrintJobInfo, Object?>(
        path: PrintJobInfo.stateWirePointer,
        get: _getStateWire,
        set: _setStateWire,
      );

  static Object? _getStateWire(PrintJobInfo root) => root.stateWire;

  static PrintJobInfo _setStateWire(PrintJobInfo root, Object? value) =>
      root.copyWith(stateWire: value);

  ZorphyLens<PrintJobInfo, int?> get copies =>
      const ZorphyLens<PrintJobInfo, int?>(
        path: PrintJobInfo.copiesPointer,
        get: _getCopies,
        set: _setCopies,
      );

  static int? _getCopies(PrintJobInfo root) => root.copies;

  static PrintJobInfo _setCopies(PrintJobInfo root, int? value) =>
      root.copyWith(copies: value);

  ZorphyLens<PrintJobInfo, int?> get numberOfPages =>
      const ZorphyLens<PrintJobInfo, int?>(
        path: PrintJobInfo.numberOfPagesPointer,
        get: _getNumberOfPages,
        set: _setNumberOfPages,
      );

  static int? _getNumberOfPages(PrintJobInfo root) => root.numberOfPages;

  static PrintJobInfo _setNumberOfPages(PrintJobInfo root, int? value) =>
      root.copyWith(numberOfPages: value);

  ZorphyLens<PrintJobInfo, int?> get creationTime =>
      const ZorphyLens<PrintJobInfo, int?>(
        path: PrintJobInfo.creationTimePointer,
        get: _getCreationTime,
        set: _setCreationTime,
      );

  static int? _getCreationTime(PrintJobInfo root) => root.creationTime;

  static PrintJobInfo _setCreationTime(PrintJobInfo root, int? value) =>
      root.copyWith(creationTime: value);

  ZorphyLens<PrintJobInfo, String?> get label =>
      const ZorphyLens<PrintJobInfo, String?>(
        path: PrintJobInfo.labelPointer,
        get: _getLabel,
        set: _setLabel,
      );

  static String? _getLabel(PrintJobInfo root) => root.label;

  static PrintJobInfo _setLabel(PrintJobInfo root, String? value) =>
      root.copyWith(label: value);

  ZorphyLens<PrintJobInfo, Object?> get printerWire =>
      const ZorphyLens<PrintJobInfo, Object?>(
        path: PrintJobInfo.printerWirePointer,
        get: _getPrinterWire,
        set: _setPrinterWire,
      );

  static Object? _getPrinterWire(PrintJobInfo root) => root.printerWire;

  static PrintJobInfo _setPrinterWire(PrintJobInfo root, Object? value) =>
      root.copyWith(printerWire: value);

  ZorphyLens<PrintJobInfo, Object?> get pageOrderWire =>
      const ZorphyLens<PrintJobInfo, Object?>(
        path: PrintJobInfo.pageOrderWirePointer,
        get: _getPageOrderWire,
        set: _setPageOrderWire,
      );

  static Object? _getPageOrderWire(PrintJobInfo root) => root.pageOrderWire;

  static PrintJobInfo _setPageOrderWire(PrintJobInfo root, Object? value) =>
      root.copyWith(pageOrderWire: value);

  ZorphyLens<PrintJobInfo, PrintJobRenderingQuality?>
  get preferredRenderingQuality =>
      const ZorphyLens<PrintJobInfo, PrintJobRenderingQuality?>(
        path: PrintJobInfo.preferredRenderingQualityPointer,
        get: _getPreferredRenderingQuality,
        set: _setPreferredRenderingQuality,
      );

  static PrintJobRenderingQuality? _getPreferredRenderingQuality(
    PrintJobInfo root,
  ) => root.preferredRenderingQuality;

  static PrintJobInfo _setPreferredRenderingQuality(
    PrintJobInfo root,
    PrintJobRenderingQuality? value,
  ) => root.copyWith(preferredRenderingQuality: value);

  ZorphyLens<PrintJobInfo, bool?> get showsProgressPanel =>
      const ZorphyLens<PrintJobInfo, bool?>(
        path: PrintJobInfo.showsProgressPanelPointer,
        get: _getShowsProgressPanel,
        set: _setShowsProgressPanel,
      );

  static bool? _getShowsProgressPanel(PrintJobInfo root) =>
      root.showsProgressPanel;

  static PrintJobInfo _setShowsProgressPanel(PrintJobInfo root, bool? value) =>
      root.copyWith(showsProgressPanel: value);

  ZorphyLens<PrintJobInfo, bool?> get showsPrintPanel =>
      const ZorphyLens<PrintJobInfo, bool?>(
        path: PrintJobInfo.showsPrintPanelPointer,
        get: _getShowsPrintPanel,
        set: _setShowsPrintPanel,
      );

  static bool? _getShowsPrintPanel(PrintJobInfo root) => root.showsPrintPanel;

  static PrintJobInfo _setShowsPrintPanel(PrintJobInfo root, bool? value) =>
      root.copyWith(showsPrintPanel: value);

  ZorphyLens<PrintJobInfo, bool?> get canSpawnSeparateThread =>
      const ZorphyLens<PrintJobInfo, bool?>(
        path: PrintJobInfo.canSpawnSeparateThreadPointer,
        get: _getCanSpawnSeparateThread,
        set: _setCanSpawnSeparateThread,
      );

  static bool? _getCanSpawnSeparateThread(PrintJobInfo root) =>
      root.canSpawnSeparateThread;

  static PrintJobInfo _setCanSpawnSeparateThread(
    PrintJobInfo root,
    bool? value,
  ) => root.copyWith(canSpawnSeparateThread: value);

  ZorphyLens<PrintJobInfo, bool?> get isCopyingOperation =>
      const ZorphyLens<PrintJobInfo, bool?>(
        path: PrintJobInfo.isCopyingOperationPointer,
        get: _getIsCopyingOperation,
        set: _setIsCopyingOperation,
      );

  static bool? _getIsCopyingOperation(PrintJobInfo root) =>
      root.isCopyingOperation;

  static PrintJobInfo _setIsCopyingOperation(PrintJobInfo root, bool? value) =>
      root.copyWith(isCopyingOperation: value);

  ZorphyLens<PrintJobInfo, int?> get currentPage =>
      const ZorphyLens<PrintJobInfo, int?>(
        path: PrintJobInfo.currentPagePointer,
        get: _getCurrentPage,
        set: _setCurrentPage,
      );

  static int? _getCurrentPage(PrintJobInfo root) => root.currentPage;

  static PrintJobInfo _setCurrentPage(PrintJobInfo root, int? value) =>
      root.copyWith(currentPage: value);

  ZorphyLens<PrintJobInfo, int?> get firstPage =>
      const ZorphyLens<PrintJobInfo, int?>(
        path: PrintJobInfo.firstPagePointer,
        get: _getFirstPage,
        set: _setFirstPage,
      );

  static int? _getFirstPage(PrintJobInfo root) => root.firstPage;

  static PrintJobInfo _setFirstPage(PrintJobInfo root, int? value) =>
      root.copyWith(firstPage: value);

  ZorphyLens<PrintJobInfo, int?> get lastPage =>
      const ZorphyLens<PrintJobInfo, int?>(
        path: PrintJobInfo.lastPagePointer,
        get: _getLastPage,
        set: _setLastPage,
      );

  static int? _getLastPage(PrintJobInfo root) => root.lastPage;

  static PrintJobInfo _setLastPage(PrintJobInfo root, int? value) =>
      root.copyWith(lastPage: value);

  ZorphyLens<PrintJobInfo, Object?> get attributesWire =>
      const ZorphyLens<PrintJobInfo, Object?>(
        path: PrintJobInfo.attributesWirePointer,
        get: _getAttributesWire,
        set: _setAttributesWire,
      );

  static Object? _getAttributesWire(PrintJobInfo root) => root.attributesWire;

  static PrintJobInfo _setAttributesWire(PrintJobInfo root, Object? value) =>
      root.copyWith(attributesWire: value);
}

/// Typed field descriptors over [PrintJobInfo] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrintJobInfoFields.all`.
abstract final class PrintJobInfoFields {
  static const ZorphyField<PrintJobInfo, Object?> stateWire =
      ZorphyField<PrintJobInfo, Object?>(
        name: 'stateWire',
        jsonKey: 'state',
        pointer: PrintJobInfo.stateWirePointer,
        wireName: 'state',
        get: _getStateWire,
        set: _setStateWire,
      );

  static const ZorphyField<PrintJobInfo, int?> copies =
      ZorphyField<PrintJobInfo, int?>(
        name: 'copies',
        jsonKey: 'copies',
        pointer: PrintJobInfo.copiesPointer,
        get: _getCopies,
        set: _setCopies,
      );

  static const ZorphyField<PrintJobInfo, int?> numberOfPages =
      ZorphyField<PrintJobInfo, int?>(
        name: 'numberOfPages',
        jsonKey: 'numberOfPages',
        pointer: PrintJobInfo.numberOfPagesPointer,
        get: _getNumberOfPages,
        set: _setNumberOfPages,
      );

  static const ZorphyField<PrintJobInfo, int?> creationTime =
      ZorphyField<PrintJobInfo, int?>(
        name: 'creationTime',
        jsonKey: 'creationTime',
        pointer: PrintJobInfo.creationTimePointer,
        get: _getCreationTime,
        set: _setCreationTime,
      );

  static const ZorphyField<PrintJobInfo, String?> label =
      ZorphyField<PrintJobInfo, String?>(
        name: 'label',
        jsonKey: 'label',
        pointer: PrintJobInfo.labelPointer,
        get: _getLabel,
        set: _setLabel,
      );

  static const ZorphyField<PrintJobInfo, Object?> printerWire =
      ZorphyField<PrintJobInfo, Object?>(
        name: 'printerWire',
        jsonKey: 'printer',
        pointer: PrintJobInfo.printerWirePointer,
        wireName: 'printer',
        get: _getPrinterWire,
        set: _setPrinterWire,
      );

  static const ZorphyField<PrintJobInfo, Object?> pageOrderWire =
      ZorphyField<PrintJobInfo, Object?>(
        name: 'pageOrderWire',
        jsonKey: 'pageOrder',
        pointer: PrintJobInfo.pageOrderWirePointer,
        wireName: 'pageOrder',
        get: _getPageOrderWire,
        set: _setPageOrderWire,
      );

  static const ZorphyField<PrintJobInfo, PrintJobRenderingQuality?>
  preferredRenderingQuality =
      ZorphyField<PrintJobInfo, PrintJobRenderingQuality?>(
        name: 'preferredRenderingQuality',
        jsonKey: 'preferredRenderingQuality',
        pointer: PrintJobInfo.preferredRenderingQualityPointer,
        get: _getPreferredRenderingQuality,
        set: _setPreferredRenderingQuality,
      );

  static const ZorphyField<PrintJobInfo, bool?> showsProgressPanel =
      ZorphyField<PrintJobInfo, bool?>(
        name: 'showsProgressPanel',
        jsonKey: 'showsProgressPanel',
        pointer: PrintJobInfo.showsProgressPanelPointer,
        get: _getShowsProgressPanel,
        set: _setShowsProgressPanel,
      );

  static const ZorphyField<PrintJobInfo, bool?> showsPrintPanel =
      ZorphyField<PrintJobInfo, bool?>(
        name: 'showsPrintPanel',
        jsonKey: 'showsPrintPanel',
        pointer: PrintJobInfo.showsPrintPanelPointer,
        get: _getShowsPrintPanel,
        set: _setShowsPrintPanel,
      );

  static const ZorphyField<PrintJobInfo, bool?> canSpawnSeparateThread =
      ZorphyField<PrintJobInfo, bool?>(
        name: 'canSpawnSeparateThread',
        jsonKey: 'canSpawnSeparateThread',
        pointer: PrintJobInfo.canSpawnSeparateThreadPointer,
        get: _getCanSpawnSeparateThread,
        set: _setCanSpawnSeparateThread,
      );

  static const ZorphyField<PrintJobInfo, bool?> isCopyingOperation =
      ZorphyField<PrintJobInfo, bool?>(
        name: 'isCopyingOperation',
        jsonKey: 'isCopyingOperation',
        pointer: PrintJobInfo.isCopyingOperationPointer,
        get: _getIsCopyingOperation,
        set: _setIsCopyingOperation,
      );

  static const ZorphyField<PrintJobInfo, int?> currentPage =
      ZorphyField<PrintJobInfo, int?>(
        name: 'currentPage',
        jsonKey: 'currentPage',
        pointer: PrintJobInfo.currentPagePointer,
        get: _getCurrentPage,
        set: _setCurrentPage,
      );

  static const ZorphyField<PrintJobInfo, int?> firstPage =
      ZorphyField<PrintJobInfo, int?>(
        name: 'firstPage',
        jsonKey: 'firstPage',
        pointer: PrintJobInfo.firstPagePointer,
        get: _getFirstPage,
        set: _setFirstPage,
      );

  static const ZorphyField<PrintJobInfo, int?> lastPage =
      ZorphyField<PrintJobInfo, int?>(
        name: 'lastPage',
        jsonKey: 'lastPage',
        pointer: PrintJobInfo.lastPagePointer,
        get: _getLastPage,
        set: _setLastPage,
      );

  static const ZorphyField<PrintJobInfo, Object?> attributesWire =
      ZorphyField<PrintJobInfo, Object?>(
        name: 'attributesWire',
        jsonKey: 'attributes',
        pointer: PrintJobInfo.attributesWirePointer,
        wireName: 'attributes',
        get: _getAttributesWire,
        set: _setAttributesWire,
      );

  static final List<ZorphyField<PrintJobInfo, Object?>> all = List.unmodifiable(
    [
      stateWire.asObject,
      copies.asObject,
      numberOfPages.asObject,
      creationTime.asObject,
      label.asObject,
      printerWire.asObject,
      pageOrderWire.asObject,
      preferredRenderingQuality.asObject,
      showsProgressPanel.asObject,
      showsPrintPanel.asObject,
      canSpawnSeparateThread.asObject,
      isCopyingOperation.asObject,
      currentPage.asObject,
      firstPage.asObject,
      lastPage.asObject,
      attributesWire.asObject,
    ],
  );

  static Object? _getStateWire(PrintJobInfo root) => root.stateWire;

  static PrintJobInfo _setStateWire(PrintJobInfo root, Object? value) =>
      root.copyWith(stateWire: value);

  static int? _getCopies(PrintJobInfo root) => root.copies;

  static PrintJobInfo _setCopies(PrintJobInfo root, int? value) =>
      root.copyWith(copies: value);

  static int? _getNumberOfPages(PrintJobInfo root) => root.numberOfPages;

  static PrintJobInfo _setNumberOfPages(PrintJobInfo root, int? value) =>
      root.copyWith(numberOfPages: value);

  static int? _getCreationTime(PrintJobInfo root) => root.creationTime;

  static PrintJobInfo _setCreationTime(PrintJobInfo root, int? value) =>
      root.copyWith(creationTime: value);

  static String? _getLabel(PrintJobInfo root) => root.label;

  static PrintJobInfo _setLabel(PrintJobInfo root, String? value) =>
      root.copyWith(label: value);

  static Object? _getPrinterWire(PrintJobInfo root) => root.printerWire;

  static PrintJobInfo _setPrinterWire(PrintJobInfo root, Object? value) =>
      root.copyWith(printerWire: value);

  static Object? _getPageOrderWire(PrintJobInfo root) => root.pageOrderWire;

  static PrintJobInfo _setPageOrderWire(PrintJobInfo root, Object? value) =>
      root.copyWith(pageOrderWire: value);

  static PrintJobRenderingQuality? _getPreferredRenderingQuality(
    PrintJobInfo root,
  ) => root.preferredRenderingQuality;

  static PrintJobInfo _setPreferredRenderingQuality(
    PrintJobInfo root,
    PrintJobRenderingQuality? value,
  ) => root.copyWith(preferredRenderingQuality: value);

  static bool? _getShowsProgressPanel(PrintJobInfo root) =>
      root.showsProgressPanel;

  static PrintJobInfo _setShowsProgressPanel(PrintJobInfo root, bool? value) =>
      root.copyWith(showsProgressPanel: value);

  static bool? _getShowsPrintPanel(PrintJobInfo root) => root.showsPrintPanel;

  static PrintJobInfo _setShowsPrintPanel(PrintJobInfo root, bool? value) =>
      root.copyWith(showsPrintPanel: value);

  static bool? _getCanSpawnSeparateThread(PrintJobInfo root) =>
      root.canSpawnSeparateThread;

  static PrintJobInfo _setCanSpawnSeparateThread(
    PrintJobInfo root,
    bool? value,
  ) => root.copyWith(canSpawnSeparateThread: value);

  static bool? _getIsCopyingOperation(PrintJobInfo root) =>
      root.isCopyingOperation;

  static PrintJobInfo _setIsCopyingOperation(PrintJobInfo root, bool? value) =>
      root.copyWith(isCopyingOperation: value);

  static int? _getCurrentPage(PrintJobInfo root) => root.currentPage;

  static PrintJobInfo _setCurrentPage(PrintJobInfo root, int? value) =>
      root.copyWith(currentPage: value);

  static int? _getFirstPage(PrintJobInfo root) => root.firstPage;

  static PrintJobInfo _setFirstPage(PrintJobInfo root, int? value) =>
      root.copyWith(firstPage: value);

  static int? _getLastPage(PrintJobInfo root) => root.lastPage;

  static PrintJobInfo _setLastPage(PrintJobInfo root, int? value) =>
      root.copyWith(lastPage: value);

  static Object? _getAttributesWire(PrintJobInfo root) => root.attributesWire;

  static PrintJobInfo _setAttributesWire(PrintJobInfo root, Object? value) =>
      root.copyWith(attributesWire: value);
}
