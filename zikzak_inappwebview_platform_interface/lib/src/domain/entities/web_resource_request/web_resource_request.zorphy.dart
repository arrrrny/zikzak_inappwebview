// dart format width=80
part of 'web_resource_request.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebResourceRequest
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$WebResourceRequestRich {
  const WebResourceRequest.fromTrusted({
    this.urlWire,
    this.headersWire,
    this.method,
    this.hasGesture,
    this.isForMainFrame,
    this.isRedirect,
  });

  final Object? urlWire;

  final Object? headersWire;

  final String? method;

  final bool? hasGesture;

  final bool? isForMainFrame;

  final bool? isRedirect;

  static const WebResourceRequestLenses lenses = WebResourceRequestLenses();

  static const String urlWirePointer = '/url';

  static const String headersWirePointer = '/headers';

  static const String methodPointer = '/method';

  static const String hasGesturePointer = '/hasGesture';

  static const String isForMainFramePointer = '/isForMainFrame';

  static const String isRedirectPointer = '/isRedirect';

  WebResourceRequestCopyWith get copyWith => _WebResourceRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebResourceRequest &&
        this.urlWire == other.urlWire &&
        this.headersWire == other.headersWire &&
        this.method == other.method &&
        this.hasGesture == other.hasGesture &&
        this.isForMainFrame == other.isForMainFrame &&
        this.isRedirect == other.isRedirect;
  }

  @override
  int get hashCode => Object.hashAll([
    urlWire,
    headersWire,
    method,
    hasGesture,
    isForMainFrame,
    isRedirect,
  ]);

  @override
  String toString() =>
      'WebResourceRequest(urlWire: ${urlWire}, headersWire: ${headersWire}, method: ${method}, hasGesture: ${hasGesture}, isForMainFrame: ${isForMainFrame}, isRedirect: ${isRedirect})';

  WebUri? get url => _urlFromJson(urlWire);

  Map<String, String>? get headers => _headersFromJson(headersWire);

  static ZorphyBoundaryResult<WebResourceRequest> fromWire(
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
      return BoundaryErr<WebResourceRequest>(
        targetType: 'WebResourceRequest',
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
          'headers',
          'method',
          'hasGesture',
          'isForMainFrame',
          'isRedirect',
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
    final Object? raw_headersWire = rawMap['headers'];
    Object? _headersWire;
    if (raw_headersWire != null) {
      _headersWire = _boundaryAs<Object>(
        raw_headersWire,
        headersWirePointer,
        violations,
      );
    }
    final Object? raw_method = rawMap['method'];
    String? _method;
    if (raw_method != null) {
      _method = _boundaryAs<String>(raw_method, methodPointer, violations);
    }
    final Object? raw_hasGesture = rawMap['hasGesture'];
    bool? _hasGesture;
    if (raw_hasGesture != null) {
      _hasGesture = _boundaryAs<bool>(
        raw_hasGesture,
        hasGesturePointer,
        violations,
      );
    }
    final Object? raw_isForMainFrame = rawMap['isForMainFrame'];
    bool? _isForMainFrame;
    if (raw_isForMainFrame != null) {
      _isForMainFrame = _boundaryAs<bool>(
        raw_isForMainFrame,
        isForMainFramePointer,
        violations,
      );
    }
    final Object? raw_isRedirect = rawMap['isRedirect'];
    bool? _isRedirect;
    if (raw_isRedirect != null) {
      _isRedirect = _boundaryAs<bool>(
        raw_isRedirect,
        isRedirectPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebResourceRequest>(
        targetType: 'WebResourceRequest',
        violations: violations,
      );
    }
    return BoundaryOk<WebResourceRequest>(
      WebResourceRequest.fromTrusted(
        urlWire: _urlWire,
        headersWire: _headersWire,
        method: _method,
        hasGesture: _hasGesture,
        isForMainFrame: _isForMainFrame,
        isRedirect: _isRedirect,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebResourceRequest',
      );
    }
    final map = <String, Object?>{};
    final _urlWire = this.urlWire;
    if (_urlWire != null) {
      map['url'] = _urlWire;
    }
    final _headersWire = this.headersWire;
    if (_headersWire != null) {
      map['headers'] = _headersWire;
    }
    final _method = this.method;
    if (_method != null) {
      map['method'] = _method;
    }
    final _hasGesture = this.hasGesture;
    if (_hasGesture != null) {
      map['hasGesture'] = _hasGesture;
    }
    final _isForMainFrame = this.isForMainFrame;
    if (_isForMainFrame != null) {
      map['isForMainFrame'] = _isForMainFrame;
    }
    final _isRedirect = this.isRedirect;
    if (_isRedirect != null) {
      map['isRedirect'] = _isRedirect;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebResourceRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebResourceRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebResourceRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebResourceRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlWirePointer => ZorphyLens<WebResourceRequest, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      headersWirePointer => ZorphyLens<WebResourceRequest, Object?>(
        path: headersWirePointer,
        get: (root) => root.headersWire,
        set: (root, value) => root.copyWith(headersWire: value as Object?),
      ),
      methodPointer => ZorphyLens<WebResourceRequest, Object?>(
        path: methodPointer,
        get: (root) => root.method,
        set: (root, value) => root.copyWith(method: value as String?),
      ),
      hasGesturePointer => ZorphyLens<WebResourceRequest, Object?>(
        path: hasGesturePointer,
        get: (root) => root.hasGesture,
        set: (root, value) => root.copyWith(hasGesture: value as bool?),
      ),
      isForMainFramePointer => ZorphyLens<WebResourceRequest, Object?>(
        path: isForMainFramePointer,
        get: (root) => root.isForMainFrame,
        set: (root, value) => root.copyWith(isForMainFrame: value as bool?),
      ),
      isRedirectPointer => ZorphyLens<WebResourceRequest, Object?>(
        path: isRedirectPointer,
        get: (root) => root.isRedirect,
        set: (root, value) => root.copyWith(isRedirect: value as bool?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebResourceRequestCopyWith {
  WebResourceRequest call({
    Object? urlWire,
    Object? headersWire,
    String? method,
    bool? hasGesture,
    bool? isForMainFrame,
    bool? isRedirect,
  });
}

final class _WebResourceRequestCopyWith implements WebResourceRequestCopyWith {
  const _WebResourceRequestCopyWith(this._value);

  final WebResourceRequest _value;

  @override
  WebResourceRequest call({
    Object? urlWire = _sentinel,
    Object? headersWire = _sentinel,
    Object? method = _sentinel,
    Object? hasGesture = _sentinel,
    Object? isForMainFrame = _sentinel,
    Object? isRedirect = _sentinel,
  }) {
    _value;
    return WebResourceRequest.fromTrusted(
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      headersWire: _zorphyCopyWithIdentical(headersWire, _sentinel)
          ? _value.headersWire
          : headersWire as Object?,
      method: _zorphyCopyWithIdentical(method, _sentinel)
          ? _value.method
          : method as String?,
      hasGesture: _zorphyCopyWithIdentical(hasGesture, _sentinel)
          ? _value.hasGesture
          : hasGesture as bool?,
      isForMainFrame: _zorphyCopyWithIdentical(isForMainFrame, _sentinel)
          ? _value.isForMainFrame
          : isForMainFrame as bool?,
      isRedirect: _zorphyCopyWithIdentical(isRedirect, _sentinel)
          ? _value.isRedirect
          : isRedirect as bool?,
    );
  }
}

class WebResourceRequestMockData {
  WebResourceRequestMockData._();

  static WebResourceRequest single({int seed = 0, int depth = 0}) {
    return WebResourceRequest.fromTrusted(
      method: 'method-${seed}',
      hasGesture: (seed + 671) % 2 == 0,
      isForMainFrame: (seed + 325) % 2 == 0,
      isRedirect: seed.isEven,
    );
  }

  static WebResourceRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebResourceRequest> list({int count = 10}) {
    return List<WebResourceRequest>.generate(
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

/// Typed lenses over [WebResourceRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebResourceRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebResourceRequestLenses {
  const WebResourceRequestLenses();

  ZorphyLens<WebResourceRequest, Object?> get urlWire =>
      const ZorphyLens<WebResourceRequest, Object?>(
        path: WebResourceRequest.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(WebResourceRequest root) => root.urlWire;

  static WebResourceRequest _setUrlWire(
    WebResourceRequest root,
    Object? value,
  ) => root.copyWith(urlWire: value);

  ZorphyLens<WebResourceRequest, Object?> get headersWire =>
      const ZorphyLens<WebResourceRequest, Object?>(
        path: WebResourceRequest.headersWirePointer,
        get: _getHeadersWire,
        set: _setHeadersWire,
      );

  static Object? _getHeadersWire(WebResourceRequest root) => root.headersWire;

  static WebResourceRequest _setHeadersWire(
    WebResourceRequest root,
    Object? value,
  ) => root.copyWith(headersWire: value);

  ZorphyLens<WebResourceRequest, String?> get method =>
      const ZorphyLens<WebResourceRequest, String?>(
        path: WebResourceRequest.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static String? _getMethod(WebResourceRequest root) => root.method;

  static WebResourceRequest _setMethod(
    WebResourceRequest root,
    String? value,
  ) => root.copyWith(method: value);

  ZorphyLens<WebResourceRequest, bool?> get hasGesture =>
      const ZorphyLens<WebResourceRequest, bool?>(
        path: WebResourceRequest.hasGesturePointer,
        get: _getHasGesture,
        set: _setHasGesture,
      );

  static bool? _getHasGesture(WebResourceRequest root) => root.hasGesture;

  static WebResourceRequest _setHasGesture(
    WebResourceRequest root,
    bool? value,
  ) => root.copyWith(hasGesture: value);

  ZorphyLens<WebResourceRequest, bool?> get isForMainFrame =>
      const ZorphyLens<WebResourceRequest, bool?>(
        path: WebResourceRequest.isForMainFramePointer,
        get: _getIsForMainFrame,
        set: _setIsForMainFrame,
      );

  static bool? _getIsForMainFrame(WebResourceRequest root) =>
      root.isForMainFrame;

  static WebResourceRequest _setIsForMainFrame(
    WebResourceRequest root,
    bool? value,
  ) => root.copyWith(isForMainFrame: value);

  ZorphyLens<WebResourceRequest, bool?> get isRedirect =>
      const ZorphyLens<WebResourceRequest, bool?>(
        path: WebResourceRequest.isRedirectPointer,
        get: _getIsRedirect,
        set: _setIsRedirect,
      );

  static bool? _getIsRedirect(WebResourceRequest root) => root.isRedirect;

  static WebResourceRequest _setIsRedirect(
    WebResourceRequest root,
    bool? value,
  ) => root.copyWith(isRedirect: value);
}

/// Typed field descriptors over [WebResourceRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebResourceRequestFields.all`.
abstract final class WebResourceRequestFields {
  static const ZorphyField<WebResourceRequest, Object?> urlWire =
      ZorphyField<WebResourceRequest, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: WebResourceRequest.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<WebResourceRequest, Object?> headersWire =
      ZorphyField<WebResourceRequest, Object?>(
        name: 'headersWire',
        jsonKey: 'headers',
        pointer: WebResourceRequest.headersWirePointer,
        wireName: 'headers',
        get: _getHeadersWire,
        set: _setHeadersWire,
      );

  static const ZorphyField<WebResourceRequest, String?> method =
      ZorphyField<WebResourceRequest, String?>(
        name: 'method',
        jsonKey: 'method',
        pointer: WebResourceRequest.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static const ZorphyField<WebResourceRequest, bool?> hasGesture =
      ZorphyField<WebResourceRequest, bool?>(
        name: 'hasGesture',
        jsonKey: 'hasGesture',
        pointer: WebResourceRequest.hasGesturePointer,
        get: _getHasGesture,
        set: _setHasGesture,
      );

  static const ZorphyField<WebResourceRequest, bool?> isForMainFrame =
      ZorphyField<WebResourceRequest, bool?>(
        name: 'isForMainFrame',
        jsonKey: 'isForMainFrame',
        pointer: WebResourceRequest.isForMainFramePointer,
        get: _getIsForMainFrame,
        set: _setIsForMainFrame,
      );

  static const ZorphyField<WebResourceRequest, bool?> isRedirect =
      ZorphyField<WebResourceRequest, bool?>(
        name: 'isRedirect',
        jsonKey: 'isRedirect',
        pointer: WebResourceRequest.isRedirectPointer,
        get: _getIsRedirect,
        set: _setIsRedirect,
      );

  static final List<ZorphyField<WebResourceRequest, Object?>> all =
      List.unmodifiable([
        urlWire.asObject,
        headersWire.asObject,
        method.asObject,
        hasGesture.asObject,
        isForMainFrame.asObject,
        isRedirect.asObject,
      ]);

  static Object? _getUrlWire(WebResourceRequest root) => root.urlWire;

  static WebResourceRequest _setUrlWire(
    WebResourceRequest root,
    Object? value,
  ) => root.copyWith(urlWire: value);

  static Object? _getHeadersWire(WebResourceRequest root) => root.headersWire;

  static WebResourceRequest _setHeadersWire(
    WebResourceRequest root,
    Object? value,
  ) => root.copyWith(headersWire: value);

  static String? _getMethod(WebResourceRequest root) => root.method;

  static WebResourceRequest _setMethod(
    WebResourceRequest root,
    String? value,
  ) => root.copyWith(method: value);

  static bool? _getHasGesture(WebResourceRequest root) => root.hasGesture;

  static WebResourceRequest _setHasGesture(
    WebResourceRequest root,
    bool? value,
  ) => root.copyWith(hasGesture: value);

  static bool? _getIsForMainFrame(WebResourceRequest root) =>
      root.isForMainFrame;

  static WebResourceRequest _setIsForMainFrame(
    WebResourceRequest root,
    bool? value,
  ) => root.copyWith(isForMainFrame: value);

  static bool? _getIsRedirect(WebResourceRequest root) => root.isRedirect;

  static WebResourceRequest _setIsRedirect(
    WebResourceRequest root,
    bool? value,
  ) => root.copyWith(isRedirect: value);
}
