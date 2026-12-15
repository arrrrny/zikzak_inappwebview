// dart format width=80
part of 'printer.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class Printer implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const Printer.fromTrusted({
    this.id,
    this.type,
    this.languageLevel,
    this.name,
  });

  final String? id;

  final String? type;

  final int? languageLevel;

  final String? name;

  static const PrinterLenses lenses = PrinterLenses();

  static const String idPointer = '/id';

  static const String typePointer = '/type';

  static const String languageLevelPointer = '/languageLevel';

  static const String namePointer = '/name';

  PrinterCopyWith get copyWith => _PrinterCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Printer &&
        this.id == other.id &&
        this.type == other.type &&
        this.languageLevel == other.languageLevel &&
        this.name == other.name;
  }

  @override
  int get hashCode => Object.hashAll([id, type, languageLevel, name]);

  @override
  String toString() =>
      'Printer(id: ${id}, type: ${type}, languageLevel: ${languageLevel}, name: ${name})';

  static ZorphyBoundaryResult<Printer> fromWire(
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
      return BoundaryErr<Printer>(
        targetType: 'Printer',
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
        if (!<String>{'id', 'type', 'languageLevel', 'name'}.contains(key)) {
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
    String? _id;
    if (raw_id != null) {
      _id = _boundaryAs<String>(raw_id, idPointer, violations);
    }
    final Object? raw_type = rawMap['type'];
    String? _type;
    if (raw_type != null) {
      _type = _boundaryAs<String>(raw_type, typePointer, violations);
    }
    final Object? raw_languageLevel = rawMap['languageLevel'];
    int? _languageLevel;
    if (raw_languageLevel != null) {
      _languageLevel = _boundaryAs<int>(
        raw_languageLevel,
        languageLevelPointer,
        violations,
      );
    }
    final Object? raw_name = rawMap['name'];
    String? _name;
    if (raw_name != null) {
      _name = _boundaryAs<String>(raw_name, namePointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<Printer>(
        targetType: 'Printer',
        violations: violations,
      );
    }
    return BoundaryOk<Printer>(
      Printer.fromTrusted(
        id: _id,
        type: _type,
        languageLevel: _languageLevel,
        name: _name,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Printer',
      );
    }
    final map = <String, Object?>{};
    final _id = this.id;
    if (_id != null) {
      map['id'] = _id;
    }
    final _type = this.type;
    if (_type != null) {
      map['type'] = _type;
    }
    final _languageLevel = this.languageLevel;
    if (_languageLevel != null) {
      map['languageLevel'] = _languageLevel;
    }
    final _name = this.name;
    if (_name != null) {
      map['name'] = _name;
    }
    return map;
  }

  static ZorphyBoundaryResult<Printer> fromJson(Map<String, dynamic> json) {
    return Printer.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Printer].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Printer, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<Printer, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String?),
      ),
      typePointer => ZorphyLens<Printer, Object?>(
        path: typePointer,
        get: (root) => root.type,
        set: (root, value) => root.copyWith(type: value as String?),
      ),
      languageLevelPointer => ZorphyLens<Printer, Object?>(
        path: languageLevelPointer,
        get: (root) => root.languageLevel,
        set: (root, value) => root.copyWith(languageLevel: value as int?),
      ),
      namePointer => ZorphyLens<Printer, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class PrinterCopyWith {
  Printer call({String? id, String? type, int? languageLevel, String? name});
}

final class _PrinterCopyWith implements PrinterCopyWith {
  const _PrinterCopyWith(this._value);

  final Printer _value;

  @override
  Printer call({
    Object? id = _sentinel,
    Object? type = _sentinel,
    Object? languageLevel = _sentinel,
    Object? name = _sentinel,
  }) {
    _value;
    return Printer.fromTrusted(
      id: _zorphyCopyWithIdentical(id, _sentinel) ? _value.id : id as String?,
      type: _zorphyCopyWithIdentical(type, _sentinel)
          ? _value.type
          : type as String?,
      languageLevel: _zorphyCopyWithIdentical(languageLevel, _sentinel)
          ? _value.languageLevel
          : languageLevel as int?,
      name: _zorphyCopyWithIdentical(name, _sentinel)
          ? _value.name
          : name as String?,
    );
  }
}

class PrinterMockData {
  PrinterMockData._();

  static Printer single({int seed = 0, int depth = 0}) {
    return Printer.fromTrusted(
      id: 'id-${seed}',
      type: 'type-${seed}',
      languageLevel: seed % 97 + 900,
      name: 'name-${seed}',
    );
  }

  static Printer? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Printer> list({int count = 10}) {
    return List<Printer>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [Printer] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `Printer.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrinterLenses {
  const PrinterLenses();

  ZorphyLens<Printer, String?> get id => const ZorphyLens<Printer, String?>(
    path: Printer.idPointer,
    get: _getId,
    set: _setId,
  );

  static String? _getId(Printer root) => root.id;

  static Printer _setId(Printer root, String? value) =>
      root.copyWith(id: value);

  ZorphyLens<Printer, String?> get type => const ZorphyLens<Printer, String?>(
    path: Printer.typePointer,
    get: _getType,
    set: _setType,
  );

  static String? _getType(Printer root) => root.type;

  static Printer _setType(Printer root, String? value) =>
      root.copyWith(type: value);

  ZorphyLens<Printer, int?> get languageLevel =>
      const ZorphyLens<Printer, int?>(
        path: Printer.languageLevelPointer,
        get: _getLanguageLevel,
        set: _setLanguageLevel,
      );

  static int? _getLanguageLevel(Printer root) => root.languageLevel;

  static Printer _setLanguageLevel(Printer root, int? value) =>
      root.copyWith(languageLevel: value);

  ZorphyLens<Printer, String?> get name => const ZorphyLens<Printer, String?>(
    path: Printer.namePointer,
    get: _getName,
    set: _setName,
  );

  static String? _getName(Printer root) => root.name;

  static Printer _setName(Printer root, String? value) =>
      root.copyWith(name: value);
}

/// Typed field descriptors over [Printer] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrinterFields.all`.
abstract final class PrinterFields {
  static const ZorphyField<Printer, String?> id = ZorphyField<Printer, String?>(
    name: 'id',
    jsonKey: 'id',
    pointer: Printer.idPointer,
    get: _getId,
    set: _setId,
  );

  static const ZorphyField<Printer, String?> type =
      ZorphyField<Printer, String?>(
        name: 'type',
        jsonKey: 'type',
        pointer: Printer.typePointer,
        get: _getType,
        set: _setType,
      );

  static const ZorphyField<Printer, int?> languageLevel =
      ZorphyField<Printer, int?>(
        name: 'languageLevel',
        jsonKey: 'languageLevel',
        pointer: Printer.languageLevelPointer,
        get: _getLanguageLevel,
        set: _setLanguageLevel,
      );

  static const ZorphyField<Printer, String?> name =
      ZorphyField<Printer, String?>(
        name: 'name',
        jsonKey: 'name',
        pointer: Printer.namePointer,
        get: _getName,
        set: _setName,
      );

  static final List<ZorphyField<Printer, Object?>> all = List.unmodifiable([
    id.asObject,
    type.asObject,
    languageLevel.asObject,
    name.asObject,
  ]);

  static String? _getId(Printer root) => root.id;

  static Printer _setId(Printer root, String? value) =>
      root.copyWith(id: value);

  static String? _getType(Printer root) => root.type;

  static Printer _setType(Printer root, String? value) =>
      root.copyWith(type: value);

  static int? _getLanguageLevel(Printer root) => root.languageLevel;

  static Printer _setLanguageLevel(Printer root, int? value) =>
      root.copyWith(languageLevel: value);

  static String? _getName(Printer root) => root.name;

  static Printer _setName(Printer root, String? value) =>
      root.copyWith(name: value);
}
