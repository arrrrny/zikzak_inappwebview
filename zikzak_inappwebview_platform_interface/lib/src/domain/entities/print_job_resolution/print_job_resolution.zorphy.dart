// dart format width=80
part of 'print_job_resolution.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class PrintJobResolution
    implements ZorphyEntityBase<String>, ZorphyBoundedWireEncodable {
  const PrintJobResolution.fromTrusted({
    required this.id,
    required this.label,
    required this.verticalDpi,
    required this.horizontalDpi,
  });

  final String id;

  final String label;

  final int verticalDpi;

  final int horizontalDpi;

  static const PrintJobResolutionLenses lenses = PrintJobResolutionLenses();

  static const ZorphySingleKeyDescriptor<PrintJobResolution> descriptor =
      _PrintJobResolutionDescriptor._();

  static const String idPointer = '/id';

  static const String labelPointer = '/label';

  static const String verticalDpiPointer = '/verticalDpi';

  static const String horizontalDpiPointer = '/horizontalDpi';

  PrintJobResolutionCopyWith get copyWith => _PrintJobResolutionCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJobResolution &&
        this.id == other.id &&
        this.label == other.label &&
        this.verticalDpi == other.verticalDpi &&
        this.horizontalDpi == other.horizontalDpi;
  }

  @override
  int get hashCode => Object.hashAll([id, label, verticalDpi, horizontalDpi]);

  @override
  String toString() =>
      'PrintJobResolution(id: ${id}, label: ${label}, verticalDpi: ${verticalDpi}, horizontalDpi: ${horizontalDpi})';

  String get principalKey => id;

  static ZorphyBoundaryResult<PrintJobResolution> fromWire(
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
      return BoundaryErr<PrintJobResolution>(
        targetType: 'PrintJobResolution',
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
          'id',
          'label',
          'verticalDpi',
          'horizontalDpi',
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
    final Object? raw_id = rawMap['id'];
    final String? _id = _boundaryAs<String>(raw_id, idPointer, violations);
    final Object? raw_label = rawMap['label'];
    final String? _label = _boundaryAs<String>(
      raw_label,
      labelPointer,
      violations,
    );
    final Object? raw_verticalDpi = rawMap['verticalDpi'];
    final int? _verticalDpi = _boundaryAs<int>(
      raw_verticalDpi,
      verticalDpiPointer,
      violations,
    );
    final Object? raw_horizontalDpi = rawMap['horizontalDpi'];
    final int? _horizontalDpi = _boundaryAs<int>(
      raw_horizontalDpi,
      horizontalDpiPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobResolution>(
        targetType: 'PrintJobResolution',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobResolution>(
      PrintJobResolution.fromTrusted(
        id: _id!,
        label: _label!,
        verticalDpi: _verticalDpi!,
        horizontalDpi: _horizontalDpi!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJobResolution',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['label'] = this.label;
    map['verticalDpi'] = this.verticalDpi;
    map['horizontalDpi'] = this.horizontalDpi;
    return map;
  }

  static ZorphyBoundaryResult<PrintJobResolution> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobResolution.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobResolution].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobResolution, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<PrintJobResolution, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      labelPointer => ZorphyLens<PrintJobResolution, Object?>(
        path: labelPointer,
        get: (root) => root.label,
        set: (root, value) => root.copyWith(label: value as String),
      ),
      verticalDpiPointer => ZorphyLens<PrintJobResolution, Object?>(
        path: verticalDpiPointer,
        get: (root) => root.verticalDpi,
        set: (root, value) => root.copyWith(verticalDpi: value as int),
      ),
      horizontalDpiPointer => ZorphyLens<PrintJobResolution, Object?>(
        path: horizontalDpiPointer,
        get: (root) => root.horizontalDpi,
        set: (root, value) => root.copyWith(horizontalDpi: value as int),
      ),
      _ => null,
    };
  }
}

abstract interface class PrintJobResolutionCopyWith {
  PrintJobResolution call({
    String? id,
    String? label,
    int? verticalDpi,
    int? horizontalDpi,
  });
}

final class _PrintJobResolutionCopyWith implements PrintJobResolutionCopyWith {
  const _PrintJobResolutionCopyWith(this._value);

  final PrintJobResolution _value;

  @override
  PrintJobResolution call({
    Object? id,
    Object? label,
    Object? verticalDpi,
    Object? horizontalDpi,
  }) {
    _value;
    return PrintJobResolution.fromTrusted(
      id: id == null ? _value.id : id as String,
      label: label == null ? _value.label : label as String,
      verticalDpi: verticalDpi == null
          ? _value.verticalDpi
          : verticalDpi as int,
      horizontalDpi: horizontalDpi == null
          ? _value.horizontalDpi
          : horizontalDpi as int,
    );
  }
}

final class PrintJobResolutionPatch implements ZorphyPatch<PrintJobResolution> {
  PrintJobResolutionPatch({
    PatchValue<String> id = const PatchValue.unchanged(),
    PatchValue<String> label = const PatchValue.unchanged(),
    PatchValue<int> verticalDpi = const PatchValue.unchanged(),
    PatchValue<int> horizontalDpi = const PatchValue.unchanged(),
  }) : id = id,
       label = label,
       verticalDpi = verticalDpi,
       horizontalDpi = horizontalDpi;

  final PatchValue<String> id;

  final PatchValue<String> label;

  final PatchValue<int> verticalDpi;

  final PatchValue<int> horizontalDpi;

  PrintJobResolutionPatch withId(String value) {
    return PrintJobResolutionPatch(
      id: PatchValue.set(value),
      label: this.label,
      verticalDpi: this.verticalDpi,
      horizontalDpi: this.horizontalDpi,
    );
  }

  PrintJobResolutionPatch withLabel(String value) {
    return PrintJobResolutionPatch(
      id: this.id,
      label: PatchValue.set(value),
      verticalDpi: this.verticalDpi,
      horizontalDpi: this.horizontalDpi,
    );
  }

  PrintJobResolutionPatch withVerticalDpi(int value) {
    return PrintJobResolutionPatch(
      id: this.id,
      label: this.label,
      verticalDpi: PatchValue.set(value),
      horizontalDpi: this.horizontalDpi,
    );
  }

  PrintJobResolutionPatch withHorizontalDpi(int value) {
    return PrintJobResolutionPatch(
      id: this.id,
      label: this.label,
      verticalDpi: this.verticalDpi,
      horizontalDpi: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return id.isUnchanged &&
        label.isUnchanged &&
        verticalDpi.isUnchanged &&
        horizontalDpi.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.id.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PrintJobResolution.idPointer
            : '${PrintJobResolution.idPointer}$pointer',
      );
    }
    for (final pointer in this.label.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PrintJobResolution.labelPointer
            : '${PrintJobResolution.labelPointer}$pointer',
      );
    }
    for (final pointer in this.verticalDpi.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PrintJobResolution.verticalDpiPointer
            : '${PrintJobResolution.verticalDpiPointer}$pointer',
      );
    }
    for (final pointer in this.horizontalDpi.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PrintJobResolution.horizontalDpiPointer
            : '${PrintJobResolution.horizontalDpiPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  PrintJobResolution apply(covariant PrintJobResolution target) {
    if (isEmpty) return target;
    return target.copyWith(
      id: this.id.isUnchanged ? target.id : this.id.valueOrNull,
      label: this.label.isUnchanged ? target.label : this.label.valueOrNull,
      verticalDpi: this.verticalDpi.isUnchanged
          ? target.verticalDpi
          : this.verticalDpi.valueOrNull,
      horizontalDpi: this.horizontalDpi.isUnchanged
          ? target.horizontalDpi
          : this.horizontalDpi.valueOrNull,
    );
  }

  @override
  PrintJobResolutionPatch compose(ZorphyPatch<PrintJobResolution> next) {
    if (next.isEmpty) return this;
    if (next is! PrintJobResolutionPatch) {
      throw ArgumentError.value(
        next,
        'next',
        'PrintJobResolutionPatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return PrintJobResolutionPatch(
      id: next.id.isUnchanged ? this.id : next.id,
      label: next.label.isUnchanged ? this.label : next.label,
      verticalDpi: next.verticalDpi.isUnchanged
          ? this.verticalDpi
          : next.verticalDpi,
      horizontalDpi: next.horizontalDpi.isUnchanged
          ? this.horizontalDpi
          : next.horizontalDpi,
    );
  }

  @override
  PrintJobResolutionPatch invert(PrintJobResolution before) {
    return PrintJobResolutionPatch(
      id: this.id.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.id),
      label: this.label.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.label),
      verticalDpi: this.verticalDpi.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.verticalDpi),
      horizontalDpi: this.horizontalDpi.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.horizontalDpi),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.id.isSet) wire['id'] = this.id.valueOrNull;
    if (this.label.isSet) wire['label'] = this.label.valueOrNull;
    if (this.verticalDpi.isSet)
      wire['verticalDpi'] = this.verticalDpi.valueOrNull;
    if (this.horizontalDpi.isSet)
      wire['horizontalDpi'] = this.horizontalDpi.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'PrintJobResolution',
      'patchKind': 'PrintJobResolution',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static PrintJobResolutionPatch diff(
    PrintJobResolution previous,
    PrintJobResolution next,
  ) {
    if (identical(previous, next)) return PrintJobResolutionPatch();
    final patch_id = previous.id != next.id
        ? PatchValue<String>.set(next.id)
        : const PatchValue<String>.unchanged();
    final patch_label = previous.label != next.label
        ? PatchValue<String>.set(next.label)
        : const PatchValue<String>.unchanged();
    final patch_verticalDpi = previous.verticalDpi != next.verticalDpi
        ? PatchValue<int>.set(next.verticalDpi)
        : const PatchValue<int>.unchanged();
    final patch_horizontalDpi = previous.horizontalDpi != next.horizontalDpi
        ? PatchValue<int>.set(next.horizontalDpi)
        : const PatchValue<int>.unchanged();
    return PrintJobResolutionPatch(
      id: patch_id,
      label: patch_label,
      verticalDpi: patch_verticalDpi,
      horizontalDpi: patch_horizontalDpi,
    );
  }

  static ZorphyBoundaryResult<PrintJobResolutionPatch> fromWire(
    Map<String, Object?> raw,
  ) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<String>? idValue;
    if (ops != null && ops.containsKey('id')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['id'],
        '$prefix/id',
        violations,
      );
      idValue = (() {
        final idDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/id',
          violations,
        );
        return idDecoded == null ? null : PatchValue<String>.set(idDecoded);
      })();
    }
    PatchValue<String>? labelValue;
    if (ops != null && ops.containsKey('label')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['label'],
        '$prefix/label',
        violations,
      );
      labelValue = (() {
        final labelDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/label',
          violations,
        );
        return labelDecoded == null
            ? null
            : PatchValue<String>.set(labelDecoded);
      })();
    }
    PatchValue<int>? verticalDpiValue;
    if (ops != null && ops.containsKey('verticalDpi')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['verticalDpi'],
        '$prefix/verticalDpi',
        violations,
      );
      verticalDpiValue = (() {
        final verticalDpiDecoded = ZorphyPatchWire.as<int>(
          rawValue,
          '$prefix/verticalDpi',
          violations,
        );
        return verticalDpiDecoded == null
            ? null
            : PatchValue<int>.set(verticalDpiDecoded);
      })();
    }
    PatchValue<int>? horizontalDpiValue;
    if (ops != null && ops.containsKey('horizontalDpi')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['horizontalDpi'],
        '$prefix/horizontalDpi',
        violations,
      );
      horizontalDpiValue = (() {
        final horizontalDpiDecoded = ZorphyPatchWire.as<int>(
          rawValue,
          '$prefix/horizontalDpi',
          violations,
        );
        return horizontalDpiDecoded == null
            ? null
            : PatchValue<int>.set(horizontalDpiDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobResolutionPatch>(
        targetType: 'PrintJobResolutionPatch',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobResolutionPatch>(
      PrintJobResolutionPatch(
        id: idValue ?? const PatchValue<String>.unchanged(),
        label: labelValue ?? const PatchValue<String>.unchanged(),
        verticalDpi: verticalDpiValue ?? const PatchValue<int>.unchanged(),
        horizontalDpi: horizontalDpiValue ?? const PatchValue<int>.unchanged(),
      ),
    );
  }
}

class PrintJobResolutionMockData {
  PrintJobResolutionMockData._();

  static PrintJobResolution single({int seed = 0, int depth = 0}) {
    return PrintJobResolution.fromTrusted(
      id: 'id-${seed}',
      label: 'label-${seed}',
      verticalDpi: seed % 97 + 783,
      horizontalDpi: seed % 97 + 593,
    );
  }

  static PrintJobResolution? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobResolution> list({int count = 10}) {
    return List<PrintJobResolution>.generate(
      count,
      (index) => single(seed: index),
    );
  }

  static PrintJobResolutionPatch samplePatch() {
    var patch = PrintJobResolutionPatch();
    patch = patch.withId('id-${0}');
    patch = patch.withLabel('label-${0}');
    patch = patch.withVerticalDpi(0 % 97 + 783);
    patch = patch.withHorizontalDpi(0 % 97 + 593);
    return patch;
  }
}

class PrintJobResolutionWireFixtures {
  PrintJobResolutionWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return PrintJobResolutionMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('id'));
    maps.add(Map<String, Object?>.of(base)..['id'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('label'));
    maps.add(Map<String, Object?>.of(base)..['label'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('verticalDpi'));
    maps.add(Map<String, Object?>.of(base)..['verticalDpi'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..remove('horizontalDpi'));
    maps.add(Map<String, Object?>.of(base)..['horizontalDpi'] = 'not-an-int');
    return maps;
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

/// Typed lenses over [PrintJobResolution] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintJobResolution.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintJobResolutionLenses {
  const PrintJobResolutionLenses();

  ZorphyLens<PrintJobResolution, String> get id =>
      const ZorphyLens<PrintJobResolution, String>(
        path: PrintJobResolution.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(PrintJobResolution root) => root.id;

  static PrintJobResolution _setId(PrintJobResolution root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<PrintJobResolution, String> get label =>
      const ZorphyLens<PrintJobResolution, String>(
        path: PrintJobResolution.labelPointer,
        get: _getLabel,
        set: _setLabel,
      );

  static String _getLabel(PrintJobResolution root) => root.label;

  static PrintJobResolution _setLabel(PrintJobResolution root, String value) =>
      root.copyWith(label: value);

  ZorphyLens<PrintJobResolution, int> get verticalDpi =>
      const ZorphyLens<PrintJobResolution, int>(
        path: PrintJobResolution.verticalDpiPointer,
        get: _getVerticalDpi,
        set: _setVerticalDpi,
      );

  static int _getVerticalDpi(PrintJobResolution root) => root.verticalDpi;

  static PrintJobResolution _setVerticalDpi(
    PrintJobResolution root,
    int value,
  ) => root.copyWith(verticalDpi: value);

  ZorphyLens<PrintJobResolution, int> get horizontalDpi =>
      const ZorphyLens<PrintJobResolution, int>(
        path: PrintJobResolution.horizontalDpiPointer,
        get: _getHorizontalDpi,
        set: _setHorizontalDpi,
      );

  static int _getHorizontalDpi(PrintJobResolution root) => root.horizontalDpi;

  static PrintJobResolution _setHorizontalDpi(
    PrintJobResolution root,
    int value,
  ) => root.copyWith(horizontalDpi: value);
}

/// Typed field descriptors over [PrintJobResolution] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrintJobResolutionFields.all`.
abstract final class PrintJobResolutionFields {
  static const ZorphyField<PrintJobResolution, String> id =
      ZorphyField<PrintJobResolution, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: PrintJobResolution.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<PrintJobResolution, String> label =
      ZorphyField<PrintJobResolution, String>(
        name: 'label',
        jsonKey: 'label',
        pointer: PrintJobResolution.labelPointer,
        get: _getLabel,
        set: _setLabel,
      );

  static const ZorphyField<PrintJobResolution, int> verticalDpi =
      ZorphyField<PrintJobResolution, int>(
        name: 'verticalDpi',
        jsonKey: 'verticalDpi',
        pointer: PrintJobResolution.verticalDpiPointer,
        get: _getVerticalDpi,
        set: _setVerticalDpi,
      );

  static const ZorphyField<PrintJobResolution, int> horizontalDpi =
      ZorphyField<PrintJobResolution, int>(
        name: 'horizontalDpi',
        jsonKey: 'horizontalDpi',
        pointer: PrintJobResolution.horizontalDpiPointer,
        get: _getHorizontalDpi,
        set: _setHorizontalDpi,
      );

  static final List<ZorphyField<PrintJobResolution, Object?>> all =
      List.unmodifiable([
        id.asObject,
        label.asObject,
        verticalDpi.asObject,
        horizontalDpi.asObject,
      ]);

  static String _getId(PrintJobResolution root) => root.id;

  static PrintJobResolution _setId(PrintJobResolution root, String value) =>
      root.copyWith(id: value);

  static String _getLabel(PrintJobResolution root) => root.label;

  static PrintJobResolution _setLabel(PrintJobResolution root, String value) =>
      root.copyWith(label: value);

  static int _getVerticalDpi(PrintJobResolution root) => root.verticalDpi;

  static PrintJobResolution _setVerticalDpi(
    PrintJobResolution root,
    int value,
  ) => root.copyWith(verticalDpi: value);

  static int _getHorizontalDpi(PrintJobResolution root) => root.horizontalDpi;

  static PrintJobResolution _setHorizontalDpi(
    PrintJobResolution root,
    int value,
  ) => root.copyWith(horizontalDpi: value);
}

/// The reflection-free descriptor for [PrintJobResolution] (issue #251).
final class _PrintJobResolutionDescriptor
    implements ZorphySingleKeyDescriptor<PrintJobResolution> {
  const _PrintJobResolutionDescriptor._();

  String get typeName {
    return 'PrintJobResolution';
  }

  int get schemaVersion {
    return 1;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return null;
  }

  List<Field<PrintJobResolution, Object?>> get principalKeyFields {
    return [
      Field<PrintJobResolution, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  Field<PrintJobResolution, Object?> get principalKeyField {
    return principalKeyFields.single;
  }

  Map<String, Object?> encodeKey(PrintJobResolution entity) {
    return <String, Object?>{'id': entity.id};
  }

  ZorphyBoundaryResult<void> validateKey(PrintJobResolution entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'PrintJobResolution',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(PrintJobResolution entity) {
    return _keySegment('id', entity.id);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  Object? keyComponent(PrintJobResolution entity, String field) {
    switch (field) {
      case 'id':
        return entity.id;
    }
    return null;
  }

  ZorphyBoundaryResult<String> decodeKey(Map<String, Object?> key) {
    final violations = <FieldViolation>[];
    final c0 = key['id'];
    if (c0 is! String) {
      violations.add(
        FieldViolation(
          path: PrintJobResolution.idPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'PrintJobResolution',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk(c0 as String);
  }

  List<Field<PrintJobResolution, Object?>> get fields {
    return [
      Field<PrintJobResolution, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<PrintJobResolution, Object?>(
        'label',
        (entity) => entity.label,
        (entity, value) => entity.copyWith(label: value as String),
      ),
      Field<PrintJobResolution, Object?>(
        'verticalDpi',
        (entity) => entity.verticalDpi,
        (entity, value) => entity.copyWith(verticalDpi: value as int),
      ),
      Field<PrintJobResolution, Object?>(
        'horizontalDpi',
        (entity) => entity.horizontalDpi,
        (entity, value) => entity.copyWith(horizontalDpi: value as int),
      ),
    ];
  }

  List<ZorphyIndex<PrintJobResolution>> get indexes {
    return const <ZorphyIndex<PrintJobResolution>>[];
  }

  ZorphyPatch<PrintJobResolution> diff(
    PrintJobResolution previous,
    PrintJobResolution next,
  ) {
    return PrintJobResolutionPatch.diff(previous, next);
  }

  PrintJobResolution applyPatch(
    PrintJobResolution entity,
    ZorphyPatch<PrintJobResolution> patch,
  ) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(PrintJobResolution entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PrintJobResolution> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PrintJobResolution.fromWire(raw, mode: mode);
  }

  Object principalKeyOf(PrintJobResolution entity) {
    return entity.id;
  }

  Field<PrintJobResolution, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<PrintJobResolution> a,
    ZorphyPatch<PrintJobResolution> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<PrintJobResolution> composePatches(
    ZorphyPatch<PrintJobResolution> base,
    ZorphyPatch<PrintJobResolution> next,
  ) {
    return base.compose(next);
  }
}
