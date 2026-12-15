// dart format width=80
part of 'navigation_action.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class NavigationAction
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$NavigationActionRich {
  const NavigationAction.fromTrusted({
    this.requestWire,
    required this.isForMainFrame,
    this.hasGesture,
    this.isRedirect,
    this.navigationTypeWire,
    this.sourceFrameWire,
    this.targetFrameWire,
    this.shouldPerformDownload,
  });

  final Object? requestWire;

  final bool isForMainFrame;

  final bool? hasGesture;

  final bool? isRedirect;

  final Object? navigationTypeWire;

  final Object? sourceFrameWire;

  final Object? targetFrameWire;

  final bool? shouldPerformDownload;

  static const NavigationActionLenses lenses = NavigationActionLenses();

  static const String requestWirePointer = '/request';

  static const String isForMainFramePointer = '/isForMainFrame';

  static const String hasGesturePointer = '/hasGesture';

  static const String isRedirectPointer = '/isRedirect';

  static const String navigationTypeWirePointer = '/navigationType';

  static const String sourceFrameWirePointer = '/sourceFrame';

  static const String targetFrameWirePointer = '/targetFrame';

  static const String shouldPerformDownloadPointer = '/shouldPerformDownload';

  NavigationActionCopyWith get copyWith => _NavigationActionCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NavigationAction &&
        this.requestWire == other.requestWire &&
        this.isForMainFrame == other.isForMainFrame &&
        this.hasGesture == other.hasGesture &&
        this.isRedirect == other.isRedirect &&
        this.navigationTypeWire == other.navigationTypeWire &&
        this.sourceFrameWire == other.sourceFrameWire &&
        this.targetFrameWire == other.targetFrameWire &&
        this.shouldPerformDownload == other.shouldPerformDownload;
  }

  @override
  int get hashCode => Object.hashAll([
    requestWire,
    isForMainFrame,
    hasGesture,
    isRedirect,
    navigationTypeWire,
    sourceFrameWire,
    targetFrameWire,
    shouldPerformDownload,
  ]);

  @override
  String toString() =>
      'NavigationAction(requestWire: ${requestWire}, isForMainFrame: ${isForMainFrame}, hasGesture: ${hasGesture}, isRedirect: ${isRedirect}, navigationTypeWire: ${navigationTypeWire}, sourceFrameWire: ${sourceFrameWire}, targetFrameWire: ${targetFrameWire}, shouldPerformDownload: ${shouldPerformDownload})';

  URLRequest get request => _requestFromJson(requestWire);

  NavigationType? get navigationType =>
      _navigationTypeFromJson(navigationTypeWire);

  FrameInfo? get sourceFrame => _sourceFrameFromJson(sourceFrameWire);

  FrameInfo? get targetFrame => _targetFrameFromJson(targetFrameWire);

  static ZorphyBoundaryResult<NavigationAction> fromWire(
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
      return BoundaryErr<NavigationAction>(
        targetType: 'NavigationAction',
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
          'request',
          'isForMainFrame',
          'hasGesture',
          'isRedirect',
          'navigationType',
          'sourceFrame',
          'targetFrame',
          'shouldPerformDownload',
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
    final Object? raw_shouldPerformDownload = rawMap['shouldPerformDownload'];
    bool? _shouldPerformDownload;
    if (raw_shouldPerformDownload != null) {
      _shouldPerformDownload = _boundaryAs<bool>(
        raw_shouldPerformDownload,
        shouldPerformDownloadPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<NavigationAction>(
        targetType: 'NavigationAction',
        violations: violations,
      );
    }
    return BoundaryOk<NavigationAction>(
      NavigationAction.fromTrusted(
        requestWire: _requestWire,
        isForMainFrame: _isForMainFrame!,
        hasGesture: _hasGesture,
        isRedirect: _isRedirect,
        navigationTypeWire: _navigationTypeWire,
        sourceFrameWire: _sourceFrameWire,
        targetFrameWire: _targetFrameWire,
        shouldPerformDownload: _shouldPerformDownload,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NavigationAction',
      );
    }
    final map = <String, Object?>{};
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
    final _shouldPerformDownload = this.shouldPerformDownload;
    if (_shouldPerformDownload != null) {
      map['shouldPerformDownload'] = _shouldPerformDownload;
    }
    return map;
  }

  static ZorphyBoundaryResult<NavigationAction> fromJson(
    Map<String, dynamic> json,
  ) {
    return NavigationAction.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NavigationAction].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NavigationAction, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      requestWirePointer => ZorphyLens<NavigationAction, Object?>(
        path: requestWirePointer,
        get: (root) => root.requestWire,
        set: (root, value) => root.copyWith(requestWire: value as Object?),
      ),
      isForMainFramePointer => ZorphyLens<NavigationAction, Object?>(
        path: isForMainFramePointer,
        get: (root) => root.isForMainFrame,
        set: (root, value) => root.copyWith(isForMainFrame: value as bool),
      ),
      hasGesturePointer => ZorphyLens<NavigationAction, Object?>(
        path: hasGesturePointer,
        get: (root) => root.hasGesture,
        set: (root, value) => root.copyWith(hasGesture: value as bool?),
      ),
      isRedirectPointer => ZorphyLens<NavigationAction, Object?>(
        path: isRedirectPointer,
        get: (root) => root.isRedirect,
        set: (root, value) => root.copyWith(isRedirect: value as bool?),
      ),
      navigationTypeWirePointer => ZorphyLens<NavigationAction, Object?>(
        path: navigationTypeWirePointer,
        get: (root) => root.navigationTypeWire,
        set: (root, value) =>
            root.copyWith(navigationTypeWire: value as Object?),
      ),
      sourceFrameWirePointer => ZorphyLens<NavigationAction, Object?>(
        path: sourceFrameWirePointer,
        get: (root) => root.sourceFrameWire,
        set: (root, value) => root.copyWith(sourceFrameWire: value as Object?),
      ),
      targetFrameWirePointer => ZorphyLens<NavigationAction, Object?>(
        path: targetFrameWirePointer,
        get: (root) => root.targetFrameWire,
        set: (root, value) => root.copyWith(targetFrameWire: value as Object?),
      ),
      shouldPerformDownloadPointer => ZorphyLens<NavigationAction, Object?>(
        path: shouldPerformDownloadPointer,
        get: (root) => root.shouldPerformDownload,
        set: (root, value) =>
            root.copyWith(shouldPerformDownload: value as bool?),
      ),
      _ => null,
    };
  }
}

abstract interface class NavigationActionCopyWith {
  NavigationAction call({
    Object? requestWire,
    bool? isForMainFrame,
    bool? hasGesture,
    bool? isRedirect,
    Object? navigationTypeWire,
    Object? sourceFrameWire,
    Object? targetFrameWire,
    bool? shouldPerformDownload,
  });
}

final class _NavigationActionCopyWith implements NavigationActionCopyWith {
  const _NavigationActionCopyWith(this._value);

  final NavigationAction _value;

  @override
  NavigationAction call({
    Object? requestWire = _sentinel,
    Object? isForMainFrame,
    Object? hasGesture = _sentinel,
    Object? isRedirect = _sentinel,
    Object? navigationTypeWire = _sentinel,
    Object? sourceFrameWire = _sentinel,
    Object? targetFrameWire = _sentinel,
    Object? shouldPerformDownload = _sentinel,
  }) {
    _value;
    return NavigationAction.fromTrusted(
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
      shouldPerformDownload:
          _zorphyCopyWithIdentical(shouldPerformDownload, _sentinel)
          ? _value.shouldPerformDownload
          : shouldPerformDownload as bool?,
    );
  }
}

class NavigationActionMockData {
  NavigationActionMockData._();

  static NavigationAction single({int seed = 0, int depth = 0}) {
    return NavigationAction.fromTrusted(
      isForMainFrame: (seed + 325) % 2 == 0,
      hasGesture: (seed + 671) % 2 == 0,
      isRedirect: seed.isEven,
      shouldPerformDownload: seed.isEven,
    );
  }

  static NavigationAction? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NavigationAction> list({int count = 10}) {
    return List<NavigationAction>.generate(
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

/// Typed lenses over [NavigationAction] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `NavigationAction.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class NavigationActionLenses {
  const NavigationActionLenses();

  ZorphyLens<NavigationAction, Object?> get requestWire =>
      const ZorphyLens<NavigationAction, Object?>(
        path: NavigationAction.requestWirePointer,
        get: _getRequestWire,
        set: _setRequestWire,
      );

  static Object? _getRequestWire(NavigationAction root) => root.requestWire;

  static NavigationAction _setRequestWire(
    NavigationAction root,
    Object? value,
  ) => root.copyWith(requestWire: value);

  ZorphyLens<NavigationAction, bool> get isForMainFrame =>
      const ZorphyLens<NavigationAction, bool>(
        path: NavigationAction.isForMainFramePointer,
        get: _getIsForMainFrame,
        set: _setIsForMainFrame,
      );

  static bool _getIsForMainFrame(NavigationAction root) => root.isForMainFrame;

  static NavigationAction _setIsForMainFrame(
    NavigationAction root,
    bool value,
  ) => root.copyWith(isForMainFrame: value);

  ZorphyLens<NavigationAction, bool?> get hasGesture =>
      const ZorphyLens<NavigationAction, bool?>(
        path: NavigationAction.hasGesturePointer,
        get: _getHasGesture,
        set: _setHasGesture,
      );

  static bool? _getHasGesture(NavigationAction root) => root.hasGesture;

  static NavigationAction _setHasGesture(NavigationAction root, bool? value) =>
      root.copyWith(hasGesture: value);

  ZorphyLens<NavigationAction, bool?> get isRedirect =>
      const ZorphyLens<NavigationAction, bool?>(
        path: NavigationAction.isRedirectPointer,
        get: _getIsRedirect,
        set: _setIsRedirect,
      );

  static bool? _getIsRedirect(NavigationAction root) => root.isRedirect;

  static NavigationAction _setIsRedirect(NavigationAction root, bool? value) =>
      root.copyWith(isRedirect: value);

  ZorphyLens<NavigationAction, Object?> get navigationTypeWire =>
      const ZorphyLens<NavigationAction, Object?>(
        path: NavigationAction.navigationTypeWirePointer,
        get: _getNavigationTypeWire,
        set: _setNavigationTypeWire,
      );

  static Object? _getNavigationTypeWire(NavigationAction root) =>
      root.navigationTypeWire;

  static NavigationAction _setNavigationTypeWire(
    NavigationAction root,
    Object? value,
  ) => root.copyWith(navigationTypeWire: value);

  ZorphyLens<NavigationAction, Object?> get sourceFrameWire =>
      const ZorphyLens<NavigationAction, Object?>(
        path: NavigationAction.sourceFrameWirePointer,
        get: _getSourceFrameWire,
        set: _setSourceFrameWire,
      );

  static Object? _getSourceFrameWire(NavigationAction root) =>
      root.sourceFrameWire;

  static NavigationAction _setSourceFrameWire(
    NavigationAction root,
    Object? value,
  ) => root.copyWith(sourceFrameWire: value);

  ZorphyLens<NavigationAction, Object?> get targetFrameWire =>
      const ZorphyLens<NavigationAction, Object?>(
        path: NavigationAction.targetFrameWirePointer,
        get: _getTargetFrameWire,
        set: _setTargetFrameWire,
      );

  static Object? _getTargetFrameWire(NavigationAction root) =>
      root.targetFrameWire;

  static NavigationAction _setTargetFrameWire(
    NavigationAction root,
    Object? value,
  ) => root.copyWith(targetFrameWire: value);

  ZorphyLens<NavigationAction, bool?> get shouldPerformDownload =>
      const ZorphyLens<NavigationAction, bool?>(
        path: NavigationAction.shouldPerformDownloadPointer,
        get: _getShouldPerformDownload,
        set: _setShouldPerformDownload,
      );

  static bool? _getShouldPerformDownload(NavigationAction root) =>
      root.shouldPerformDownload;

  static NavigationAction _setShouldPerformDownload(
    NavigationAction root,
    bool? value,
  ) => root.copyWith(shouldPerformDownload: value);
}

/// Typed field descriptors over [NavigationAction] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `NavigationActionFields.all`.
abstract final class NavigationActionFields {
  static const ZorphyField<NavigationAction, Object?> requestWire =
      ZorphyField<NavigationAction, Object?>(
        name: 'requestWire',
        jsonKey: 'request',
        pointer: NavigationAction.requestWirePointer,
        wireName: 'request',
        get: _getRequestWire,
        set: _setRequestWire,
      );

  static const ZorphyField<NavigationAction, bool> isForMainFrame =
      ZorphyField<NavigationAction, bool>(
        name: 'isForMainFrame',
        jsonKey: 'isForMainFrame',
        pointer: NavigationAction.isForMainFramePointer,
        get: _getIsForMainFrame,
        set: _setIsForMainFrame,
      );

  static const ZorphyField<NavigationAction, bool?> hasGesture =
      ZorphyField<NavigationAction, bool?>(
        name: 'hasGesture',
        jsonKey: 'hasGesture',
        pointer: NavigationAction.hasGesturePointer,
        get: _getHasGesture,
        set: _setHasGesture,
      );

  static const ZorphyField<NavigationAction, bool?> isRedirect =
      ZorphyField<NavigationAction, bool?>(
        name: 'isRedirect',
        jsonKey: 'isRedirect',
        pointer: NavigationAction.isRedirectPointer,
        get: _getIsRedirect,
        set: _setIsRedirect,
      );

  static const ZorphyField<NavigationAction, Object?> navigationTypeWire =
      ZorphyField<NavigationAction, Object?>(
        name: 'navigationTypeWire',
        jsonKey: 'navigationType',
        pointer: NavigationAction.navigationTypeWirePointer,
        wireName: 'navigationType',
        get: _getNavigationTypeWire,
        set: _setNavigationTypeWire,
      );

  static const ZorphyField<NavigationAction, Object?> sourceFrameWire =
      ZorphyField<NavigationAction, Object?>(
        name: 'sourceFrameWire',
        jsonKey: 'sourceFrame',
        pointer: NavigationAction.sourceFrameWirePointer,
        wireName: 'sourceFrame',
        get: _getSourceFrameWire,
        set: _setSourceFrameWire,
      );

  static const ZorphyField<NavigationAction, Object?> targetFrameWire =
      ZorphyField<NavigationAction, Object?>(
        name: 'targetFrameWire',
        jsonKey: 'targetFrame',
        pointer: NavigationAction.targetFrameWirePointer,
        wireName: 'targetFrame',
        get: _getTargetFrameWire,
        set: _setTargetFrameWire,
      );

  static const ZorphyField<NavigationAction, bool?> shouldPerformDownload =
      ZorphyField<NavigationAction, bool?>(
        name: 'shouldPerformDownload',
        jsonKey: 'shouldPerformDownload',
        pointer: NavigationAction.shouldPerformDownloadPointer,
        get: _getShouldPerformDownload,
        set: _setShouldPerformDownload,
      );

  static final List<ZorphyField<NavigationAction, Object?>> all =
      List.unmodifiable([
        requestWire.asObject,
        isForMainFrame.asObject,
        hasGesture.asObject,
        isRedirect.asObject,
        navigationTypeWire.asObject,
        sourceFrameWire.asObject,
        targetFrameWire.asObject,
        shouldPerformDownload.asObject,
      ]);

  static Object? _getRequestWire(NavigationAction root) => root.requestWire;

  static NavigationAction _setRequestWire(
    NavigationAction root,
    Object? value,
  ) => root.copyWith(requestWire: value);

  static bool _getIsForMainFrame(NavigationAction root) => root.isForMainFrame;

  static NavigationAction _setIsForMainFrame(
    NavigationAction root,
    bool value,
  ) => root.copyWith(isForMainFrame: value);

  static bool? _getHasGesture(NavigationAction root) => root.hasGesture;

  static NavigationAction _setHasGesture(NavigationAction root, bool? value) =>
      root.copyWith(hasGesture: value);

  static bool? _getIsRedirect(NavigationAction root) => root.isRedirect;

  static NavigationAction _setIsRedirect(NavigationAction root, bool? value) =>
      root.copyWith(isRedirect: value);

  static Object? _getNavigationTypeWire(NavigationAction root) =>
      root.navigationTypeWire;

  static NavigationAction _setNavigationTypeWire(
    NavigationAction root,
    Object? value,
  ) => root.copyWith(navigationTypeWire: value);

  static Object? _getSourceFrameWire(NavigationAction root) =>
      root.sourceFrameWire;

  static NavigationAction _setSourceFrameWire(
    NavigationAction root,
    Object? value,
  ) => root.copyWith(sourceFrameWire: value);

  static Object? _getTargetFrameWire(NavigationAction root) =>
      root.targetFrameWire;

  static NavigationAction _setTargetFrameWire(
    NavigationAction root,
    Object? value,
  ) => root.copyWith(targetFrameWire: value);

  static bool? _getShouldPerformDownload(NavigationAction root) =>
      root.shouldPerformDownload;

  static NavigationAction _setShouldPerformDownload(
    NavigationAction root,
    bool? value,
  ) => root.copyWith(shouldPerformDownload: value);
}
