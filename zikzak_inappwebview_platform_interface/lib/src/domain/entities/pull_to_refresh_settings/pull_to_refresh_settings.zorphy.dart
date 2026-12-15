// dart format width=80
part of 'pull_to_refresh_settings.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class PullToRefreshSettings
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$PullToRefreshSettingsRich {
  const PullToRefreshSettings.fromTrusted({
    this.enabled = true,
    this.colorWire,
    this.backgroundColorWire,
    this.distanceToTriggerSync,
    this.slingshotDistance,
    this.sizeWire,
    this.attributedTitleWire,
  });

  final bool? enabled;

  final Object? colorWire;

  final Object? backgroundColorWire;

  final int? distanceToTriggerSync;

  final int? slingshotDistance;

  final Object? sizeWire;

  final Object? attributedTitleWire;

  static const PullToRefreshSettingsLenses lenses =
      PullToRefreshSettingsLenses();

  static const String enabledPointer = '/enabled';

  static const String colorWirePointer = '/color';

  static const String backgroundColorWirePointer = '/backgroundColor';

  static const String distanceToTriggerSyncPointer = '/distanceToTriggerSync';

  static const String slingshotDistancePointer = '/slingshotDistance';

  static const String sizeWirePointer = '/size';

  static const String attributedTitleWirePointer = '/attributedTitle';

  PullToRefreshSettingsCopyWith get copyWith =>
      _PullToRefreshSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PullToRefreshSettings &&
        this.enabled == other.enabled &&
        this.colorWire == other.colorWire &&
        this.backgroundColorWire == other.backgroundColorWire &&
        this.distanceToTriggerSync == other.distanceToTriggerSync &&
        this.slingshotDistance == other.slingshotDistance &&
        this.sizeWire == other.sizeWire &&
        this.attributedTitleWire == other.attributedTitleWire;
  }

  @override
  int get hashCode => Object.hashAll([
    enabled,
    colorWire,
    backgroundColorWire,
    distanceToTriggerSync,
    slingshotDistance,
    sizeWire,
    attributedTitleWire,
  ]);

  @override
  String toString() =>
      'PullToRefreshSettings(enabled: ${enabled}, colorWire: ${colorWire}, backgroundColorWire: ${backgroundColorWire}, distanceToTriggerSync: ${distanceToTriggerSync}, slingshotDistance: ${slingshotDistance}, sizeWire: ${sizeWire}, attributedTitleWire: ${attributedTitleWire})';

  Color? get color => _colorFromJson(colorWire);

  Color? get backgroundColor => _colorFromJson(backgroundColorWire);

  PullToRefreshSize? get size => _sizeFromJson(sizeWire);

  AttributedString? get attributedTitle =>
      _attributedTitleFromJson(attributedTitleWire);

  static ZorphyBoundaryResult<PullToRefreshSettings> fromWire(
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
      return BoundaryErr<PullToRefreshSettings>(
        targetType: 'PullToRefreshSettings',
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
          'enabled',
          'color',
          'backgroundColor',
          'distanceToTriggerSync',
          'slingshotDistance',
          'size',
          'attributedTitle',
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
    final Object? raw_enabled = rawMap['enabled'];
    bool? _enabled;
    if (raw_enabled != null) {
      _enabled = _boundaryAs<bool>(raw_enabled, enabledPointer, violations);
    }
    final Object? raw_colorWire = rawMap['color'];
    Object? _colorWire;
    if (raw_colorWire != null) {
      _colorWire = _boundaryAs<Object>(
        raw_colorWire,
        colorWirePointer,
        violations,
      );
    }
    final Object? raw_backgroundColorWire = rawMap['backgroundColor'];
    Object? _backgroundColorWire;
    if (raw_backgroundColorWire != null) {
      _backgroundColorWire = _boundaryAs<Object>(
        raw_backgroundColorWire,
        backgroundColorWirePointer,
        violations,
      );
    }
    final Object? raw_distanceToTriggerSync = rawMap['distanceToTriggerSync'];
    int? _distanceToTriggerSync;
    if (raw_distanceToTriggerSync != null) {
      _distanceToTriggerSync = _boundaryAs<int>(
        raw_distanceToTriggerSync,
        distanceToTriggerSyncPointer,
        violations,
      );
    }
    final Object? raw_slingshotDistance = rawMap['slingshotDistance'];
    int? _slingshotDistance;
    if (raw_slingshotDistance != null) {
      _slingshotDistance = _boundaryAs<int>(
        raw_slingshotDistance,
        slingshotDistancePointer,
        violations,
      );
    }
    final Object? raw_sizeWire = rawMap['size'];
    Object? _sizeWire;
    if (raw_sizeWire != null) {
      _sizeWire = _boundaryAs<Object>(
        raw_sizeWire,
        sizeWirePointer,
        violations,
      );
    }
    final Object? raw_attributedTitleWire = rawMap['attributedTitle'];
    Object? _attributedTitleWire;
    if (raw_attributedTitleWire != null) {
      _attributedTitleWire = _boundaryAs<Object>(
        raw_attributedTitleWire,
        attributedTitleWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PullToRefreshSettings>(
        targetType: 'PullToRefreshSettings',
        violations: violations,
      );
    }
    return BoundaryOk<PullToRefreshSettings>(
      PullToRefreshSettings.fromTrusted(
        enabled: rawMap.containsKey('enabled')
            ? _enabled
            : _zorphyDefault_enabled(),
        colorWire: _colorWire,
        backgroundColorWire: _backgroundColorWire,
        distanceToTriggerSync: _distanceToTriggerSync,
        slingshotDistance: _slingshotDistance,
        sizeWire: _sizeWire,
        attributedTitleWire: _attributedTitleWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PullToRefreshSettings',
      );
    }
    final map = <String, Object?>{};
    final _enabled = this.enabled;
    map['enabled'] = _enabled == null ? null : _enabled;
    final _colorWire = this.colorWire;
    if (_colorWire != null) {
      map['color'] = _colorWire;
    }
    final _backgroundColorWire = this.backgroundColorWire;
    if (_backgroundColorWire != null) {
      map['backgroundColor'] = _backgroundColorWire;
    }
    final _distanceToTriggerSync = this.distanceToTriggerSync;
    if (_distanceToTriggerSync != null) {
      map['distanceToTriggerSync'] = _distanceToTriggerSync;
    }
    final _slingshotDistance = this.slingshotDistance;
    if (_slingshotDistance != null) {
      map['slingshotDistance'] = _slingshotDistance;
    }
    final _sizeWire = this.sizeWire;
    if (_sizeWire != null) {
      map['size'] = _sizeWire;
    }
    final _attributedTitleWire = this.attributedTitleWire;
    if (_attributedTitleWire != null) {
      map['attributedTitle'] = _attributedTitleWire;
    }
    return map;
  }

  static bool? _zorphyDefault_enabled() {
    return true;
  }

  static ZorphyBoundaryResult<PullToRefreshSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return PullToRefreshSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PullToRefreshSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PullToRefreshSettings, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      enabledPointer => ZorphyLens<PullToRefreshSettings, Object?>(
        path: enabledPointer,
        get: (root) => root.enabled,
        set: (root, value) => root.copyWith(enabled: value as bool?),
      ),
      colorWirePointer => ZorphyLens<PullToRefreshSettings, Object?>(
        path: colorWirePointer,
        get: (root) => root.colorWire,
        set: (root, value) => root.copyWith(colorWire: value as Object?),
      ),
      backgroundColorWirePointer => ZorphyLens<PullToRefreshSettings, Object?>(
        path: backgroundColorWirePointer,
        get: (root) => root.backgroundColorWire,
        set: (root, value) =>
            root.copyWith(backgroundColorWire: value as Object?),
      ),
      distanceToTriggerSyncPointer =>
        ZorphyLens<PullToRefreshSettings, Object?>(
          path: distanceToTriggerSyncPointer,
          get: (root) => root.distanceToTriggerSync,
          set: (root, value) =>
              root.copyWith(distanceToTriggerSync: value as int?),
        ),
      slingshotDistancePointer => ZorphyLens<PullToRefreshSettings, Object?>(
        path: slingshotDistancePointer,
        get: (root) => root.slingshotDistance,
        set: (root, value) => root.copyWith(slingshotDistance: value as int?),
      ),
      sizeWirePointer => ZorphyLens<PullToRefreshSettings, Object?>(
        path: sizeWirePointer,
        get: (root) => root.sizeWire,
        set: (root, value) => root.copyWith(sizeWire: value as Object?),
      ),
      attributedTitleWirePointer => ZorphyLens<PullToRefreshSettings, Object?>(
        path: attributedTitleWirePointer,
        get: (root) => root.attributedTitleWire,
        set: (root, value) =>
            root.copyWith(attributedTitleWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class PullToRefreshSettingsCopyWith {
  PullToRefreshSettings call({
    bool? enabled,
    Object? colorWire,
    Object? backgroundColorWire,
    int? distanceToTriggerSync,
    int? slingshotDistance,
    Object? sizeWire,
    Object? attributedTitleWire,
  });
}

final class _PullToRefreshSettingsCopyWith
    implements PullToRefreshSettingsCopyWith {
  const _PullToRefreshSettingsCopyWith(this._value);

  final PullToRefreshSettings _value;

  @override
  PullToRefreshSettings call({
    Object? enabled = _sentinel,
    Object? colorWire = _sentinel,
    Object? backgroundColorWire = _sentinel,
    Object? distanceToTriggerSync = _sentinel,
    Object? slingshotDistance = _sentinel,
    Object? sizeWire = _sentinel,
    Object? attributedTitleWire = _sentinel,
  }) {
    _value;
    return PullToRefreshSettings.fromTrusted(
      enabled: _zorphyCopyWithIdentical(enabled, _sentinel)
          ? _value.enabled
          : enabled as bool?,
      colorWire: _zorphyCopyWithIdentical(colorWire, _sentinel)
          ? _value.colorWire
          : colorWire as Object?,
      backgroundColorWire:
          _zorphyCopyWithIdentical(backgroundColorWire, _sentinel)
          ? _value.backgroundColorWire
          : backgroundColorWire as Object?,
      distanceToTriggerSync:
          _zorphyCopyWithIdentical(distanceToTriggerSync, _sentinel)
          ? _value.distanceToTriggerSync
          : distanceToTriggerSync as int?,
      slingshotDistance: _zorphyCopyWithIdentical(slingshotDistance, _sentinel)
          ? _value.slingshotDistance
          : slingshotDistance as int?,
      sizeWire: _zorphyCopyWithIdentical(sizeWire, _sentinel)
          ? _value.sizeWire
          : sizeWire as Object?,
      attributedTitleWire:
          _zorphyCopyWithIdentical(attributedTitleWire, _sentinel)
          ? _value.attributedTitleWire
          : attributedTitleWire as Object?,
    );
  }
}

class PullToRefreshSettingsMockData {
  PullToRefreshSettingsMockData._();

  static PullToRefreshSettings single({int seed = 0, int depth = 0}) {
    return PullToRefreshSettings.fromTrusted(
      enabled: (seed + 465) % 2 == 0,
      distanceToTriggerSync: seed % 97 + 595,
      slingshotDistance: seed % 97 + 88,
    );
  }

  static PullToRefreshSettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PullToRefreshSettings> list({int count = 10}) {
    return List<PullToRefreshSettings>.generate(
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

/// Typed lenses over [PullToRefreshSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PullToRefreshSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PullToRefreshSettingsLenses {
  const PullToRefreshSettingsLenses();

  ZorphyLens<PullToRefreshSettings, bool?> get enabled =>
      const ZorphyLens<PullToRefreshSettings, bool?>(
        path: PullToRefreshSettings.enabledPointer,
        get: _getEnabled,
        set: _setEnabled,
      );

  static bool? _getEnabled(PullToRefreshSettings root) => root.enabled;

  static PullToRefreshSettings _setEnabled(
    PullToRefreshSettings root,
    bool? value,
  ) => root.copyWith(enabled: value);

  ZorphyLens<PullToRefreshSettings, Object?> get colorWire =>
      const ZorphyLens<PullToRefreshSettings, Object?>(
        path: PullToRefreshSettings.colorWirePointer,
        get: _getColorWire,
        set: _setColorWire,
      );

  static Object? _getColorWire(PullToRefreshSettings root) => root.colorWire;

  static PullToRefreshSettings _setColorWire(
    PullToRefreshSettings root,
    Object? value,
  ) => root.copyWith(colorWire: value);

  ZorphyLens<PullToRefreshSettings, Object?> get backgroundColorWire =>
      const ZorphyLens<PullToRefreshSettings, Object?>(
        path: PullToRefreshSettings.backgroundColorWirePointer,
        get: _getBackgroundColorWire,
        set: _setBackgroundColorWire,
      );

  static Object? _getBackgroundColorWire(PullToRefreshSettings root) =>
      root.backgroundColorWire;

  static PullToRefreshSettings _setBackgroundColorWire(
    PullToRefreshSettings root,
    Object? value,
  ) => root.copyWith(backgroundColorWire: value);

  ZorphyLens<PullToRefreshSettings, int?> get distanceToTriggerSync =>
      const ZorphyLens<PullToRefreshSettings, int?>(
        path: PullToRefreshSettings.distanceToTriggerSyncPointer,
        get: _getDistanceToTriggerSync,
        set: _setDistanceToTriggerSync,
      );

  static int? _getDistanceToTriggerSync(PullToRefreshSettings root) =>
      root.distanceToTriggerSync;

  static PullToRefreshSettings _setDistanceToTriggerSync(
    PullToRefreshSettings root,
    int? value,
  ) => root.copyWith(distanceToTriggerSync: value);

  ZorphyLens<PullToRefreshSettings, int?> get slingshotDistance =>
      const ZorphyLens<PullToRefreshSettings, int?>(
        path: PullToRefreshSettings.slingshotDistancePointer,
        get: _getSlingshotDistance,
        set: _setSlingshotDistance,
      );

  static int? _getSlingshotDistance(PullToRefreshSettings root) =>
      root.slingshotDistance;

  static PullToRefreshSettings _setSlingshotDistance(
    PullToRefreshSettings root,
    int? value,
  ) => root.copyWith(slingshotDistance: value);

  ZorphyLens<PullToRefreshSettings, Object?> get sizeWire =>
      const ZorphyLens<PullToRefreshSettings, Object?>(
        path: PullToRefreshSettings.sizeWirePointer,
        get: _getSizeWire,
        set: _setSizeWire,
      );

  static Object? _getSizeWire(PullToRefreshSettings root) => root.sizeWire;

  static PullToRefreshSettings _setSizeWire(
    PullToRefreshSettings root,
    Object? value,
  ) => root.copyWith(sizeWire: value);

  ZorphyLens<PullToRefreshSettings, Object?> get attributedTitleWire =>
      const ZorphyLens<PullToRefreshSettings, Object?>(
        path: PullToRefreshSettings.attributedTitleWirePointer,
        get: _getAttributedTitleWire,
        set: _setAttributedTitleWire,
      );

  static Object? _getAttributedTitleWire(PullToRefreshSettings root) =>
      root.attributedTitleWire;

  static PullToRefreshSettings _setAttributedTitleWire(
    PullToRefreshSettings root,
    Object? value,
  ) => root.copyWith(attributedTitleWire: value);
}

/// Typed field descriptors over [PullToRefreshSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PullToRefreshSettingsFields.all`.
abstract final class PullToRefreshSettingsFields {
  static const ZorphyField<PullToRefreshSettings, bool?> enabled =
      ZorphyField<PullToRefreshSettings, bool?>(
        name: 'enabled',
        jsonKey: 'enabled',
        pointer: PullToRefreshSettings.enabledPointer,
        get: _getEnabled,
        set: _setEnabled,
      );

  static const ZorphyField<PullToRefreshSettings, Object?> colorWire =
      ZorphyField<PullToRefreshSettings, Object?>(
        name: 'colorWire',
        jsonKey: 'color',
        pointer: PullToRefreshSettings.colorWirePointer,
        wireName: 'color',
        get: _getColorWire,
        set: _setColorWire,
      );

  static const ZorphyField<PullToRefreshSettings, Object?> backgroundColorWire =
      ZorphyField<PullToRefreshSettings, Object?>(
        name: 'backgroundColorWire',
        jsonKey: 'backgroundColor',
        pointer: PullToRefreshSettings.backgroundColorWirePointer,
        wireName: 'backgroundColor',
        get: _getBackgroundColorWire,
        set: _setBackgroundColorWire,
      );

  static const ZorphyField<PullToRefreshSettings, int?> distanceToTriggerSync =
      ZorphyField<PullToRefreshSettings, int?>(
        name: 'distanceToTriggerSync',
        jsonKey: 'distanceToTriggerSync',
        pointer: PullToRefreshSettings.distanceToTriggerSyncPointer,
        get: _getDistanceToTriggerSync,
        set: _setDistanceToTriggerSync,
      );

  static const ZorphyField<PullToRefreshSettings, int?> slingshotDistance =
      ZorphyField<PullToRefreshSettings, int?>(
        name: 'slingshotDistance',
        jsonKey: 'slingshotDistance',
        pointer: PullToRefreshSettings.slingshotDistancePointer,
        get: _getSlingshotDistance,
        set: _setSlingshotDistance,
      );

  static const ZorphyField<PullToRefreshSettings, Object?> sizeWire =
      ZorphyField<PullToRefreshSettings, Object?>(
        name: 'sizeWire',
        jsonKey: 'size',
        pointer: PullToRefreshSettings.sizeWirePointer,
        wireName: 'size',
        get: _getSizeWire,
        set: _setSizeWire,
      );

  static const ZorphyField<PullToRefreshSettings, Object?> attributedTitleWire =
      ZorphyField<PullToRefreshSettings, Object?>(
        name: 'attributedTitleWire',
        jsonKey: 'attributedTitle',
        pointer: PullToRefreshSettings.attributedTitleWirePointer,
        wireName: 'attributedTitle',
        get: _getAttributedTitleWire,
        set: _setAttributedTitleWire,
      );

  static final List<ZorphyField<PullToRefreshSettings, Object?>> all =
      List.unmodifiable([
        enabled.asObject,
        colorWire.asObject,
        backgroundColorWire.asObject,
        distanceToTriggerSync.asObject,
        slingshotDistance.asObject,
        sizeWire.asObject,
        attributedTitleWire.asObject,
      ]);

  static bool? _getEnabled(PullToRefreshSettings root) => root.enabled;

  static PullToRefreshSettings _setEnabled(
    PullToRefreshSettings root,
    bool? value,
  ) => root.copyWith(enabled: value);

  static Object? _getColorWire(PullToRefreshSettings root) => root.colorWire;

  static PullToRefreshSettings _setColorWire(
    PullToRefreshSettings root,
    Object? value,
  ) => root.copyWith(colorWire: value);

  static Object? _getBackgroundColorWire(PullToRefreshSettings root) =>
      root.backgroundColorWire;

  static PullToRefreshSettings _setBackgroundColorWire(
    PullToRefreshSettings root,
    Object? value,
  ) => root.copyWith(backgroundColorWire: value);

  static int? _getDistanceToTriggerSync(PullToRefreshSettings root) =>
      root.distanceToTriggerSync;

  static PullToRefreshSettings _setDistanceToTriggerSync(
    PullToRefreshSettings root,
    int? value,
  ) => root.copyWith(distanceToTriggerSync: value);

  static int? _getSlingshotDistance(PullToRefreshSettings root) =>
      root.slingshotDistance;

  static PullToRefreshSettings _setSlingshotDistance(
    PullToRefreshSettings root,
    int? value,
  ) => root.copyWith(slingshotDistance: value);

  static Object? _getSizeWire(PullToRefreshSettings root) => root.sizeWire;

  static PullToRefreshSettings _setSizeWire(
    PullToRefreshSettings root,
    Object? value,
  ) => root.copyWith(sizeWire: value);

  static Object? _getAttributedTitleWire(PullToRefreshSettings root) =>
      root.attributedTitleWire;

  static PullToRefreshSettings _setAttributedTitleWire(
    PullToRefreshSettings root,
    Object? value,
  ) => root.copyWith(attributedTitleWire: value);
}
