// dart format width=80
part of 'screenshot_configuration.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class ScreenshotConfiguration
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const ScreenshotConfiguration.fromTrusted({
    this.rect,
    this.snapshotWidth,
    this.compressFormat = CompressFormat.PNG,
    this.quality = 100,
    this.afterScreenUpdates = true,
  });

  final InAppWebViewRect? rect;

  final double? snapshotWidth;

  final CompressFormat compressFormat;

  final int quality;

  final bool afterScreenUpdates;

  static const ScreenshotConfigurationLenses lenses =
      ScreenshotConfigurationLenses();

  static const String rectPointer = '/rect';

  static const String snapshotWidthPointer = '/snapshotWidth';

  static const String compressFormatPointer = '/compressFormat';

  static const String qualityPointer = '/quality';

  static const String afterScreenUpdatesPointer = '/afterScreenUpdates';

  ScreenshotConfigurationCopyWith get copyWith =>
      _ScreenshotConfigurationCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ScreenshotConfiguration &&
        this.rect == other.rect &&
        this.snapshotWidth == other.snapshotWidth &&
        this.compressFormat == other.compressFormat &&
        this.quality == other.quality &&
        this.afterScreenUpdates == other.afterScreenUpdates;
  }

  @override
  int get hashCode => Object.hashAll([
    rect,
    snapshotWidth,
    compressFormat,
    quality,
    afterScreenUpdates,
  ]);

  @override
  String toString() =>
      'ScreenshotConfiguration(rect: ${rect}, snapshotWidth: ${snapshotWidth}, compressFormat: ${compressFormat}, quality: ${quality}, afterScreenUpdates: ${afterScreenUpdates})';

  static ZorphyBoundaryResult<ScreenshotConfiguration> fromWire(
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
      return BoundaryErr<ScreenshotConfiguration>(
        targetType: 'ScreenshotConfiguration',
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
          'rect',
          'snapshotWidth',
          'compressFormat',
          'quality',
          'afterScreenUpdates',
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
    final Object? raw_rect = rawMap['rect'];
    InAppWebViewRect? _rect;
    if (raw_rect != null) {
      final map_rect = _boundaryObject(raw_rect, rectPointer, violations);
      if (map_rect != null) {
        InAppWebViewRect.fromWire(
          map_rect,
          mode: mode,
          depth: depth + 1,
          maxDepth: maxDepth,
        ).fold(
          (value) {
            _rect = value;
          },
          (error) =>
              violations.addAll(_boundaryPrefix(error.violations, rectPointer)),
        );
      }
    }
    final Object? raw_snapshotWidth = rawMap['snapshotWidth'];
    double? _snapshotWidth;
    if (raw_snapshotWidth != null) {
      _snapshotWidth = _boundaryDouble(
        raw_snapshotWidth,
        snapshotWidthPointer,
        violations,
      );
    }
    final Object? raw_compressFormat = rawMap['compressFormat'];
    CompressFormat? _compressFormat;
    if (rawMap.containsKey('compressFormat')) {
      _compressFormat = ZorphyPatchWire.enumByName<CompressFormat>(
        CompressFormat.values,
        raw_compressFormat,
        compressFormatPointer,
        violations,
      );
    }
    final Object? raw_quality = rawMap['quality'];
    int? _quality;
    if (rawMap.containsKey('quality')) {
      _quality = _boundaryAs<int>(raw_quality, qualityPointer, violations);
    }
    final Object? raw_afterScreenUpdates = rawMap['afterScreenUpdates'];
    bool? _afterScreenUpdates;
    if (rawMap.containsKey('afterScreenUpdates')) {
      _afterScreenUpdates = _boundaryAs<bool>(
        raw_afterScreenUpdates,
        afterScreenUpdatesPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ScreenshotConfiguration>(
        targetType: 'ScreenshotConfiguration',
        violations: violations,
      );
    }
    return BoundaryOk<ScreenshotConfiguration>(
      ScreenshotConfiguration.fromTrusted(
        rect: _rect,
        snapshotWidth: _snapshotWidth,
        compressFormat: rawMap.containsKey('compressFormat')
            ? _compressFormat!
            : _zorphyDefault_compressFormat(),
        quality: rawMap.containsKey('quality')
            ? _quality!
            : _zorphyDefault_quality(),
        afterScreenUpdates: rawMap.containsKey('afterScreenUpdates')
            ? _afterScreenUpdates!
            : _zorphyDefault_afterScreenUpdates(),
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ScreenshotConfiguration',
      );
    }
    final map = <String, Object?>{};
    final _rect = this.rect;
    if (_rect != null) {
      map['rect'] = _rect.toWire(depth: depth + 1, maxDepth: maxDepth);
    }
    final _snapshotWidth = this.snapshotWidth;
    if (_snapshotWidth != null) {
      map['snapshotWidth'] = _snapshotWidth;
    }
    map['compressFormat'] = this.compressFormat.name;
    map['quality'] = this.quality;
    map['afterScreenUpdates'] = this.afterScreenUpdates;
    return map;
  }

  static CompressFormat _zorphyDefault_compressFormat() {
    return CompressFormat.PNG;
  }

  static int _zorphyDefault_quality() {
    return 100;
  }

  static bool _zorphyDefault_afterScreenUpdates() {
    return true;
  }

  static ZorphyBoundaryResult<ScreenshotConfiguration> fromJson(
    Map<String, dynamic> json,
  ) {
    return ScreenshotConfiguration.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ScreenshotConfiguration].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ScreenshotConfiguration, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      rectPointer => ZorphyLens<ScreenshotConfiguration, Object?>(
        path: rectPointer,
        get: (root) => root.rect,
        set: (root, value) => root.copyWith(rect: value as InAppWebViewRect?),
      ),
      snapshotWidthPointer => ZorphyLens<ScreenshotConfiguration, Object?>(
        path: snapshotWidthPointer,
        get: (root) => root.snapshotWidth,
        set: (root, value) => root.copyWith(snapshotWidth: value as double?),
      ),
      compressFormatPointer => ZorphyLens<ScreenshotConfiguration, Object?>(
        path: compressFormatPointer,
        get: (root) => root.compressFormat,
        set: (root, value) =>
            root.copyWith(compressFormat: value as CompressFormat),
      ),
      qualityPointer => ZorphyLens<ScreenshotConfiguration, Object?>(
        path: qualityPointer,
        get: (root) => root.quality,
        set: (root, value) => root.copyWith(quality: value as int),
      ),
      afterScreenUpdatesPointer => ZorphyLens<ScreenshotConfiguration, Object?>(
        path: afterScreenUpdatesPointer,
        get: (root) => root.afterScreenUpdates,
        set: (root, value) => root.copyWith(afterScreenUpdates: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class ScreenshotConfigurationCopyWith {
  ScreenshotConfiguration call({
    InAppWebViewRect? rect,
    double? snapshotWidth,
    CompressFormat? compressFormat,
    int? quality,
    bool? afterScreenUpdates,
  });
}

final class _ScreenshotConfigurationCopyWith
    implements ScreenshotConfigurationCopyWith {
  const _ScreenshotConfigurationCopyWith(this._value);

  final ScreenshotConfiguration _value;

  @override
  ScreenshotConfiguration call({
    Object? rect = _sentinel,
    Object? snapshotWidth = _sentinel,
    Object? compressFormat,
    Object? quality,
    Object? afterScreenUpdates,
  }) {
    _value;
    return ScreenshotConfiguration.fromTrusted(
      rect: _zorphyCopyWithIdentical(rect, _sentinel)
          ? _value.rect
          : rect as InAppWebViewRect?,
      snapshotWidth: _zorphyCopyWithIdentical(snapshotWidth, _sentinel)
          ? _value.snapshotWidth
          : snapshotWidth as double?,
      compressFormat: compressFormat == null
          ? _value.compressFormat
          : compressFormat as CompressFormat,
      quality: quality == null ? _value.quality : quality as int,
      afterScreenUpdates: afterScreenUpdates == null
          ? _value.afterScreenUpdates
          : afterScreenUpdates as bool,
    );
  }
}

class ScreenshotConfigurationMockData {
  ScreenshotConfigurationMockData._();

  static ScreenshotConfiguration single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'ScreenshotConfigurationMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return ScreenshotConfiguration.fromTrusted(
      rect: InAppWebViewRectMockData.maybeSingle(seed: seed, depth: depth + 1),
      snapshotWidth: (seed % 97 + 322).toDouble() + 0.5,
      compressFormat:
          CompressFormat.values[seed % CompressFormat.values.length],
      quality: seed % 97 + 207,
      afterScreenUpdates: seed.isEven,
    );
  }

  static ScreenshotConfiguration? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ScreenshotConfiguration> list({int count = 10}) {
    return List<ScreenshotConfiguration>.generate(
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

List<FieldViolation> _boundaryPrefix(
  List<FieldViolation> violations,
  String path,
) {
  return violations
      .map(
        (violation) => FieldViolation(
          path: path + violation.path,
          expected: violation.expected,
          actual: violation.actual,
          code: violation.code,
        ),
      )
      .toList();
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

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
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

/// Typed lenses over [ScreenshotConfiguration] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ScreenshotConfiguration.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ScreenshotConfigurationLenses {
  const ScreenshotConfigurationLenses();

  ZorphyLens<ScreenshotConfiguration, InAppWebViewRect?> get rect =>
      const ZorphyLens<ScreenshotConfiguration, InAppWebViewRect?>(
        path: ScreenshotConfiguration.rectPointer,
        get: _getRect,
        set: _setRect,
      );

  static InAppWebViewRect? _getRect(ScreenshotConfiguration root) => root.rect;

  static ScreenshotConfiguration _setRect(
    ScreenshotConfiguration root,
    InAppWebViewRect? value,
  ) => root.copyWith(rect: value);

  ZorphyLens<ScreenshotConfiguration, double?> get snapshotWidth =>
      const ZorphyLens<ScreenshotConfiguration, double?>(
        path: ScreenshotConfiguration.snapshotWidthPointer,
        get: _getSnapshotWidth,
        set: _setSnapshotWidth,
      );

  static double? _getSnapshotWidth(ScreenshotConfiguration root) =>
      root.snapshotWidth;

  static ScreenshotConfiguration _setSnapshotWidth(
    ScreenshotConfiguration root,
    double? value,
  ) => root.copyWith(snapshotWidth: value);

  ZorphyLens<ScreenshotConfiguration, CompressFormat> get compressFormat =>
      const ZorphyLens<ScreenshotConfiguration, CompressFormat>(
        path: ScreenshotConfiguration.compressFormatPointer,
        get: _getCompressFormat,
        set: _setCompressFormat,
      );

  static CompressFormat _getCompressFormat(ScreenshotConfiguration root) =>
      root.compressFormat;

  static ScreenshotConfiguration _setCompressFormat(
    ScreenshotConfiguration root,
    CompressFormat value,
  ) => root.copyWith(compressFormat: value);

  ZorphyLens<ScreenshotConfiguration, int> get quality =>
      const ZorphyLens<ScreenshotConfiguration, int>(
        path: ScreenshotConfiguration.qualityPointer,
        get: _getQuality,
        set: _setQuality,
      );

  static int _getQuality(ScreenshotConfiguration root) => root.quality;

  static ScreenshotConfiguration _setQuality(
    ScreenshotConfiguration root,
    int value,
  ) => root.copyWith(quality: value);

  ZorphyLens<ScreenshotConfiguration, bool> get afterScreenUpdates =>
      const ZorphyLens<ScreenshotConfiguration, bool>(
        path: ScreenshotConfiguration.afterScreenUpdatesPointer,
        get: _getAfterScreenUpdates,
        set: _setAfterScreenUpdates,
      );

  static bool _getAfterScreenUpdates(ScreenshotConfiguration root) =>
      root.afterScreenUpdates;

  static ScreenshotConfiguration _setAfterScreenUpdates(
    ScreenshotConfiguration root,
    bool value,
  ) => root.copyWith(afterScreenUpdates: value);
}

/// Typed field descriptors over [ScreenshotConfiguration] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ScreenshotConfigurationFields.all`.
abstract final class ScreenshotConfigurationFields {
  static const ZorphyField<ScreenshotConfiguration, InAppWebViewRect?> rect =
      ZorphyField<ScreenshotConfiguration, InAppWebViewRect?>(
        name: 'rect',
        jsonKey: 'rect',
        pointer: ScreenshotConfiguration.rectPointer,
        get: _getRect,
        set: _setRect,
      );

  static const ZorphyField<ScreenshotConfiguration, double?> snapshotWidth =
      ZorphyField<ScreenshotConfiguration, double?>(
        name: 'snapshotWidth',
        jsonKey: 'snapshotWidth',
        pointer: ScreenshotConfiguration.snapshotWidthPointer,
        get: _getSnapshotWidth,
        set: _setSnapshotWidth,
      );

  static const ZorphyField<ScreenshotConfiguration, CompressFormat>
  compressFormat = ZorphyField<ScreenshotConfiguration, CompressFormat>(
    name: 'compressFormat',
    jsonKey: 'compressFormat',
    pointer: ScreenshotConfiguration.compressFormatPointer,
    get: _getCompressFormat,
    set: _setCompressFormat,
  );

  static const ZorphyField<ScreenshotConfiguration, int> quality =
      ZorphyField<ScreenshotConfiguration, int>(
        name: 'quality',
        jsonKey: 'quality',
        pointer: ScreenshotConfiguration.qualityPointer,
        get: _getQuality,
        set: _setQuality,
      );

  static const ZorphyField<ScreenshotConfiguration, bool> afterScreenUpdates =
      ZorphyField<ScreenshotConfiguration, bool>(
        name: 'afterScreenUpdates',
        jsonKey: 'afterScreenUpdates',
        pointer: ScreenshotConfiguration.afterScreenUpdatesPointer,
        get: _getAfterScreenUpdates,
        set: _setAfterScreenUpdates,
      );

  static final List<ZorphyField<ScreenshotConfiguration, Object?>> all =
      List.unmodifiable([
        rect.asObject,
        snapshotWidth.asObject,
        compressFormat.asObject,
        quality.asObject,
        afterScreenUpdates.asObject,
      ]);

  static InAppWebViewRect? _getRect(ScreenshotConfiguration root) => root.rect;

  static ScreenshotConfiguration _setRect(
    ScreenshotConfiguration root,
    InAppWebViewRect? value,
  ) => root.copyWith(rect: value);

  static double? _getSnapshotWidth(ScreenshotConfiguration root) =>
      root.snapshotWidth;

  static ScreenshotConfiguration _setSnapshotWidth(
    ScreenshotConfiguration root,
    double? value,
  ) => root.copyWith(snapshotWidth: value);

  static CompressFormat _getCompressFormat(ScreenshotConfiguration root) =>
      root.compressFormat;

  static ScreenshotConfiguration _setCompressFormat(
    ScreenshotConfiguration root,
    CompressFormat value,
  ) => root.copyWith(compressFormat: value);

  static int _getQuality(ScreenshotConfiguration root) => root.quality;

  static ScreenshotConfiguration _setQuality(
    ScreenshotConfiguration root,
    int value,
  ) => root.copyWith(quality: value);

  static bool _getAfterScreenUpdates(ScreenshotConfiguration root) =>
      root.afterScreenUpdates;

  static ScreenshotConfiguration _setAfterScreenUpdates(
    ScreenshotConfiguration root,
    bool value,
  ) => root.copyWith(afterScreenUpdates: value);
}
