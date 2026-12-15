// dart format width=80
part of 'frame_info.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class FrameInfo
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$FrameInfoRich {
  const FrameInfo.fromTrusted({
    required this.isMainFrame,
    this.requestWire,
    this.securityOriginWire,
  });

  final bool isMainFrame;

  final Object? requestWire;

  final Object? securityOriginWire;

  static const FrameInfoLenses lenses = FrameInfoLenses();

  static const String isMainFramePointer = '/isMainFrame';

  static const String requestWirePointer = '/request';

  static const String securityOriginWirePointer = '/securityOrigin';

  FrameInfoCopyWith get copyWith => _FrameInfoCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FrameInfo &&
        this.isMainFrame == other.isMainFrame &&
        this.requestWire == other.requestWire &&
        this.securityOriginWire == other.securityOriginWire;
  }

  @override
  int get hashCode =>
      Object.hashAll([isMainFrame, requestWire, securityOriginWire]);

  @override
  String toString() =>
      'FrameInfo(isMainFrame: ${isMainFrame}, requestWire: ${requestWire}, securityOriginWire: ${securityOriginWire})';

  URLRequest? get request => _requestFromJson(requestWire);

  SecurityOrigin? get securityOrigin =>
      _securityOriginFromJson(securityOriginWire);

  static ZorphyBoundaryResult<FrameInfo> fromWire(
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
      return BoundaryErr<FrameInfo>(
        targetType: 'FrameInfo',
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
          'isMainFrame',
          'request',
          'securityOrigin',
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
    final Object? raw_isMainFrame = rawMap['isMainFrame'];
    final bool? _isMainFrame = _boundaryAs<bool>(
      raw_isMainFrame,
      isMainFramePointer,
      violations,
    );
    final Object? raw_requestWire = rawMap['request'];
    Object? _requestWire;
    if (raw_requestWire != null) {
      _requestWire = _boundaryAs<Object>(
        raw_requestWire,
        requestWirePointer,
        violations,
      );
    }
    final Object? raw_securityOriginWire = rawMap['securityOrigin'];
    Object? _securityOriginWire;
    if (raw_securityOriginWire != null) {
      _securityOriginWire = _boundaryAs<Object>(
        raw_securityOriginWire,
        securityOriginWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<FrameInfo>(
        targetType: 'FrameInfo',
        violations: violations,
      );
    }
    return BoundaryOk<FrameInfo>(
      FrameInfo.fromTrusted(
        isMainFrame: _isMainFrame!,
        requestWire: _requestWire,
        securityOriginWire: _securityOriginWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding FrameInfo',
      );
    }
    final map = <String, Object?>{};
    map['isMainFrame'] = this.isMainFrame;
    final _requestWire = this.requestWire;
    if (_requestWire != null) {
      map['request'] = _requestWire;
    }
    final _securityOriginWire = this.securityOriginWire;
    if (_securityOriginWire != null) {
      map['securityOrigin'] = _securityOriginWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<FrameInfo> fromJson(Map<String, dynamic> json) {
    return FrameInfo.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [FrameInfo].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<FrameInfo, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      isMainFramePointer => ZorphyLens<FrameInfo, Object?>(
        path: isMainFramePointer,
        get: (root) => root.isMainFrame,
        set: (root, value) => root.copyWith(isMainFrame: value as bool),
      ),
      requestWirePointer => ZorphyLens<FrameInfo, Object?>(
        path: requestWirePointer,
        get: (root) => root.requestWire,
        set: (root, value) => root.copyWith(requestWire: value as Object?),
      ),
      securityOriginWirePointer => ZorphyLens<FrameInfo, Object?>(
        path: securityOriginWirePointer,
        get: (root) => root.securityOriginWire,
        set: (root, value) =>
            root.copyWith(securityOriginWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class FrameInfoCopyWith {
  FrameInfo call({
    bool? isMainFrame,
    Object? requestWire,
    Object? securityOriginWire,
  });
}

final class _FrameInfoCopyWith implements FrameInfoCopyWith {
  const _FrameInfoCopyWith(this._value);

  final FrameInfo _value;

  @override
  FrameInfo call({
    Object? isMainFrame,
    Object? requestWire = _sentinel,
    Object? securityOriginWire = _sentinel,
  }) {
    _value;
    return FrameInfo.fromTrusted(
      isMainFrame: isMainFrame == null
          ? _value.isMainFrame
          : isMainFrame as bool,
      requestWire: _zorphyCopyWithIdentical(requestWire, _sentinel)
          ? _value.requestWire
          : requestWire as Object?,
      securityOriginWire:
          _zorphyCopyWithIdentical(securityOriginWire, _sentinel)
          ? _value.securityOriginWire
          : securityOriginWire as Object?,
    );
  }
}

class FrameInfoMockData {
  FrameInfoMockData._();

  static FrameInfo single({int seed = 0, int depth = 0}) {
    return FrameInfo.fromTrusted(isMainFrame: seed.isEven);
  }

  static FrameInfo? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<FrameInfo> list({int count = 10}) {
    return List<FrameInfo>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [FrameInfo] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `FrameInfo.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class FrameInfoLenses {
  const FrameInfoLenses();

  ZorphyLens<FrameInfo, bool> get isMainFrame =>
      const ZorphyLens<FrameInfo, bool>(
        path: FrameInfo.isMainFramePointer,
        get: _getIsMainFrame,
        set: _setIsMainFrame,
      );

  static bool _getIsMainFrame(FrameInfo root) => root.isMainFrame;

  static FrameInfo _setIsMainFrame(FrameInfo root, bool value) =>
      root.copyWith(isMainFrame: value);

  ZorphyLens<FrameInfo, Object?> get requestWire =>
      const ZorphyLens<FrameInfo, Object?>(
        path: FrameInfo.requestWirePointer,
        get: _getRequestWire,
        set: _setRequestWire,
      );

  static Object? _getRequestWire(FrameInfo root) => root.requestWire;

  static FrameInfo _setRequestWire(FrameInfo root, Object? value) =>
      root.copyWith(requestWire: value);

  ZorphyLens<FrameInfo, Object?> get securityOriginWire =>
      const ZorphyLens<FrameInfo, Object?>(
        path: FrameInfo.securityOriginWirePointer,
        get: _getSecurityOriginWire,
        set: _setSecurityOriginWire,
      );

  static Object? _getSecurityOriginWire(FrameInfo root) =>
      root.securityOriginWire;

  static FrameInfo _setSecurityOriginWire(FrameInfo root, Object? value) =>
      root.copyWith(securityOriginWire: value);
}

/// Typed field descriptors over [FrameInfo] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `FrameInfoFields.all`.
abstract final class FrameInfoFields {
  static const ZorphyField<FrameInfo, bool> isMainFrame =
      ZorphyField<FrameInfo, bool>(
        name: 'isMainFrame',
        jsonKey: 'isMainFrame',
        pointer: FrameInfo.isMainFramePointer,
        get: _getIsMainFrame,
        set: _setIsMainFrame,
      );

  static const ZorphyField<FrameInfo, Object?> requestWire =
      ZorphyField<FrameInfo, Object?>(
        name: 'requestWire',
        jsonKey: 'request',
        pointer: FrameInfo.requestWirePointer,
        wireName: 'request',
        get: _getRequestWire,
        set: _setRequestWire,
      );

  static const ZorphyField<FrameInfo, Object?> securityOriginWire =
      ZorphyField<FrameInfo, Object?>(
        name: 'securityOriginWire',
        jsonKey: 'securityOrigin',
        pointer: FrameInfo.securityOriginWirePointer,
        wireName: 'securityOrigin',
        get: _getSecurityOriginWire,
        set: _setSecurityOriginWire,
      );

  static final List<ZorphyField<FrameInfo, Object?>> all = List.unmodifiable([
    isMainFrame.asObject,
    requestWire.asObject,
    securityOriginWire.asObject,
  ]);

  static bool _getIsMainFrame(FrameInfo root) => root.isMainFrame;

  static FrameInfo _setIsMainFrame(FrameInfo root, bool value) =>
      root.copyWith(isMainFrame: value);

  static Object? _getRequestWire(FrameInfo root) => root.requestWire;

  static FrameInfo _setRequestWire(FrameInfo root, Object? value) =>
      root.copyWith(requestWire: value);

  static Object? _getSecurityOriginWire(FrameInfo root) =>
      root.securityOriginWire;

  static FrameInfo _setSecurityOriginWire(FrameInfo root, Object? value) =>
      root.copyWith(securityOriginWire: value);
}
