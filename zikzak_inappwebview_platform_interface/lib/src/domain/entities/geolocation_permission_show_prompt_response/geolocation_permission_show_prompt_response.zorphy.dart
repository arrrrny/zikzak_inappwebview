// dart format width=80
part of 'geolocation_permission_show_prompt_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class GeolocationPermissionShowPromptResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$GeolocationPermissionShowPromptResponseRich {
  const GeolocationPermissionShowPromptResponse.fromTrusted({
    this.originWire,
    this.allow,
    this.retain = false,
  });

  final Object? originWire;

  final bool? allow;

  final bool? retain;

  static const GeolocationPermissionShowPromptResponseLenses lenses =
      GeolocationPermissionShowPromptResponseLenses();

  static const String originWirePointer = '/origin';

  static const String allowPointer = '/allow';

  static const String retainPointer = '/retain';

  GeolocationPermissionShowPromptResponseCopyWith get copyWith =>
      _GeolocationPermissionShowPromptResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GeolocationPermissionShowPromptResponse &&
        this.originWire == other.originWire &&
        this.allow == other.allow &&
        this.retain == other.retain;
  }

  @override
  int get hashCode => Object.hashAll([originWire, allow, retain]);

  @override
  String toString() =>
      'GeolocationPermissionShowPromptResponse(originWire: ${originWire}, allow: ${allow}, retain: ${retain})';

  WebUri? get origin => _originFromJson(originWire);

  static ZorphyBoundaryResult<GeolocationPermissionShowPromptResponse> fromWire(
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
      return BoundaryErr<GeolocationPermissionShowPromptResponse>(
        targetType: 'GeolocationPermissionShowPromptResponse',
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
        if (!<String>{'origin', 'allow', 'retain'}.contains(key)) {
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
    final Object? raw_originWire = rawMap['origin'];
    Object? _originWire;
    if (raw_originWire != null) {
      _originWire = _boundaryAs<Object>(
        raw_originWire,
        originWirePointer,
        violations,
      );
    }
    final Object? raw_allow = rawMap['allow'];
    bool? _allow;
    if (raw_allow != null) {
      _allow = _boundaryAs<bool>(raw_allow, allowPointer, violations);
    }
    final Object? raw_retain = rawMap['retain'];
    bool? _retain;
    if (raw_retain != null) {
      _retain = _boundaryAs<bool>(raw_retain, retainPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<GeolocationPermissionShowPromptResponse>(
        targetType: 'GeolocationPermissionShowPromptResponse',
        violations: violations,
      );
    }
    return BoundaryOk<GeolocationPermissionShowPromptResponse>(
      GeolocationPermissionShowPromptResponse.fromTrusted(
        originWire: _originWire,
        allow: _allow,
        retain: rawMap.containsKey('retain')
            ? _retain
            : _zorphyDefault_retain(),
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding GeolocationPermissionShowPromptResponse',
      );
    }
    final map = <String, Object?>{};
    final _originWire = this.originWire;
    if (_originWire != null) {
      map['origin'] = _originWire;
    }
    final _allow = this.allow;
    if (_allow != null) {
      map['allow'] = _allow;
    }
    final _retain = this.retain;
    map['retain'] = _retain == null ? null : _retain;
    return map;
  }

  static bool? _zorphyDefault_retain() {
    return false;
  }

  static ZorphyBoundaryResult<GeolocationPermissionShowPromptResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return GeolocationPermissionShowPromptResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [GeolocationPermissionShowPromptResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<GeolocationPermissionShowPromptResponse, Object?>?
  resolvePath(String pointer) {
    return switch (pointer) {
      originWirePointer =>
        ZorphyLens<GeolocationPermissionShowPromptResponse, Object?>(
          path: originWirePointer,
          get: (root) => root.originWire,
          set: (root, value) => root.copyWith(originWire: value as Object?),
        ),
      allowPointer =>
        ZorphyLens<GeolocationPermissionShowPromptResponse, Object?>(
          path: allowPointer,
          get: (root) => root.allow,
          set: (root, value) => root.copyWith(allow: value as bool?),
        ),
      retainPointer =>
        ZorphyLens<GeolocationPermissionShowPromptResponse, Object?>(
          path: retainPointer,
          get: (root) => root.retain,
          set: (root, value) => root.copyWith(retain: value as bool?),
        ),
      _ => null,
    };
  }
}

abstract interface class GeolocationPermissionShowPromptResponseCopyWith {
  GeolocationPermissionShowPromptResponse call({
    Object? originWire,
    bool? allow,
    bool? retain,
  });
}

final class _GeolocationPermissionShowPromptResponseCopyWith
    implements GeolocationPermissionShowPromptResponseCopyWith {
  const _GeolocationPermissionShowPromptResponseCopyWith(this._value);

  final GeolocationPermissionShowPromptResponse _value;

  @override
  GeolocationPermissionShowPromptResponse call({
    Object? originWire = _sentinel,
    Object? allow = _sentinel,
    Object? retain = _sentinel,
  }) {
    _value;
    return GeolocationPermissionShowPromptResponse.fromTrusted(
      originWire: _zorphyCopyWithIdentical(originWire, _sentinel)
          ? _value.originWire
          : originWire as Object?,
      allow: _zorphyCopyWithIdentical(allow, _sentinel)
          ? _value.allow
          : allow as bool?,
      retain: _zorphyCopyWithIdentical(retain, _sentinel)
          ? _value.retain
          : retain as bool?,
    );
  }
}

class GeolocationPermissionShowPromptResponseMockData {
  GeolocationPermissionShowPromptResponseMockData._();

  static GeolocationPermissionShowPromptResponse single({
    int seed = 0,
    int depth = 0,
  }) {
    return GeolocationPermissionShowPromptResponse.fromTrusted(
      allow: (seed + 313) % 2 == 0,
      retain: (seed + 173) % 2 == 0,
    );
  }

  static GeolocationPermissionShowPromptResponse? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<GeolocationPermissionShowPromptResponse> list({int count = 10}) {
    return List<GeolocationPermissionShowPromptResponse>.generate(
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

/// Typed lenses over [GeolocationPermissionShowPromptResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `GeolocationPermissionShowPromptResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class GeolocationPermissionShowPromptResponseLenses {
  const GeolocationPermissionShowPromptResponseLenses();

  ZorphyLens<GeolocationPermissionShowPromptResponse, Object?> get originWire =>
      const ZorphyLens<GeolocationPermissionShowPromptResponse, Object?>(
        path: GeolocationPermissionShowPromptResponse.originWirePointer,
        get: _getOriginWire,
        set: _setOriginWire,
      );

  static Object? _getOriginWire(GeolocationPermissionShowPromptResponse root) =>
      root.originWire;

  static GeolocationPermissionShowPromptResponse _setOriginWire(
    GeolocationPermissionShowPromptResponse root,
    Object? value,
  ) => root.copyWith(originWire: value);

  ZorphyLens<GeolocationPermissionShowPromptResponse, bool?> get allow =>
      const ZorphyLens<GeolocationPermissionShowPromptResponse, bool?>(
        path: GeolocationPermissionShowPromptResponse.allowPointer,
        get: _getAllow,
        set: _setAllow,
      );

  static bool? _getAllow(GeolocationPermissionShowPromptResponse root) =>
      root.allow;

  static GeolocationPermissionShowPromptResponse _setAllow(
    GeolocationPermissionShowPromptResponse root,
    bool? value,
  ) => root.copyWith(allow: value);

  ZorphyLens<GeolocationPermissionShowPromptResponse, bool?> get retain =>
      const ZorphyLens<GeolocationPermissionShowPromptResponse, bool?>(
        path: GeolocationPermissionShowPromptResponse.retainPointer,
        get: _getRetain,
        set: _setRetain,
      );

  static bool? _getRetain(GeolocationPermissionShowPromptResponse root) =>
      root.retain;

  static GeolocationPermissionShowPromptResponse _setRetain(
    GeolocationPermissionShowPromptResponse root,
    bool? value,
  ) => root.copyWith(retain: value);
}

/// Typed field descriptors over [GeolocationPermissionShowPromptResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `GeolocationPermissionShowPromptResponseFields.all`.
abstract final class GeolocationPermissionShowPromptResponseFields {
  static const ZorphyField<GeolocationPermissionShowPromptResponse, Object?>
  originWire = ZorphyField<GeolocationPermissionShowPromptResponse, Object?>(
    name: 'originWire',
    jsonKey: 'origin',
    pointer: GeolocationPermissionShowPromptResponse.originWirePointer,
    wireName: 'origin',
    get: _getOriginWire,
    set: _setOriginWire,
  );

  static const ZorphyField<GeolocationPermissionShowPromptResponse, bool?>
  allow = ZorphyField<GeolocationPermissionShowPromptResponse, bool?>(
    name: 'allow',
    jsonKey: 'allow',
    pointer: GeolocationPermissionShowPromptResponse.allowPointer,
    get: _getAllow,
    set: _setAllow,
  );

  static const ZorphyField<GeolocationPermissionShowPromptResponse, bool?>
  retain = ZorphyField<GeolocationPermissionShowPromptResponse, bool?>(
    name: 'retain',
    jsonKey: 'retain',
    pointer: GeolocationPermissionShowPromptResponse.retainPointer,
    get: _getRetain,
    set: _setRetain,
  );

  static final List<
    ZorphyField<GeolocationPermissionShowPromptResponse, Object?>
  >
  all = List.unmodifiable([
    originWire.asObject,
    allow.asObject,
    retain.asObject,
  ]);

  static Object? _getOriginWire(GeolocationPermissionShowPromptResponse root) =>
      root.originWire;

  static GeolocationPermissionShowPromptResponse _setOriginWire(
    GeolocationPermissionShowPromptResponse root,
    Object? value,
  ) => root.copyWith(originWire: value);

  static bool? _getAllow(GeolocationPermissionShowPromptResponse root) =>
      root.allow;

  static GeolocationPermissionShowPromptResponse _setAllow(
    GeolocationPermissionShowPromptResponse root,
    bool? value,
  ) => root.copyWith(allow: value);

  static bool? _getRetain(GeolocationPermissionShowPromptResponse root) =>
      root.retain;

  static GeolocationPermissionShowPromptResponse _setRetain(
    GeolocationPermissionShowPromptResponse root,
    bool? value,
  ) => root.copyWith(retain: value);
}
