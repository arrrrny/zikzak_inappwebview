// dart format width=80
part of 'web_message.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebMessage
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$WebMessageRich {
  const WebMessage.fromTrusted({this.dataWire, this.typeWire, this.portsWire});

  final Object? dataWire;

  final Object? typeWire;

  final Object? portsWire;

  static const WebMessageLenses lenses = WebMessageLenses();

  static const String dataWirePointer = '/data';

  static const String typeWirePointer = '/type';

  static const String portsWirePointer = '/ports';

  WebMessageCopyWith get copyWith => _WebMessageCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebMessage &&
        this.dataWire == other.dataWire &&
        this.typeWire == other.typeWire &&
        this.portsWire == other.portsWire;
  }

  @override
  int get hashCode => Object.hashAll([dataWire, typeWire, portsWire]);

  @override
  String toString() =>
      'WebMessage(dataWire: ${dataWire}, typeWire: ${typeWire}, portsWire: ${portsWire})';

  dynamic get data => dataWire;

  WebMessageType get type =>
      typeWire == null ? WebMessageType.STRING : _typeFromJson(typeWire);

  List<IWebMessagePort>? get ports => _portsFromJson(portsWire);

  static ZorphyBoundaryResult<WebMessage> fromWire(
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
      return BoundaryErr<WebMessage>(
        targetType: 'WebMessage',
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
        if (!<String>{'data', 'type', 'ports'}.contains(key)) {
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
    final Object? raw_dataWire = rawMap['data'];
    Object? _dataWire;
    if (raw_dataWire != null) {
      _dataWire = _boundaryAs<Object>(
        raw_dataWire,
        dataWirePointer,
        violations,
      );
    }
    final Object? raw_typeWire = rawMap['type'];
    Object? _typeWire;
    if (raw_typeWire != null) {
      _typeWire = _boundaryAs<Object>(
        raw_typeWire,
        typeWirePointer,
        violations,
      );
    }
    final Object? raw_portsWire = rawMap['ports'];
    Object? _portsWire;
    if (raw_portsWire != null) {
      _portsWire = _boundaryAs<Object>(
        raw_portsWire,
        portsWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebMessage>(
        targetType: 'WebMessage',
        violations: violations,
      );
    }
    return BoundaryOk<WebMessage>(
      WebMessage.fromTrusted(
        dataWire: _dataWire,
        typeWire: _typeWire,
        portsWire: _portsWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebMessage',
      );
    }
    final map = <String, Object?>{};
    final _dataWire = this.dataWire;
    if (_dataWire != null) {
      map['data'] = _dataWire;
    }
    final _typeWire = this.typeWire;
    if (_typeWire != null) {
      map['type'] = _typeWire;
    }
    final _portsWire = this.portsWire;
    if (_portsWire != null) {
      map['ports'] = _portsWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebMessage> fromJson(Map<String, dynamic> json) {
    return WebMessage.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebMessage].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebMessage, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      dataWirePointer => ZorphyLens<WebMessage, Object?>(
        path: dataWirePointer,
        get: (root) => root.dataWire,
        set: (root, value) => root.copyWith(dataWire: value as Object?),
      ),
      typeWirePointer => ZorphyLens<WebMessage, Object?>(
        path: typeWirePointer,
        get: (root) => root.typeWire,
        set: (root, value) => root.copyWith(typeWire: value as Object?),
      ),
      portsWirePointer => ZorphyLens<WebMessage, Object?>(
        path: portsWirePointer,
        get: (root) => root.portsWire,
        set: (root, value) => root.copyWith(portsWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebMessageCopyWith {
  WebMessage call({Object? dataWire, Object? typeWire, Object? portsWire});
}

final class _WebMessageCopyWith implements WebMessageCopyWith {
  const _WebMessageCopyWith(this._value);

  final WebMessage _value;

  @override
  WebMessage call({
    Object? dataWire = _sentinel,
    Object? typeWire = _sentinel,
    Object? portsWire = _sentinel,
  }) {
    _value;
    return WebMessage.fromTrusted(
      dataWire: _zorphyCopyWithIdentical(dataWire, _sentinel)
          ? _value.dataWire
          : dataWire as Object?,
      typeWire: _zorphyCopyWithIdentical(typeWire, _sentinel)
          ? _value.typeWire
          : typeWire as Object?,
      portsWire: _zorphyCopyWithIdentical(portsWire, _sentinel)
          ? _value.portsWire
          : portsWire as Object?,
    );
  }
}

class WebMessageMockData {
  WebMessageMockData._();

  static WebMessage single({int seed = 0, int depth = 0}) {
    return WebMessage.fromTrusted();
  }

  static WebMessage? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebMessage> list({int count = 10}) {
    return List<WebMessage>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [WebMessage] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebMessage.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebMessageLenses {
  const WebMessageLenses();

  ZorphyLens<WebMessage, Object?> get dataWire =>
      const ZorphyLens<WebMessage, Object?>(
        path: WebMessage.dataWirePointer,
        get: _getDataWire,
        set: _setDataWire,
      );

  static Object? _getDataWire(WebMessage root) => root.dataWire;

  static WebMessage _setDataWire(WebMessage root, Object? value) =>
      root.copyWith(dataWire: value);

  ZorphyLens<WebMessage, Object?> get typeWire =>
      const ZorphyLens<WebMessage, Object?>(
        path: WebMessage.typeWirePointer,
        get: _getTypeWire,
        set: _setTypeWire,
      );

  static Object? _getTypeWire(WebMessage root) => root.typeWire;

  static WebMessage _setTypeWire(WebMessage root, Object? value) =>
      root.copyWith(typeWire: value);

  ZorphyLens<WebMessage, Object?> get portsWire =>
      const ZorphyLens<WebMessage, Object?>(
        path: WebMessage.portsWirePointer,
        get: _getPortsWire,
        set: _setPortsWire,
      );

  static Object? _getPortsWire(WebMessage root) => root.portsWire;

  static WebMessage _setPortsWire(WebMessage root, Object? value) =>
      root.copyWith(portsWire: value);
}

/// Typed field descriptors over [WebMessage] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebMessageFields.all`.
abstract final class WebMessageFields {
  static const ZorphyField<WebMessage, Object?> dataWire =
      ZorphyField<WebMessage, Object?>(
        name: 'dataWire',
        jsonKey: 'data',
        pointer: WebMessage.dataWirePointer,
        wireName: 'data',
        get: _getDataWire,
        set: _setDataWire,
      );

  static const ZorphyField<WebMessage, Object?> typeWire =
      ZorphyField<WebMessage, Object?>(
        name: 'typeWire',
        jsonKey: 'type',
        pointer: WebMessage.typeWirePointer,
        wireName: 'type',
        get: _getTypeWire,
        set: _setTypeWire,
      );

  static const ZorphyField<WebMessage, Object?> portsWire =
      ZorphyField<WebMessage, Object?>(
        name: 'portsWire',
        jsonKey: 'ports',
        pointer: WebMessage.portsWirePointer,
        wireName: 'ports',
        get: _getPortsWire,
        set: _setPortsWire,
      );

  static final List<ZorphyField<WebMessage, Object?>> all = List.unmodifiable([
    dataWire.asObject,
    typeWire.asObject,
    portsWire.asObject,
  ]);

  static Object? _getDataWire(WebMessage root) => root.dataWire;

  static WebMessage _setDataWire(WebMessage root, Object? value) =>
      root.copyWith(dataWire: value);

  static Object? _getTypeWire(WebMessage root) => root.typeWire;

  static WebMessage _setTypeWire(WebMessage root, Object? value) =>
      root.copyWith(typeWire: value);

  static Object? _getPortsWire(WebMessage root) => root.portsWire;

  static WebMessage _setPortsWire(WebMessage root, Object? value) =>
      root.copyWith(portsWire: value);
}
