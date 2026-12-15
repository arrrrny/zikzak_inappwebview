// dart format width=80
part of 'web_resource_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebResourceResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$WebResourceResponseRich {
  const WebResourceResponse.fromTrusted({
    this.contentType = '',
    this.contentEncoding = 'utf-8',
    this.dataWire,
    this.headersWire,
    this.statusCode,
    this.reasonPhrase,
  });

  final String? contentType;

  final String? contentEncoding;

  final Object? dataWire;

  final Object? headersWire;

  final int? statusCode;

  final String? reasonPhrase;

  static const WebResourceResponseLenses lenses = WebResourceResponseLenses();

  static const String contentTypePointer = '/contentType';

  static const String contentEncodingPointer = '/contentEncoding';

  static const String dataWirePointer = '/data';

  static const String headersWirePointer = '/headers';

  static const String statusCodePointer = '/statusCode';

  static const String reasonPhrasePointer = '/reasonPhrase';

  WebResourceResponseCopyWith get copyWith =>
      _WebResourceResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebResourceResponse &&
        this.contentType == other.contentType &&
        this.contentEncoding == other.contentEncoding &&
        this.dataWire == other.dataWire &&
        this.headersWire == other.headersWire &&
        this.statusCode == other.statusCode &&
        this.reasonPhrase == other.reasonPhrase;
  }

  @override
  int get hashCode => Object.hashAll([
    contentType,
    contentEncoding,
    dataWire,
    headersWire,
    statusCode,
    reasonPhrase,
  ]);

  @override
  String toString() =>
      'WebResourceResponse(contentType: ${contentType}, contentEncoding: ${contentEncoding}, dataWire: ${dataWire}, headersWire: ${headersWire}, statusCode: ${statusCode}, reasonPhrase: ${reasonPhrase})';

  Uint8List? get data => _dataFromJson(dataWire);

  Map<String, String>? get headers => _headersFromJson(headersWire);

  static ZorphyBoundaryResult<WebResourceResponse> fromWire(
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
      return BoundaryErr<WebResourceResponse>(
        targetType: 'WebResourceResponse',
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
          'contentType',
          'contentEncoding',
          'data',
          'headers',
          'statusCode',
          'reasonPhrase',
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
    final Object? raw_contentType = rawMap['contentType'];
    String? _contentType;
    if (raw_contentType != null) {
      _contentType = _boundaryAs<String>(
        raw_contentType,
        contentTypePointer,
        violations,
      );
    }
    final Object? raw_contentEncoding = rawMap['contentEncoding'];
    String? _contentEncoding;
    if (raw_contentEncoding != null) {
      _contentEncoding = _boundaryAs<String>(
        raw_contentEncoding,
        contentEncodingPointer,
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
    final Object? raw_headersWire = rawMap['headers'];
    Object? _headersWire;
    if (raw_headersWire != null) {
      _headersWire = _boundaryAs<Object>(
        raw_headersWire,
        headersWirePointer,
        violations,
      );
    }
    final Object? raw_statusCode = rawMap['statusCode'];
    int? _statusCode;
    if (raw_statusCode != null) {
      _statusCode = _boundaryAs<int>(
        raw_statusCode,
        statusCodePointer,
        violations,
      );
    }
    final Object? raw_reasonPhrase = rawMap['reasonPhrase'];
    String? _reasonPhrase;
    if (raw_reasonPhrase != null) {
      _reasonPhrase = _boundaryAs<String>(
        raw_reasonPhrase,
        reasonPhrasePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebResourceResponse>(
        targetType: 'WebResourceResponse',
        violations: violations,
      );
    }
    return BoundaryOk<WebResourceResponse>(
      WebResourceResponse.fromTrusted(
        contentType: rawMap.containsKey('contentType')
            ? _contentType
            : _zorphyDefault_contentType(),
        contentEncoding: rawMap.containsKey('contentEncoding')
            ? _contentEncoding
            : _zorphyDefault_contentEncoding(),
        dataWire: _dataWire,
        headersWire: _headersWire,
        statusCode: _statusCode,
        reasonPhrase: _reasonPhrase,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebResourceResponse',
      );
    }
    final map = <String, Object?>{};
    final _contentType = this.contentType;
    map['contentType'] = _contentType == null ? null : _contentType;
    final _contentEncoding = this.contentEncoding;
    map['contentEncoding'] = _contentEncoding == null ? null : _contentEncoding;
    final _dataWire = this.dataWire;
    if (_dataWire != null) {
      map['data'] = _dataWire;
    }
    final _headersWire = this.headersWire;
    if (_headersWire != null) {
      map['headers'] = _headersWire;
    }
    final _statusCode = this.statusCode;
    if (_statusCode != null) {
      map['statusCode'] = _statusCode;
    }
    final _reasonPhrase = this.reasonPhrase;
    if (_reasonPhrase != null) {
      map['reasonPhrase'] = _reasonPhrase;
    }
    return map;
  }

  static String? _zorphyDefault_contentType() {
    return '';
  }

  static String? _zorphyDefault_contentEncoding() {
    return 'utf-8';
  }

  static ZorphyBoundaryResult<WebResourceResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebResourceResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebResourceResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebResourceResponse, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      contentTypePointer => ZorphyLens<WebResourceResponse, Object?>(
        path: contentTypePointer,
        get: (root) => root.contentType,
        set: (root, value) => root.copyWith(contentType: value as String?),
      ),
      contentEncodingPointer => ZorphyLens<WebResourceResponse, Object?>(
        path: contentEncodingPointer,
        get: (root) => root.contentEncoding,
        set: (root, value) => root.copyWith(contentEncoding: value as String?),
      ),
      dataWirePointer => ZorphyLens<WebResourceResponse, Object?>(
        path: dataWirePointer,
        get: (root) => root.dataWire,
        set: (root, value) => root.copyWith(dataWire: value as Object?),
      ),
      headersWirePointer => ZorphyLens<WebResourceResponse, Object?>(
        path: headersWirePointer,
        get: (root) => root.headersWire,
        set: (root, value) => root.copyWith(headersWire: value as Object?),
      ),
      statusCodePointer => ZorphyLens<WebResourceResponse, Object?>(
        path: statusCodePointer,
        get: (root) => root.statusCode,
        set: (root, value) => root.copyWith(statusCode: value as int?),
      ),
      reasonPhrasePointer => ZorphyLens<WebResourceResponse, Object?>(
        path: reasonPhrasePointer,
        get: (root) => root.reasonPhrase,
        set: (root, value) => root.copyWith(reasonPhrase: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebResourceResponseCopyWith {
  WebResourceResponse call({
    String? contentType,
    String? contentEncoding,
    Object? dataWire,
    Object? headersWire,
    int? statusCode,
    String? reasonPhrase,
  });
}

final class _WebResourceResponseCopyWith
    implements WebResourceResponseCopyWith {
  const _WebResourceResponseCopyWith(this._value);

  final WebResourceResponse _value;

  @override
  WebResourceResponse call({
    Object? contentType = _sentinel,
    Object? contentEncoding = _sentinel,
    Object? dataWire = _sentinel,
    Object? headersWire = _sentinel,
    Object? statusCode = _sentinel,
    Object? reasonPhrase = _sentinel,
  }) {
    _value;
    return WebResourceResponse.fromTrusted(
      contentType: _zorphyCopyWithIdentical(contentType, _sentinel)
          ? _value.contentType
          : contentType as String?,
      contentEncoding: _zorphyCopyWithIdentical(contentEncoding, _sentinel)
          ? _value.contentEncoding
          : contentEncoding as String?,
      dataWire: _zorphyCopyWithIdentical(dataWire, _sentinel)
          ? _value.dataWire
          : dataWire as Object?,
      headersWire: _zorphyCopyWithIdentical(headersWire, _sentinel)
          ? _value.headersWire
          : headersWire as Object?,
      statusCode: _zorphyCopyWithIdentical(statusCode, _sentinel)
          ? _value.statusCode
          : statusCode as int?,
      reasonPhrase: _zorphyCopyWithIdentical(reasonPhrase, _sentinel)
          ? _value.reasonPhrase
          : reasonPhrase as String?,
    );
  }
}

class WebResourceResponseMockData {
  WebResourceResponseMockData._();

  static WebResourceResponse single({int seed = 0, int depth = 0}) {
    return WebResourceResponse.fromTrusted(
      contentType: 'contenttype-${seed}',
      contentEncoding: 'contentencoding-${seed}',
      statusCode: seed % 97 + 535,
      reasonPhrase: 'reasonphrase-${seed}',
    );
  }

  static WebResourceResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebResourceResponse> list({int count = 10}) {
    return List<WebResourceResponse>.generate(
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

/// Typed lenses over [WebResourceResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebResourceResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebResourceResponseLenses {
  const WebResourceResponseLenses();

  ZorphyLens<WebResourceResponse, String?> get contentType =>
      const ZorphyLens<WebResourceResponse, String?>(
        path: WebResourceResponse.contentTypePointer,
        get: _getContentType,
        set: _setContentType,
      );

  static String? _getContentType(WebResourceResponse root) => root.contentType;

  static WebResourceResponse _setContentType(
    WebResourceResponse root,
    String? value,
  ) => root.copyWith(contentType: value);

  ZorphyLens<WebResourceResponse, String?> get contentEncoding =>
      const ZorphyLens<WebResourceResponse, String?>(
        path: WebResourceResponse.contentEncodingPointer,
        get: _getContentEncoding,
        set: _setContentEncoding,
      );

  static String? _getContentEncoding(WebResourceResponse root) =>
      root.contentEncoding;

  static WebResourceResponse _setContentEncoding(
    WebResourceResponse root,
    String? value,
  ) => root.copyWith(contentEncoding: value);

  ZorphyLens<WebResourceResponse, Object?> get dataWire =>
      const ZorphyLens<WebResourceResponse, Object?>(
        path: WebResourceResponse.dataWirePointer,
        get: _getDataWire,
        set: _setDataWire,
      );

  static Object? _getDataWire(WebResourceResponse root) => root.dataWire;

  static WebResourceResponse _setDataWire(
    WebResourceResponse root,
    Object? value,
  ) => root.copyWith(dataWire: value);

  ZorphyLens<WebResourceResponse, Object?> get headersWire =>
      const ZorphyLens<WebResourceResponse, Object?>(
        path: WebResourceResponse.headersWirePointer,
        get: _getHeadersWire,
        set: _setHeadersWire,
      );

  static Object? _getHeadersWire(WebResourceResponse root) => root.headersWire;

  static WebResourceResponse _setHeadersWire(
    WebResourceResponse root,
    Object? value,
  ) => root.copyWith(headersWire: value);

  ZorphyLens<WebResourceResponse, int?> get statusCode =>
      const ZorphyLens<WebResourceResponse, int?>(
        path: WebResourceResponse.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static int? _getStatusCode(WebResourceResponse root) => root.statusCode;

  static WebResourceResponse _setStatusCode(
    WebResourceResponse root,
    int? value,
  ) => root.copyWith(statusCode: value);

  ZorphyLens<WebResourceResponse, String?> get reasonPhrase =>
      const ZorphyLens<WebResourceResponse, String?>(
        path: WebResourceResponse.reasonPhrasePointer,
        get: _getReasonPhrase,
        set: _setReasonPhrase,
      );

  static String? _getReasonPhrase(WebResourceResponse root) =>
      root.reasonPhrase;

  static WebResourceResponse _setReasonPhrase(
    WebResourceResponse root,
    String? value,
  ) => root.copyWith(reasonPhrase: value);
}

/// Typed field descriptors over [WebResourceResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebResourceResponseFields.all`.
abstract final class WebResourceResponseFields {
  static const ZorphyField<WebResourceResponse, String?> contentType =
      ZorphyField<WebResourceResponse, String?>(
        name: 'contentType',
        jsonKey: 'contentType',
        pointer: WebResourceResponse.contentTypePointer,
        get: _getContentType,
        set: _setContentType,
      );

  static const ZorphyField<WebResourceResponse, String?> contentEncoding =
      ZorphyField<WebResourceResponse, String?>(
        name: 'contentEncoding',
        jsonKey: 'contentEncoding',
        pointer: WebResourceResponse.contentEncodingPointer,
        get: _getContentEncoding,
        set: _setContentEncoding,
      );

  static const ZorphyField<WebResourceResponse, Object?> dataWire =
      ZorphyField<WebResourceResponse, Object?>(
        name: 'dataWire',
        jsonKey: 'data',
        pointer: WebResourceResponse.dataWirePointer,
        wireName: 'data',
        get: _getDataWire,
        set: _setDataWire,
      );

  static const ZorphyField<WebResourceResponse, Object?> headersWire =
      ZorphyField<WebResourceResponse, Object?>(
        name: 'headersWire',
        jsonKey: 'headers',
        pointer: WebResourceResponse.headersWirePointer,
        wireName: 'headers',
        get: _getHeadersWire,
        set: _setHeadersWire,
      );

  static const ZorphyField<WebResourceResponse, int?> statusCode =
      ZorphyField<WebResourceResponse, int?>(
        name: 'statusCode',
        jsonKey: 'statusCode',
        pointer: WebResourceResponse.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static const ZorphyField<WebResourceResponse, String?> reasonPhrase =
      ZorphyField<WebResourceResponse, String?>(
        name: 'reasonPhrase',
        jsonKey: 'reasonPhrase',
        pointer: WebResourceResponse.reasonPhrasePointer,
        get: _getReasonPhrase,
        set: _setReasonPhrase,
      );

  static final List<ZorphyField<WebResourceResponse, Object?>> all =
      List.unmodifiable([
        contentType.asObject,
        contentEncoding.asObject,
        dataWire.asObject,
        headersWire.asObject,
        statusCode.asObject,
        reasonPhrase.asObject,
      ]);

  static String? _getContentType(WebResourceResponse root) => root.contentType;

  static WebResourceResponse _setContentType(
    WebResourceResponse root,
    String? value,
  ) => root.copyWith(contentType: value);

  static String? _getContentEncoding(WebResourceResponse root) =>
      root.contentEncoding;

  static WebResourceResponse _setContentEncoding(
    WebResourceResponse root,
    String? value,
  ) => root.copyWith(contentEncoding: value);

  static Object? _getDataWire(WebResourceResponse root) => root.dataWire;

  static WebResourceResponse _setDataWire(
    WebResourceResponse root,
    Object? value,
  ) => root.copyWith(dataWire: value);

  static Object? _getHeadersWire(WebResourceResponse root) => root.headersWire;

  static WebResourceResponse _setHeadersWire(
    WebResourceResponse root,
    Object? value,
  ) => root.copyWith(headersWire: value);

  static int? _getStatusCode(WebResourceResponse root) => root.statusCode;

  static WebResourceResponse _setStatusCode(
    WebResourceResponse root,
    int? value,
  ) => root.copyWith(statusCode: value);

  static String? _getReasonPhrase(WebResourceResponse root) =>
      root.reasonPhrase;

  static WebResourceResponse _setReasonPhrase(
    WebResourceResponse root,
    String? value,
  ) => root.copyWith(reasonPhrase: value);
}
