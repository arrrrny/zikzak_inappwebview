// dart format width=80
part of 'download_start_request.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class DownloadStartRequest
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$DownloadStartRequestRich {
  const DownloadStartRequest.fromTrusted({
    this.urlWire,
    this.userAgent,
    this.contentDisposition,
    this.mimeType,
    required this.contentLength,
    this.suggestedFilename,
    this.textEncodingName,
  });

  final Object? urlWire;

  final String? userAgent;

  final String? contentDisposition;

  final String? mimeType;

  final int contentLength;

  final String? suggestedFilename;

  final String? textEncodingName;

  static const DownloadStartRequestLenses lenses = DownloadStartRequestLenses();

  static const String urlWirePointer = '/url';

  static const String userAgentPointer = '/userAgent';

  static const String contentDispositionPointer = '/contentDisposition';

  static const String mimeTypePointer = '/mimeType';

  static const String contentLengthPointer = '/contentLength';

  static const String suggestedFilenamePointer = '/suggestedFilename';

  static const String textEncodingNamePointer = '/textEncodingName';

  DownloadStartRequestCopyWith get copyWith =>
      _DownloadStartRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DownloadStartRequest &&
        this.urlWire == other.urlWire &&
        this.userAgent == other.userAgent &&
        this.contentDisposition == other.contentDisposition &&
        this.mimeType == other.mimeType &&
        this.contentLength == other.contentLength &&
        this.suggestedFilename == other.suggestedFilename &&
        this.textEncodingName == other.textEncodingName;
  }

  @override
  int get hashCode => Object.hashAll([
    urlWire,
    userAgent,
    contentDisposition,
    mimeType,
    contentLength,
    suggestedFilename,
    textEncodingName,
  ]);

  @override
  String toString() =>
      'DownloadStartRequest(urlWire: ${urlWire}, userAgent: ${userAgent}, contentDisposition: ${contentDisposition}, mimeType: ${mimeType}, contentLength: ${contentLength}, suggestedFilename: ${suggestedFilename}, textEncodingName: ${textEncodingName})';

  WebUri get url => _urlFromJson(urlWire);

  static ZorphyBoundaryResult<DownloadStartRequest> fromWire(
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
      return BoundaryErr<DownloadStartRequest>(
        targetType: 'DownloadStartRequest',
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
          'userAgent',
          'contentDisposition',
          'mimeType',
          'contentLength',
          'suggestedFilename',
          'textEncodingName',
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
    final Object? raw_userAgent = rawMap['userAgent'];
    String? _userAgent;
    if (raw_userAgent != null) {
      _userAgent = _boundaryAs<String>(
        raw_userAgent,
        userAgentPointer,
        violations,
      );
    }
    final Object? raw_contentDisposition = rawMap['contentDisposition'];
    String? _contentDisposition;
    if (raw_contentDisposition != null) {
      _contentDisposition = _boundaryAs<String>(
        raw_contentDisposition,
        contentDispositionPointer,
        violations,
      );
    }
    final Object? raw_mimeType = rawMap['mimeType'];
    String? _mimeType;
    if (raw_mimeType != null) {
      _mimeType = _boundaryAs<String>(
        raw_mimeType,
        mimeTypePointer,
        violations,
      );
    }
    final Object? raw_contentLength = rawMap['contentLength'];
    final int? _contentLength = _boundaryAs<int>(
      raw_contentLength,
      contentLengthPointer,
      violations,
    );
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
    if (violations.isNotEmpty) {
      return BoundaryErr<DownloadStartRequest>(
        targetType: 'DownloadStartRequest',
        violations: violations,
      );
    }
    return BoundaryOk<DownloadStartRequest>(
      DownloadStartRequest.fromTrusted(
        urlWire: _urlWire,
        userAgent: _userAgent,
        contentDisposition: _contentDisposition,
        mimeType: _mimeType,
        contentLength: _contentLength!,
        suggestedFilename: _suggestedFilename,
        textEncodingName: _textEncodingName,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding DownloadStartRequest',
      );
    }
    final map = <String, Object?>{};
    final _urlWire = this.urlWire;
    if (_urlWire != null) {
      map['url'] = _urlWire;
    }
    final _userAgent = this.userAgent;
    if (_userAgent != null) {
      map['userAgent'] = _userAgent;
    }
    final _contentDisposition = this.contentDisposition;
    if (_contentDisposition != null) {
      map['contentDisposition'] = _contentDisposition;
    }
    final _mimeType = this.mimeType;
    if (_mimeType != null) {
      map['mimeType'] = _mimeType;
    }
    map['contentLength'] = this.contentLength;
    final _suggestedFilename = this.suggestedFilename;
    if (_suggestedFilename != null) {
      map['suggestedFilename'] = _suggestedFilename;
    }
    final _textEncodingName = this.textEncodingName;
    if (_textEncodingName != null) {
      map['textEncodingName'] = _textEncodingName;
    }
    return map;
  }

  static ZorphyBoundaryResult<DownloadStartRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return DownloadStartRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [DownloadStartRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<DownloadStartRequest, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      urlWirePointer => ZorphyLens<DownloadStartRequest, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      userAgentPointer => ZorphyLens<DownloadStartRequest, Object?>(
        path: userAgentPointer,
        get: (root) => root.userAgent,
        set: (root, value) => root.copyWith(userAgent: value as String?),
      ),
      contentDispositionPointer => ZorphyLens<DownloadStartRequest, Object?>(
        path: contentDispositionPointer,
        get: (root) => root.contentDisposition,
        set: (root, value) =>
            root.copyWith(contentDisposition: value as String?),
      ),
      mimeTypePointer => ZorphyLens<DownloadStartRequest, Object?>(
        path: mimeTypePointer,
        get: (root) => root.mimeType,
        set: (root, value) => root.copyWith(mimeType: value as String?),
      ),
      contentLengthPointer => ZorphyLens<DownloadStartRequest, Object?>(
        path: contentLengthPointer,
        get: (root) => root.contentLength,
        set: (root, value) => root.copyWith(contentLength: value as int),
      ),
      suggestedFilenamePointer => ZorphyLens<DownloadStartRequest, Object?>(
        path: suggestedFilenamePointer,
        get: (root) => root.suggestedFilename,
        set: (root, value) =>
            root.copyWith(suggestedFilename: value as String?),
      ),
      textEncodingNamePointer => ZorphyLens<DownloadStartRequest, Object?>(
        path: textEncodingNamePointer,
        get: (root) => root.textEncodingName,
        set: (root, value) => root.copyWith(textEncodingName: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class DownloadStartRequestCopyWith {
  DownloadStartRequest call({
    Object? urlWire,
    String? userAgent,
    String? contentDisposition,
    String? mimeType,
    int? contentLength,
    String? suggestedFilename,
    String? textEncodingName,
  });
}

final class _DownloadStartRequestCopyWith
    implements DownloadStartRequestCopyWith {
  const _DownloadStartRequestCopyWith(this._value);

  final DownloadStartRequest _value;

  @override
  DownloadStartRequest call({
    Object? urlWire = _sentinel,
    Object? userAgent = _sentinel,
    Object? contentDisposition = _sentinel,
    Object? mimeType = _sentinel,
    Object? contentLength,
    Object? suggestedFilename = _sentinel,
    Object? textEncodingName = _sentinel,
  }) {
    _value;
    return DownloadStartRequest.fromTrusted(
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      userAgent: _zorphyCopyWithIdentical(userAgent, _sentinel)
          ? _value.userAgent
          : userAgent as String?,
      contentDisposition:
          _zorphyCopyWithIdentical(contentDisposition, _sentinel)
          ? _value.contentDisposition
          : contentDisposition as String?,
      mimeType: _zorphyCopyWithIdentical(mimeType, _sentinel)
          ? _value.mimeType
          : mimeType as String?,
      contentLength: contentLength == null
          ? _value.contentLength
          : contentLength as int,
      suggestedFilename: _zorphyCopyWithIdentical(suggestedFilename, _sentinel)
          ? _value.suggestedFilename
          : suggestedFilename as String?,
      textEncodingName: _zorphyCopyWithIdentical(textEncodingName, _sentinel)
          ? _value.textEncodingName
          : textEncodingName as String?,
    );
  }
}

class DownloadStartRequestMockData {
  DownloadStartRequestMockData._();

  static DownloadStartRequest single({int seed = 0, int depth = 0}) {
    return DownloadStartRequest.fromTrusted(
      userAgent: 'useragent-${seed}',
      contentDisposition: 'contentdisposition-${seed}',
      mimeType: 'mimetype-${seed}',
      contentLength: seed % 97 + 63,
      suggestedFilename: 'suggestedfilename-${seed}',
      textEncodingName: 'textencodingname-${seed}',
    );
  }

  static DownloadStartRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<DownloadStartRequest> list({int count = 10}) {
    return List<DownloadStartRequest>.generate(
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

/// Typed lenses over [DownloadStartRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `DownloadStartRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class DownloadStartRequestLenses {
  const DownloadStartRequestLenses();

  ZorphyLens<DownloadStartRequest, Object?> get urlWire =>
      const ZorphyLens<DownloadStartRequest, Object?>(
        path: DownloadStartRequest.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(DownloadStartRequest root) => root.urlWire;

  static DownloadStartRequest _setUrlWire(
    DownloadStartRequest root,
    Object? value,
  ) => root.copyWith(urlWire: value);

  ZorphyLens<DownloadStartRequest, String?> get userAgent =>
      const ZorphyLens<DownloadStartRequest, String?>(
        path: DownloadStartRequest.userAgentPointer,
        get: _getUserAgent,
        set: _setUserAgent,
      );

  static String? _getUserAgent(DownloadStartRequest root) => root.userAgent;

  static DownloadStartRequest _setUserAgent(
    DownloadStartRequest root,
    String? value,
  ) => root.copyWith(userAgent: value);

  ZorphyLens<DownloadStartRequest, String?> get contentDisposition =>
      const ZorphyLens<DownloadStartRequest, String?>(
        path: DownloadStartRequest.contentDispositionPointer,
        get: _getContentDisposition,
        set: _setContentDisposition,
      );

  static String? _getContentDisposition(DownloadStartRequest root) =>
      root.contentDisposition;

  static DownloadStartRequest _setContentDisposition(
    DownloadStartRequest root,
    String? value,
  ) => root.copyWith(contentDisposition: value);

  ZorphyLens<DownloadStartRequest, String?> get mimeType =>
      const ZorphyLens<DownloadStartRequest, String?>(
        path: DownloadStartRequest.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static String? _getMimeType(DownloadStartRequest root) => root.mimeType;

  static DownloadStartRequest _setMimeType(
    DownloadStartRequest root,
    String? value,
  ) => root.copyWith(mimeType: value);

  ZorphyLens<DownloadStartRequest, int> get contentLength =>
      const ZorphyLens<DownloadStartRequest, int>(
        path: DownloadStartRequest.contentLengthPointer,
        get: _getContentLength,
        set: _setContentLength,
      );

  static int _getContentLength(DownloadStartRequest root) => root.contentLength;

  static DownloadStartRequest _setContentLength(
    DownloadStartRequest root,
    int value,
  ) => root.copyWith(contentLength: value);

  ZorphyLens<DownloadStartRequest, String?> get suggestedFilename =>
      const ZorphyLens<DownloadStartRequest, String?>(
        path: DownloadStartRequest.suggestedFilenamePointer,
        get: _getSuggestedFilename,
        set: _setSuggestedFilename,
      );

  static String? _getSuggestedFilename(DownloadStartRequest root) =>
      root.suggestedFilename;

  static DownloadStartRequest _setSuggestedFilename(
    DownloadStartRequest root,
    String? value,
  ) => root.copyWith(suggestedFilename: value);

  ZorphyLens<DownloadStartRequest, String?> get textEncodingName =>
      const ZorphyLens<DownloadStartRequest, String?>(
        path: DownloadStartRequest.textEncodingNamePointer,
        get: _getTextEncodingName,
        set: _setTextEncodingName,
      );

  static String? _getTextEncodingName(DownloadStartRequest root) =>
      root.textEncodingName;

  static DownloadStartRequest _setTextEncodingName(
    DownloadStartRequest root,
    String? value,
  ) => root.copyWith(textEncodingName: value);
}

/// Typed field descriptors over [DownloadStartRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `DownloadStartRequestFields.all`.
abstract final class DownloadStartRequestFields {
  static const ZorphyField<DownloadStartRequest, Object?> urlWire =
      ZorphyField<DownloadStartRequest, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: DownloadStartRequest.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<DownloadStartRequest, String?> userAgent =
      ZorphyField<DownloadStartRequest, String?>(
        name: 'userAgent',
        jsonKey: 'userAgent',
        pointer: DownloadStartRequest.userAgentPointer,
        get: _getUserAgent,
        set: _setUserAgent,
      );

  static const ZorphyField<DownloadStartRequest, String?> contentDisposition =
      ZorphyField<DownloadStartRequest, String?>(
        name: 'contentDisposition',
        jsonKey: 'contentDisposition',
        pointer: DownloadStartRequest.contentDispositionPointer,
        get: _getContentDisposition,
        set: _setContentDisposition,
      );

  static const ZorphyField<DownloadStartRequest, String?> mimeType =
      ZorphyField<DownloadStartRequest, String?>(
        name: 'mimeType',
        jsonKey: 'mimeType',
        pointer: DownloadStartRequest.mimeTypePointer,
        get: _getMimeType,
        set: _setMimeType,
      );

  static const ZorphyField<DownloadStartRequest, int> contentLength =
      ZorphyField<DownloadStartRequest, int>(
        name: 'contentLength',
        jsonKey: 'contentLength',
        pointer: DownloadStartRequest.contentLengthPointer,
        get: _getContentLength,
        set: _setContentLength,
      );

  static const ZorphyField<DownloadStartRequest, String?> suggestedFilename =
      ZorphyField<DownloadStartRequest, String?>(
        name: 'suggestedFilename',
        jsonKey: 'suggestedFilename',
        pointer: DownloadStartRequest.suggestedFilenamePointer,
        get: _getSuggestedFilename,
        set: _setSuggestedFilename,
      );

  static const ZorphyField<DownloadStartRequest, String?> textEncodingName =
      ZorphyField<DownloadStartRequest, String?>(
        name: 'textEncodingName',
        jsonKey: 'textEncodingName',
        pointer: DownloadStartRequest.textEncodingNamePointer,
        get: _getTextEncodingName,
        set: _setTextEncodingName,
      );

  static final List<ZorphyField<DownloadStartRequest, Object?>> all =
      List.unmodifiable([
        urlWire.asObject,
        userAgent.asObject,
        contentDisposition.asObject,
        mimeType.asObject,
        contentLength.asObject,
        suggestedFilename.asObject,
        textEncodingName.asObject,
      ]);

  static Object? _getUrlWire(DownloadStartRequest root) => root.urlWire;

  static DownloadStartRequest _setUrlWire(
    DownloadStartRequest root,
    Object? value,
  ) => root.copyWith(urlWire: value);

  static String? _getUserAgent(DownloadStartRequest root) => root.userAgent;

  static DownloadStartRequest _setUserAgent(
    DownloadStartRequest root,
    String? value,
  ) => root.copyWith(userAgent: value);

  static String? _getContentDisposition(DownloadStartRequest root) =>
      root.contentDisposition;

  static DownloadStartRequest _setContentDisposition(
    DownloadStartRequest root,
    String? value,
  ) => root.copyWith(contentDisposition: value);

  static String? _getMimeType(DownloadStartRequest root) => root.mimeType;

  static DownloadStartRequest _setMimeType(
    DownloadStartRequest root,
    String? value,
  ) => root.copyWith(mimeType: value);

  static int _getContentLength(DownloadStartRequest root) => root.contentLength;

  static DownloadStartRequest _setContentLength(
    DownloadStartRequest root,
    int value,
  ) => root.copyWith(contentLength: value);

  static String? _getSuggestedFilename(DownloadStartRequest root) =>
      root.suggestedFilename;

  static DownloadStartRequest _setSuggestedFilename(
    DownloadStartRequest root,
    String? value,
  ) => root.copyWith(suggestedFilename: value);

  static String? _getTextEncodingName(DownloadStartRequest root) =>
      root.textEncodingName;

  static DownloadStartRequest _setTextEncodingName(
    DownloadStartRequest root,
    String? value,
  ) => root.copyWith(textEncodingName: value);
}
