// dart format width=80
part of 'web_storage_item.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebStorageItem
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$WebStorageItemRich {
  const WebStorageItem.fromTrusted({this.key, this.valueWire});

  final String? key;

  final Object? valueWire;

  static const WebStorageItemLenses lenses = WebStorageItemLenses();

  static const String keyPointer = '/key';

  static const String valueWirePointer = '/value';

  WebStorageItemCopyWith get copyWith => _WebStorageItemCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebStorageItem &&
        this.key == other.key &&
        this.valueWire == other.valueWire;
  }

  @override
  int get hashCode => Object.hashAll([key, valueWire]);

  @override
  String toString() => 'WebStorageItem(key: ${key}, valueWire: ${valueWire})';

  dynamic get value => valueWire;

  static ZorphyBoundaryResult<WebStorageItem> fromWire(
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
      return BoundaryErr<WebStorageItem>(
        targetType: 'WebStorageItem',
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
        if (!<String>{'key', 'value'}.contains(key)) {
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
    final Object? raw_key = rawMap['key'];
    String? _key;
    if (raw_key != null) {
      _key = _boundaryAs<String>(raw_key, keyPointer, violations);
    }
    final Object? raw_valueWire = rawMap['value'];
    Object? _valueWire;
    if (raw_valueWire != null) {
      _valueWire = _boundaryAs<Object>(
        raw_valueWire,
        valueWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebStorageItem>(
        targetType: 'WebStorageItem',
        violations: violations,
      );
    }
    return BoundaryOk<WebStorageItem>(
      WebStorageItem.fromTrusted(key: _key, valueWire: _valueWire),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebStorageItem',
      );
    }
    final map = <String, Object?>{};
    final _key = this.key;
    if (_key != null) {
      map['key'] = _key;
    }
    final _valueWire = this.valueWire;
    if (_valueWire != null) {
      map['value'] = _valueWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebStorageItem> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebStorageItem.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebStorageItem].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebStorageItem, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      keyPointer => ZorphyLens<WebStorageItem, Object?>(
        path: keyPointer,
        get: (root) => root.key,
        set: (root, value) => root.copyWith(key: value as String?),
      ),
      valueWirePointer => ZorphyLens<WebStorageItem, Object?>(
        path: valueWirePointer,
        get: (root) => root.valueWire,
        set: (root, value) => root.copyWith(valueWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebStorageItemCopyWith {
  WebStorageItem call({String? key, Object? valueWire});
}

final class _WebStorageItemCopyWith implements WebStorageItemCopyWith {
  const _WebStorageItemCopyWith(this._value);

  final WebStorageItem _value;

  @override
  WebStorageItem call({
    Object? key = _sentinel,
    Object? valueWire = _sentinel,
  }) {
    _value;
    return WebStorageItem.fromTrusted(
      key: _zorphyCopyWithIdentical(key, _sentinel)
          ? _value.key
          : key as String?,
      valueWire: _zorphyCopyWithIdentical(valueWire, _sentinel)
          ? _value.valueWire
          : valueWire as Object?,
    );
  }
}

class WebStorageItemMockData {
  WebStorageItemMockData._();

  static WebStorageItem single({int seed = 0, int depth = 0}) {
    return WebStorageItem.fromTrusted(key: 'key-${seed}');
  }

  static WebStorageItem? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebStorageItem> list({int count = 10}) {
    return List<WebStorageItem>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [WebStorageItem] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebStorageItem.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebStorageItemLenses {
  const WebStorageItemLenses();

  ZorphyLens<WebStorageItem, String?> get key =>
      const ZorphyLens<WebStorageItem, String?>(
        path: WebStorageItem.keyPointer,
        get: _getKey,
        set: _setKey,
      );

  static String? _getKey(WebStorageItem root) => root.key;

  static WebStorageItem _setKey(WebStorageItem root, String? value) =>
      root.copyWith(key: value);

  ZorphyLens<WebStorageItem, Object?> get valueWire =>
      const ZorphyLens<WebStorageItem, Object?>(
        path: WebStorageItem.valueWirePointer,
        get: _getValueWire,
        set: _setValueWire,
      );

  static Object? _getValueWire(WebStorageItem root) => root.valueWire;

  static WebStorageItem _setValueWire(WebStorageItem root, Object? value) =>
      root.copyWith(valueWire: value);
}

/// Typed field descriptors over [WebStorageItem] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebStorageItemFields.all`.
abstract final class WebStorageItemFields {
  static const ZorphyField<WebStorageItem, String?> key =
      ZorphyField<WebStorageItem, String?>(
        name: 'key',
        jsonKey: 'key',
        pointer: WebStorageItem.keyPointer,
        get: _getKey,
        set: _setKey,
      );

  static const ZorphyField<WebStorageItem, Object?> valueWire =
      ZorphyField<WebStorageItem, Object?>(
        name: 'valueWire',
        jsonKey: 'value',
        pointer: WebStorageItem.valueWirePointer,
        wireName: 'value',
        get: _getValueWire,
        set: _setValueWire,
      );

  static final List<ZorphyField<WebStorageItem, Object?>> all =
      List.unmodifiable([key.asObject, valueWire.asObject]);

  static String? _getKey(WebStorageItem root) => root.key;

  static WebStorageItem _setKey(WebStorageItem root, String? value) =>
      root.copyWith(key: value);

  static Object? _getValueWire(WebStorageItem root) => root.valueWire;

  static WebStorageItem _setValueWire(WebStorageItem root, Object? value) =>
      root.copyWith(valueWire: value);
}
