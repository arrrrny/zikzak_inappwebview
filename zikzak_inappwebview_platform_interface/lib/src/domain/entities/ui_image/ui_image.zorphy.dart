// dart format width=80
part of 'ui_image.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class UIImage
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$UIImageRich {
  const UIImage.fromTrusted({this.name, this.systemName, this.dataWire});

  final String? name;

  final String? systemName;

  final Object? dataWire;

  static const UIImageLenses lenses = UIImageLenses();

  static const String namePointer = '/name';

  static const String systemNamePointer = '/systemName';

  static const String dataWirePointer = '/data';

  UIImageCopyWith get copyWith => _UIImageCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UIImage &&
        this.name == other.name &&
        this.systemName == other.systemName &&
        this.dataWire == other.dataWire;
  }

  @override
  int get hashCode => Object.hashAll([name, systemName, dataWire]);

  @override
  String toString() =>
      'UIImage(name: ${name}, systemName: ${systemName}, dataWire: ${dataWire})';

  Uint8List? get data => _dataFromJson(dataWire);

  static ZorphyBoundaryResult<UIImage> fromWire(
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
      return BoundaryErr<UIImage>(
        targetType: 'UIImage',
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
        if (!<String>{'name', 'systemName', 'data'}.contains(key)) {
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
    final Object? raw_systemName = rawMap['systemName'];
    String? _systemName;
    if (raw_systemName != null) {
      _systemName = _boundaryAs<String>(
        raw_systemName,
        systemNamePointer,
        violations,
      );
    }
    final Object? raw_dataWire = rawMap['data'];
    Object? _dataWire;
    if (raw_dataWire != null) {
      _dataWire = _boundaryAs<Object>(
        raw_dataWire,
        dataWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<UIImage>(
        targetType: 'UIImage',
        violations: violations,
      );
    }
    return BoundaryOk<UIImage>(
      UIImage.fromTrusted(
        name: _name,
        systemName: _systemName,
        dataWire: _dataWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding UIImage',
      );
    }
    final map = <String, Object?>{};
    final _name = this.name;
    if (_name != null) {
      map['name'] = _name;
    }
    final _systemName = this.systemName;
    if (_systemName != null) {
      map['systemName'] = _systemName;
    }
    final _dataWire = this.dataWire;
    if (_dataWire != null) {
      map['data'] = _dataWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<UIImage> fromJson(Map<String, dynamic> json) {
    return UIImage.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [UIImage].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<UIImage, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      namePointer => ZorphyLens<UIImage, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String?),
      ),
      systemNamePointer => ZorphyLens<UIImage, Object?>(
        path: systemNamePointer,
        get: (root) => root.systemName,
        set: (root, value) => root.copyWith(systemName: value as String?),
      ),
      dataWirePointer => ZorphyLens<UIImage, Object?>(
        path: dataWirePointer,
        get: (root) => root.dataWire,
        set: (root, value) => root.copyWith(dataWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class UIImageCopyWith {
  UIImage call({String? name, String? systemName, Object? dataWire});
}

final class _UIImageCopyWith implements UIImageCopyWith {
  const _UIImageCopyWith(this._value);

  final UIImage _value;

  @override
  UIImage call({
    Object? name = _sentinel,
    Object? systemName = _sentinel,
    Object? dataWire = _sentinel,
  }) {
    _value;
    return UIImage.fromTrusted(
      name: _zorphyCopyWithIdentical(name, _sentinel)
          ? _value.name
          : name as String?,
      systemName: _zorphyCopyWithIdentical(systemName, _sentinel)
          ? _value.systemName
          : systemName as String?,
      dataWire: _zorphyCopyWithIdentical(dataWire, _sentinel)
          ? _value.dataWire
          : dataWire as Object?,
    );
  }
}

class UIImageMockData {
  UIImageMockData._();

  static UIImage single({int seed = 0, int depth = 0}) {
    return UIImage.fromTrusted(
      name: 'name-${seed}',
      systemName: 'systemname-${seed}',
    );
  }

  static UIImage? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<UIImage> list({int count = 10}) {
    return List<UIImage>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [UIImage] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `UIImage.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class UIImageLenses {
  const UIImageLenses();

  ZorphyLens<UIImage, String?> get name => const ZorphyLens<UIImage, String?>(
    path: UIImage.namePointer,
    get: _getName,
    set: _setName,
  );

  static String? _getName(UIImage root) => root.name;

  static UIImage _setName(UIImage root, String? value) =>
      root.copyWith(name: value);

  ZorphyLens<UIImage, String?> get systemName =>
      const ZorphyLens<UIImage, String?>(
        path: UIImage.systemNamePointer,
        get: _getSystemName,
        set: _setSystemName,
      );

  static String? _getSystemName(UIImage root) => root.systemName;

  static UIImage _setSystemName(UIImage root, String? value) =>
      root.copyWith(systemName: value);

  ZorphyLens<UIImage, Object?> get dataWire =>
      const ZorphyLens<UIImage, Object?>(
        path: UIImage.dataWirePointer,
        get: _getDataWire,
        set: _setDataWire,
      );

  static Object? _getDataWire(UIImage root) => root.dataWire;

  static UIImage _setDataWire(UIImage root, Object? value) =>
      root.copyWith(dataWire: value);
}

/// Typed field descriptors over [UIImage] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `UIImageFields.all`.
abstract final class UIImageFields {
  static const ZorphyField<UIImage, String?> name =
      ZorphyField<UIImage, String?>(
        name: 'name',
        jsonKey: 'name',
        pointer: UIImage.namePointer,
        get: _getName,
        set: _setName,
      );

  static const ZorphyField<UIImage, String?> systemName =
      ZorphyField<UIImage, String?>(
        name: 'systemName',
        jsonKey: 'systemName',
        pointer: UIImage.systemNamePointer,
        get: _getSystemName,
        set: _setSystemName,
      );

  static const ZorphyField<UIImage, Object?> dataWire =
      ZorphyField<UIImage, Object?>(
        name: 'dataWire',
        jsonKey: 'data',
        pointer: UIImage.dataWirePointer,
        wireName: 'data',
        get: _getDataWire,
        set: _setDataWire,
      );

  static final List<ZorphyField<UIImage, Object?>> all = List.unmodifiable([
    name.asObject,
    systemName.asObject,
    dataWire.asObject,
  ]);

  static String? _getName(UIImage root) => root.name;

  static UIImage _setName(UIImage root, String? value) =>
      root.copyWith(name: value);

  static String? _getSystemName(UIImage root) => root.systemName;

  static UIImage _setSystemName(UIImage root, String? value) =>
      root.copyWith(systemName: value);

  static Object? _getDataWire(UIImage root) => root.dataWire;

  static UIImage _setDataWire(UIImage root, Object? value) =>
      root.copyWith(dataWire: value);
}
