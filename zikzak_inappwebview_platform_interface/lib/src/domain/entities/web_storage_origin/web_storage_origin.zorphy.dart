// dart format width=80
part of 'web_storage_origin.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebStorageOrigin
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const WebStorageOrigin.fromTrusted({this.origin, this.quota, this.usage});

  final String? origin;

  final int? quota;

  final int? usage;

  static const WebStorageOriginLenses lenses = WebStorageOriginLenses();

  static const String originPointer = '/origin';

  static const String quotaPointer = '/quota';

  static const String usagePointer = '/usage';

  WebStorageOriginCopyWith get copyWith => _WebStorageOriginCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebStorageOrigin &&
        this.origin == other.origin &&
        this.quota == other.quota &&
        this.usage == other.usage;
  }

  @override
  int get hashCode => Object.hashAll([origin, quota, usage]);

  @override
  String toString() =>
      'WebStorageOrigin(origin: ${origin}, quota: ${quota}, usage: ${usage})';

  static ZorphyBoundaryResult<WebStorageOrigin> fromWire(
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
      return BoundaryErr<WebStorageOrigin>(
        targetType: 'WebStorageOrigin',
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
        if (!<String>{'origin', 'quota', 'usage'}.contains(key)) {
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
    final Object? raw_origin = rawMap['origin'];
    String? _origin;
    if (raw_origin != null) {
      _origin = _boundaryAs<String>(raw_origin, originPointer, violations);
    }
    final Object? raw_quota = rawMap['quota'];
    int? _quota;
    if (raw_quota != null) {
      _quota = _boundaryAs<int>(raw_quota, quotaPointer, violations);
    }
    final Object? raw_usage = rawMap['usage'];
    int? _usage;
    if (raw_usage != null) {
      _usage = _boundaryAs<int>(raw_usage, usagePointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebStorageOrigin>(
        targetType: 'WebStorageOrigin',
        violations: violations,
      );
    }
    return BoundaryOk<WebStorageOrigin>(
      WebStorageOrigin.fromTrusted(
        origin: _origin,
        quota: _quota,
        usage: _usage,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebStorageOrigin',
      );
    }
    final map = <String, Object?>{};
    final _origin = this.origin;
    if (_origin != null) {
      map['origin'] = _origin;
    }
    final _quota = this.quota;
    if (_quota != null) {
      map['quota'] = _quota;
    }
    final _usage = this.usage;
    if (_usage != null) {
      map['usage'] = _usage;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebStorageOrigin> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebStorageOrigin.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebStorageOrigin].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebStorageOrigin, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      originPointer => ZorphyLens<WebStorageOrigin, Object?>(
        path: originPointer,
        get: (root) => root.origin,
        set: (root, value) => root.copyWith(origin: value as String?),
      ),
      quotaPointer => ZorphyLens<WebStorageOrigin, Object?>(
        path: quotaPointer,
        get: (root) => root.quota,
        set: (root, value) => root.copyWith(quota: value as int?),
      ),
      usagePointer => ZorphyLens<WebStorageOrigin, Object?>(
        path: usagePointer,
        get: (root) => root.usage,
        set: (root, value) => root.copyWith(usage: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebStorageOriginCopyWith {
  WebStorageOrigin call({String? origin, int? quota, int? usage});
}

final class _WebStorageOriginCopyWith implements WebStorageOriginCopyWith {
  const _WebStorageOriginCopyWith(this._value);

  final WebStorageOrigin _value;

  @override
  WebStorageOrigin call({
    Object? origin = _sentinel,
    Object? quota = _sentinel,
    Object? usage = _sentinel,
  }) {
    _value;
    return WebStorageOrigin.fromTrusted(
      origin: _zorphyCopyWithIdentical(origin, _sentinel)
          ? _value.origin
          : origin as String?,
      quota: _zorphyCopyWithIdentical(quota, _sentinel)
          ? _value.quota
          : quota as int?,
      usage: _zorphyCopyWithIdentical(usage, _sentinel)
          ? _value.usage
          : usage as int?,
    );
  }
}

class WebStorageOriginMockData {
  WebStorageOriginMockData._();

  static WebStorageOrigin single({int seed = 0, int depth = 0}) {
    return WebStorageOrigin.fromTrusted(
      origin: 'origin-${seed}',
      quota: seed % 97 + 784,
      usage: seed % 97 + 433,
    );
  }

  static WebStorageOrigin? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebStorageOrigin> list({int count = 10}) {
    return List<WebStorageOrigin>.generate(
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

/// Typed lenses over [WebStorageOrigin] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebStorageOrigin.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebStorageOriginLenses {
  const WebStorageOriginLenses();

  ZorphyLens<WebStorageOrigin, String?> get origin =>
      const ZorphyLens<WebStorageOrigin, String?>(
        path: WebStorageOrigin.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static String? _getOrigin(WebStorageOrigin root) => root.origin;

  static WebStorageOrigin _setOrigin(WebStorageOrigin root, String? value) =>
      root.copyWith(origin: value);

  ZorphyLens<WebStorageOrigin, int?> get quota =>
      const ZorphyLens<WebStorageOrigin, int?>(
        path: WebStorageOrigin.quotaPointer,
        get: _getQuota,
        set: _setQuota,
      );

  static int? _getQuota(WebStorageOrigin root) => root.quota;

  static WebStorageOrigin _setQuota(WebStorageOrigin root, int? value) =>
      root.copyWith(quota: value);

  ZorphyLens<WebStorageOrigin, int?> get usage =>
      const ZorphyLens<WebStorageOrigin, int?>(
        path: WebStorageOrigin.usagePointer,
        get: _getUsage,
        set: _setUsage,
      );

  static int? _getUsage(WebStorageOrigin root) => root.usage;

  static WebStorageOrigin _setUsage(WebStorageOrigin root, int? value) =>
      root.copyWith(usage: value);
}

/// Typed field descriptors over [WebStorageOrigin] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebStorageOriginFields.all`.
abstract final class WebStorageOriginFields {
  static const ZorphyField<WebStorageOrigin, String?> origin =
      ZorphyField<WebStorageOrigin, String?>(
        name: 'origin',
        jsonKey: 'origin',
        pointer: WebStorageOrigin.originPointer,
        get: _getOrigin,
        set: _setOrigin,
      );

  static const ZorphyField<WebStorageOrigin, int?> quota =
      ZorphyField<WebStorageOrigin, int?>(
        name: 'quota',
        jsonKey: 'quota',
        pointer: WebStorageOrigin.quotaPointer,
        get: _getQuota,
        set: _setQuota,
      );

  static const ZorphyField<WebStorageOrigin, int?> usage =
      ZorphyField<WebStorageOrigin, int?>(
        name: 'usage',
        jsonKey: 'usage',
        pointer: WebStorageOrigin.usagePointer,
        get: _getUsage,
        set: _setUsage,
      );

  static final List<ZorphyField<WebStorageOrigin, Object?>> all =
      List.unmodifiable([origin.asObject, quota.asObject, usage.asObject]);

  static String? _getOrigin(WebStorageOrigin root) => root.origin;

  static WebStorageOrigin _setOrigin(WebStorageOrigin root, String? value) =>
      root.copyWith(origin: value);

  static int? _getQuota(WebStorageOrigin root) => root.quota;

  static WebStorageOrigin _setQuota(WebStorageOrigin root, int? value) =>
      root.copyWith(quota: value);

  static int? _getUsage(WebStorageOrigin root) => root.usage;

  static WebStorageOrigin _setUsage(WebStorageOrigin root, int? value) =>
      root.copyWith(usage: value);
}
