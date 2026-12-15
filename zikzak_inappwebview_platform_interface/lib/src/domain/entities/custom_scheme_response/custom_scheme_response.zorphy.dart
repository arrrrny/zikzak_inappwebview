// dart format width=80
part of 'custom_scheme_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class CustomSchemeResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$CustomSchemeResponseRich {
  const CustomSchemeResponse.fromTrusted({
    this.dataWire,
    required this.contentType,
    this.contentEncoding = 'utf-8',
  });

  final Object? dataWire;

  final String contentType;

  final String contentEncoding;

  static const CustomSchemeResponseLenses lenses = CustomSchemeResponseLenses();

  static const String dataWirePointer = '/data';

  static const String contentTypePointer = '/contentType';

  static const String contentEncodingPointer = '/contentEncoding';

  CustomSchemeResponseCopyWith get copyWith =>
      _CustomSchemeResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CustomSchemeResponse &&
        this.dataWire == other.dataWire &&
        this.contentType == other.contentType &&
        this.contentEncoding == other.contentEncoding;
  }

  @override
  int get hashCode => Object.hashAll([dataWire, contentType, contentEncoding]);

  @override
  String toString() =>
      'CustomSchemeResponse(dataWire: ${dataWire}, contentType: ${contentType}, contentEncoding: ${contentEncoding})';

  Uint8List get data => _dataFromJson(dataWire);

  static ZorphyBoundaryResult<CustomSchemeResponse> fromWire(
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
      return BoundaryErr<CustomSchemeResponse>(
        targetType: 'CustomSchemeResponse',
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
        if (!<String>{'data', 'contentType', 'contentEncoding'}.contains(key)) {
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
    final Object? raw_contentType = rawMap['contentType'];
    final String? _contentType = _boundaryAs<String>(
      raw_contentType,
      contentTypePointer,
      violations,
    );
    final Object? raw_contentEncoding = rawMap['contentEncoding'];
    String? _contentEncoding;
    if (rawMap.containsKey('contentEncoding')) {
      _contentEncoding = _boundaryAs<String>(
        raw_contentEncoding,
        contentEncodingPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<CustomSchemeResponse>(
        targetType: 'CustomSchemeResponse',
        violations: violations,
      );
    }
    return BoundaryOk<CustomSchemeResponse>(
      CustomSchemeResponse.fromTrusted(
        dataWire: _dataWire,
        contentType: _contentType!,
        contentEncoding: rawMap.containsKey('contentEncoding')
            ? _contentEncoding!
            : _zorphyDefault_contentEncoding(),
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding CustomSchemeResponse',
      );
    }
    final map = <String, Object?>{};
    final _dataWire = this.dataWire;
    if (_dataWire != null) {
      map['data'] = _dataWire;
    }
    map['contentType'] = this.contentType;
    map['contentEncoding'] = this.contentEncoding;
    return map;
  }

  static String _zorphyDefault_contentEncoding() {
    return 'utf-8';
  }

  static ZorphyBoundaryResult<CustomSchemeResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return CustomSchemeResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CustomSchemeResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CustomSchemeResponse, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      dataWirePointer => ZorphyLens<CustomSchemeResponse, Object?>(
        path: dataWirePointer,
        get: (root) => root.dataWire,
        set: (root, value) => root.copyWith(dataWire: value as Object?),
      ),
      contentTypePointer => ZorphyLens<CustomSchemeResponse, Object?>(
        path: contentTypePointer,
        get: (root) => root.contentType,
        set: (root, value) => root.copyWith(contentType: value as String),
      ),
      contentEncodingPointer => ZorphyLens<CustomSchemeResponse, Object?>(
        path: contentEncodingPointer,
        get: (root) => root.contentEncoding,
        set: (root, value) => root.copyWith(contentEncoding: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class CustomSchemeResponseCopyWith {
  CustomSchemeResponse call({
    Object? dataWire,
    String? contentType,
    String? contentEncoding,
  });
}

final class _CustomSchemeResponseCopyWith
    implements CustomSchemeResponseCopyWith {
  const _CustomSchemeResponseCopyWith(this._value);

  final CustomSchemeResponse _value;

  @override
  CustomSchemeResponse call({
    Object? dataWire = _sentinel,
    Object? contentType,
    Object? contentEncoding,
  }) {
    _value;
    return CustomSchemeResponse.fromTrusted(
      dataWire: _zorphyCopyWithIdentical(dataWire, _sentinel)
          ? _value.dataWire
          : dataWire as Object?,
      contentType: contentType == null
          ? _value.contentType
          : contentType as String,
      contentEncoding: contentEncoding == null
          ? _value.contentEncoding
          : contentEncoding as String,
    );
  }
}

class CustomSchemeResponseMockData {
  CustomSchemeResponseMockData._();

  static CustomSchemeResponse single({int seed = 0, int depth = 0}) {
    return CustomSchemeResponse.fromTrusted(
      contentType: 'contenttype-${seed}',
      contentEncoding: 'contentencoding-${seed}',
    );
  }

  static CustomSchemeResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CustomSchemeResponse> list({int count = 10}) {
    return List<CustomSchemeResponse>.generate(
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

/// Typed lenses over [CustomSchemeResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CustomSchemeResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CustomSchemeResponseLenses {
  const CustomSchemeResponseLenses();

  ZorphyLens<CustomSchemeResponse, Object?> get dataWire =>
      const ZorphyLens<CustomSchemeResponse, Object?>(
        path: CustomSchemeResponse.dataWirePointer,
        get: _getDataWire,
        set: _setDataWire,
      );

  static Object? _getDataWire(CustomSchemeResponse root) => root.dataWire;

  static CustomSchemeResponse _setDataWire(
    CustomSchemeResponse root,
    Object? value,
  ) => root.copyWith(dataWire: value);

  ZorphyLens<CustomSchemeResponse, String> get contentType =>
      const ZorphyLens<CustomSchemeResponse, String>(
        path: CustomSchemeResponse.contentTypePointer,
        get: _getContentType,
        set: _setContentType,
      );

  static String _getContentType(CustomSchemeResponse root) => root.contentType;

  static CustomSchemeResponse _setContentType(
    CustomSchemeResponse root,
    String value,
  ) => root.copyWith(contentType: value);

  ZorphyLens<CustomSchemeResponse, String> get contentEncoding =>
      const ZorphyLens<CustomSchemeResponse, String>(
        path: CustomSchemeResponse.contentEncodingPointer,
        get: _getContentEncoding,
        set: _setContentEncoding,
      );

  static String _getContentEncoding(CustomSchemeResponse root) =>
      root.contentEncoding;

  static CustomSchemeResponse _setContentEncoding(
    CustomSchemeResponse root,
    String value,
  ) => root.copyWith(contentEncoding: value);
}

/// Typed field descriptors over [CustomSchemeResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CustomSchemeResponseFields.all`.
abstract final class CustomSchemeResponseFields {
  static const ZorphyField<CustomSchemeResponse, Object?> dataWire =
      ZorphyField<CustomSchemeResponse, Object?>(
        name: 'dataWire',
        jsonKey: 'data',
        pointer: CustomSchemeResponse.dataWirePointer,
        wireName: 'data',
        get: _getDataWire,
        set: _setDataWire,
      );

  static const ZorphyField<CustomSchemeResponse, String> contentType =
      ZorphyField<CustomSchemeResponse, String>(
        name: 'contentType',
        jsonKey: 'contentType',
        pointer: CustomSchemeResponse.contentTypePointer,
        get: _getContentType,
        set: _setContentType,
      );

  static const ZorphyField<CustomSchemeResponse, String> contentEncoding =
      ZorphyField<CustomSchemeResponse, String>(
        name: 'contentEncoding',
        jsonKey: 'contentEncoding',
        pointer: CustomSchemeResponse.contentEncodingPointer,
        get: _getContentEncoding,
        set: _setContentEncoding,
      );

  static final List<ZorphyField<CustomSchemeResponse, Object?>> all =
      List.unmodifiable([
        dataWire.asObject,
        contentType.asObject,
        contentEncoding.asObject,
      ]);

  static Object? _getDataWire(CustomSchemeResponse root) => root.dataWire;

  static CustomSchemeResponse _setDataWire(
    CustomSchemeResponse root,
    Object? value,
  ) => root.copyWith(dataWire: value);

  static String _getContentType(CustomSchemeResponse root) => root.contentType;

  static CustomSchemeResponse _setContentType(
    CustomSchemeResponse root,
    String value,
  ) => root.copyWith(contentType: value);

  static String _getContentEncoding(CustomSchemeResponse root) =>
      root.contentEncoding;

  static CustomSchemeResponse _setContentEncoding(
    CustomSchemeResponse root,
    String value,
  ) => root.copyWith(contentEncoding: value);
}
