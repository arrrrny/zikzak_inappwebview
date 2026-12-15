// dart format width=80
part of 'url_request.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class URLRequest
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$URLRequestRich {
  const URLRequest.fromTrusted({
    this.urlWire,
    this.method,
    this.headersWire,
    this.bodyWire,
    this.allowsCellularAccess,
    this.allowsConstrainedNetworkAccess,
    this.allowsExpensiveNetworkAccess,
    this.cachePolicyWire,
    this.httpShouldHandleCookies,
    this.httpShouldUsePipelining,
    this.networkServiceTypeWire,
    this.timeoutInterval,
    this.mainDocumentURLWire,
    this.assumesHTTP3Capable,
    this.attributionWire,
  });

  final Object? urlWire;

  final String? method;

  final Object? headersWire;

  final Object? bodyWire;

  final bool? allowsCellularAccess;

  final bool? allowsConstrainedNetworkAccess;

  final bool? allowsExpensiveNetworkAccess;

  final Object? cachePolicyWire;

  final bool? httpShouldHandleCookies;

  final bool? httpShouldUsePipelining;

  final Object? networkServiceTypeWire;

  final double? timeoutInterval;

  final Object? mainDocumentURLWire;

  final bool? assumesHTTP3Capable;

  final Object? attributionWire;

  static const URLRequestLenses lenses = URLRequestLenses();

  static const String urlWirePointer = '/url';

  static const String methodPointer = '/method';

  static const String headersWirePointer = '/headers';

  static const String bodyWirePointer = '/body';

  static const String allowsCellularAccessPointer = '/allowsCellularAccess';

  static const String allowsConstrainedNetworkAccessPointer =
      '/allowsConstrainedNetworkAccess';

  static const String allowsExpensiveNetworkAccessPointer =
      '/allowsExpensiveNetworkAccess';

  static const String cachePolicyWirePointer = '/cachePolicy';

  static const String httpShouldHandleCookiesPointer =
      '/httpShouldHandleCookies';

  static const String httpShouldUsePipeliningPointer =
      '/httpShouldUsePipelining';

  static const String networkServiceTypeWirePointer = '/networkServiceType';

  static const String timeoutIntervalPointer = '/timeoutInterval';

  static const String mainDocumentURLWirePointer = '/mainDocumentURL';

  static const String assumesHTTP3CapablePointer = '/assumesHTTP3Capable';

  static const String attributionWirePointer = '/attribution';

  URLRequestCopyWith get copyWith => _URLRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is URLRequest &&
        this.urlWire == other.urlWire &&
        this.method == other.method &&
        this.headersWire == other.headersWire &&
        this.bodyWire == other.bodyWire &&
        this.allowsCellularAccess == other.allowsCellularAccess &&
        this.allowsConstrainedNetworkAccess ==
            other.allowsConstrainedNetworkAccess &&
        this.allowsExpensiveNetworkAccess ==
            other.allowsExpensiveNetworkAccess &&
        this.cachePolicyWire == other.cachePolicyWire &&
        this.httpShouldHandleCookies == other.httpShouldHandleCookies &&
        this.httpShouldUsePipelining == other.httpShouldUsePipelining &&
        this.networkServiceTypeWire == other.networkServiceTypeWire &&
        this.timeoutInterval == other.timeoutInterval &&
        this.mainDocumentURLWire == other.mainDocumentURLWire &&
        this.assumesHTTP3Capable == other.assumesHTTP3Capable &&
        this.attributionWire == other.attributionWire;
  }

  @override
  int get hashCode => Object.hashAll([
    urlWire,
    method,
    headersWire,
    bodyWire,
    allowsCellularAccess,
    allowsConstrainedNetworkAccess,
    allowsExpensiveNetworkAccess,
    cachePolicyWire,
    httpShouldHandleCookies,
    httpShouldUsePipelining,
    networkServiceTypeWire,
    timeoutInterval,
    mainDocumentURLWire,
    assumesHTTP3Capable,
    attributionWire,
  ]);

  @override
  String toString() =>
      'URLRequest(urlWire: ${urlWire}, method: ${method}, headersWire: ${headersWire}, bodyWire: ${bodyWire}, allowsCellularAccess: ${allowsCellularAccess}, allowsConstrainedNetworkAccess: ${allowsConstrainedNetworkAccess}, allowsExpensiveNetworkAccess: ${allowsExpensiveNetworkAccess}, cachePolicyWire: ${cachePolicyWire}, httpShouldHandleCookies: ${httpShouldHandleCookies}, httpShouldUsePipelining: ${httpShouldUsePipelining}, networkServiceTypeWire: ${networkServiceTypeWire}, timeoutInterval: ${timeoutInterval}, mainDocumentURLWire: ${mainDocumentURLWire}, assumesHTTP3Capable: ${assumesHTTP3Capable}, attributionWire: ${attributionWire})';

  WebUri? get url => _urlFromJson(urlWire);

  Map<String, String>? get headers => _headersFromJson(headersWire);

  Uint8List? get body => _bodyFromJson(bodyWire);

  URLRequestCachePolicy? get cachePolicy =>
      _cachePolicyFromJson(cachePolicyWire);

  URLRequestNetworkServiceType? get networkServiceType =>
      _networkServiceTypeFromJson(networkServiceTypeWire);

  WebUri? get mainDocumentURL => _mainDocumentURLFromJson(mainDocumentURLWire);

  URLRequestAttribution? get attribution =>
      _attributionFromJson(attributionWire);

  static ZorphyBoundaryResult<URLRequest> fromWire(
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
      return BoundaryErr<URLRequest>(
        targetType: 'URLRequest',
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
          'method',
          'headers',
          'body',
          'allowsCellularAccess',
          'allowsConstrainedNetworkAccess',
          'allowsExpensiveNetworkAccess',
          'cachePolicy',
          'httpShouldHandleCookies',
          'httpShouldUsePipelining',
          'networkServiceType',
          'timeoutInterval',
          'mainDocumentURL',
          'assumesHTTP3Capable',
          'attribution',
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
    final Object? raw_method = rawMap['method'];
    String? _method;
    if (raw_method != null) {
      _method = _boundaryAs<String>(raw_method, methodPointer, violations);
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
    final Object? raw_bodyWire = rawMap['body'];
    Object? _bodyWire;
    if (raw_bodyWire != null) {
      _bodyWire = _boundaryAs<Object>(
        raw_bodyWire,
        bodyWirePointer,
        violations,
      );
    }
    final Object? raw_allowsCellularAccess = rawMap['allowsCellularAccess'];
    bool? _allowsCellularAccess;
    if (raw_allowsCellularAccess != null) {
      _allowsCellularAccess = _boundaryAs<bool>(
        raw_allowsCellularAccess,
        allowsCellularAccessPointer,
        violations,
      );
    }
    final Object? raw_allowsConstrainedNetworkAccess =
        rawMap['allowsConstrainedNetworkAccess'];
    bool? _allowsConstrainedNetworkAccess;
    if (raw_allowsConstrainedNetworkAccess != null) {
      _allowsConstrainedNetworkAccess = _boundaryAs<bool>(
        raw_allowsConstrainedNetworkAccess,
        allowsConstrainedNetworkAccessPointer,
        violations,
      );
    }
    final Object? raw_allowsExpensiveNetworkAccess =
        rawMap['allowsExpensiveNetworkAccess'];
    bool? _allowsExpensiveNetworkAccess;
    if (raw_allowsExpensiveNetworkAccess != null) {
      _allowsExpensiveNetworkAccess = _boundaryAs<bool>(
        raw_allowsExpensiveNetworkAccess,
        allowsExpensiveNetworkAccessPointer,
        violations,
      );
    }
    final Object? raw_cachePolicyWire = rawMap['cachePolicy'];
    Object? _cachePolicyWire;
    if (raw_cachePolicyWire != null) {
      _cachePolicyWire = _boundaryAs<Object>(
        raw_cachePolicyWire,
        cachePolicyWirePointer,
        violations,
      );
    }
    final Object? raw_httpShouldHandleCookies =
        rawMap['httpShouldHandleCookies'];
    bool? _httpShouldHandleCookies;
    if (raw_httpShouldHandleCookies != null) {
      _httpShouldHandleCookies = _boundaryAs<bool>(
        raw_httpShouldHandleCookies,
        httpShouldHandleCookiesPointer,
        violations,
      );
    }
    final Object? raw_httpShouldUsePipelining =
        rawMap['httpShouldUsePipelining'];
    bool? _httpShouldUsePipelining;
    if (raw_httpShouldUsePipelining != null) {
      _httpShouldUsePipelining = _boundaryAs<bool>(
        raw_httpShouldUsePipelining,
        httpShouldUsePipeliningPointer,
        violations,
      );
    }
    final Object? raw_networkServiceTypeWire = rawMap['networkServiceType'];
    Object? _networkServiceTypeWire;
    if (raw_networkServiceTypeWire != null) {
      _networkServiceTypeWire = _boundaryAs<Object>(
        raw_networkServiceTypeWire,
        networkServiceTypeWirePointer,
        violations,
      );
    }
    final Object? raw_timeoutInterval = rawMap['timeoutInterval'];
    double? _timeoutInterval;
    if (raw_timeoutInterval != null) {
      _timeoutInterval = _boundaryDouble(
        raw_timeoutInterval,
        timeoutIntervalPointer,
        violations,
      );
    }
    final Object? raw_mainDocumentURLWire = rawMap['mainDocumentURL'];
    Object? _mainDocumentURLWire;
    if (raw_mainDocumentURLWire != null) {
      _mainDocumentURLWire = _boundaryAs<Object>(
        raw_mainDocumentURLWire,
        mainDocumentURLWirePointer,
        violations,
      );
    }
    final Object? raw_assumesHTTP3Capable = rawMap['assumesHTTP3Capable'];
    bool? _assumesHTTP3Capable;
    if (raw_assumesHTTP3Capable != null) {
      _assumesHTTP3Capable = _boundaryAs<bool>(
        raw_assumesHTTP3Capable,
        assumesHTTP3CapablePointer,
        violations,
      );
    }
    final Object? raw_attributionWire = rawMap['attribution'];
    Object? _attributionWire;
    if (raw_attributionWire != null) {
      _attributionWire = _boundaryAs<Object>(
        raw_attributionWire,
        attributionWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<URLRequest>(
        targetType: 'URLRequest',
        violations: violations,
      );
    }
    return BoundaryOk<URLRequest>(
      URLRequest.fromTrusted(
        urlWire: _urlWire,
        method: _method,
        headersWire: _headersWire,
        bodyWire: _bodyWire,
        allowsCellularAccess: _allowsCellularAccess,
        allowsConstrainedNetworkAccess: _allowsConstrainedNetworkAccess,
        allowsExpensiveNetworkAccess: _allowsExpensiveNetworkAccess,
        cachePolicyWire: _cachePolicyWire,
        httpShouldHandleCookies: _httpShouldHandleCookies,
        httpShouldUsePipelining: _httpShouldUsePipelining,
        networkServiceTypeWire: _networkServiceTypeWire,
        timeoutInterval: _timeoutInterval,
        mainDocumentURLWire: _mainDocumentURLWire,
        assumesHTTP3Capable: _assumesHTTP3Capable,
        attributionWire: _attributionWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding URLRequest',
      );
    }
    final map = <String, Object?>{};
    final _urlWire = this.urlWire;
    if (_urlWire != null) {
      map['url'] = _urlWire;
    }
    final _method = this.method;
    if (_method != null) {
      map['method'] = _method;
    }
    final _headersWire = this.headersWire;
    if (_headersWire != null) {
      map['headers'] = _headersWire;
    }
    final _bodyWire = this.bodyWire;
    if (_bodyWire != null) {
      map['body'] = _bodyWire;
    }
    final _allowsCellularAccess = this.allowsCellularAccess;
    if (_allowsCellularAccess != null) {
      map['allowsCellularAccess'] = _allowsCellularAccess;
    }
    final _allowsConstrainedNetworkAccess = this.allowsConstrainedNetworkAccess;
    if (_allowsConstrainedNetworkAccess != null) {
      map['allowsConstrainedNetworkAccess'] = _allowsConstrainedNetworkAccess;
    }
    final _allowsExpensiveNetworkAccess = this.allowsExpensiveNetworkAccess;
    if (_allowsExpensiveNetworkAccess != null) {
      map['allowsExpensiveNetworkAccess'] = _allowsExpensiveNetworkAccess;
    }
    final _cachePolicyWire = this.cachePolicyWire;
    if (_cachePolicyWire != null) {
      map['cachePolicy'] = _cachePolicyWire;
    }
    final _httpShouldHandleCookies = this.httpShouldHandleCookies;
    if (_httpShouldHandleCookies != null) {
      map['httpShouldHandleCookies'] = _httpShouldHandleCookies;
    }
    final _httpShouldUsePipelining = this.httpShouldUsePipelining;
    if (_httpShouldUsePipelining != null) {
      map['httpShouldUsePipelining'] = _httpShouldUsePipelining;
    }
    final _networkServiceTypeWire = this.networkServiceTypeWire;
    if (_networkServiceTypeWire != null) {
      map['networkServiceType'] = _networkServiceTypeWire;
    }
    final _timeoutInterval = this.timeoutInterval;
    if (_timeoutInterval != null) {
      map['timeoutInterval'] = _timeoutInterval;
    }
    final _mainDocumentURLWire = this.mainDocumentURLWire;
    if (_mainDocumentURLWire != null) {
      map['mainDocumentURL'] = _mainDocumentURLWire;
    }
    final _assumesHTTP3Capable = this.assumesHTTP3Capable;
    if (_assumesHTTP3Capable != null) {
      map['assumesHTTP3Capable'] = _assumesHTTP3Capable;
    }
    final _attributionWire = this.attributionWire;
    if (_attributionWire != null) {
      map['attribution'] = _attributionWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<URLRequest> fromJson(Map<String, dynamic> json) {
    return URLRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [URLRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<URLRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlWirePointer => ZorphyLens<URLRequest, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      methodPointer => ZorphyLens<URLRequest, Object?>(
        path: methodPointer,
        get: (root) => root.method,
        set: (root, value) => root.copyWith(method: value as String?),
      ),
      headersWirePointer => ZorphyLens<URLRequest, Object?>(
        path: headersWirePointer,
        get: (root) => root.headersWire,
        set: (root, value) => root.copyWith(headersWire: value as Object?),
      ),
      bodyWirePointer => ZorphyLens<URLRequest, Object?>(
        path: bodyWirePointer,
        get: (root) => root.bodyWire,
        set: (root, value) => root.copyWith(bodyWire: value as Object?),
      ),
      allowsCellularAccessPointer => ZorphyLens<URLRequest, Object?>(
        path: allowsCellularAccessPointer,
        get: (root) => root.allowsCellularAccess,
        set: (root, value) =>
            root.copyWith(allowsCellularAccess: value as bool?),
      ),
      allowsConstrainedNetworkAccessPointer => ZorphyLens<URLRequest, Object?>(
        path: allowsConstrainedNetworkAccessPointer,
        get: (root) => root.allowsConstrainedNetworkAccess,
        set: (root, value) =>
            root.copyWith(allowsConstrainedNetworkAccess: value as bool?),
      ),
      allowsExpensiveNetworkAccessPointer => ZorphyLens<URLRequest, Object?>(
        path: allowsExpensiveNetworkAccessPointer,
        get: (root) => root.allowsExpensiveNetworkAccess,
        set: (root, value) =>
            root.copyWith(allowsExpensiveNetworkAccess: value as bool?),
      ),
      cachePolicyWirePointer => ZorphyLens<URLRequest, Object?>(
        path: cachePolicyWirePointer,
        get: (root) => root.cachePolicyWire,
        set: (root, value) => root.copyWith(cachePolicyWire: value as Object?),
      ),
      httpShouldHandleCookiesPointer => ZorphyLens<URLRequest, Object?>(
        path: httpShouldHandleCookiesPointer,
        get: (root) => root.httpShouldHandleCookies,
        set: (root, value) =>
            root.copyWith(httpShouldHandleCookies: value as bool?),
      ),
      httpShouldUsePipeliningPointer => ZorphyLens<URLRequest, Object?>(
        path: httpShouldUsePipeliningPointer,
        get: (root) => root.httpShouldUsePipelining,
        set: (root, value) =>
            root.copyWith(httpShouldUsePipelining: value as bool?),
      ),
      networkServiceTypeWirePointer => ZorphyLens<URLRequest, Object?>(
        path: networkServiceTypeWirePointer,
        get: (root) => root.networkServiceTypeWire,
        set: (root, value) =>
            root.copyWith(networkServiceTypeWire: value as Object?),
      ),
      timeoutIntervalPointer => ZorphyLens<URLRequest, Object?>(
        path: timeoutIntervalPointer,
        get: (root) => root.timeoutInterval,
        set: (root, value) => root.copyWith(timeoutInterval: value as double?),
      ),
      mainDocumentURLWirePointer => ZorphyLens<URLRequest, Object?>(
        path: mainDocumentURLWirePointer,
        get: (root) => root.mainDocumentURLWire,
        set: (root, value) =>
            root.copyWith(mainDocumentURLWire: value as Object?),
      ),
      assumesHTTP3CapablePointer => ZorphyLens<URLRequest, Object?>(
        path: assumesHTTP3CapablePointer,
        get: (root) => root.assumesHTTP3Capable,
        set: (root, value) =>
            root.copyWith(assumesHTTP3Capable: value as bool?),
      ),
      attributionWirePointer => ZorphyLens<URLRequest, Object?>(
        path: attributionWirePointer,
        get: (root) => root.attributionWire,
        set: (root, value) => root.copyWith(attributionWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class URLRequestCopyWith {
  URLRequest call({
    Object? urlWire,
    String? method,
    Object? headersWire,
    Object? bodyWire,
    bool? allowsCellularAccess,
    bool? allowsConstrainedNetworkAccess,
    bool? allowsExpensiveNetworkAccess,
    Object? cachePolicyWire,
    bool? httpShouldHandleCookies,
    bool? httpShouldUsePipelining,
    Object? networkServiceTypeWire,
    double? timeoutInterval,
    Object? mainDocumentURLWire,
    bool? assumesHTTP3Capable,
    Object? attributionWire,
  });
}

final class _URLRequestCopyWith implements URLRequestCopyWith {
  const _URLRequestCopyWith(this._value);

  final URLRequest _value;

  @override
  URLRequest call({
    Object? urlWire = _sentinel,
    Object? method = _sentinel,
    Object? headersWire = _sentinel,
    Object? bodyWire = _sentinel,
    Object? allowsCellularAccess = _sentinel,
    Object? allowsConstrainedNetworkAccess = _sentinel,
    Object? allowsExpensiveNetworkAccess = _sentinel,
    Object? cachePolicyWire = _sentinel,
    Object? httpShouldHandleCookies = _sentinel,
    Object? httpShouldUsePipelining = _sentinel,
    Object? networkServiceTypeWire = _sentinel,
    Object? timeoutInterval = _sentinel,
    Object? mainDocumentURLWire = _sentinel,
    Object? assumesHTTP3Capable = _sentinel,
    Object? attributionWire = _sentinel,
  }) {
    _value;
    return URLRequest.fromTrusted(
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      method: _zorphyCopyWithIdentical(method, _sentinel)
          ? _value.method
          : method as String?,
      headersWire: _zorphyCopyWithIdentical(headersWire, _sentinel)
          ? _value.headersWire
          : headersWire as Object?,
      bodyWire: _zorphyCopyWithIdentical(bodyWire, _sentinel)
          ? _value.bodyWire
          : bodyWire as Object?,
      allowsCellularAccess:
          _zorphyCopyWithIdentical(allowsCellularAccess, _sentinel)
          ? _value.allowsCellularAccess
          : allowsCellularAccess as bool?,
      allowsConstrainedNetworkAccess:
          _zorphyCopyWithIdentical(allowsConstrainedNetworkAccess, _sentinel)
          ? _value.allowsConstrainedNetworkAccess
          : allowsConstrainedNetworkAccess as bool?,
      allowsExpensiveNetworkAccess:
          _zorphyCopyWithIdentical(allowsExpensiveNetworkAccess, _sentinel)
          ? _value.allowsExpensiveNetworkAccess
          : allowsExpensiveNetworkAccess as bool?,
      cachePolicyWire: _zorphyCopyWithIdentical(cachePolicyWire, _sentinel)
          ? _value.cachePolicyWire
          : cachePolicyWire as Object?,
      httpShouldHandleCookies:
          _zorphyCopyWithIdentical(httpShouldHandleCookies, _sentinel)
          ? _value.httpShouldHandleCookies
          : httpShouldHandleCookies as bool?,
      httpShouldUsePipelining:
          _zorphyCopyWithIdentical(httpShouldUsePipelining, _sentinel)
          ? _value.httpShouldUsePipelining
          : httpShouldUsePipelining as bool?,
      networkServiceTypeWire:
          _zorphyCopyWithIdentical(networkServiceTypeWire, _sentinel)
          ? _value.networkServiceTypeWire
          : networkServiceTypeWire as Object?,
      timeoutInterval: _zorphyCopyWithIdentical(timeoutInterval, _sentinel)
          ? _value.timeoutInterval
          : timeoutInterval as double?,
      mainDocumentURLWire:
          _zorphyCopyWithIdentical(mainDocumentURLWire, _sentinel)
          ? _value.mainDocumentURLWire
          : mainDocumentURLWire as Object?,
      assumesHTTP3Capable:
          _zorphyCopyWithIdentical(assumesHTTP3Capable, _sentinel)
          ? _value.assumesHTTP3Capable
          : assumesHTTP3Capable as bool?,
      attributionWire: _zorphyCopyWithIdentical(attributionWire, _sentinel)
          ? _value.attributionWire
          : attributionWire as Object?,
    );
  }
}

class URLRequestMockData {
  URLRequestMockData._();

  static URLRequest single({int seed = 0, int depth = 0}) {
    return URLRequest.fromTrusted(
      method: 'method-${seed}',
      allowsCellularAccess: seed.isEven,
      allowsConstrainedNetworkAccess: seed.isEven,
      allowsExpensiveNetworkAccess: (seed + 569) % 2 == 0,
      httpShouldHandleCookies: seed.isEven,
      httpShouldUsePipelining: (seed + 971) % 2 == 0,
      timeoutInterval: (seed % 97 + 582).toDouble() + 0.5,
      assumesHTTP3Capable: seed.isEven,
    );
  }

  static URLRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<URLRequest> list({int count = 10}) {
    return List<URLRequest>.generate(count, (index) => single(seed: index));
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

double? _boundaryDouble(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is double) return value;
  if (value is num) return value.toDouble();
  violations.add(
    FieldViolation(
      path: path,
      expected: 'double',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [URLRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `URLRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class URLRequestLenses {
  const URLRequestLenses();

  ZorphyLens<URLRequest, Object?> get urlWire =>
      const ZorphyLens<URLRequest, Object?>(
        path: URLRequest.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(URLRequest root) => root.urlWire;

  static URLRequest _setUrlWire(URLRequest root, Object? value) =>
      root.copyWith(urlWire: value);

  ZorphyLens<URLRequest, String?> get method =>
      const ZorphyLens<URLRequest, String?>(
        path: URLRequest.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static String? _getMethod(URLRequest root) => root.method;

  static URLRequest _setMethod(URLRequest root, String? value) =>
      root.copyWith(method: value);

  ZorphyLens<URLRequest, Object?> get headersWire =>
      const ZorphyLens<URLRequest, Object?>(
        path: URLRequest.headersWirePointer,
        get: _getHeadersWire,
        set: _setHeadersWire,
      );

  static Object? _getHeadersWire(URLRequest root) => root.headersWire;

  static URLRequest _setHeadersWire(URLRequest root, Object? value) =>
      root.copyWith(headersWire: value);

  ZorphyLens<URLRequest, Object?> get bodyWire =>
      const ZorphyLens<URLRequest, Object?>(
        path: URLRequest.bodyWirePointer,
        get: _getBodyWire,
        set: _setBodyWire,
      );

  static Object? _getBodyWire(URLRequest root) => root.bodyWire;

  static URLRequest _setBodyWire(URLRequest root, Object? value) =>
      root.copyWith(bodyWire: value);

  ZorphyLens<URLRequest, bool?> get allowsCellularAccess =>
      const ZorphyLens<URLRequest, bool?>(
        path: URLRequest.allowsCellularAccessPointer,
        get: _getAllowsCellularAccess,
        set: _setAllowsCellularAccess,
      );

  static bool? _getAllowsCellularAccess(URLRequest root) =>
      root.allowsCellularAccess;

  static URLRequest _setAllowsCellularAccess(URLRequest root, bool? value) =>
      root.copyWith(allowsCellularAccess: value);

  ZorphyLens<URLRequest, bool?> get allowsConstrainedNetworkAccess =>
      const ZorphyLens<URLRequest, bool?>(
        path: URLRequest.allowsConstrainedNetworkAccessPointer,
        get: _getAllowsConstrainedNetworkAccess,
        set: _setAllowsConstrainedNetworkAccess,
      );

  static bool? _getAllowsConstrainedNetworkAccess(URLRequest root) =>
      root.allowsConstrainedNetworkAccess;

  static URLRequest _setAllowsConstrainedNetworkAccess(
    URLRequest root,
    bool? value,
  ) => root.copyWith(allowsConstrainedNetworkAccess: value);

  ZorphyLens<URLRequest, bool?> get allowsExpensiveNetworkAccess =>
      const ZorphyLens<URLRequest, bool?>(
        path: URLRequest.allowsExpensiveNetworkAccessPointer,
        get: _getAllowsExpensiveNetworkAccess,
        set: _setAllowsExpensiveNetworkAccess,
      );

  static bool? _getAllowsExpensiveNetworkAccess(URLRequest root) =>
      root.allowsExpensiveNetworkAccess;

  static URLRequest _setAllowsExpensiveNetworkAccess(
    URLRequest root,
    bool? value,
  ) => root.copyWith(allowsExpensiveNetworkAccess: value);

  ZorphyLens<URLRequest, Object?> get cachePolicyWire =>
      const ZorphyLens<URLRequest, Object?>(
        path: URLRequest.cachePolicyWirePointer,
        get: _getCachePolicyWire,
        set: _setCachePolicyWire,
      );

  static Object? _getCachePolicyWire(URLRequest root) => root.cachePolicyWire;

  static URLRequest _setCachePolicyWire(URLRequest root, Object? value) =>
      root.copyWith(cachePolicyWire: value);

  ZorphyLens<URLRequest, bool?> get httpShouldHandleCookies =>
      const ZorphyLens<URLRequest, bool?>(
        path: URLRequest.httpShouldHandleCookiesPointer,
        get: _getHttpShouldHandleCookies,
        set: _setHttpShouldHandleCookies,
      );

  static bool? _getHttpShouldHandleCookies(URLRequest root) =>
      root.httpShouldHandleCookies;

  static URLRequest _setHttpShouldHandleCookies(URLRequest root, bool? value) =>
      root.copyWith(httpShouldHandleCookies: value);

  ZorphyLens<URLRequest, bool?> get httpShouldUsePipelining =>
      const ZorphyLens<URLRequest, bool?>(
        path: URLRequest.httpShouldUsePipeliningPointer,
        get: _getHttpShouldUsePipelining,
        set: _setHttpShouldUsePipelining,
      );

  static bool? _getHttpShouldUsePipelining(URLRequest root) =>
      root.httpShouldUsePipelining;

  static URLRequest _setHttpShouldUsePipelining(URLRequest root, bool? value) =>
      root.copyWith(httpShouldUsePipelining: value);

  ZorphyLens<URLRequest, Object?> get networkServiceTypeWire =>
      const ZorphyLens<URLRequest, Object?>(
        path: URLRequest.networkServiceTypeWirePointer,
        get: _getNetworkServiceTypeWire,
        set: _setNetworkServiceTypeWire,
      );

  static Object? _getNetworkServiceTypeWire(URLRequest root) =>
      root.networkServiceTypeWire;

  static URLRequest _setNetworkServiceTypeWire(
    URLRequest root,
    Object? value,
  ) => root.copyWith(networkServiceTypeWire: value);

  ZorphyLens<URLRequest, double?> get timeoutInterval =>
      const ZorphyLens<URLRequest, double?>(
        path: URLRequest.timeoutIntervalPointer,
        get: _getTimeoutInterval,
        set: _setTimeoutInterval,
      );

  static double? _getTimeoutInterval(URLRequest root) => root.timeoutInterval;

  static URLRequest _setTimeoutInterval(URLRequest root, double? value) =>
      root.copyWith(timeoutInterval: value);

  ZorphyLens<URLRequest, Object?> get mainDocumentURLWire =>
      const ZorphyLens<URLRequest, Object?>(
        path: URLRequest.mainDocumentURLWirePointer,
        get: _getMainDocumentURLWire,
        set: _setMainDocumentURLWire,
      );

  static Object? _getMainDocumentURLWire(URLRequest root) =>
      root.mainDocumentURLWire;

  static URLRequest _setMainDocumentURLWire(URLRequest root, Object? value) =>
      root.copyWith(mainDocumentURLWire: value);

  ZorphyLens<URLRequest, bool?> get assumesHTTP3Capable =>
      const ZorphyLens<URLRequest, bool?>(
        path: URLRequest.assumesHTTP3CapablePointer,
        get: _getAssumesHTTP3Capable,
        set: _setAssumesHTTP3Capable,
      );

  static bool? _getAssumesHTTP3Capable(URLRequest root) =>
      root.assumesHTTP3Capable;

  static URLRequest _setAssumesHTTP3Capable(URLRequest root, bool? value) =>
      root.copyWith(assumesHTTP3Capable: value);

  ZorphyLens<URLRequest, Object?> get attributionWire =>
      const ZorphyLens<URLRequest, Object?>(
        path: URLRequest.attributionWirePointer,
        get: _getAttributionWire,
        set: _setAttributionWire,
      );

  static Object? _getAttributionWire(URLRequest root) => root.attributionWire;

  static URLRequest _setAttributionWire(URLRequest root, Object? value) =>
      root.copyWith(attributionWire: value);
}

/// Typed field descriptors over [URLRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `URLRequestFields.all`.
abstract final class URLRequestFields {
  static const ZorphyField<URLRequest, Object?> urlWire =
      ZorphyField<URLRequest, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: URLRequest.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<URLRequest, String?> method =
      ZorphyField<URLRequest, String?>(
        name: 'method',
        jsonKey: 'method',
        pointer: URLRequest.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static const ZorphyField<URLRequest, Object?> headersWire =
      ZorphyField<URLRequest, Object?>(
        name: 'headersWire',
        jsonKey: 'headers',
        pointer: URLRequest.headersWirePointer,
        wireName: 'headers',
        get: _getHeadersWire,
        set: _setHeadersWire,
      );

  static const ZorphyField<URLRequest, Object?> bodyWire =
      ZorphyField<URLRequest, Object?>(
        name: 'bodyWire',
        jsonKey: 'body',
        pointer: URLRequest.bodyWirePointer,
        wireName: 'body',
        get: _getBodyWire,
        set: _setBodyWire,
      );

  static const ZorphyField<URLRequest, bool?> allowsCellularAccess =
      ZorphyField<URLRequest, bool?>(
        name: 'allowsCellularAccess',
        jsonKey: 'allowsCellularAccess',
        pointer: URLRequest.allowsCellularAccessPointer,
        get: _getAllowsCellularAccess,
        set: _setAllowsCellularAccess,
      );

  static const ZorphyField<URLRequest, bool?> allowsConstrainedNetworkAccess =
      ZorphyField<URLRequest, bool?>(
        name: 'allowsConstrainedNetworkAccess',
        jsonKey: 'allowsConstrainedNetworkAccess',
        pointer: URLRequest.allowsConstrainedNetworkAccessPointer,
        get: _getAllowsConstrainedNetworkAccess,
        set: _setAllowsConstrainedNetworkAccess,
      );

  static const ZorphyField<URLRequest, bool?> allowsExpensiveNetworkAccess =
      ZorphyField<URLRequest, bool?>(
        name: 'allowsExpensiveNetworkAccess',
        jsonKey: 'allowsExpensiveNetworkAccess',
        pointer: URLRequest.allowsExpensiveNetworkAccessPointer,
        get: _getAllowsExpensiveNetworkAccess,
        set: _setAllowsExpensiveNetworkAccess,
      );

  static const ZorphyField<URLRequest, Object?> cachePolicyWire =
      ZorphyField<URLRequest, Object?>(
        name: 'cachePolicyWire',
        jsonKey: 'cachePolicy',
        pointer: URLRequest.cachePolicyWirePointer,
        wireName: 'cachePolicy',
        get: _getCachePolicyWire,
        set: _setCachePolicyWire,
      );

  static const ZorphyField<URLRequest, bool?> httpShouldHandleCookies =
      ZorphyField<URLRequest, bool?>(
        name: 'httpShouldHandleCookies',
        jsonKey: 'httpShouldHandleCookies',
        pointer: URLRequest.httpShouldHandleCookiesPointer,
        get: _getHttpShouldHandleCookies,
        set: _setHttpShouldHandleCookies,
      );

  static const ZorphyField<URLRequest, bool?> httpShouldUsePipelining =
      ZorphyField<URLRequest, bool?>(
        name: 'httpShouldUsePipelining',
        jsonKey: 'httpShouldUsePipelining',
        pointer: URLRequest.httpShouldUsePipeliningPointer,
        get: _getHttpShouldUsePipelining,
        set: _setHttpShouldUsePipelining,
      );

  static const ZorphyField<URLRequest, Object?> networkServiceTypeWire =
      ZorphyField<URLRequest, Object?>(
        name: 'networkServiceTypeWire',
        jsonKey: 'networkServiceType',
        pointer: URLRequest.networkServiceTypeWirePointer,
        wireName: 'networkServiceType',
        get: _getNetworkServiceTypeWire,
        set: _setNetworkServiceTypeWire,
      );

  static const ZorphyField<URLRequest, double?> timeoutInterval =
      ZorphyField<URLRequest, double?>(
        name: 'timeoutInterval',
        jsonKey: 'timeoutInterval',
        pointer: URLRequest.timeoutIntervalPointer,
        get: _getTimeoutInterval,
        set: _setTimeoutInterval,
      );

  static const ZorphyField<URLRequest, Object?> mainDocumentURLWire =
      ZorphyField<URLRequest, Object?>(
        name: 'mainDocumentURLWire',
        jsonKey: 'mainDocumentURL',
        pointer: URLRequest.mainDocumentURLWirePointer,
        wireName: 'mainDocumentURL',
        get: _getMainDocumentURLWire,
        set: _setMainDocumentURLWire,
      );

  static const ZorphyField<URLRequest, bool?> assumesHTTP3Capable =
      ZorphyField<URLRequest, bool?>(
        name: 'assumesHTTP3Capable',
        jsonKey: 'assumesHTTP3Capable',
        pointer: URLRequest.assumesHTTP3CapablePointer,
        get: _getAssumesHTTP3Capable,
        set: _setAssumesHTTP3Capable,
      );

  static const ZorphyField<URLRequest, Object?> attributionWire =
      ZorphyField<URLRequest, Object?>(
        name: 'attributionWire',
        jsonKey: 'attribution',
        pointer: URLRequest.attributionWirePointer,
        wireName: 'attribution',
        get: _getAttributionWire,
        set: _setAttributionWire,
      );

  static final List<ZorphyField<URLRequest, Object?>> all = List.unmodifiable([
    urlWire.asObject,
    method.asObject,
    headersWire.asObject,
    bodyWire.asObject,
    allowsCellularAccess.asObject,
    allowsConstrainedNetworkAccess.asObject,
    allowsExpensiveNetworkAccess.asObject,
    cachePolicyWire.asObject,
    httpShouldHandleCookies.asObject,
    httpShouldUsePipelining.asObject,
    networkServiceTypeWire.asObject,
    timeoutInterval.asObject,
    mainDocumentURLWire.asObject,
    assumesHTTP3Capable.asObject,
    attributionWire.asObject,
  ]);

  static Object? _getUrlWire(URLRequest root) => root.urlWire;

  static URLRequest _setUrlWire(URLRequest root, Object? value) =>
      root.copyWith(urlWire: value);

  static String? _getMethod(URLRequest root) => root.method;

  static URLRequest _setMethod(URLRequest root, String? value) =>
      root.copyWith(method: value);

  static Object? _getHeadersWire(URLRequest root) => root.headersWire;

  static URLRequest _setHeadersWire(URLRequest root, Object? value) =>
      root.copyWith(headersWire: value);

  static Object? _getBodyWire(URLRequest root) => root.bodyWire;

  static URLRequest _setBodyWire(URLRequest root, Object? value) =>
      root.copyWith(bodyWire: value);

  static bool? _getAllowsCellularAccess(URLRequest root) =>
      root.allowsCellularAccess;

  static URLRequest _setAllowsCellularAccess(URLRequest root, bool? value) =>
      root.copyWith(allowsCellularAccess: value);

  static bool? _getAllowsConstrainedNetworkAccess(URLRequest root) =>
      root.allowsConstrainedNetworkAccess;

  static URLRequest _setAllowsConstrainedNetworkAccess(
    URLRequest root,
    bool? value,
  ) => root.copyWith(allowsConstrainedNetworkAccess: value);

  static bool? _getAllowsExpensiveNetworkAccess(URLRequest root) =>
      root.allowsExpensiveNetworkAccess;

  static URLRequest _setAllowsExpensiveNetworkAccess(
    URLRequest root,
    bool? value,
  ) => root.copyWith(allowsExpensiveNetworkAccess: value);

  static Object? _getCachePolicyWire(URLRequest root) => root.cachePolicyWire;

  static URLRequest _setCachePolicyWire(URLRequest root, Object? value) =>
      root.copyWith(cachePolicyWire: value);

  static bool? _getHttpShouldHandleCookies(URLRequest root) =>
      root.httpShouldHandleCookies;

  static URLRequest _setHttpShouldHandleCookies(URLRequest root, bool? value) =>
      root.copyWith(httpShouldHandleCookies: value);

  static bool? _getHttpShouldUsePipelining(URLRequest root) =>
      root.httpShouldUsePipelining;

  static URLRequest _setHttpShouldUsePipelining(URLRequest root, bool? value) =>
      root.copyWith(httpShouldUsePipelining: value);

  static Object? _getNetworkServiceTypeWire(URLRequest root) =>
      root.networkServiceTypeWire;

  static URLRequest _setNetworkServiceTypeWire(
    URLRequest root,
    Object? value,
  ) => root.copyWith(networkServiceTypeWire: value);

  static double? _getTimeoutInterval(URLRequest root) => root.timeoutInterval;

  static URLRequest _setTimeoutInterval(URLRequest root, double? value) =>
      root.copyWith(timeoutInterval: value);

  static Object? _getMainDocumentURLWire(URLRequest root) =>
      root.mainDocumentURLWire;

  static URLRequest _setMainDocumentURLWire(URLRequest root, Object? value) =>
      root.copyWith(mainDocumentURLWire: value);

  static bool? _getAssumesHTTP3Capable(URLRequest root) =>
      root.assumesHTTP3Capable;

  static URLRequest _setAssumesHTTP3Capable(URLRequest root, bool? value) =>
      root.copyWith(assumesHTTP3Capable: value);

  static Object? _getAttributionWire(URLRequest root) => root.attributionWire;

  static URLRequest _setAttributionWire(URLRequest root, Object? value) =>
      root.copyWith(attributionWire: value);
}
