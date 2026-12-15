// dart format width=80
part of 'platform_process_global_config.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class ProcessGlobalConfigSettings
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const ProcessGlobalConfigSettings.fromTrusted({
    this.dataDirectorySuffix,
    this.directoryBasePaths,
  });

  final String? dataDirectorySuffix;

  final ProcessGlobalConfigDirectoryBasePaths? directoryBasePaths;

  static const ProcessGlobalConfigSettingsLenses lenses =
      ProcessGlobalConfigSettingsLenses();

  static const String dataDirectorySuffixPointer = '/dataDirectorySuffix';

  static const String directoryBasePathsPointer = '/directoryBasePaths';

  ProcessGlobalConfigSettingsCopyWith get copyWith =>
      _ProcessGlobalConfigSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProcessGlobalConfigSettings &&
        this.dataDirectorySuffix == other.dataDirectorySuffix &&
        this.directoryBasePaths == other.directoryBasePaths;
  }

  @override
  int get hashCode => Object.hashAll([dataDirectorySuffix, directoryBasePaths]);

  @override
  String toString() =>
      'ProcessGlobalConfigSettings(dataDirectorySuffix: ${dataDirectorySuffix}, directoryBasePaths: ${directoryBasePaths})';

  static ZorphyBoundaryResult<ProcessGlobalConfigSettings> fromWire(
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
      return BoundaryErr<ProcessGlobalConfigSettings>(
        targetType: 'ProcessGlobalConfigSettings',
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
          'dataDirectorySuffix',
          'directoryBasePaths',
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
    final Object? raw_dataDirectorySuffix = rawMap['dataDirectorySuffix'];
    String? _dataDirectorySuffix;
    if (raw_dataDirectorySuffix != null) {
      _dataDirectorySuffix = _boundaryAs<String>(
        raw_dataDirectorySuffix,
        dataDirectorySuffixPointer,
        violations,
      );
    }
    final Object? raw_directoryBasePaths = rawMap['directoryBasePaths'];
    ProcessGlobalConfigDirectoryBasePaths? _directoryBasePaths;
    if (raw_directoryBasePaths != null) {
      final map_directoryBasePaths = _boundaryObject(
        raw_directoryBasePaths,
        directoryBasePathsPointer,
        violations,
      );
      if (map_directoryBasePaths != null) {
        ProcessGlobalConfigDirectoryBasePaths.fromWire(
          map_directoryBasePaths,
          mode: mode,
          depth: depth + 1,
          maxDepth: maxDepth,
        ).fold(
          (value) {
            _directoryBasePaths = value;
          },
          (error) => violations.addAll(
            _boundaryPrefix(error.violations, directoryBasePathsPointer),
          ),
        );
      }
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ProcessGlobalConfigSettings>(
        targetType: 'ProcessGlobalConfigSettings',
        violations: violations,
      );
    }
    return BoundaryOk<ProcessGlobalConfigSettings>(
      ProcessGlobalConfigSettings.fromTrusted(
        dataDirectorySuffix: _dataDirectorySuffix,
        directoryBasePaths: _directoryBasePaths,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ProcessGlobalConfigSettings',
      );
    }
    final map = <String, Object?>{};
    final _dataDirectorySuffix = this.dataDirectorySuffix;
    if (_dataDirectorySuffix != null) {
      map['dataDirectorySuffix'] = _dataDirectorySuffix;
    }
    final _directoryBasePaths = this.directoryBasePaths;
    if (_directoryBasePaths != null) {
      map['directoryBasePaths'] = _directoryBasePaths.toWire(
        depth: depth + 1,
        maxDepth: maxDepth,
      );
    }
    return map;
  }

  static ZorphyBoundaryResult<ProcessGlobalConfigSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return ProcessGlobalConfigSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ProcessGlobalConfigSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ProcessGlobalConfigSettings, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      dataDirectorySuffixPointer =>
        ZorphyLens<ProcessGlobalConfigSettings, Object?>(
          path: dataDirectorySuffixPointer,
          get: (root) => root.dataDirectorySuffix,
          set: (root, value) =>
              root.copyWith(dataDirectorySuffix: value as String?),
        ),
      directoryBasePathsPointer =>
        ZorphyLens<ProcessGlobalConfigSettings, Object?>(
          path: directoryBasePathsPointer,
          get: (root) => root.directoryBasePaths,
          set: (root, value) => root.copyWith(
            directoryBasePaths: value as ProcessGlobalConfigDirectoryBasePaths?,
          ),
        ),
      _ => null,
    };
  }
}

abstract interface class ProcessGlobalConfigSettingsCopyWith {
  ProcessGlobalConfigSettings call({
    String? dataDirectorySuffix,
    ProcessGlobalConfigDirectoryBasePaths? directoryBasePaths,
  });
}

final class _ProcessGlobalConfigSettingsCopyWith
    implements ProcessGlobalConfigSettingsCopyWith {
  const _ProcessGlobalConfigSettingsCopyWith(this._value);

  final ProcessGlobalConfigSettings _value;

  @override
  ProcessGlobalConfigSettings call({
    Object? dataDirectorySuffix = _sentinel,
    Object? directoryBasePaths = _sentinel,
  }) {
    _value;
    return ProcessGlobalConfigSettings.fromTrusted(
      dataDirectorySuffix:
          _zorphyCopyWithIdentical(dataDirectorySuffix, _sentinel)
          ? _value.dataDirectorySuffix
          : dataDirectorySuffix as String?,
      directoryBasePaths:
          _zorphyCopyWithIdentical(directoryBasePaths, _sentinel)
          ? _value.directoryBasePaths
          : directoryBasePaths as ProcessGlobalConfigDirectoryBasePaths?,
    );
  }
}

class ProcessGlobalConfigSettingsMockData {
  ProcessGlobalConfigSettingsMockData._();

  static ProcessGlobalConfigSettings single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'ProcessGlobalConfigSettingsMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return ProcessGlobalConfigSettings.fromTrusted(
      dataDirectorySuffix: 'datadirectorysuffix-${seed}',
      directoryBasePaths:
          ProcessGlobalConfigDirectoryBasePathsMockData.maybeSingle(
            seed: seed,
            depth: depth + 1,
          ),
    );
  }

  static ProcessGlobalConfigSettings? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ProcessGlobalConfigSettings> list({int count = 10}) {
    return List<ProcessGlobalConfigSettings>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

final class ProcessGlobalConfigDirectoryBasePaths
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const ProcessGlobalConfigDirectoryBasePaths.fromTrusted({
    required this.dataDirectoryBasePath,
    required this.cacheDirectoryBasePath,
  });

  final String dataDirectoryBasePath;

  final String cacheDirectoryBasePath;

  static const ProcessGlobalConfigDirectoryBasePathsLenses lenses =
      ProcessGlobalConfigDirectoryBasePathsLenses();

  static const String dataDirectoryBasePathPointer = '/dataDirectoryBasePath';

  static const String cacheDirectoryBasePathPointer = '/cacheDirectoryBasePath';

  ProcessGlobalConfigDirectoryBasePathsCopyWith get copyWith =>
      _ProcessGlobalConfigDirectoryBasePathsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProcessGlobalConfigDirectoryBasePaths &&
        this.dataDirectoryBasePath == other.dataDirectoryBasePath &&
        this.cacheDirectoryBasePath == other.cacheDirectoryBasePath;
  }

  @override
  int get hashCode =>
      Object.hashAll([dataDirectoryBasePath, cacheDirectoryBasePath]);

  @override
  String toString() =>
      'ProcessGlobalConfigDirectoryBasePaths(dataDirectoryBasePath: ${dataDirectoryBasePath}, cacheDirectoryBasePath: ${cacheDirectoryBasePath})';

  static ZorphyBoundaryResult<ProcessGlobalConfigDirectoryBasePaths> fromWire(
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
      return BoundaryErr<ProcessGlobalConfigDirectoryBasePaths>(
        targetType: 'ProcessGlobalConfigDirectoryBasePaths',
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
          'dataDirectoryBasePath',
          'cacheDirectoryBasePath',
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
    final Object? raw_dataDirectoryBasePath = rawMap['dataDirectoryBasePath'];
    final String? _dataDirectoryBasePath = _boundaryAs<String>(
      raw_dataDirectoryBasePath,
      dataDirectoryBasePathPointer,
      violations,
    );
    final Object? raw_cacheDirectoryBasePath = rawMap['cacheDirectoryBasePath'];
    final String? _cacheDirectoryBasePath = _boundaryAs<String>(
      raw_cacheDirectoryBasePath,
      cacheDirectoryBasePathPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ProcessGlobalConfigDirectoryBasePaths>(
        targetType: 'ProcessGlobalConfigDirectoryBasePaths',
        violations: violations,
      );
    }
    return BoundaryOk<ProcessGlobalConfigDirectoryBasePaths>(
      ProcessGlobalConfigDirectoryBasePaths.fromTrusted(
        dataDirectoryBasePath: _dataDirectoryBasePath!,
        cacheDirectoryBasePath: _cacheDirectoryBasePath!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ProcessGlobalConfigDirectoryBasePaths',
      );
    }
    final map = <String, Object?>{};
    map['dataDirectoryBasePath'] = this.dataDirectoryBasePath;
    map['cacheDirectoryBasePath'] = this.cacheDirectoryBasePath;
    return map;
  }

  static ZorphyBoundaryResult<ProcessGlobalConfigDirectoryBasePaths> fromJson(
    Map<String, dynamic> json,
  ) {
    return ProcessGlobalConfigDirectoryBasePaths.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ProcessGlobalConfigDirectoryBasePaths].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ProcessGlobalConfigDirectoryBasePaths, Object?>?
  resolvePath(String pointer) {
    return switch (pointer) {
      dataDirectoryBasePathPointer =>
        ZorphyLens<ProcessGlobalConfigDirectoryBasePaths, Object?>(
          path: dataDirectoryBasePathPointer,
          get: (root) => root.dataDirectoryBasePath,
          set: (root, value) =>
              root.copyWith(dataDirectoryBasePath: value as String),
        ),
      cacheDirectoryBasePathPointer =>
        ZorphyLens<ProcessGlobalConfigDirectoryBasePaths, Object?>(
          path: cacheDirectoryBasePathPointer,
          get: (root) => root.cacheDirectoryBasePath,
          set: (root, value) =>
              root.copyWith(cacheDirectoryBasePath: value as String),
        ),
      _ => null,
    };
  }
}

abstract interface class ProcessGlobalConfigDirectoryBasePathsCopyWith {
  ProcessGlobalConfigDirectoryBasePaths call({
    String? dataDirectoryBasePath,
    String? cacheDirectoryBasePath,
  });
}

final class _ProcessGlobalConfigDirectoryBasePathsCopyWith
    implements ProcessGlobalConfigDirectoryBasePathsCopyWith {
  const _ProcessGlobalConfigDirectoryBasePathsCopyWith(this._value);

  final ProcessGlobalConfigDirectoryBasePaths _value;

  @override
  ProcessGlobalConfigDirectoryBasePaths call({
    Object? dataDirectoryBasePath,
    Object? cacheDirectoryBasePath,
  }) {
    _value;
    return ProcessGlobalConfigDirectoryBasePaths.fromTrusted(
      dataDirectoryBasePath: dataDirectoryBasePath == null
          ? _value.dataDirectoryBasePath
          : dataDirectoryBasePath as String,
      cacheDirectoryBasePath: cacheDirectoryBasePath == null
          ? _value.cacheDirectoryBasePath
          : cacheDirectoryBasePath as String,
    );
  }
}

class ProcessGlobalConfigDirectoryBasePathsMockData {
  ProcessGlobalConfigDirectoryBasePathsMockData._();

  static ProcessGlobalConfigDirectoryBasePaths single({
    int seed = 0,
    int depth = 0,
  }) {
    return ProcessGlobalConfigDirectoryBasePaths.fromTrusted(
      dataDirectoryBasePath: 'datadirectorybasepath-${seed}',
      cacheDirectoryBasePath: 'cachedirectorybasepath-${seed}',
    );
  }

  static ProcessGlobalConfigDirectoryBasePaths? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ProcessGlobalConfigDirectoryBasePaths> list({int count = 10}) {
    return List<ProcessGlobalConfigDirectoryBasePaths>.generate(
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

/// Typed lenses over [ProcessGlobalConfigSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ProcessGlobalConfigSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ProcessGlobalConfigSettingsLenses {
  const ProcessGlobalConfigSettingsLenses();

  ZorphyLens<ProcessGlobalConfigSettings, String?> get dataDirectorySuffix =>
      const ZorphyLens<ProcessGlobalConfigSettings, String?>(
        path: ProcessGlobalConfigSettings.dataDirectorySuffixPointer,
        get: _getDataDirectorySuffix,
        set: _setDataDirectorySuffix,
      );

  static String? _getDataDirectorySuffix(ProcessGlobalConfigSettings root) =>
      root.dataDirectorySuffix;

  static ProcessGlobalConfigSettings _setDataDirectorySuffix(
    ProcessGlobalConfigSettings root,
    String? value,
  ) => root.copyWith(dataDirectorySuffix: value);

  ZorphyLens<
    ProcessGlobalConfigSettings,
    ProcessGlobalConfigDirectoryBasePaths?
  >
  get directoryBasePaths =>
      const ZorphyLens<
        ProcessGlobalConfigSettings,
        ProcessGlobalConfigDirectoryBasePaths?
      >(
        path: ProcessGlobalConfigSettings.directoryBasePathsPointer,
        get: _getDirectoryBasePaths,
        set: _setDirectoryBasePaths,
      );

  static ProcessGlobalConfigDirectoryBasePaths? _getDirectoryBasePaths(
    ProcessGlobalConfigSettings root,
  ) => root.directoryBasePaths;

  static ProcessGlobalConfigSettings _setDirectoryBasePaths(
    ProcessGlobalConfigSettings root,
    ProcessGlobalConfigDirectoryBasePaths? value,
  ) => root.copyWith(directoryBasePaths: value);
}

/// Typed lenses over [ProcessGlobalConfigDirectoryBasePaths] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ProcessGlobalConfigDirectoryBasePaths.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ProcessGlobalConfigDirectoryBasePathsLenses {
  const ProcessGlobalConfigDirectoryBasePathsLenses();

  ZorphyLens<ProcessGlobalConfigDirectoryBasePaths, String>
  get dataDirectoryBasePath =>
      const ZorphyLens<ProcessGlobalConfigDirectoryBasePaths, String>(
        path:
            ProcessGlobalConfigDirectoryBasePaths.dataDirectoryBasePathPointer,
        get: _getDataDirectoryBasePath,
        set: _setDataDirectoryBasePath,
      );

  static String _getDataDirectoryBasePath(
    ProcessGlobalConfigDirectoryBasePaths root,
  ) => root.dataDirectoryBasePath;

  static ProcessGlobalConfigDirectoryBasePaths _setDataDirectoryBasePath(
    ProcessGlobalConfigDirectoryBasePaths root,
    String value,
  ) => root.copyWith(dataDirectoryBasePath: value);

  ZorphyLens<ProcessGlobalConfigDirectoryBasePaths, String>
  get cacheDirectoryBasePath =>
      const ZorphyLens<ProcessGlobalConfigDirectoryBasePaths, String>(
        path:
            ProcessGlobalConfigDirectoryBasePaths.cacheDirectoryBasePathPointer,
        get: _getCacheDirectoryBasePath,
        set: _setCacheDirectoryBasePath,
      );

  static String _getCacheDirectoryBasePath(
    ProcessGlobalConfigDirectoryBasePaths root,
  ) => root.cacheDirectoryBasePath;

  static ProcessGlobalConfigDirectoryBasePaths _setCacheDirectoryBasePath(
    ProcessGlobalConfigDirectoryBasePaths root,
    String value,
  ) => root.copyWith(cacheDirectoryBasePath: value);
}

/// Typed field descriptors over [ProcessGlobalConfigSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ProcessGlobalConfigSettingsFields.all`.
abstract final class ProcessGlobalConfigSettingsFields {
  static const ZorphyField<ProcessGlobalConfigSettings, String?>
  dataDirectorySuffix = ZorphyField<ProcessGlobalConfigSettings, String?>(
    name: 'dataDirectorySuffix',
    jsonKey: 'dataDirectorySuffix',
    pointer: ProcessGlobalConfigSettings.dataDirectorySuffixPointer,
    get: _getDataDirectorySuffix,
    set: _setDataDirectorySuffix,
  );

  static const ZorphyField<
    ProcessGlobalConfigSettings,
    ProcessGlobalConfigDirectoryBasePaths?
  >
  directoryBasePaths =
      ZorphyField<
        ProcessGlobalConfigSettings,
        ProcessGlobalConfigDirectoryBasePaths?
      >(
        name: 'directoryBasePaths',
        jsonKey: 'directoryBasePaths',
        pointer: ProcessGlobalConfigSettings.directoryBasePathsPointer,
        get: _getDirectoryBasePaths,
        set: _setDirectoryBasePaths,
      );

  static final List<ZorphyField<ProcessGlobalConfigSettings, Object?>> all =
      List.unmodifiable([
        dataDirectorySuffix.asObject,
        directoryBasePaths.asObject,
      ]);

  static String? _getDataDirectorySuffix(ProcessGlobalConfigSettings root) =>
      root.dataDirectorySuffix;

  static ProcessGlobalConfigSettings _setDataDirectorySuffix(
    ProcessGlobalConfigSettings root,
    String? value,
  ) => root.copyWith(dataDirectorySuffix: value);

  static ProcessGlobalConfigDirectoryBasePaths? _getDirectoryBasePaths(
    ProcessGlobalConfigSettings root,
  ) => root.directoryBasePaths;

  static ProcessGlobalConfigSettings _setDirectoryBasePaths(
    ProcessGlobalConfigSettings root,
    ProcessGlobalConfigDirectoryBasePaths? value,
  ) => root.copyWith(directoryBasePaths: value);
}

/// Typed field descriptors over [ProcessGlobalConfigDirectoryBasePaths] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ProcessGlobalConfigDirectoryBasePathsFields.all`.
abstract final class ProcessGlobalConfigDirectoryBasePathsFields {
  static const ZorphyField<ProcessGlobalConfigDirectoryBasePaths, String>
  dataDirectoryBasePath =
      ZorphyField<ProcessGlobalConfigDirectoryBasePaths, String>(
        name: 'dataDirectoryBasePath',
        jsonKey: 'dataDirectoryBasePath',
        pointer:
            ProcessGlobalConfigDirectoryBasePaths.dataDirectoryBasePathPointer,
        get: _getDataDirectoryBasePath,
        set: _setDataDirectoryBasePath,
      );

  static const ZorphyField<ProcessGlobalConfigDirectoryBasePaths, String>
  cacheDirectoryBasePath =
      ZorphyField<ProcessGlobalConfigDirectoryBasePaths, String>(
        name: 'cacheDirectoryBasePath',
        jsonKey: 'cacheDirectoryBasePath',
        pointer:
            ProcessGlobalConfigDirectoryBasePaths.cacheDirectoryBasePathPointer,
        get: _getCacheDirectoryBasePath,
        set: _setCacheDirectoryBasePath,
      );

  static final List<ZorphyField<ProcessGlobalConfigDirectoryBasePaths, Object?>>
  all = List.unmodifiable([
    dataDirectoryBasePath.asObject,
    cacheDirectoryBasePath.asObject,
  ]);

  static String _getDataDirectoryBasePath(
    ProcessGlobalConfigDirectoryBasePaths root,
  ) => root.dataDirectoryBasePath;

  static ProcessGlobalConfigDirectoryBasePaths _setDataDirectoryBasePath(
    ProcessGlobalConfigDirectoryBasePaths root,
    String value,
  ) => root.copyWith(dataDirectoryBasePath: value);

  static String _getCacheDirectoryBasePath(
    ProcessGlobalConfigDirectoryBasePaths root,
  ) => root.cacheDirectoryBasePath;

  static ProcessGlobalConfigDirectoryBasePaths _setCacheDirectoryBasePath(
    ProcessGlobalConfigDirectoryBasePaths root,
    String value,
  ) => root.copyWith(cacheDirectoryBasePath: value);
}
