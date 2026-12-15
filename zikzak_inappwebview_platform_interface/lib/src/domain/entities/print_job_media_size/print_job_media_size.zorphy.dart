// dart format width=80
part of 'print_job_media_size.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class PrintJobMediaSize
    implements ZorphyEntityBase<String>, ZorphyBoundedWireEncodable {
  const PrintJobMediaSize.fromTrusted({
    required this.id,
    required this.widthMils,
    required this.heightMils,
    this.label,
  });

  final String id;

  final int widthMils;

  final int heightMils;

  final String? label;

  static const PrintJobMediaSizeLenses lenses = PrintJobMediaSizeLenses();

  static const ZorphySingleKeyDescriptor<PrintJobMediaSize> descriptor =
      _PrintJobMediaSizeDescriptor._();

  static const String idPointer = '/id';

  static const String widthMilsPointer = '/widthMils';

  static const String heightMilsPointer = '/heightMils';

  static const String labelPointer = '/label';

  PrintJobMediaSizeCopyWith get copyWith => _PrintJobMediaSizeCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrintJobMediaSize &&
        this.id == other.id &&
        this.widthMils == other.widthMils &&
        this.heightMils == other.heightMils &&
        this.label == other.label;
  }

  @override
  int get hashCode => Object.hashAll([id, widthMils, heightMils, label]);

  @override
  String toString() =>
      'PrintJobMediaSize(id: ${id}, widthMils: ${widthMils}, heightMils: ${heightMils}, label: ${label})';

  String get principalKey => id;

  static ZorphyBoundaryResult<PrintJobMediaSize> fromWire(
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
      return BoundaryErr<PrintJobMediaSize>(
        targetType: 'PrintJobMediaSize',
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
        if (!<String>{'id', 'widthMils', 'heightMils', 'label'}.contains(key)) {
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
    final Object? raw_widthMils = rawMap['widthMils'];
    final int? _widthMils = _boundaryAs<int>(
      raw_widthMils,
      widthMilsPointer,
      violations,
    );
    final Object? raw_heightMils = rawMap['heightMils'];
    final int? _heightMils = _boundaryAs<int>(
      raw_heightMils,
      heightMilsPointer,
      violations,
    );
    final Object? raw_label = rawMap['label'];
    String? _label;
    if (raw_label != null) {
      _label = _boundaryAs<String>(raw_label, labelPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobMediaSize>(
        targetType: 'PrintJobMediaSize',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobMediaSize>(
      PrintJobMediaSize.fromTrusted(
        id: _id!,
        widthMils: _widthMils!,
        heightMils: _heightMils!,
        label: _label,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrintJobMediaSize',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    map['widthMils'] = this.widthMils;
    map['heightMils'] = this.heightMils;
    final _label = this.label;
    if (_label != null) {
      map['label'] = _label;
    }
    return map;
  }

  static ZorphyBoundaryResult<PrintJobMediaSize> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrintJobMediaSize.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrintJobMediaSize].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrintJobMediaSize, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<PrintJobMediaSize, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      widthMilsPointer => ZorphyLens<PrintJobMediaSize, Object?>(
        path: widthMilsPointer,
        get: (root) => root.widthMils,
        set: (root, value) => root.copyWith(widthMils: value as int),
      ),
      heightMilsPointer => ZorphyLens<PrintJobMediaSize, Object?>(
        path: heightMilsPointer,
        get: (root) => root.heightMils,
        set: (root, value) => root.copyWith(heightMils: value as int),
      ),
      labelPointer => ZorphyLens<PrintJobMediaSize, Object?>(
        path: labelPointer,
        get: (root) => root.label,
        set: (root, value) => root.copyWith(label: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class PrintJobMediaSizeCopyWith {
  PrintJobMediaSize call({
    String? id,
    int? widthMils,
    int? heightMils,
    String? label,
  });
}

final class _PrintJobMediaSizeCopyWith implements PrintJobMediaSizeCopyWith {
  const _PrintJobMediaSizeCopyWith(this._value);

  final PrintJobMediaSize _value;

  @override
  PrintJobMediaSize call({
    Object? id,
    Object? widthMils,
    Object? heightMils,
    Object? label = _sentinel,
  }) {
    _value;
    return PrintJobMediaSize.fromTrusted(
      id: id == null ? _value.id : id as String,
      widthMils: widthMils == null ? _value.widthMils : widthMils as int,
      heightMils: heightMils == null ? _value.heightMils : heightMils as int,
      label: _zorphyCopyWithIdentical(label, _sentinel)
          ? _value.label
          : label as String?,
    );
  }
}

final class PrintJobMediaSizePatch implements ZorphyPatch<PrintJobMediaSize> {
  PrintJobMediaSizePatch({
    PatchValue<String> id = const PatchValue.unchanged(),
    PatchValue<int> widthMils = const PatchValue.unchanged(),
    PatchValue<int> heightMils = const PatchValue.unchanged(),
    PatchValue<String?> label = const PatchValue.unchanged(),
  }) : id = id,
       widthMils = widthMils,
       heightMils = heightMils,
       label = label;

  final PatchValue<String> id;

  final PatchValue<int> widthMils;

  final PatchValue<int> heightMils;

  final PatchValue<String?> label;

  PrintJobMediaSizePatch withId(String value) {
    return PrintJobMediaSizePatch(
      id: PatchValue.set(value),
      widthMils: this.widthMils,
      heightMils: this.heightMils,
      label: this.label,
    );
  }

  PrintJobMediaSizePatch withWidthMils(int value) {
    return PrintJobMediaSizePatch(
      id: this.id,
      widthMils: PatchValue.set(value),
      heightMils: this.heightMils,
      label: this.label,
    );
  }

  PrintJobMediaSizePatch withHeightMils(int value) {
    return PrintJobMediaSizePatch(
      id: this.id,
      widthMils: this.widthMils,
      heightMils: PatchValue.set(value),
      label: this.label,
    );
  }

  PrintJobMediaSizePatch withLabel(String? value) {
    return PrintJobMediaSizePatch(
      id: this.id,
      widthMils: this.widthMils,
      heightMils: this.heightMils,
      label: PatchValue.set(value),
    );
  }

  @override
  bool get isEmpty {
    return id.isUnchanged &&
        widthMils.isUnchanged &&
        heightMils.isUnchanged &&
        label.isUnchanged;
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
            ? PrintJobMediaSize.idPointer
            : '${PrintJobMediaSize.idPointer}$pointer',
      );
    }
    for (final pointer in this.widthMils.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PrintJobMediaSize.widthMilsPointer
            : '${PrintJobMediaSize.widthMilsPointer}$pointer',
      );
    }
    for (final pointer in this.heightMils.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PrintJobMediaSize.heightMilsPointer
            : '${PrintJobMediaSize.heightMilsPointer}$pointer',
      );
    }
    for (final pointer in this.label.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PrintJobMediaSize.labelPointer
            : '${PrintJobMediaSize.labelPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  PrintJobMediaSize apply(covariant PrintJobMediaSize target) {
    if (isEmpty) return target;
    return target.copyWith(
      id: this.id.isUnchanged ? target.id : this.id.valueOrNull,
      widthMils: this.widthMils.isUnchanged
          ? target.widthMils
          : this.widthMils.valueOrNull,
      heightMils: this.heightMils.isUnchanged
          ? target.heightMils
          : this.heightMils.valueOrNull,
      label: this.label.isUnchanged ? target.label : this.label.valueOrNull,
    );
  }

  @override
  PrintJobMediaSizePatch compose(ZorphyPatch<PrintJobMediaSize> next) {
    if (next.isEmpty) return this;
    if (next is! PrintJobMediaSizePatch) {
      throw ArgumentError.value(
        next,
        'next',
        'PrintJobMediaSizePatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return PrintJobMediaSizePatch(
      id: next.id.isUnchanged ? this.id : next.id,
      widthMils: next.widthMils.isUnchanged ? this.widthMils : next.widthMils,
      heightMils: next.heightMils.isUnchanged
          ? this.heightMils
          : next.heightMils,
      label: next.label.isUnchanged ? this.label : next.label,
    );
  }

  @override
  PrintJobMediaSizePatch invert(PrintJobMediaSize before) {
    return PrintJobMediaSizePatch(
      id: this.id.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.id),
      widthMils: this.widthMils.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.widthMils),
      heightMils: this.heightMils.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.heightMils),
      label: this.label.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.label),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.id.isSet) wire['id'] = this.id.valueOrNull;
    if (this.widthMils.isSet) wire['widthMils'] = this.widthMils.valueOrNull;
    if (this.heightMils.isSet) wire['heightMils'] = this.heightMils.valueOrNull;
    if (this.label.isSet) wire['label'] = this.label.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'PrintJobMediaSize',
      'patchKind': 'PrintJobMediaSize',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static PrintJobMediaSizePatch diff(
    PrintJobMediaSize previous,
    PrintJobMediaSize next,
  ) {
    if (identical(previous, next)) return PrintJobMediaSizePatch();
    final patch_id = previous.id != next.id
        ? PatchValue<String>.set(next.id)
        : const PatchValue<String>.unchanged();
    final patch_widthMils = previous.widthMils != next.widthMils
        ? PatchValue<int>.set(next.widthMils)
        : const PatchValue<int>.unchanged();
    final patch_heightMils = previous.heightMils != next.heightMils
        ? PatchValue<int>.set(next.heightMils)
        : const PatchValue<int>.unchanged();
    final patch_label = previous.label != next.label
        ? PatchValue<String?>.set(next.label)
        : const PatchValue<String?>.unchanged();
    return PrintJobMediaSizePatch(
      id: patch_id,
      widthMils: patch_widthMils,
      heightMils: patch_heightMils,
      label: patch_label,
    );
  }

  static ZorphyBoundaryResult<PrintJobMediaSizePatch> fromWire(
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
    PatchValue<int>? widthMilsValue;
    if (ops != null && ops.containsKey('widthMils')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['widthMils'],
        '$prefix/widthMils',
        violations,
      );
      widthMilsValue = (() {
        final widthMilsDecoded = ZorphyPatchWire.as<int>(
          rawValue,
          '$prefix/widthMils',
          violations,
        );
        return widthMilsDecoded == null
            ? null
            : PatchValue<int>.set(widthMilsDecoded);
      })();
    }
    PatchValue<int>? heightMilsValue;
    if (ops != null && ops.containsKey('heightMils')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['heightMils'],
        '$prefix/heightMils',
        violations,
      );
      heightMilsValue = (() {
        final heightMilsDecoded = ZorphyPatchWire.as<int>(
          rawValue,
          '$prefix/heightMils',
          violations,
        );
        return heightMilsDecoded == null
            ? null
            : PatchValue<int>.set(heightMilsDecoded);
      })();
    }
    PatchValue<String?>? labelValue;
    if (ops != null && ops.containsKey('label')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['label'],
        '$prefix/label',
        violations,
      );
      labelValue = (() {
        if (rawValue == null) return PatchValue<String?>.set(null);
        final labelDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/label',
          violations,
        );
        return labelDecoded == null
            ? null
            : PatchValue<String?>.set(labelDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PrintJobMediaSizePatch>(
        targetType: 'PrintJobMediaSizePatch',
        violations: violations,
      );
    }
    return BoundaryOk<PrintJobMediaSizePatch>(
      PrintJobMediaSizePatch(
        id: idValue ?? const PatchValue<String>.unchanged(),
        widthMils: widthMilsValue ?? const PatchValue<int>.unchanged(),
        heightMils: heightMilsValue ?? const PatchValue<int>.unchanged(),
        label: labelValue ?? const PatchValue<String?>.unchanged(),
      ),
    );
  }
}

class PrintJobMediaSizeMockData {
  PrintJobMediaSizeMockData._();

  static PrintJobMediaSize single({int seed = 0, int depth = 0}) {
    return PrintJobMediaSize.fromTrusted(
      id: 'id-${seed}',
      widthMils: seed % 97 + 209,
      heightMils: seed % 97 + 538,
      label: 'label-${seed}',
    );
  }

  static PrintJobMediaSize? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrintJobMediaSize> list({int count = 10}) {
    return List<PrintJobMediaSize>.generate(
      count,
      (index) => single(seed: index),
    );
  }

  static PrintJobMediaSizePatch samplePatch() {
    var patch = PrintJobMediaSizePatch();
    patch = patch.withId('id-${0}');
    patch = patch.withWidthMils(0 % 97 + 209);
    patch = patch.withHeightMils(0 % 97 + 538);
    patch = patch.withLabel('label-${0}');
    return patch;
  }
}

class PrintJobMediaSizeWireFixtures {
  PrintJobMediaSizeWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return PrintJobMediaSizeMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('id'));
    maps.add(Map<String, Object?>.of(base)..['id'] = 12345);
    maps.add(Map<String, Object?>.of(base)..remove('widthMils'));
    maps.add(Map<String, Object?>.of(base)..['widthMils'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..remove('heightMils'));
    maps.add(Map<String, Object?>.of(base)..['heightMils'] = 'not-an-int');
    maps.add(Map<String, Object?>.of(base)..['label'] = 12345);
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

/// Typed lenses over [PrintJobMediaSize] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrintJobMediaSize.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrintJobMediaSizeLenses {
  const PrintJobMediaSizeLenses();

  ZorphyLens<PrintJobMediaSize, String> get id =>
      const ZorphyLens<PrintJobMediaSize, String>(
        path: PrintJobMediaSize.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(PrintJobMediaSize root) => root.id;

  static PrintJobMediaSize _setId(PrintJobMediaSize root, String value) =>
      root.copyWith(id: value);

  ZorphyLens<PrintJobMediaSize, int> get widthMils =>
      const ZorphyLens<PrintJobMediaSize, int>(
        path: PrintJobMediaSize.widthMilsPointer,
        get: _getWidthMils,
        set: _setWidthMils,
      );

  static int _getWidthMils(PrintJobMediaSize root) => root.widthMils;

  static PrintJobMediaSize _setWidthMils(PrintJobMediaSize root, int value) =>
      root.copyWith(widthMils: value);

  ZorphyLens<PrintJobMediaSize, int> get heightMils =>
      const ZorphyLens<PrintJobMediaSize, int>(
        path: PrintJobMediaSize.heightMilsPointer,
        get: _getHeightMils,
        set: _setHeightMils,
      );

  static int _getHeightMils(PrintJobMediaSize root) => root.heightMils;

  static PrintJobMediaSize _setHeightMils(PrintJobMediaSize root, int value) =>
      root.copyWith(heightMils: value);

  ZorphyLens<PrintJobMediaSize, String?> get label =>
      const ZorphyLens<PrintJobMediaSize, String?>(
        path: PrintJobMediaSize.labelPointer,
        get: _getLabel,
        set: _setLabel,
      );

  static String? _getLabel(PrintJobMediaSize root) => root.label;

  static PrintJobMediaSize _setLabel(PrintJobMediaSize root, String? value) =>
      root.copyWith(label: value);
}

/// Typed field descriptors over [PrintJobMediaSize] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrintJobMediaSizeFields.all`.
abstract final class PrintJobMediaSizeFields {
  static const ZorphyField<PrintJobMediaSize, String> id =
      ZorphyField<PrintJobMediaSize, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: PrintJobMediaSize.idPointer,
        get: _getId,
        set: _setId,
      );

  static const ZorphyField<PrintJobMediaSize, int> widthMils =
      ZorphyField<PrintJobMediaSize, int>(
        name: 'widthMils',
        jsonKey: 'widthMils',
        pointer: PrintJobMediaSize.widthMilsPointer,
        get: _getWidthMils,
        set: _setWidthMils,
      );

  static const ZorphyField<PrintJobMediaSize, int> heightMils =
      ZorphyField<PrintJobMediaSize, int>(
        name: 'heightMils',
        jsonKey: 'heightMils',
        pointer: PrintJobMediaSize.heightMilsPointer,
        get: _getHeightMils,
        set: _setHeightMils,
      );

  static const ZorphyField<PrintJobMediaSize, String?> label =
      ZorphyField<PrintJobMediaSize, String?>(
        name: 'label',
        jsonKey: 'label',
        pointer: PrintJobMediaSize.labelPointer,
        get: _getLabel,
        set: _setLabel,
      );

  static final List<ZorphyField<PrintJobMediaSize, Object?>> all =
      List.unmodifiable([
        id.asObject,
        widthMils.asObject,
        heightMils.asObject,
        label.asObject,
      ]);

  static String _getId(PrintJobMediaSize root) => root.id;

  static PrintJobMediaSize _setId(PrintJobMediaSize root, String value) =>
      root.copyWith(id: value);

  static int _getWidthMils(PrintJobMediaSize root) => root.widthMils;

  static PrintJobMediaSize _setWidthMils(PrintJobMediaSize root, int value) =>
      root.copyWith(widthMils: value);

  static int _getHeightMils(PrintJobMediaSize root) => root.heightMils;

  static PrintJobMediaSize _setHeightMils(PrintJobMediaSize root, int value) =>
      root.copyWith(heightMils: value);

  static String? _getLabel(PrintJobMediaSize root) => root.label;

  static PrintJobMediaSize _setLabel(PrintJobMediaSize root, String? value) =>
      root.copyWith(label: value);
}

/// The reflection-free descriptor for [PrintJobMediaSize] (issue #251).
final class _PrintJobMediaSizeDescriptor
    implements ZorphySingleKeyDescriptor<PrintJobMediaSize> {
  const _PrintJobMediaSizeDescriptor._();

  String get typeName {
    return 'PrintJobMediaSize';
  }

  int get schemaVersion {
    return 1;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return null;
  }

  List<Field<PrintJobMediaSize, Object?>> get principalKeyFields {
    return [
      Field<PrintJobMediaSize, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  Field<PrintJobMediaSize, Object?> get principalKeyField {
    return principalKeyFields.single;
  }

  Map<String, Object?> encodeKey(PrintJobMediaSize entity) {
    return <String, Object?>{'id': entity.id};
  }

  ZorphyBoundaryResult<void> validateKey(PrintJobMediaSize entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'PrintJobMediaSize',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(PrintJobMediaSize entity) {
    return _keySegment('id', entity.id);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  Object? keyComponent(PrintJobMediaSize entity, String field) {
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
          path: PrintJobMediaSize.idPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'PrintJobMediaSize',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk(c0 as String);
  }

  List<Field<PrintJobMediaSize, Object?>> get fields {
    return [
      Field<PrintJobMediaSize, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
      Field<PrintJobMediaSize, Object?>(
        'widthMils',
        (entity) => entity.widthMils,
        (entity, value) => entity.copyWith(widthMils: value as int),
      ),
      Field<PrintJobMediaSize, Object?>(
        'heightMils',
        (entity) => entity.heightMils,
        (entity, value) => entity.copyWith(heightMils: value as int),
      ),
      Field<PrintJobMediaSize, Object?>(
        'label',
        (entity) => entity.label,
        (entity, value) => entity.copyWith(label: value as String?),
      ),
    ];
  }

  List<ZorphyIndex<PrintJobMediaSize>> get indexes {
    return const <ZorphyIndex<PrintJobMediaSize>>[];
  }

  ZorphyPatch<PrintJobMediaSize> diff(
    PrintJobMediaSize previous,
    PrintJobMediaSize next,
  ) {
    return PrintJobMediaSizePatch.diff(previous, next);
  }

  PrintJobMediaSize applyPatch(
    PrintJobMediaSize entity,
    ZorphyPatch<PrintJobMediaSize> patch,
  ) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(PrintJobMediaSize entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PrintJobMediaSize> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PrintJobMediaSize.fromWire(raw, mode: mode);
  }

  Object principalKeyOf(PrintJobMediaSize entity) {
    return entity.id;
  }

  Field<PrintJobMediaSize, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<PrintJobMediaSize> a,
    ZorphyPatch<PrintJobMediaSize> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<PrintJobMediaSize> composePatches(
    ZorphyPatch<PrintJobMediaSize> base,
    ZorphyPatch<PrintJobMediaSize> next,
  ) {
    return base.compose(next);
  }
}
