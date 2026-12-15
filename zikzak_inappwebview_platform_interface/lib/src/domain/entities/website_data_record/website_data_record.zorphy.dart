// dart format width=80
part of 'website_data_record.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebsiteDataRecord
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$WebsiteDataRecordRich {
  const WebsiteDataRecord.fromTrusted({this.displayName, this.dataTypesWire});

  final String? displayName;

  final Object? dataTypesWire;

  static const WebsiteDataRecordLenses lenses = WebsiteDataRecordLenses();

  static const String displayNamePointer = '/displayName';

  static const String dataTypesWirePointer = '/dataTypes';

  WebsiteDataRecordCopyWith get copyWith => _WebsiteDataRecordCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebsiteDataRecord &&
        this.displayName == other.displayName &&
        this.dataTypesWire == other.dataTypesWire;
  }

  @override
  int get hashCode => Object.hashAll([displayName, dataTypesWire]);

  @override
  String toString() =>
      'WebsiteDataRecord(displayName: ${displayName}, dataTypesWire: ${dataTypesWire})';

  Set<WebsiteDataType>? get dataTypes => _dataTypesFromJson(dataTypesWire);

  static ZorphyBoundaryResult<WebsiteDataRecord> fromWire(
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
      return BoundaryErr<WebsiteDataRecord>(
        targetType: 'WebsiteDataRecord',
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
        if (!<String>{'displayName', 'dataTypes'}.contains(key)) {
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
    final Object? raw_displayName = rawMap['displayName'];
    String? _displayName;
    if (raw_displayName != null) {
      _displayName = _boundaryAs<String>(
        raw_displayName,
        displayNamePointer,
        violations,
      );
    }
    final Object? raw_dataTypesWire = rawMap['dataTypes'];
    Object? _dataTypesWire;
    if (raw_dataTypesWire != null) {
      _dataTypesWire = _boundaryAs<Object>(
        raw_dataTypesWire,
        dataTypesWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebsiteDataRecord>(
        targetType: 'WebsiteDataRecord',
        violations: violations,
      );
    }
    return BoundaryOk<WebsiteDataRecord>(
      WebsiteDataRecord.fromTrusted(
        displayName: _displayName,
        dataTypesWire: _dataTypesWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebsiteDataRecord',
      );
    }
    final map = <String, Object?>{};
    final _displayName = this.displayName;
    if (_displayName != null) {
      map['displayName'] = _displayName;
    }
    final _dataTypesWire = this.dataTypesWire;
    if (_dataTypesWire != null) {
      map['dataTypes'] = _dataTypesWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebsiteDataRecord> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebsiteDataRecord.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebsiteDataRecord].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebsiteDataRecord, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      displayNamePointer => ZorphyLens<WebsiteDataRecord, Object?>(
        path: displayNamePointer,
        get: (root) => root.displayName,
        set: (root, value) => root.copyWith(displayName: value as String?),
      ),
      dataTypesWirePointer => ZorphyLens<WebsiteDataRecord, Object?>(
        path: dataTypesWirePointer,
        get: (root) => root.dataTypesWire,
        set: (root, value) => root.copyWith(dataTypesWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebsiteDataRecordCopyWith {
  WebsiteDataRecord call({String? displayName, Object? dataTypesWire});
}

final class _WebsiteDataRecordCopyWith implements WebsiteDataRecordCopyWith {
  const _WebsiteDataRecordCopyWith(this._value);

  final WebsiteDataRecord _value;

  @override
  WebsiteDataRecord call({
    Object? displayName = _sentinel,
    Object? dataTypesWire = _sentinel,
  }) {
    _value;
    return WebsiteDataRecord.fromTrusted(
      displayName: _zorphyCopyWithIdentical(displayName, _sentinel)
          ? _value.displayName
          : displayName as String?,
      dataTypesWire: _zorphyCopyWithIdentical(dataTypesWire, _sentinel)
          ? _value.dataTypesWire
          : dataTypesWire as Object?,
    );
  }
}

class WebsiteDataRecordMockData {
  WebsiteDataRecordMockData._();

  static WebsiteDataRecord single({int seed = 0, int depth = 0}) {
    return WebsiteDataRecord.fromTrusted(displayName: 'displayname-${seed}');
  }

  static WebsiteDataRecord? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebsiteDataRecord> list({int count = 10}) {
    return List<WebsiteDataRecord>.generate(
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

/// Typed lenses over [WebsiteDataRecord] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebsiteDataRecord.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebsiteDataRecordLenses {
  const WebsiteDataRecordLenses();

  ZorphyLens<WebsiteDataRecord, String?> get displayName =>
      const ZorphyLens<WebsiteDataRecord, String?>(
        path: WebsiteDataRecord.displayNamePointer,
        get: _getDisplayName,
        set: _setDisplayName,
      );

  static String? _getDisplayName(WebsiteDataRecord root) => root.displayName;

  static WebsiteDataRecord _setDisplayName(
    WebsiteDataRecord root,
    String? value,
  ) => root.copyWith(displayName: value);

  ZorphyLens<WebsiteDataRecord, Object?> get dataTypesWire =>
      const ZorphyLens<WebsiteDataRecord, Object?>(
        path: WebsiteDataRecord.dataTypesWirePointer,
        get: _getDataTypesWire,
        set: _setDataTypesWire,
      );

  static Object? _getDataTypesWire(WebsiteDataRecord root) =>
      root.dataTypesWire;

  static WebsiteDataRecord _setDataTypesWire(
    WebsiteDataRecord root,
    Object? value,
  ) => root.copyWith(dataTypesWire: value);
}

/// Typed field descriptors over [WebsiteDataRecord] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebsiteDataRecordFields.all`.
abstract final class WebsiteDataRecordFields {
  static const ZorphyField<WebsiteDataRecord, String?> displayName =
      ZorphyField<WebsiteDataRecord, String?>(
        name: 'displayName',
        jsonKey: 'displayName',
        pointer: WebsiteDataRecord.displayNamePointer,
        get: _getDisplayName,
        set: _setDisplayName,
      );

  static const ZorphyField<WebsiteDataRecord, Object?> dataTypesWire =
      ZorphyField<WebsiteDataRecord, Object?>(
        name: 'dataTypesWire',
        jsonKey: 'dataTypes',
        pointer: WebsiteDataRecord.dataTypesWirePointer,
        wireName: 'dataTypes',
        get: _getDataTypesWire,
        set: _setDataTypesWire,
      );

  static final List<ZorphyField<WebsiteDataRecord, Object?>> all =
      List.unmodifiable([displayName.asObject, dataTypesWire.asObject]);

  static String? _getDisplayName(WebsiteDataRecord root) => root.displayName;

  static WebsiteDataRecord _setDisplayName(
    WebsiteDataRecord root,
    String? value,
  ) => root.copyWith(displayName: value);

  static Object? _getDataTypesWire(WebsiteDataRecord root) =>
      root.dataTypesWire;

  static WebsiteDataRecord _setDataTypesWire(
    WebsiteDataRecord root,
    Object? value,
  ) => root.copyWith(dataTypesWire: value);
}
