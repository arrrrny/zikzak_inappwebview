// dart format width=80
part of 'create_window_action.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class CreateWindowAction
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$CreateWindowActionRich {
  const CreateWindowAction.fromTrusted({
    required this.windowId,
    this.isDialog,
    this.windowFeaturesWire,
    this.requestWire,
    required this.isForMainFrame,
    this.hasGesture,
    this.isRedirect,
    this.navigationTypeWire,
    this.sourceFrameWire,
    this.targetFrameWire,
  });

  final int windowId;

  final bool? isDialog;

  final Object? windowFeaturesWire;

  final Object? requestWire;

  final bool isForMainFrame;

  final bool? hasGesture;

  final bool? isRedirect;

  final Object? navigationTypeWire;

  final Object? sourceFrameWire;

  final Object? targetFrameWire;

  static const CreateWindowActionLenses lenses = CreateWindowActionLenses();

  static const String windowIdPointer = '/windowId';

  static const String isDialogPointer = '/isDialog';

  static const String windowFeaturesWirePointer = '/windowFeatures';

  static const String requestWirePointer = '/request';

  static const String isForMainFramePointer = '/isForMainFrame';

  static const String hasGesturePointer = '/hasGesture';

  static const String isRedirectPointer = '/isRedirect';

  static const String navigationTypeWirePointer = '/navigationType';

  static const String sourceFrameWirePointer = '/sourceFrame';

  static const String targetFrameWirePointer = '/targetFrame';

  CreateWindowActionCopyWith get copyWith => _CreateWindowActionCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CreateWindowAction &&
        this.windowId == other.windowId &&
        this.isDialog == other.isDialog &&
        this.windowFeaturesWire == other.windowFeaturesWire &&
        this.requestWire == other.requestWire &&
        this.isForMainFrame == other.isForMainFrame &&
        this.hasGesture == other.hasGesture &&
        this.isRedirect == other.isRedirect &&
        this.navigationTypeWire == other.navigationTypeWire &&
        this.sourceFrameWire == other.sourceFrameWire &&
        this.targetFrameWire == other.targetFrameWire;
  }

  @override
  int get hashCode => Object.hashAll([
    windowId,
    isDialog,
    windowFeaturesWire,
    requestWire,
    isForMainFrame,
    hasGesture,
    isRedirect,
    navigationTypeWire,
    sourceFrameWire,
    targetFrameWire,
  ]);

  @override
  String toString() =>
      'CreateWindowAction(windowId: ${windowId}, isDialog: ${isDialog}, windowFeaturesWire: ${windowFeaturesWire}, requestWire: ${requestWire}, isForMainFrame: ${isForMainFrame}, hasGesture: ${hasGesture}, isRedirect: ${isRedirect}, navigationTypeWire: ${navigationTypeWire}, sourceFrameWire: ${sourceFrameWire}, targetFrameWire: ${targetFrameWire})';

  WindowFeatures? get windowFeatures =>
      _windowFeaturesFromJson(windowFeaturesWire);

  URLRequest get request => _requestFromJson(requestWire);

  NavigationType? get navigationType =>
      _navigationTypeFromJson(navigationTypeWire);

  FrameInfo? get sourceFrame => _sourceFrameFromJson(sourceFrameWire);

  FrameInfo? get targetFrame => _targetFrameFromJson(targetFrameWire);

  static ZorphyBoundaryResult<CreateWindowAction> fromWire(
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
      return BoundaryErr<CreateWindowAction>(
        targetType: 'CreateWindowAction',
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
          'windowId',
          'isDialog',
          'windowFeatures',
          'request',
          'isForMainFrame',
          'hasGesture',
          'isRedirect',
          'navigationType',
          'sourceFrame',
          'targetFrame',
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
    final Object? raw_windowId = rawMap['windowId'];
    final int? _windowId = _boundaryAs<int>(
      raw_windowId,
      windowIdPointer,
      violations,
    );
    final Object? raw_isDialog = rawMap['isDialog'];
    bool? _isDialog;
    if (raw_isDialog != null) {
      _isDialog = _boundaryAs<bool>(raw_isDialog, isDialogPointer, violations);
    }
    final Object? raw_windowFeaturesWire = rawMap['windowFeatures'];
    Object? _windowFeaturesWire;
    if (raw_windowFeaturesWire != null) {
      _windowFeaturesWire = _boundaryAs<Object>(
        raw_windowFeaturesWire,
        windowFeaturesWirePointer,
        violations,
      );
    }
    final Object? raw_requestWire = rawMap['request'];
    Object? _requestWire;
    if (raw_requestWire != null) {
      _requestWire = _boundaryAs<Object>(
        raw_requestWire,
        requestWirePointer,
        violations,
      );
    }
    final Object? raw_isForMainFrame = rawMap['isForMainFrame'];
    final bool? _isForMainFrame = _boundaryAs<bool>(
      raw_isForMainFrame,
      isForMainFramePointer,
      violations,
    );
    final Object? raw_hasGesture = rawMap['hasGesture'];
    bool? _hasGesture;
    if (raw_hasGesture != null) {
      _hasGesture = _boundaryAs<bool>(
        raw_hasGesture,
        hasGesturePointer,
        violations,
      );
    }
    final Object? raw_isRedirect = rawMap['isRedirect'];
    bool? _isRedirect;
    if (raw_isRedirect != null) {
      _isRedirect = _boundaryAs<bool>(
        raw_isRedirect,
        isRedirectPointer,
        violations,
      );
    }
    final Object? raw_navigationTypeWire = rawMap['navigationType'];
    Object? _navigationTypeWire;
    if (raw_navigationTypeWire != null) {
      _navigationTypeWire = _boundaryAs<Object>(
        raw_navigationTypeWire,
        navigationTypeWirePointer,
        violations,
      );
    }
    final Object? raw_sourceFrameWire = rawMap['sourceFrame'];
    Object? _sourceFrameWire;
    if (raw_sourceFrameWire != null) {
      _sourceFrameWire = _boundaryAs<Object>(
        raw_sourceFrameWire,
        sourceFrameWirePointer,
        violations,
      );
    }
    final Object? raw_targetFrameWire = rawMap['targetFrame'];
    Object? _targetFrameWire;
    if (raw_targetFrameWire != null) {
      _targetFrameWire = _boundaryAs<Object>(
        raw_targetFrameWire,
        targetFrameWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<CreateWindowAction>(
        targetType: 'CreateWindowAction',
        violations: violations,
      );
    }
    return BoundaryOk<CreateWindowAction>(
      CreateWindowAction.fromTrusted(
        windowId: _windowId!,
        isDialog: _isDialog,
        windowFeaturesWire: _windowFeaturesWire,
        requestWire: _requestWire,
        isForMainFrame: _isForMainFrame!,
        hasGesture: _hasGesture,
        isRedirect: _isRedirect,
        navigationTypeWire: _navigationTypeWire,
        sourceFrameWire: _sourceFrameWire,
        targetFrameWire: _targetFrameWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding CreateWindowAction',
      );
    }
    final map = <String, Object?>{};
    map['windowId'] = this.windowId;
    final _isDialog = this.isDialog;
    if (_isDialog != null) {
      map['isDialog'] = _isDialog;
    }
    final _windowFeaturesWire = this.windowFeaturesWire;
    if (_windowFeaturesWire != null) {
      map['windowFeatures'] = _windowFeaturesWire;
    }
    final _requestWire = this.requestWire;
    if (_requestWire != null) {
      map['request'] = _requestWire;
    }
    map['isForMainFrame'] = this.isForMainFrame;
    final _hasGesture = this.hasGesture;
    if (_hasGesture != null) {
      map['hasGesture'] = _hasGesture;
    }
    final _isRedirect = this.isRedirect;
    if (_isRedirect != null) {
      map['isRedirect'] = _isRedirect;
    }
    final _navigationTypeWire = this.navigationTypeWire;
    if (_navigationTypeWire != null) {
      map['navigationType'] = _navigationTypeWire;
    }
    final _sourceFrameWire = this.sourceFrameWire;
    if (_sourceFrameWire != null) {
      map['sourceFrame'] = _sourceFrameWire;
    }
    final _targetFrameWire = this.targetFrameWire;
    if (_targetFrameWire != null) {
      map['targetFrame'] = _targetFrameWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<CreateWindowAction> fromJson(
    Map<String, dynamic> json,
  ) {
    return CreateWindowAction.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CreateWindowAction].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CreateWindowAction, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      windowIdPointer => ZorphyLens<CreateWindowAction, Object?>(
        path: windowIdPointer,
        get: (root) => root.windowId,
        set: (root, value) => root.copyWith(windowId: value as int),
      ),
      isDialogPointer => ZorphyLens<CreateWindowAction, Object?>(
        path: isDialogPointer,
        get: (root) => root.isDialog,
        set: (root, value) => root.copyWith(isDialog: value as bool?),
      ),
      windowFeaturesWirePointer => ZorphyLens<CreateWindowAction, Object?>(
        path: windowFeaturesWirePointer,
        get: (root) => root.windowFeaturesWire,
        set: (root, value) =>
            root.copyWith(windowFeaturesWire: value as Object?),
      ),
      requestWirePointer => ZorphyLens<CreateWindowAction, Object?>(
        path: requestWirePointer,
        get: (root) => root.requestWire,
        set: (root, value) => root.copyWith(requestWire: value as Object?),
      ),
      isForMainFramePointer => ZorphyLens<CreateWindowAction, Object?>(
        path: isForMainFramePointer,
        get: (root) => root.isForMainFrame,
        set: (root, value) => root.copyWith(isForMainFrame: value as bool),
      ),
      hasGesturePointer => ZorphyLens<CreateWindowAction, Object?>(
        path: hasGesturePointer,
        get: (root) => root.hasGesture,
        set: (root, value) => root.copyWith(hasGesture: value as bool?),
      ),
      isRedirectPointer => ZorphyLens<CreateWindowAction, Object?>(
        path: isRedirectPointer,
        get: (root) => root.isRedirect,
        set: (root, value) => root.copyWith(isRedirect: value as bool?),
      ),
      navigationTypeWirePointer => ZorphyLens<CreateWindowAction, Object?>(
        path: navigationTypeWirePointer,
        get: (root) => root.navigationTypeWire,
        set: (root, value) =>
            root.copyWith(navigationTypeWire: value as Object?),
      ),
      sourceFrameWirePointer => ZorphyLens<CreateWindowAction, Object?>(
        path: sourceFrameWirePointer,
        get: (root) => root.sourceFrameWire,
        set: (root, value) => root.copyWith(sourceFrameWire: value as Object?),
      ),
      targetFrameWirePointer => ZorphyLens<CreateWindowAction, Object?>(
        path: targetFrameWirePointer,
        get: (root) => root.targetFrameWire,
        set: (root, value) => root.copyWith(targetFrameWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class CreateWindowActionCopyWith {
  CreateWindowAction call({
    int? windowId,
    bool? isDialog,
    Object? windowFeaturesWire,
    Object? requestWire,
    bool? isForMainFrame,
    bool? hasGesture,
    bool? isRedirect,
    Object? navigationTypeWire,
    Object? sourceFrameWire,
    Object? targetFrameWire,
  });
}

final class _CreateWindowActionCopyWith implements CreateWindowActionCopyWith {
  const _CreateWindowActionCopyWith(this._value);

  final CreateWindowAction _value;

  @override
  CreateWindowAction call({
    Object? windowId,
    Object? isDialog = _sentinel,
    Object? windowFeaturesWire = _sentinel,
    Object? requestWire = _sentinel,
    Object? isForMainFrame,
    Object? hasGesture = _sentinel,
    Object? isRedirect = _sentinel,
    Object? navigationTypeWire = _sentinel,
    Object? sourceFrameWire = _sentinel,
    Object? targetFrameWire = _sentinel,
  }) {
    _value;
    return CreateWindowAction.fromTrusted(
      windowId: windowId == null ? _value.windowId : windowId as int,
      isDialog: _zorphyCopyWithIdentical(isDialog, _sentinel)
          ? _value.isDialog
          : isDialog as bool?,
      windowFeaturesWire:
          _zorphyCopyWithIdentical(windowFeaturesWire, _sentinel)
          ? _value.windowFeaturesWire
          : windowFeaturesWire as Object?,
      requestWire: _zorphyCopyWithIdentical(requestWire, _sentinel)
          ? _value.requestWire
          : requestWire as Object?,
      isForMainFrame: isForMainFrame == null
          ? _value.isForMainFrame
          : isForMainFrame as bool,
      hasGesture: _zorphyCopyWithIdentical(hasGesture, _sentinel)
          ? _value.hasGesture
          : hasGesture as bool?,
      isRedirect: _zorphyCopyWithIdentical(isRedirect, _sentinel)
          ? _value.isRedirect
          : isRedirect as bool?,
      navigationTypeWire:
          _zorphyCopyWithIdentical(navigationTypeWire, _sentinel)
          ? _value.navigationTypeWire
          : navigationTypeWire as Object?,
      sourceFrameWire: _zorphyCopyWithIdentical(sourceFrameWire, _sentinel)
          ? _value.sourceFrameWire
          : sourceFrameWire as Object?,
      targetFrameWire: _zorphyCopyWithIdentical(targetFrameWire, _sentinel)
          ? _value.targetFrameWire
          : targetFrameWire as Object?,
    );
  }
}

class CreateWindowActionMockData {
  CreateWindowActionMockData._();

  static CreateWindowAction single({int seed = 0, int depth = 0}) {
    return CreateWindowAction.fromTrusted(
      windowId: seed % 97 + 947,
      isDialog: seed.isEven,
      isForMainFrame: (seed + 325) % 2 == 0,
      hasGesture: (seed + 671) % 2 == 0,
      isRedirect: seed.isEven,
    );
  }

  static CreateWindowAction? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CreateWindowAction> list({int count = 10}) {
    return List<CreateWindowAction>.generate(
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

/// Typed lenses over [CreateWindowAction] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CreateWindowAction.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CreateWindowActionLenses {
  const CreateWindowActionLenses();

  ZorphyLens<CreateWindowAction, int> get windowId =>
      const ZorphyLens<CreateWindowAction, int>(
        path: CreateWindowAction.windowIdPointer,
        get: _getWindowId,
        set: _setWindowId,
      );

  static int _getWindowId(CreateWindowAction root) => root.windowId;

  static CreateWindowAction _setWindowId(CreateWindowAction root, int value) =>
      root.copyWith(windowId: value);

  ZorphyLens<CreateWindowAction, bool?> get isDialog =>
      const ZorphyLens<CreateWindowAction, bool?>(
        path: CreateWindowAction.isDialogPointer,
        get: _getIsDialog,
        set: _setIsDialog,
      );

  static bool? _getIsDialog(CreateWindowAction root) => root.isDialog;

  static CreateWindowAction _setIsDialog(
    CreateWindowAction root,
    bool? value,
  ) => root.copyWith(isDialog: value);

  ZorphyLens<CreateWindowAction, Object?> get windowFeaturesWire =>
      const ZorphyLens<CreateWindowAction, Object?>(
        path: CreateWindowAction.windowFeaturesWirePointer,
        get: _getWindowFeaturesWire,
        set: _setWindowFeaturesWire,
      );

  static Object? _getWindowFeaturesWire(CreateWindowAction root) =>
      root.windowFeaturesWire;

  static CreateWindowAction _setWindowFeaturesWire(
    CreateWindowAction root,
    Object? value,
  ) => root.copyWith(windowFeaturesWire: value);

  ZorphyLens<CreateWindowAction, Object?> get requestWire =>
      const ZorphyLens<CreateWindowAction, Object?>(
        path: CreateWindowAction.requestWirePointer,
        get: _getRequestWire,
        set: _setRequestWire,
      );

  static Object? _getRequestWire(CreateWindowAction root) => root.requestWire;

  static CreateWindowAction _setRequestWire(
    CreateWindowAction root,
    Object? value,
  ) => root.copyWith(requestWire: value);

  ZorphyLens<CreateWindowAction, bool> get isForMainFrame =>
      const ZorphyLens<CreateWindowAction, bool>(
        path: CreateWindowAction.isForMainFramePointer,
        get: _getIsForMainFrame,
        set: _setIsForMainFrame,
      );

  static bool _getIsForMainFrame(CreateWindowAction root) =>
      root.isForMainFrame;

  static CreateWindowAction _setIsForMainFrame(
    CreateWindowAction root,
    bool value,
  ) => root.copyWith(isForMainFrame: value);

  ZorphyLens<CreateWindowAction, bool?> get hasGesture =>
      const ZorphyLens<CreateWindowAction, bool?>(
        path: CreateWindowAction.hasGesturePointer,
        get: _getHasGesture,
        set: _setHasGesture,
      );

  static bool? _getHasGesture(CreateWindowAction root) => root.hasGesture;

  static CreateWindowAction _setHasGesture(
    CreateWindowAction root,
    bool? value,
  ) => root.copyWith(hasGesture: value);

  ZorphyLens<CreateWindowAction, bool?> get isRedirect =>
      const ZorphyLens<CreateWindowAction, bool?>(
        path: CreateWindowAction.isRedirectPointer,
        get: _getIsRedirect,
        set: _setIsRedirect,
      );

  static bool? _getIsRedirect(CreateWindowAction root) => root.isRedirect;

  static CreateWindowAction _setIsRedirect(
    CreateWindowAction root,
    bool? value,
  ) => root.copyWith(isRedirect: value);

  ZorphyLens<CreateWindowAction, Object?> get navigationTypeWire =>
      const ZorphyLens<CreateWindowAction, Object?>(
        path: CreateWindowAction.navigationTypeWirePointer,
        get: _getNavigationTypeWire,
        set: _setNavigationTypeWire,
      );

  static Object? _getNavigationTypeWire(CreateWindowAction root) =>
      root.navigationTypeWire;

  static CreateWindowAction _setNavigationTypeWire(
    CreateWindowAction root,
    Object? value,
  ) => root.copyWith(navigationTypeWire: value);

  ZorphyLens<CreateWindowAction, Object?> get sourceFrameWire =>
      const ZorphyLens<CreateWindowAction, Object?>(
        path: CreateWindowAction.sourceFrameWirePointer,
        get: _getSourceFrameWire,
        set: _setSourceFrameWire,
      );

  static Object? _getSourceFrameWire(CreateWindowAction root) =>
      root.sourceFrameWire;

  static CreateWindowAction _setSourceFrameWire(
    CreateWindowAction root,
    Object? value,
  ) => root.copyWith(sourceFrameWire: value);

  ZorphyLens<CreateWindowAction, Object?> get targetFrameWire =>
      const ZorphyLens<CreateWindowAction, Object?>(
        path: CreateWindowAction.targetFrameWirePointer,
        get: _getTargetFrameWire,
        set: _setTargetFrameWire,
      );

  static Object? _getTargetFrameWire(CreateWindowAction root) =>
      root.targetFrameWire;

  static CreateWindowAction _setTargetFrameWire(
    CreateWindowAction root,
    Object? value,
  ) => root.copyWith(targetFrameWire: value);
}

/// Typed field descriptors over [CreateWindowAction] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CreateWindowActionFields.all`.
abstract final class CreateWindowActionFields {
  static const ZorphyField<CreateWindowAction, int> windowId =
      ZorphyField<CreateWindowAction, int>(
        name: 'windowId',
        jsonKey: 'windowId',
        pointer: CreateWindowAction.windowIdPointer,
        get: _getWindowId,
        set: _setWindowId,
      );

  static const ZorphyField<CreateWindowAction, bool?> isDialog =
      ZorphyField<CreateWindowAction, bool?>(
        name: 'isDialog',
        jsonKey: 'isDialog',
        pointer: CreateWindowAction.isDialogPointer,
        get: _getIsDialog,
        set: _setIsDialog,
      );

  static const ZorphyField<CreateWindowAction, Object?> windowFeaturesWire =
      ZorphyField<CreateWindowAction, Object?>(
        name: 'windowFeaturesWire',
        jsonKey: 'windowFeatures',
        pointer: CreateWindowAction.windowFeaturesWirePointer,
        wireName: 'windowFeatures',
        get: _getWindowFeaturesWire,
        set: _setWindowFeaturesWire,
      );

  static const ZorphyField<CreateWindowAction, Object?> requestWire =
      ZorphyField<CreateWindowAction, Object?>(
        name: 'requestWire',
        jsonKey: 'request',
        pointer: CreateWindowAction.requestWirePointer,
        wireName: 'request',
        get: _getRequestWire,
        set: _setRequestWire,
      );

  static const ZorphyField<CreateWindowAction, bool> isForMainFrame =
      ZorphyField<CreateWindowAction, bool>(
        name: 'isForMainFrame',
        jsonKey: 'isForMainFrame',
        pointer: CreateWindowAction.isForMainFramePointer,
        get: _getIsForMainFrame,
        set: _setIsForMainFrame,
      );

  static const ZorphyField<CreateWindowAction, bool?> hasGesture =
      ZorphyField<CreateWindowAction, bool?>(
        name: 'hasGesture',
        jsonKey: 'hasGesture',
        pointer: CreateWindowAction.hasGesturePointer,
        get: _getHasGesture,
        set: _setHasGesture,
      );

  static const ZorphyField<CreateWindowAction, bool?> isRedirect =
      ZorphyField<CreateWindowAction, bool?>(
        name: 'isRedirect',
        jsonKey: 'isRedirect',
        pointer: CreateWindowAction.isRedirectPointer,
        get: _getIsRedirect,
        set: _setIsRedirect,
      );

  static const ZorphyField<CreateWindowAction, Object?> navigationTypeWire =
      ZorphyField<CreateWindowAction, Object?>(
        name: 'navigationTypeWire',
        jsonKey: 'navigationType',
        pointer: CreateWindowAction.navigationTypeWirePointer,
        wireName: 'navigationType',
        get: _getNavigationTypeWire,
        set: _setNavigationTypeWire,
      );

  static const ZorphyField<CreateWindowAction, Object?> sourceFrameWire =
      ZorphyField<CreateWindowAction, Object?>(
        name: 'sourceFrameWire',
        jsonKey: 'sourceFrame',
        pointer: CreateWindowAction.sourceFrameWirePointer,
        wireName: 'sourceFrame',
        get: _getSourceFrameWire,
        set: _setSourceFrameWire,
      );

  static const ZorphyField<CreateWindowAction, Object?> targetFrameWire =
      ZorphyField<CreateWindowAction, Object?>(
        name: 'targetFrameWire',
        jsonKey: 'targetFrame',
        pointer: CreateWindowAction.targetFrameWirePointer,
        wireName: 'targetFrame',
        get: _getTargetFrameWire,
        set: _setTargetFrameWire,
      );

  static final List<ZorphyField<CreateWindowAction, Object?>> all =
      List.unmodifiable([
        windowId.asObject,
        isDialog.asObject,
        windowFeaturesWire.asObject,
        requestWire.asObject,
        isForMainFrame.asObject,
        hasGesture.asObject,
        isRedirect.asObject,
        navigationTypeWire.asObject,
        sourceFrameWire.asObject,
        targetFrameWire.asObject,
      ]);

  static int _getWindowId(CreateWindowAction root) => root.windowId;

  static CreateWindowAction _setWindowId(CreateWindowAction root, int value) =>
      root.copyWith(windowId: value);

  static bool? _getIsDialog(CreateWindowAction root) => root.isDialog;

  static CreateWindowAction _setIsDialog(
    CreateWindowAction root,
    bool? value,
  ) => root.copyWith(isDialog: value);

  static Object? _getWindowFeaturesWire(CreateWindowAction root) =>
      root.windowFeaturesWire;

  static CreateWindowAction _setWindowFeaturesWire(
    CreateWindowAction root,
    Object? value,
  ) => root.copyWith(windowFeaturesWire: value);

  static Object? _getRequestWire(CreateWindowAction root) => root.requestWire;

  static CreateWindowAction _setRequestWire(
    CreateWindowAction root,
    Object? value,
  ) => root.copyWith(requestWire: value);

  static bool _getIsForMainFrame(CreateWindowAction root) =>
      root.isForMainFrame;

  static CreateWindowAction _setIsForMainFrame(
    CreateWindowAction root,
    bool value,
  ) => root.copyWith(isForMainFrame: value);

  static bool? _getHasGesture(CreateWindowAction root) => root.hasGesture;

  static CreateWindowAction _setHasGesture(
    CreateWindowAction root,
    bool? value,
  ) => root.copyWith(hasGesture: value);

  static bool? _getIsRedirect(CreateWindowAction root) => root.isRedirect;

  static CreateWindowAction _setIsRedirect(
    CreateWindowAction root,
    bool? value,
  ) => root.copyWith(isRedirect: value);

  static Object? _getNavigationTypeWire(CreateWindowAction root) =>
      root.navigationTypeWire;

  static CreateWindowAction _setNavigationTypeWire(
    CreateWindowAction root,
    Object? value,
  ) => root.copyWith(navigationTypeWire: value);

  static Object? _getSourceFrameWire(CreateWindowAction root) =>
      root.sourceFrameWire;

  static CreateWindowAction _setSourceFrameWire(
    CreateWindowAction root,
    Object? value,
  ) => root.copyWith(sourceFrameWire: value);

  static Object? _getTargetFrameWire(CreateWindowAction root) =>
      root.targetFrameWire;

  static CreateWindowAction _setTargetFrameWire(
    CreateWindowAction root,
    Object? value,
  ) => root.copyWith(targetFrameWire: value);
}
