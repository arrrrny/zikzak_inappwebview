// dart format width=80
part of 'meta_tag_attribute.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class MetaTagAttribute
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const MetaTagAttribute.fromTrusted({this.name, this.value});

  final String? name;

  final String? value;

  static const MetaTagAttributeLenses lenses = MetaTagAttributeLenses();

  static const String namePointer = '/name';

  static const String valuePointer = '/value';

  MetaTagAttributeCopyWith get copyWith => _MetaTagAttributeCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MetaTagAttribute &&
        this.name == other.name &&
        this.value == other.value;
  }

  @override
  int get hashCode => Object.hashAll([name, value]);

  @override
  String toString() => 'MetaTagAttribute(name: ${name}, value: ${value})';

  static ZorphyBoundaryResult<MetaTagAttribute> fromWire(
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
      return BoundaryErr<MetaTagAttribute>(
        targetType: 'MetaTagAttribute',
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
        if (!<String>{'name', 'value'}.contains(key)) {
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
    String? _name;
    if (raw_name != null) {
      _name = _boundaryAs<String>(raw_name, namePointer, violations);
    }
    final Object? raw_value = rawMap['value'];
    String? _value;
    if (raw_value != null) {
      _value = _boundaryAs<String>(raw_value, valuePointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<MetaTagAttribute>(
        targetType: 'MetaTagAttribute',
        violations: violations,
      );
    }
    return BoundaryOk<MetaTagAttribute>(
      MetaTagAttribute.fromTrusted(name: _name, value: _value),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding MetaTagAttribute',
      );
    }
    final map = <String, Object?>{};
    final _name = this.name;
    if (_name != null) {
      map['name'] = _name;
    }
    final _value = this.value;
    if (_value != null) {
      map['value'] = _value;
    }
    return map;
  }

  static ZorphyBoundaryResult<MetaTagAttribute> fromJson(
    Map<String, dynamic> json,
  ) {
    return MetaTagAttribute.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [MetaTagAttribute].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<MetaTagAttribute, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      namePointer => ZorphyLens<MetaTagAttribute, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String?),
      ),
      valuePointer => ZorphyLens<MetaTagAttribute, Object?>(
        path: valuePointer,
        get: (root) => root.value,
        set: (root, value) => root.copyWith(value: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class MetaTagAttributeCopyWith {
  MetaTagAttribute call({String? name, String? value});
}

final class _MetaTagAttributeCopyWith implements MetaTagAttributeCopyWith {
  const _MetaTagAttributeCopyWith(this._value);

  final MetaTagAttribute _value;

  @override
  MetaTagAttribute call({Object? name = _sentinel, Object? value = _sentinel}) {
    _value;
    return MetaTagAttribute.fromTrusted(
      name: _zorphyCopyWithIdentical(name, _sentinel)
          ? _value.name
          : name as String?,
      value: _zorphyCopyWithIdentical(value, _sentinel)
          ? _value.value
          : value as String?,
    );
  }
}

class MetaTagAttributeMockData {
  MetaTagAttributeMockData._();

  static MetaTagAttribute single({int seed = 0, int depth = 0}) {
    return MetaTagAttribute.fromTrusted(
      name: 'name-${seed}',
      value: 'value-${seed}',
    );
  }

  static MetaTagAttribute? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<MetaTagAttribute> list({int count = 10}) {
    return List<MetaTagAttribute>.generate(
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

/// Typed lenses over [MetaTagAttribute] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `MetaTagAttribute.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class MetaTagAttributeLenses {
  const MetaTagAttributeLenses();

  ZorphyLens<MetaTagAttribute, String?> get name =>
      const ZorphyLens<MetaTagAttribute, String?>(
        path: MetaTagAttribute.namePointer,
        get: _getName,
        set: _setName,
      );

  static String? _getName(MetaTagAttribute root) => root.name;

  static MetaTagAttribute _setName(MetaTagAttribute root, String? value) =>
      root.copyWith(name: value);

  ZorphyLens<MetaTagAttribute, String?> get value =>
      const ZorphyLens<MetaTagAttribute, String?>(
        path: MetaTagAttribute.valuePointer,
        get: _getValue,
        set: _setValue,
      );

  static String? _getValue(MetaTagAttribute root) => root.value;

  static MetaTagAttribute _setValue(MetaTagAttribute root, String? value) =>
      root.copyWith(value: value);
}

/// Typed field descriptors over [MetaTagAttribute] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `MetaTagAttributeFields.all`.
abstract final class MetaTagAttributeFields {
  static const ZorphyField<MetaTagAttribute, String?> name =
      ZorphyField<MetaTagAttribute, String?>(
        name: 'name',
        jsonKey: 'name',
        pointer: MetaTagAttribute.namePointer,
        get: _getName,
        set: _setName,
      );

  static const ZorphyField<MetaTagAttribute, String?> value =
      ZorphyField<MetaTagAttribute, String?>(
        name: 'value',
        jsonKey: 'value',
        pointer: MetaTagAttribute.valuePointer,
        get: _getValue,
        set: _setValue,
      );

  static final List<ZorphyField<MetaTagAttribute, Object?>> all =
      List.unmodifiable([name.asObject, value.asObject]);

  static String? _getName(MetaTagAttribute root) => root.name;

  static MetaTagAttribute _setName(MetaTagAttribute root, String? value) =>
      root.copyWith(name: value);

  static String? _getValue(MetaTagAttribute root) => root.value;

  static MetaTagAttribute _setValue(MetaTagAttribute root, String? value) =>
      root.copyWith(value: value);
}
