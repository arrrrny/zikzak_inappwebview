// dart format width=80
part of 'loaded_resource.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class LoadedResource
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$LoadedResourceRich {
  const LoadedResource.fromTrusted({
    this.initiatorType,
    this.urlWire,
    this.startTime,
    this.duration,
  });

  final String? initiatorType;

  final Object? urlWire;

  final double? startTime;

  final double? duration;

  static const LoadedResourceLenses lenses = LoadedResourceLenses();

  static const String initiatorTypePointer = '/initiatorType';

  static const String urlWirePointer = '/url';

  static const String startTimePointer = '/startTime';

  static const String durationPointer = '/duration';

  LoadedResourceCopyWith get copyWith => _LoadedResourceCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LoadedResource &&
        this.initiatorType == other.initiatorType &&
        this.urlWire == other.urlWire &&
        this.startTime == other.startTime &&
        this.duration == other.duration;
  }

  @override
  int get hashCode =>
      Object.hashAll([initiatorType, urlWire, startTime, duration]);

  @override
  String toString() =>
      'LoadedResource(initiatorType: ${initiatorType}, urlWire: ${urlWire}, startTime: ${startTime}, duration: ${duration})';

  WebUri? get url => _urlFromJson(urlWire);

  static ZorphyBoundaryResult<LoadedResource> fromWire(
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
      return BoundaryErr<LoadedResource>(
        targetType: 'LoadedResource',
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
          'initiatorType',
          'url',
          'startTime',
          'duration',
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
    final Object? raw_initiatorType = rawMap['initiatorType'];
    String? _initiatorType;
    if (raw_initiatorType != null) {
      _initiatorType = _boundaryAs<String>(
        raw_initiatorType,
        initiatorTypePointer,
        violations,
      );
    }
    final Object? raw_urlWire = rawMap['url'];
    Object? _urlWire;
    if (raw_urlWire != null) {
      _urlWire = _boundaryAs<Object>(raw_urlWire, urlWirePointer, violations);
    }
    final Object? raw_startTime = rawMap['startTime'];
    double? _startTime;
    if (raw_startTime != null) {
      _startTime = _boundaryDouble(raw_startTime, startTimePointer, violations);
    }
    final Object? raw_duration = rawMap['duration'];
    double? _duration;
    if (raw_duration != null) {
      _duration = _boundaryDouble(raw_duration, durationPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<LoadedResource>(
        targetType: 'LoadedResource',
        violations: violations,
      );
    }
    return BoundaryOk<LoadedResource>(
      LoadedResource.fromTrusted(
        initiatorType: _initiatorType,
        urlWire: _urlWire,
        startTime: _startTime,
        duration: _duration,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding LoadedResource',
      );
    }
    final map = <String, Object?>{};
    final _initiatorType = this.initiatorType;
    if (_initiatorType != null) {
      map['initiatorType'] = _initiatorType;
    }
    final _urlWire = this.urlWire;
    if (_urlWire != null) {
      map['url'] = _urlWire;
    }
    final _startTime = this.startTime;
    if (_startTime != null) {
      map['startTime'] = _startTime;
    }
    final _duration = this.duration;
    if (_duration != null) {
      map['duration'] = _duration;
    }
    return map;
  }

  static ZorphyBoundaryResult<LoadedResource> fromJson(
    Map<String, dynamic> json,
  ) {
    return LoadedResource.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [LoadedResource].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<LoadedResource, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      initiatorTypePointer => ZorphyLens<LoadedResource, Object?>(
        path: initiatorTypePointer,
        get: (root) => root.initiatorType,
        set: (root, value) => root.copyWith(initiatorType: value as String?),
      ),
      urlWirePointer => ZorphyLens<LoadedResource, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      startTimePointer => ZorphyLens<LoadedResource, Object?>(
        path: startTimePointer,
        get: (root) => root.startTime,
        set: (root, value) => root.copyWith(startTime: value as double?),
      ),
      durationPointer => ZorphyLens<LoadedResource, Object?>(
        path: durationPointer,
        get: (root) => root.duration,
        set: (root, value) => root.copyWith(duration: value as double?),
      ),
      _ => null,
    };
  }
}

abstract interface class LoadedResourceCopyWith {
  LoadedResource call({
    String? initiatorType,
    Object? urlWire,
    double? startTime,
    double? duration,
  });
}

final class _LoadedResourceCopyWith implements LoadedResourceCopyWith {
  const _LoadedResourceCopyWith(this._value);

  final LoadedResource _value;

  @override
  LoadedResource call({
    Object? initiatorType = _sentinel,
    Object? urlWire = _sentinel,
    Object? startTime = _sentinel,
    Object? duration = _sentinel,
  }) {
    _value;
    return LoadedResource.fromTrusted(
      initiatorType: _zorphyCopyWithIdentical(initiatorType, _sentinel)
          ? _value.initiatorType
          : initiatorType as String?,
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      startTime: _zorphyCopyWithIdentical(startTime, _sentinel)
          ? _value.startTime
          : startTime as double?,
      duration: _zorphyCopyWithIdentical(duration, _sentinel)
          ? _value.duration
          : duration as double?,
    );
  }
}

class LoadedResourceMockData {
  LoadedResourceMockData._();

  static LoadedResource single({int seed = 0, int depth = 0}) {
    return LoadedResource.fromTrusted(
      initiatorType: 'initiatortype-${seed}',
      startTime: (seed % 97 + 127).toDouble() + 0.5,
      duration: (seed % 97 + 740).toDouble() + 0.5,
    );
  }

  static LoadedResource? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<LoadedResource> list({int count = 10}) {
    return List<LoadedResource>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [LoadedResource] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `LoadedResource.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class LoadedResourceLenses {
  const LoadedResourceLenses();

  ZorphyLens<LoadedResource, String?> get initiatorType =>
      const ZorphyLens<LoadedResource, String?>(
        path: LoadedResource.initiatorTypePointer,
        get: _getInitiatorType,
        set: _setInitiatorType,
      );

  static String? _getInitiatorType(LoadedResource root) => root.initiatorType;

  static LoadedResource _setInitiatorType(LoadedResource root, String? value) =>
      root.copyWith(initiatorType: value);

  ZorphyLens<LoadedResource, Object?> get urlWire =>
      const ZorphyLens<LoadedResource, Object?>(
        path: LoadedResource.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(LoadedResource root) => root.urlWire;

  static LoadedResource _setUrlWire(LoadedResource root, Object? value) =>
      root.copyWith(urlWire: value);

  ZorphyLens<LoadedResource, double?> get startTime =>
      const ZorphyLens<LoadedResource, double?>(
        path: LoadedResource.startTimePointer,
        get: _getStartTime,
        set: _setStartTime,
      );

  static double? _getStartTime(LoadedResource root) => root.startTime;

  static LoadedResource _setStartTime(LoadedResource root, double? value) =>
      root.copyWith(startTime: value);

  ZorphyLens<LoadedResource, double?> get duration =>
      const ZorphyLens<LoadedResource, double?>(
        path: LoadedResource.durationPointer,
        get: _getDuration,
        set: _setDuration,
      );

  static double? _getDuration(LoadedResource root) => root.duration;

  static LoadedResource _setDuration(LoadedResource root, double? value) =>
      root.copyWith(duration: value);
}

/// Typed field descriptors over [LoadedResource] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `LoadedResourceFields.all`.
abstract final class LoadedResourceFields {
  static const ZorphyField<LoadedResource, String?> initiatorType =
      ZorphyField<LoadedResource, String?>(
        name: 'initiatorType',
        jsonKey: 'initiatorType',
        pointer: LoadedResource.initiatorTypePointer,
        get: _getInitiatorType,
        set: _setInitiatorType,
      );

  static const ZorphyField<LoadedResource, Object?> urlWire =
      ZorphyField<LoadedResource, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: LoadedResource.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<LoadedResource, double?> startTime =
      ZorphyField<LoadedResource, double?>(
        name: 'startTime',
        jsonKey: 'startTime',
        pointer: LoadedResource.startTimePointer,
        get: _getStartTime,
        set: _setStartTime,
      );

  static const ZorphyField<LoadedResource, double?> duration =
      ZorphyField<LoadedResource, double?>(
        name: 'duration',
        jsonKey: 'duration',
        pointer: LoadedResource.durationPointer,
        get: _getDuration,
        set: _setDuration,
      );

  static final List<ZorphyField<LoadedResource, Object?>> all =
      List.unmodifiable([
        initiatorType.asObject,
        urlWire.asObject,
        startTime.asObject,
        duration.asObject,
      ]);

  static String? _getInitiatorType(LoadedResource root) => root.initiatorType;

  static LoadedResource _setInitiatorType(LoadedResource root, String? value) =>
      root.copyWith(initiatorType: value);

  static Object? _getUrlWire(LoadedResource root) => root.urlWire;

  static LoadedResource _setUrlWire(LoadedResource root, Object? value) =>
      root.copyWith(urlWire: value);

  static double? _getStartTime(LoadedResource root) => root.startTime;

  static LoadedResource _setStartTime(LoadedResource root, double? value) =>
      root.copyWith(startTime: value);

  static double? _getDuration(LoadedResource root) => root.duration;

  static LoadedResource _setDuration(LoadedResource root, double? value) =>
      root.copyWith(duration: value);
}
