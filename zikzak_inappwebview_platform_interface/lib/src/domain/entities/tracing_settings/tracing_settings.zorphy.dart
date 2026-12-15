// dart format width=80
part of 'tracing_settings.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class TracingSettings
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$TracingSettingsRich {
  const TracingSettings.fromTrusted({
    this.categoriesWire,
    this.tracingModeWire,
  });

  final Object? categoriesWire;

  final Object? tracingModeWire;

  static const TracingSettingsLenses lenses = TracingSettingsLenses();

  static const String categoriesWirePointer = '/categories';

  static const String tracingModeWirePointer = '/tracingMode';

  TracingSettingsCopyWith get copyWith => _TracingSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TracingSettings &&
        this.categoriesWire == other.categoriesWire &&
        this.tracingModeWire == other.tracingModeWire;
  }

  @override
  int get hashCode => Object.hashAll([categoriesWire, tracingModeWire]);

  @override
  String toString() =>
      'TracingSettings(categoriesWire: ${categoriesWire}, tracingModeWire: ${tracingModeWire})';

  List<dynamic> get categories =>
      _deserializeCategories(categoriesWire as List<dynamic>);

  TracingMode? get tracingMode => _tracingModeFromJson(tracingModeWire);

  static ZorphyBoundaryResult<TracingSettings> fromWire(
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
      return BoundaryErr<TracingSettings>(
        targetType: 'TracingSettings',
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
        if (!<String>{'categories', 'tracingMode'}.contains(key)) {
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
    final Object? raw_categoriesWire = rawMap['categories'];
    Object? _categoriesWire;
    if (raw_categoriesWire != null) {
      _categoriesWire = _boundaryAs<Object>(
        raw_categoriesWire,
        categoriesWirePointer,
        violations,
      );
    }
    final Object? raw_tracingModeWire = rawMap['tracingMode'];
    Object? _tracingModeWire;
    if (raw_tracingModeWire != null) {
      _tracingModeWire = _boundaryAs<Object>(
        raw_tracingModeWire,
        tracingModeWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<TracingSettings>(
        targetType: 'TracingSettings',
        violations: violations,
      );
    }
    return BoundaryOk<TracingSettings>(
      TracingSettings.fromTrusted(
        categoriesWire: _categoriesWire,
        tracingModeWire: _tracingModeWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding TracingSettings',
      );
    }
    final map = <String, Object?>{};
    final _categoriesWire = this.categoriesWire;
    if (_categoriesWire != null) {
      map['categories'] = _categoriesWire;
    }
    final _tracingModeWire = this.tracingModeWire;
    if (_tracingModeWire != null) {
      map['tracingMode'] = _tracingModeWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<TracingSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return TracingSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [TracingSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<TracingSettings, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      categoriesWirePointer => ZorphyLens<TracingSettings, Object?>(
        path: categoriesWirePointer,
        get: (root) => root.categoriesWire,
        set: (root, value) => root.copyWith(categoriesWire: value as Object?),
      ),
      tracingModeWirePointer => ZorphyLens<TracingSettings, Object?>(
        path: tracingModeWirePointer,
        get: (root) => root.tracingModeWire,
        set: (root, value) => root.copyWith(tracingModeWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class TracingSettingsCopyWith {
  TracingSettings call({Object? categoriesWire, Object? tracingModeWire});
}

final class _TracingSettingsCopyWith implements TracingSettingsCopyWith {
  const _TracingSettingsCopyWith(this._value);

  final TracingSettings _value;

  @override
  TracingSettings call({
    Object? categoriesWire = _sentinel,
    Object? tracingModeWire = _sentinel,
  }) {
    _value;
    return TracingSettings.fromTrusted(
      categoriesWire: _zorphyCopyWithIdentical(categoriesWire, _sentinel)
          ? _value.categoriesWire
          : categoriesWire as Object?,
      tracingModeWire: _zorphyCopyWithIdentical(tracingModeWire, _sentinel)
          ? _value.tracingModeWire
          : tracingModeWire as Object?,
    );
  }
}

class TracingSettingsMockData {
  TracingSettingsMockData._();

  static TracingSettings single({int seed = 0, int depth = 0}) {
    return TracingSettings.fromTrusted();
  }

  static TracingSettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<TracingSettings> list({int count = 10}) {
    return List<TracingSettings>.generate(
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

/// Typed lenses over [TracingSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `TracingSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class TracingSettingsLenses {
  const TracingSettingsLenses();

  ZorphyLens<TracingSettings, Object?> get categoriesWire =>
      const ZorphyLens<TracingSettings, Object?>(
        path: TracingSettings.categoriesWirePointer,
        get: _getCategoriesWire,
        set: _setCategoriesWire,
      );

  static Object? _getCategoriesWire(TracingSettings root) =>
      root.categoriesWire;

  static TracingSettings _setCategoriesWire(
    TracingSettings root,
    Object? value,
  ) => root.copyWith(categoriesWire: value);

  ZorphyLens<TracingSettings, Object?> get tracingModeWire =>
      const ZorphyLens<TracingSettings, Object?>(
        path: TracingSettings.tracingModeWirePointer,
        get: _getTracingModeWire,
        set: _setTracingModeWire,
      );

  static Object? _getTracingModeWire(TracingSettings root) =>
      root.tracingModeWire;

  static TracingSettings _setTracingModeWire(
    TracingSettings root,
    Object? value,
  ) => root.copyWith(tracingModeWire: value);
}

/// Typed field descriptors over [TracingSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `TracingSettingsFields.all`.
abstract final class TracingSettingsFields {
  static const ZorphyField<TracingSettings, Object?> categoriesWire =
      ZorphyField<TracingSettings, Object?>(
        name: 'categoriesWire',
        jsonKey: 'categories',
        pointer: TracingSettings.categoriesWirePointer,
        wireName: 'categories',
        get: _getCategoriesWire,
        set: _setCategoriesWire,
      );

  static const ZorphyField<TracingSettings, Object?> tracingModeWire =
      ZorphyField<TracingSettings, Object?>(
        name: 'tracingModeWire',
        jsonKey: 'tracingMode',
        pointer: TracingSettings.tracingModeWirePointer,
        wireName: 'tracingMode',
        get: _getTracingModeWire,
        set: _setTracingModeWire,
      );

  static final List<ZorphyField<TracingSettings, Object?>> all =
      List.unmodifiable([categoriesWire.asObject, tracingModeWire.asObject]);

  static Object? _getCategoriesWire(TracingSettings root) =>
      root.categoriesWire;

  static TracingSettings _setCategoriesWire(
    TracingSettings root,
    Object? value,
  ) => root.copyWith(categoriesWire: value);

  static Object? _getTracingModeWire(TracingSettings root) =>
      root.tracingModeWire;

  static TracingSettings _setTracingModeWire(
    TracingSettings root,
    Object? value,
  ) => root.copyWith(tracingModeWire: value);
}
