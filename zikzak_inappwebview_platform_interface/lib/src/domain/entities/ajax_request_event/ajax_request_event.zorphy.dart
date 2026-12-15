// dart format width=80
part of 'ajax_request_event.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class AjaxRequestEvent
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$AjaxRequestEventRich {
  const AjaxRequestEvent.fromTrusted({
    this.typeWire,
    this.lengthComputable,
    this.loaded,
    this.total,
  });

  final Object? typeWire;

  final bool? lengthComputable;

  final int? loaded;

  final int? total;

  static const AjaxRequestEventLenses lenses = AjaxRequestEventLenses();

  static const String typeWirePointer = '/type';

  static const String lengthComputablePointer = '/lengthComputable';

  static const String loadedPointer = '/loaded';

  static const String totalPointer = '/total';

  AjaxRequestEventCopyWith get copyWith => _AjaxRequestEventCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AjaxRequestEvent &&
        this.typeWire == other.typeWire &&
        this.lengthComputable == other.lengthComputable &&
        this.loaded == other.loaded &&
        this.total == other.total;
  }

  @override
  int get hashCode =>
      Object.hashAll([typeWire, lengthComputable, loaded, total]);

  @override
  String toString() =>
      'AjaxRequestEvent(typeWire: ${typeWire}, lengthComputable: ${lengthComputable}, loaded: ${loaded}, total: ${total})';

  AjaxRequestEventType? get type => _typeFromJson(typeWire);

  static ZorphyBoundaryResult<AjaxRequestEvent> fromWire(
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
      return BoundaryErr<AjaxRequestEvent>(
        targetType: 'AjaxRequestEvent',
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
          'type',
          'lengthComputable',
          'loaded',
          'total',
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
    final Object? raw_typeWire = rawMap['type'];
    Object? _typeWire;
    if (raw_typeWire != null) {
      _typeWire = _boundaryAs<Object>(
        raw_typeWire,
        typeWirePointer,
        violations,
      );
    }
    final Object? raw_lengthComputable = rawMap['lengthComputable'];
    bool? _lengthComputable;
    if (raw_lengthComputable != null) {
      _lengthComputable = _boundaryAs<bool>(
        raw_lengthComputable,
        lengthComputablePointer,
        violations,
      );
    }
    final Object? raw_loaded = rawMap['loaded'];
    int? _loaded;
    if (raw_loaded != null) {
      _loaded = _boundaryAs<int>(raw_loaded, loadedPointer, violations);
    }
    final Object? raw_total = rawMap['total'];
    int? _total;
    if (raw_total != null) {
      _total = _boundaryAs<int>(raw_total, totalPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<AjaxRequestEvent>(
        targetType: 'AjaxRequestEvent',
        violations: violations,
      );
    }
    return BoundaryOk<AjaxRequestEvent>(
      AjaxRequestEvent.fromTrusted(
        typeWire: _typeWire,
        lengthComputable: _lengthComputable,
        loaded: _loaded,
        total: _total,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding AjaxRequestEvent',
      );
    }
    final map = <String, Object?>{};
    final _typeWire = this.typeWire;
    if (_typeWire != null) {
      map['type'] = _typeWire;
    }
    final _lengthComputable = this.lengthComputable;
    if (_lengthComputable != null) {
      map['lengthComputable'] = _lengthComputable;
    }
    final _loaded = this.loaded;
    if (_loaded != null) {
      map['loaded'] = _loaded;
    }
    final _total = this.total;
    if (_total != null) {
      map['total'] = _total;
    }
    return map;
  }

  static ZorphyBoundaryResult<AjaxRequestEvent> fromJson(
    Map<String, dynamic> json,
  ) {
    return AjaxRequestEvent.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [AjaxRequestEvent].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<AjaxRequestEvent, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      typeWirePointer => ZorphyLens<AjaxRequestEvent, Object?>(
        path: typeWirePointer,
        get: (root) => root.typeWire,
        set: (root, value) => root.copyWith(typeWire: value as Object?),
      ),
      lengthComputablePointer => ZorphyLens<AjaxRequestEvent, Object?>(
        path: lengthComputablePointer,
        get: (root) => root.lengthComputable,
        set: (root, value) => root.copyWith(lengthComputable: value as bool?),
      ),
      loadedPointer => ZorphyLens<AjaxRequestEvent, Object?>(
        path: loadedPointer,
        get: (root) => root.loaded,
        set: (root, value) => root.copyWith(loaded: value as int?),
      ),
      totalPointer => ZorphyLens<AjaxRequestEvent, Object?>(
        path: totalPointer,
        get: (root) => root.total,
        set: (root, value) => root.copyWith(total: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class AjaxRequestEventCopyWith {
  AjaxRequestEvent call({
    Object? typeWire,
    bool? lengthComputable,
    int? loaded,
    int? total,
  });
}

final class _AjaxRequestEventCopyWith implements AjaxRequestEventCopyWith {
  const _AjaxRequestEventCopyWith(this._value);

  final AjaxRequestEvent _value;

  @override
  AjaxRequestEvent call({
    Object? typeWire = _sentinel,
    Object? lengthComputable = _sentinel,
    Object? loaded = _sentinel,
    Object? total = _sentinel,
  }) {
    _value;
    return AjaxRequestEvent.fromTrusted(
      typeWire: _zorphyCopyWithIdentical(typeWire, _sentinel)
          ? _value.typeWire
          : typeWire as Object?,
      lengthComputable: _zorphyCopyWithIdentical(lengthComputable, _sentinel)
          ? _value.lengthComputable
          : lengthComputable as bool?,
      loaded: _zorphyCopyWithIdentical(loaded, _sentinel)
          ? _value.loaded
          : loaded as int?,
      total: _zorphyCopyWithIdentical(total, _sentinel)
          ? _value.total
          : total as int?,
    );
  }
}

class AjaxRequestEventMockData {
  AjaxRequestEventMockData._();

  static AjaxRequestEvent single({int seed = 0, int depth = 0}) {
    return AjaxRequestEvent.fromTrusted(
      lengthComputable: seed.isEven,
      loaded: seed % 97 + 197,
      total: seed % 97 + 828,
    );
  }

  static AjaxRequestEvent? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<AjaxRequestEvent> list({int count = 10}) {
    return List<AjaxRequestEvent>.generate(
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

/// Typed lenses over [AjaxRequestEvent] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `AjaxRequestEvent.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class AjaxRequestEventLenses {
  const AjaxRequestEventLenses();

  ZorphyLens<AjaxRequestEvent, Object?> get typeWire =>
      const ZorphyLens<AjaxRequestEvent, Object?>(
        path: AjaxRequestEvent.typeWirePointer,
        get: _getTypeWire,
        set: _setTypeWire,
      );

  static Object? _getTypeWire(AjaxRequestEvent root) => root.typeWire;

  static AjaxRequestEvent _setTypeWire(AjaxRequestEvent root, Object? value) =>
      root.copyWith(typeWire: value);

  ZorphyLens<AjaxRequestEvent, bool?> get lengthComputable =>
      const ZorphyLens<AjaxRequestEvent, bool?>(
        path: AjaxRequestEvent.lengthComputablePointer,
        get: _getLengthComputable,
        set: _setLengthComputable,
      );

  static bool? _getLengthComputable(AjaxRequestEvent root) =>
      root.lengthComputable;

  static AjaxRequestEvent _setLengthComputable(
    AjaxRequestEvent root,
    bool? value,
  ) => root.copyWith(lengthComputable: value);

  ZorphyLens<AjaxRequestEvent, int?> get loaded =>
      const ZorphyLens<AjaxRequestEvent, int?>(
        path: AjaxRequestEvent.loadedPointer,
        get: _getLoaded,
        set: _setLoaded,
      );

  static int? _getLoaded(AjaxRequestEvent root) => root.loaded;

  static AjaxRequestEvent _setLoaded(AjaxRequestEvent root, int? value) =>
      root.copyWith(loaded: value);

  ZorphyLens<AjaxRequestEvent, int?> get total =>
      const ZorphyLens<AjaxRequestEvent, int?>(
        path: AjaxRequestEvent.totalPointer,
        get: _getTotal,
        set: _setTotal,
      );

  static int? _getTotal(AjaxRequestEvent root) => root.total;

  static AjaxRequestEvent _setTotal(AjaxRequestEvent root, int? value) =>
      root.copyWith(total: value);
}

/// Typed field descriptors over [AjaxRequestEvent] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `AjaxRequestEventFields.all`.
abstract final class AjaxRequestEventFields {
  static const ZorphyField<AjaxRequestEvent, Object?> typeWire =
      ZorphyField<AjaxRequestEvent, Object?>(
        name: 'typeWire',
        jsonKey: 'type',
        pointer: AjaxRequestEvent.typeWirePointer,
        wireName: 'type',
        get: _getTypeWire,
        set: _setTypeWire,
      );

  static const ZorphyField<AjaxRequestEvent, bool?> lengthComputable =
      ZorphyField<AjaxRequestEvent, bool?>(
        name: 'lengthComputable',
        jsonKey: 'lengthComputable',
        pointer: AjaxRequestEvent.lengthComputablePointer,
        get: _getLengthComputable,
        set: _setLengthComputable,
      );

  static const ZorphyField<AjaxRequestEvent, int?> loaded =
      ZorphyField<AjaxRequestEvent, int?>(
        name: 'loaded',
        jsonKey: 'loaded',
        pointer: AjaxRequestEvent.loadedPointer,
        get: _getLoaded,
        set: _setLoaded,
      );

  static const ZorphyField<AjaxRequestEvent, int?> total =
      ZorphyField<AjaxRequestEvent, int?>(
        name: 'total',
        jsonKey: 'total',
        pointer: AjaxRequestEvent.totalPointer,
        get: _getTotal,
        set: _setTotal,
      );

  static final List<ZorphyField<AjaxRequestEvent, Object?>> all =
      List.unmodifiable([
        typeWire.asObject,
        lengthComputable.asObject,
        loaded.asObject,
        total.asObject,
      ]);

  static Object? _getTypeWire(AjaxRequestEvent root) => root.typeWire;

  static AjaxRequestEvent _setTypeWire(AjaxRequestEvent root, Object? value) =>
      root.copyWith(typeWire: value);

  static bool? _getLengthComputable(AjaxRequestEvent root) =>
      root.lengthComputable;

  static AjaxRequestEvent _setLengthComputable(
    AjaxRequestEvent root,
    bool? value,
  ) => root.copyWith(lengthComputable: value);

  static int? _getLoaded(AjaxRequestEvent root) => root.loaded;

  static AjaxRequestEvent _setLoaded(AjaxRequestEvent root, int? value) =>
      root.copyWith(loaded: value);

  static int? _getTotal(AjaxRequestEvent root) => root.total;

  static AjaxRequestEvent _setTotal(AjaxRequestEvent root, int? value) =>
      root.copyWith(total: value);
}
