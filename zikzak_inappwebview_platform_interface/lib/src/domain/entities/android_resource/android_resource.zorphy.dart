// dart format width=80
part of 'android_resource.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class AndroidResource
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const AndroidResource.fromTrusted({
    required this.name,
    this.defType,
    this.defPackage,
  });

  final String name;

  final String? defType;

  final String? defPackage;

  static const AndroidResourceLenses lenses = AndroidResourceLenses();

  static const String namePointer = '/name';

  static const String defTypePointer = '/defType';

  static const String defPackagePointer = '/defPackage';

  AndroidResourceCopyWith get copyWith => _AndroidResourceCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AndroidResource &&
        this.name == other.name &&
        this.defType == other.defType &&
        this.defPackage == other.defPackage;
  }

  @override
  int get hashCode => Object.hashAll([name, defType, defPackage]);

  @override
  String toString() =>
      'AndroidResource(name: ${name}, defType: ${defType}, defPackage: ${defPackage})';

  static ZorphyBoundaryResult<AndroidResource> fromWire(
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
      return BoundaryErr<AndroidResource>(
        targetType: 'AndroidResource',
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
        if (!<String>{'name', 'defType', 'defPackage'}.contains(key)) {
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
    final Object? raw_name = rawMap['name'];
    final String? _name = _boundaryAs<String>(
      raw_name,
      namePointer,
      violations,
    );
    final Object? raw_defType = rawMap['defType'];
    String? _defType;
    if (raw_defType != null) {
      _defType = _boundaryAs<String>(raw_defType, defTypePointer, violations);
    }
    final Object? raw_defPackage = rawMap['defPackage'];
    String? _defPackage;
    if (raw_defPackage != null) {
      _defPackage = _boundaryAs<String>(
        raw_defPackage,
        defPackagePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<AndroidResource>(
        targetType: 'AndroidResource',
        violations: violations,
      );
    }
    return BoundaryOk<AndroidResource>(
      AndroidResource.fromTrusted(
        name: _name!,
        defType: _defType,
        defPackage: _defPackage,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding AndroidResource',
      );
    }
    final map = <String, Object?>{};
    map['name'] = this.name;
    final _defType = this.defType;
    if (_defType != null) {
      map['defType'] = _defType;
    }
    final _defPackage = this.defPackage;
    if (_defPackage != null) {
      map['defPackage'] = _defPackage;
    }
    return map;
  }

  static ZorphyBoundaryResult<AndroidResource> fromJson(
    Map<String, dynamic> json,
  ) {
    return AndroidResource.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [AndroidResource].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<AndroidResource, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      namePointer => ZorphyLens<AndroidResource, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String),
      ),
      defTypePointer => ZorphyLens<AndroidResource, Object?>(
        path: defTypePointer,
        get: (root) => root.defType,
        set: (root, value) => root.copyWith(defType: value as String?),
      ),
      defPackagePointer => ZorphyLens<AndroidResource, Object?>(
        path: defPackagePointer,
        get: (root) => root.defPackage,
        set: (root, value) => root.copyWith(defPackage: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class AndroidResourceCopyWith {
  AndroidResource call({String? name, String? defType, String? defPackage});
}

final class _AndroidResourceCopyWith implements AndroidResourceCopyWith {
  const _AndroidResourceCopyWith(this._value);

  final AndroidResource _value;

  @override
  AndroidResource call({
    Object? name,
    Object? defType = _sentinel,
    Object? defPackage = _sentinel,
  }) {
    _value;
    return AndroidResource.fromTrusted(
      name: name == null ? _value.name : name as String,
      defType: _zorphyCopyWithIdentical(defType, _sentinel)
          ? _value.defType
          : defType as String?,
      defPackage: _zorphyCopyWithIdentical(defPackage, _sentinel)
          ? _value.defPackage
          : defPackage as String?,
    );
  }
}

class AndroidResourceMockData {
  AndroidResourceMockData._();

  static AndroidResource single({int seed = 0, int depth = 0}) {
    return AndroidResource.fromTrusted(
      name: 'name-${seed}',
      defType: 'deftype-${seed}',
      defPackage: 'defpackage-${seed}',
    );
  }

  static AndroidResource? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<AndroidResource> list({int count = 10}) {
    return List<AndroidResource>.generate(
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

/// Typed lenses over [AndroidResource] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `AndroidResource.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class AndroidResourceLenses {
  const AndroidResourceLenses();

  ZorphyLens<AndroidResource, String> get name =>
      const ZorphyLens<AndroidResource, String>(
        path: AndroidResource.namePointer,
        get: _getName,
        set: _setName,
      );

  static String _getName(AndroidResource root) => root.name;

  static AndroidResource _setName(AndroidResource root, String value) =>
      root.copyWith(name: value);

  ZorphyLens<AndroidResource, String?> get defType =>
      const ZorphyLens<AndroidResource, String?>(
        path: AndroidResource.defTypePointer,
        get: _getDefType,
        set: _setDefType,
      );

  static String? _getDefType(AndroidResource root) => root.defType;

  static AndroidResource _setDefType(AndroidResource root, String? value) =>
      root.copyWith(defType: value);

  ZorphyLens<AndroidResource, String?> get defPackage =>
      const ZorphyLens<AndroidResource, String?>(
        path: AndroidResource.defPackagePointer,
        get: _getDefPackage,
        set: _setDefPackage,
      );

  static String? _getDefPackage(AndroidResource root) => root.defPackage;

  static AndroidResource _setDefPackage(AndroidResource root, String? value) =>
      root.copyWith(defPackage: value);
}

/// Typed field descriptors over [AndroidResource] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `AndroidResourceFields.all`.
abstract final class AndroidResourceFields {
  static const ZorphyField<AndroidResource, String> name =
      ZorphyField<AndroidResource, String>(
        name: 'name',
        jsonKey: 'name',
        pointer: AndroidResource.namePointer,
        get: _getName,
        set: _setName,
      );

  static const ZorphyField<AndroidResource, String?> defType =
      ZorphyField<AndroidResource, String?>(
        name: 'defType',
        jsonKey: 'defType',
        pointer: AndroidResource.defTypePointer,
        get: _getDefType,
        set: _setDefType,
      );

  static const ZorphyField<AndroidResource, String?> defPackage =
      ZorphyField<AndroidResource, String?>(
        name: 'defPackage',
        jsonKey: 'defPackage',
        pointer: AndroidResource.defPackagePointer,
        get: _getDefPackage,
        set: _setDefPackage,
      );

  static final List<ZorphyField<AndroidResource, Object?>> all =
      List.unmodifiable([name.asObject, defType.asObject, defPackage.asObject]);

  static String _getName(AndroidResource root) => root.name;

  static AndroidResource _setName(AndroidResource root, String value) =>
      root.copyWith(name: value);

  static String? _getDefType(AndroidResource root) => root.defType;

  static AndroidResource _setDefType(AndroidResource root, String? value) =>
      root.copyWith(defType: value);

  static String? _getDefPackage(AndroidResource root) => root.defPackage;

  static AndroidResource _setDefPackage(AndroidResource root, String? value) =>
      root.copyWith(defPackage: value);
}
