// dart format width=80
part of 'url_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class URLResponse
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$URLResponseRich {
  const URLResponse.fromTrusted({
    this.urlWire,
    required this.expectedContentLength,
    this.mimeType,
    this.suggestedFilename,
    this.textEncodingName,
    this.headersWire,
    this.statusCode,
  });

  final Object? urlWire;

  final int expectedContentLength;

  final String? mimeType;

  final String? suggestedFilename;

  final String? textEncodingName;

  final Object? headersWire;

  final int? statusCode;

  static const URLResponseLenses lenses = URLResponseLenses();

  static const String urlWirePointer = '/url';

  static const String expectedContentLengthPointer = '/expectedContentLength';

  static const String mimeTypePointer = '/mimeType';

  static const String suggestedFilenamePointer = '/suggestedFilename';

  static const String textEncodingNamePointer = '/textEncodingName';

  static const String headersWirePointer = '/headers';

  static const String statusCodePointer = '/statusCode';

  URLResponseCopyWith get copyWith => _URLResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is URLResponse &&
        this.urlWire == other.urlWire &&
        this.expectedContentLength == other.expectedContentLength &&
        this.mimeType == other.mimeType &&
        this.suggestedFilename == other.suggestedFilename &&
        this.textEncodingName == other.textEncodingName &&
        this.headersWire == other.headersWire &&
        this.statusCode == other.statusCode;
  }

  @override
  int get hashCode => Object.hashAll([
    urlWire,
    expectedContentLength,
    mimeType,
    suggestedFilename,
    textEncodingName,
    headersWire,
    statusCode,
  ]);

  @override
  String toString() =>
      'URLResponse(urlWire: ${urlWire}, expectedContentLength: ${expectedContentLength}, mimeType: ${mimeType}, suggestedFilename: ${suggestedFilename}, textEncodingName: ${textEncodingName}, headersWire: ${headersWire}, statusCode: ${statusCode})';

  WebUri? get url => _urlFromJson(urlWire);

  Map<String, String>? get headers => _headersFromJson(headersWire);

  static ZorphyBoundaryResult<URLResponse> fromWire(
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
      return BoundaryErr<URLResponse>(
        targetType: 'URLResponse',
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
          'url',
          'expectedContentLength',
          'mimeType',
          'suggestedFilename',
          'textEncodingName',
          'headers',
          'statusCode',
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
    final Object? raw_urlWire = rawMap['url'];
    Object? _urlWire;
    if (raw_urlWire != null) {
      _urlWire = _boundaryAs<Object>(raw_urlWire, urlWirePointer, violations);
    }
    final Object? raw_expectedContentLength = rawMap['expectedContentLength'];
    final int? _expectedContentLength = _boundaryAs<int>(
      raw_expectedContentLength,
      expectedContentLengthPointer,
      violations,
    );
    final Object? raw_mimeType = rawMap['mimeType'];
    String? _mimeType;
    if (raw_mimeType != null) {
      _mimeType = _boundaryAs<String>(
        raw_mimeType,
        mimeTypePointer,
        violations,
      );
    }
    final Object? raw_suggestedFilename = rawMap['suggestedFilename'];
    String? _suggestedFilename;
    if (raw_suggestedFilename != null) {
      _suggestedFilename = _boundaryAs<String>(
        raw_suggestedFilename,
        suggestedFilenamePointer,
        violations,
      );
    }
    final Object? raw_textEncodingName = rawMap['textEncodingName'];
    String? _textEncodingName;
    if (raw_textEncodingName != null) {
      _textEncodingName = _boundaryAs<String>(
        raw_textEncodingName,
        textEncodingNamePointer,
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
    if (violations.isNotEmpty) {
      return BoundaryErr<URLResponse>(
        targetType: 'URLResponse',
        violations: violations,
      );
    }
    return BoundaryOk<URLResponse>(
      URLResponse.fromTrusted(
        urlWire: _urlWire,
        expectedContentLength: _expectedContentLength!,
        mimeType: _mimeType,
        suggestedFilename: _suggestedFilename,
        textEncodingName: _textEncodingName,
        headersWire: _headersWire,
        statusCode: _statusCode,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding URLResponse',
      );
    }
    final map = <String, Object?>{};
    final _urlWire = this.urlWire;
    if (_urlWire != null) {
      map['url'] = _urlWire;
    }
    map['expectedContentLength'] = this.expectedContentLength;
    final _mimeType = this.mimeType;
    if (_mimeType != null) {
      map['mimeType'] = _mimeType;
    }
    final _suggestedFilename = this.suggestedFilename;
    if (_suggestedFilename != null) {
      map['suggestedFilename'] = _suggestedFilename;
    }
    final _textEncodingName = this.textEncodingName;
    if (_textEncodingName != null) {
      map['textEncodingName'] = _textEncodingName;
    }
    final _headersWire = this.headersWire;
    if (_headersWire != null) {
      map['headers'] = _headersWire;
    }
    final _statusCode = this.statusCode;
    if (_statusCode != null) {
      map['statusCode'] = _statusCode;
    }
    return map;
  }

  static ZorphyBoundaryResult<URLResponse> fromJson(Map<String, dynamic> json) {
    return URLResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [URLResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<URLResponse, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlWirePointer => ZorphyLens<URLResponse, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      expectedContentLengthPointer => ZorphyLens<URLResponse, Object?>(
        path: expectedContentLengthPointer,
        get: (root) => root.expectedContentLength,
        set: (root, value) =>
            root.copyWith(expectedContentLength: value as int),
      ),
      mimeTypePointer => ZorphyLens<URLResponse, Object?>(
        path: mimeTypePointer,
        get: (root) => root.mimeType,
        set: (root, value) => root.copyWith(mimeType: value as String?),
      ),
      suggestedFilenamePointer => ZorphyLens<URLResponse, Object?>(
        path: suggestedFilenamePointer,
        get: (root) => root.suggestedFilename,
        set: (root, value) =>
            root.copyWith(suggestedFilename: value as String?),
      ),
      textEncodingNamePointer => ZorphyLens<URLResponse, Object?>(
        path: textEncodingNamePointer,
        get: (root) => root.textEncodingName,
        set: (root, value) => root.copyWith(textEncodingName: value as String?),
      ),
      headersWirePointer => ZorphyLens<URLResponse, Object?>(
        path: headersWirePointer,
        get: (root) => root.headersWire,
        set: (root, value) => root.copyWith(headersWire: value as Object?),
      ),
      statusCodePointer => ZorphyLens<URLResponse, Object?>(
        path: statusCodePointer,
        get: (root) => root.statusCode,
        set: (root, value) => root.copyWith(statusCode: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class URLResponseCopyWith {
  URLResponse call({
    Object? urlWire,
    int? expectedContentLength,
    String? mimeType,
    String? suggestedFilename,
    String? textEncodingName,
    Object? headersWire,
    int? statusCode,
  });
}

final class _URLResponseCopyWith implements URLResponseCopyWith {
  const _URLResponseCopyWith(this._value);

  final URLResponse _value;

  @override
  URLResponse call({
    Object? urlWire = _sentinel,
    Object? expectedContentLength,
    Object? mimeType = _sentinel,
    Object? suggestedFilename = _sentinel,
    Object? textEncodingName = _sentinel,
    Object? headersWire = _sentinel,
    Object? statusCode = _sentinel,
  }) {
    _value;
    return URLResponse.fromTrusted(
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      expectedContentLength: expectedContentLength == null
          ? _value.expectedContentLength
          : expectedContentLength as int,
      mimeType: _zorphyCopyWithIdentical(mimeType, _sentinel)
          ? _value.mimeType
          : mimeType as String?,
      suggestedFilename: _zorphyCopyWithIdentical(suggestedFilename, _sentinel)
          ? _value.suggestedFilename
          : suggestedFilename as String?,
      textEncodingName: _zorphyCopyWithIdentical(textEncodingName, _sentinel)
          ? _value.textEncodingName
          : textEncodingName as String?,
      headersWire: _zorphyCopyWithIdentical(headersWire, _sentinel)
          ? _value.headersWire
          : headersWire as Object?,
      statusCode: _zorphyCopyWithIdentical(statusCode, _sentinel)
          ? _value.statusCode
          : statusCode as int?,
    );
  }
}

class URLResponseMockData {
  URLResponseMockData._();

  static URLResponse single({int seed = 0, int depth = 0}) {
    return URLResponse.fromTrusted(
      expectedContentLength: seed % 97 + 391,
      mimeType: 'mimetype-${seed}',
      suggestedFilename: 'suggestedfilename-${seed}',
      textEncodingName: 'textencodingname-${seed}',
      statusCode: seed % 97 + 535,
    );
  }

  static URLResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<URLResponse> list({int count = 10}) {
    return List<URLResponse>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [URLResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `URLResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class URLResponseLenses {
  const URLResponseLenses();

  ZorphyLens<URLResponse, Object?> get urlWire =>
      const ZorphyLens<URLResponse, Object?>(
        path: URLResponse.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(URLResponse root) => root.urlWire;

  static URLResponse _setUrlWire(URLResponse root, Object? value) =>
      root.copyWith(urlWire: value);

  ZorphyLens<URLResponse, int> get expectedContentLength =>
      const ZorphyLens<URLResponse, int>(
        path: URLResponse.expectedContentLengthPointer,
        get: _getExpectedContentLength,
        set: _setExpectedContentLength,
      );

  static int _getExpectedContentLength(URLResponse root) =>
      root.expectedContentLength;

  static URLResponse _setExpectedContentLength(URLResponse root, int value) =>
      root.copyWith(expectedContentLength: value);

  ZorphyLens<URLResponse, String?> get mimeType =>
      const ZorphyLens<URLResponse, String?>(
        path: URLResponse.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static String? _getMimeType(URLResponse root) => root.mimeType;

  static URLResponse _setMimeType(URLResponse root, String? value) =>
      root.copyWith(mimeType: value);

  ZorphyLens<URLResponse, String?> get suggestedFilename =>
      const ZorphyLens<URLResponse, String?>(
        path: URLResponse.suggestedFilenamePointer,
        get: _getSuggestedFilename,
        set: _setSuggestedFilename,
      );

  static String? _getSuggestedFilename(URLResponse root) =>
      root.suggestedFilename;

  static URLResponse _setSuggestedFilename(URLResponse root, String? value) =>
      root.copyWith(suggestedFilename: value);

  ZorphyLens<URLResponse, String?> get textEncodingName =>
      const ZorphyLens<URLResponse, String?>(
        path: URLResponse.textEncodingNamePointer,
        get: _getTextEncodingName,
        set: _setTextEncodingName,
      );

  static String? _getTextEncodingName(URLResponse root) =>
      root.textEncodingName;

  static URLResponse _setTextEncodingName(URLResponse root, String? value) =>
      root.copyWith(textEncodingName: value);

  ZorphyLens<URLResponse, Object?> get headersWire =>
      const ZorphyLens<URLResponse, Object?>(
        path: URLResponse.headersWirePointer,
        get: _getHeadersWire,
        set: _setHeadersWire,
      );

  static Object? _getHeadersWire(URLResponse root) => root.headersWire;

  static URLResponse _setHeadersWire(URLResponse root, Object? value) =>
      root.copyWith(headersWire: value);

  ZorphyLens<URLResponse, int?> get statusCode =>
      const ZorphyLens<URLResponse, int?>(
        path: URLResponse.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static int? _getStatusCode(URLResponse root) => root.statusCode;

  static URLResponse _setStatusCode(URLResponse root, int? value) =>
      root.copyWith(statusCode: value);
}

/// Typed field descriptors over [URLResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `URLResponseFields.all`.
abstract final class URLResponseFields {
  static const ZorphyField<URLResponse, Object?> urlWire =
      ZorphyField<URLResponse, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: URLResponse.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<URLResponse, int> expectedContentLength =
      ZorphyField<URLResponse, int>(
        name: 'expectedContentLength',
        jsonKey: 'expectedContentLength',
        pointer: URLResponse.expectedContentLengthPointer,
        get: _getExpectedContentLength,
        set: _setExpectedContentLength,
      );

  static const ZorphyField<URLResponse, String?> mimeType =
      ZorphyField<URLResponse, String?>(
        name: 'mimeType',
        jsonKey: 'mimeType',
        pointer: URLResponse.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static const ZorphyField<URLResponse, String?> suggestedFilename =
      ZorphyField<URLResponse, String?>(
        name: 'suggestedFilename',
        jsonKey: 'suggestedFilename',
        pointer: URLResponse.suggestedFilenamePointer,
        get: _getSuggestedFilename,
        set: _setSuggestedFilename,
      );

  static const ZorphyField<URLResponse, String?> textEncodingName =
      ZorphyField<URLResponse, String?>(
        name: 'textEncodingName',
        jsonKey: 'textEncodingName',
        pointer: URLResponse.textEncodingNamePointer,
        get: _getTextEncodingName,
        set: _setTextEncodingName,
      );

  static const ZorphyField<URLResponse, Object?> headersWire =
      ZorphyField<URLResponse, Object?>(
        name: 'headersWire',
        jsonKey: 'headers',
        pointer: URLResponse.headersWirePointer,
        wireName: 'headers',
        get: _getHeadersWire,
        set: _setHeadersWire,
      );

  static const ZorphyField<URLResponse, int?> statusCode =
      ZorphyField<URLResponse, int?>(
        name: 'statusCode',
        jsonKey: 'statusCode',
        pointer: URLResponse.statusCodePointer,
        get: _getStatusCode,
        set: _setStatusCode,
      );

  static final List<ZorphyField<URLResponse, Object?>> all = List.unmodifiable([
    urlWire.asObject,
    expectedContentLength.asObject,
    mimeType.asObject,
    suggestedFilename.asObject,
    textEncodingName.asObject,
    headersWire.asObject,
    statusCode.asObject,
  ]);

  static Object? _getUrlWire(URLResponse root) => root.urlWire;

  static URLResponse _setUrlWire(URLResponse root, Object? value) =>
      root.copyWith(urlWire: value);

  static int _getExpectedContentLength(URLResponse root) =>
      root.expectedContentLength;

  static URLResponse _setExpectedContentLength(URLResponse root, int value) =>
      root.copyWith(expectedContentLength: value);

  static String? _getMimeType(URLResponse root) => root.mimeType;

  static URLResponse _setMimeType(URLResponse root, String? value) =>
      root.copyWith(mimeType: value);

  static String? _getSuggestedFilename(URLResponse root) =>
      root.suggestedFilename;

  static URLResponse _setSuggestedFilename(URLResponse root, String? value) =>
      root.copyWith(suggestedFilename: value);

  static String? _getTextEncodingName(URLResponse root) =>
      root.textEncodingName;

  static URLResponse _setTextEncodingName(URLResponse root, String? value) =>
      root.copyWith(textEncodingName: value);

  static Object? _getHeadersWire(URLResponse root) => root.headersWire;

  static URLResponse _setHeadersWire(URLResponse root, Object? value) =>
      root.copyWith(headersWire: value);

  static int? _getStatusCode(URLResponse root) => root.statusCode;

  static URLResponse _setStatusCode(URLResponse root, int? value) =>
      root.copyWith(statusCode: value);
}
