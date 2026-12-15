// dart format width=80
part of 'fetch_request.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class FetchRequest
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$FetchRequestRich {
  const FetchRequest.fromTrusted({
    this.urlWire,
    this.method,
    this.headersWire,
    this.bodyWire,
    this.mode,
    this.credentialsWire,
    this.cache,
    this.redirect,
    this.referrer,
    this.referrerPolicyWire,
    this.integrity,
    this.keepalive,
    this.actionWire,
  });

  final Object? urlWire;

  final String? method;

  final Object? headersWire;

  final Object? bodyWire;

  final String? mode;

  final Object? credentialsWire;

  final String? cache;

  final String? redirect;

  final String? referrer;

  final Object? referrerPolicyWire;

  final String? integrity;

  final bool? keepalive;

  final Object? actionWire;

  static const FetchRequestLenses lenses = FetchRequestLenses();

  static const String urlWirePointer = '/url';

  static const String methodPointer = '/method';

  static const String headersWirePointer = '/headers';

  static const String bodyWirePointer = '/body';

  static const String modePointer = '/mode';

  static const String credentialsWirePointer = '/credentials';

  static const String cachePointer = '/cache';

  static const String redirectPointer = '/redirect';

  static const String referrerPointer = '/referrer';

  static const String referrerPolicyWirePointer = '/referrerPolicy';

  static const String integrityPointer = '/integrity';

  static const String keepalivePointer = '/keepalive';

  static const String actionWirePointer = '/action';

  FetchRequestCopyWith get copyWith => _FetchRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FetchRequest &&
        this.urlWire == other.urlWire &&
        this.method == other.method &&
        this.headersWire == other.headersWire &&
        this.bodyWire == other.bodyWire &&
        this.mode == other.mode &&
        this.credentialsWire == other.credentialsWire &&
        this.cache == other.cache &&
        this.redirect == other.redirect &&
        this.referrer == other.referrer &&
        this.referrerPolicyWire == other.referrerPolicyWire &&
        this.integrity == other.integrity &&
        this.keepalive == other.keepalive &&
        this.actionWire == other.actionWire;
  }

  @override
  int get hashCode => Object.hashAll([
    urlWire,
    method,
    headersWire,
    bodyWire,
    mode,
    credentialsWire,
    cache,
    redirect,
    referrer,
    referrerPolicyWire,
    integrity,
    keepalive,
    actionWire,
  ]);

  @override
  String toString() =>
      'FetchRequest(urlWire: ${urlWire}, method: ${method}, headersWire: ${headersWire}, bodyWire: ${bodyWire}, mode: ${mode}, credentialsWire: ${credentialsWire}, cache: ${cache}, redirect: ${redirect}, referrer: ${referrer}, referrerPolicyWire: ${referrerPolicyWire}, integrity: ${integrity}, keepalive: ${keepalive}, actionWire: ${actionWire})';

  WebUri? get url => _urlFromJson(urlWire);

  Map<String, dynamic>? get headers => _headersFromJson(headersWire);

  dynamic get body => bodyWire;

  FetchRequestCredential? get credentials =>
      _credentialsFromJson(credentialsWire);

  ReferrerPolicy? get referrerPolicy =>
      _referrerPolicyFromJson(referrerPolicyWire);

  FetchRequestAction? get action => actionWire == null
      ? FetchRequestAction.PROCEED
      : _actionFromJson(actionWire);

  static ZorphyBoundaryResult<FetchRequest> fromWire(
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
      return BoundaryErr<FetchRequest>(
        targetType: 'FetchRequest',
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
          'mode',
          'credentials',
          'cache',
          'redirect',
          'referrer',
          'referrerPolicy',
          'integrity',
          'keepalive',
          'action',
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
    final Object? raw_mode = rawMap['mode'];
    String? _mode;
    if (raw_mode != null) {
      _mode = _boundaryAs<String>(raw_mode, modePointer, violations);
    }
    final Object? raw_credentialsWire = rawMap['credentials'];
    Object? _credentialsWire;
    if (raw_credentialsWire != null) {
      _credentialsWire = _boundaryAs<Object>(
        raw_credentialsWire,
        credentialsWirePointer,
        violations,
      );
    }
    final Object? raw_cache = rawMap['cache'];
    String? _cache;
    if (raw_cache != null) {
      _cache = _boundaryAs<String>(raw_cache, cachePointer, violations);
    }
    final Object? raw_redirect = rawMap['redirect'];
    String? _redirect;
    if (raw_redirect != null) {
      _redirect = _boundaryAs<String>(
        raw_redirect,
        redirectPointer,
        violations,
      );
    }
    final Object? raw_referrer = rawMap['referrer'];
    String? _referrer;
    if (raw_referrer != null) {
      _referrer = _boundaryAs<String>(
        raw_referrer,
        referrerPointer,
        violations,
      );
    }
    final Object? raw_referrerPolicyWire = rawMap['referrerPolicy'];
    Object? _referrerPolicyWire;
    if (raw_referrerPolicyWire != null) {
      _referrerPolicyWire = _boundaryAs<Object>(
        raw_referrerPolicyWire,
        referrerPolicyWirePointer,
        violations,
      );
    }
    final Object? raw_integrity = rawMap['integrity'];
    String? _integrity;
    if (raw_integrity != null) {
      _integrity = _boundaryAs<String>(
        raw_integrity,
        integrityPointer,
        violations,
      );
    }
    final Object? raw_keepalive = rawMap['keepalive'];
    bool? _keepalive;
    if (raw_keepalive != null) {
      _keepalive = _boundaryAs<bool>(
        raw_keepalive,
        keepalivePointer,
        violations,
      );
    }
    final Object? raw_actionWire = rawMap['action'];
    Object? _actionWire;
    if (raw_actionWire != null) {
      _actionWire = _boundaryAs<Object>(
        raw_actionWire,
        actionWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<FetchRequest>(
        targetType: 'FetchRequest',
        violations: violations,
      );
    }
    return BoundaryOk<FetchRequest>(
      FetchRequest.fromTrusted(
        urlWire: _urlWire,
        method: _method,
        headersWire: _headersWire,
        bodyWire: _bodyWire,
        mode: _mode,
        credentialsWire: _credentialsWire,
        cache: _cache,
        redirect: _redirect,
        referrer: _referrer,
        referrerPolicyWire: _referrerPolicyWire,
        integrity: _integrity,
        keepalive: _keepalive,
        actionWire: _actionWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding FetchRequest',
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
    final _mode = this.mode;
    if (_mode != null) {
      map['mode'] = _mode;
    }
    final _credentialsWire = this.credentialsWire;
    if (_credentialsWire != null) {
      map['credentials'] = _credentialsWire;
    }
    final _cache = this.cache;
    if (_cache != null) {
      map['cache'] = _cache;
    }
    final _redirect = this.redirect;
    if (_redirect != null) {
      map['redirect'] = _redirect;
    }
    final _referrer = this.referrer;
    if (_referrer != null) {
      map['referrer'] = _referrer;
    }
    final _referrerPolicyWire = this.referrerPolicyWire;
    if (_referrerPolicyWire != null) {
      map['referrerPolicy'] = _referrerPolicyWire;
    }
    final _integrity = this.integrity;
    if (_integrity != null) {
      map['integrity'] = _integrity;
    }
    final _keepalive = this.keepalive;
    if (_keepalive != null) {
      map['keepalive'] = _keepalive;
    }
    final _actionWire = this.actionWire;
    if (_actionWire != null) {
      map['action'] = _actionWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<FetchRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return FetchRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [FetchRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<FetchRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlWirePointer => ZorphyLens<FetchRequest, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      methodPointer => ZorphyLens<FetchRequest, Object?>(
        path: methodPointer,
        get: (root) => root.method,
        set: (root, value) => root.copyWith(method: value as String?),
      ),
      headersWirePointer => ZorphyLens<FetchRequest, Object?>(
        path: headersWirePointer,
        get: (root) => root.headersWire,
        set: (root, value) => root.copyWith(headersWire: value as Object?),
      ),
      bodyWirePointer => ZorphyLens<FetchRequest, Object?>(
        path: bodyWirePointer,
        get: (root) => root.bodyWire,
        set: (root, value) => root.copyWith(bodyWire: value as Object?),
      ),
      modePointer => ZorphyLens<FetchRequest, Object?>(
        path: modePointer,
        get: (root) => root.mode,
        set: (root, value) => root.copyWith(mode: value as String?),
      ),
      credentialsWirePointer => ZorphyLens<FetchRequest, Object?>(
        path: credentialsWirePointer,
        get: (root) => root.credentialsWire,
        set: (root, value) => root.copyWith(credentialsWire: value as Object?),
      ),
      cachePointer => ZorphyLens<FetchRequest, Object?>(
        path: cachePointer,
        get: (root) => root.cache,
        set: (root, value) => root.copyWith(cache: value as String?),
      ),
      redirectPointer => ZorphyLens<FetchRequest, Object?>(
        path: redirectPointer,
        get: (root) => root.redirect,
        set: (root, value) => root.copyWith(redirect: value as String?),
      ),
      referrerPointer => ZorphyLens<FetchRequest, Object?>(
        path: referrerPointer,
        get: (root) => root.referrer,
        set: (root, value) => root.copyWith(referrer: value as String?),
      ),
      referrerPolicyWirePointer => ZorphyLens<FetchRequest, Object?>(
        path: referrerPolicyWirePointer,
        get: (root) => root.referrerPolicyWire,
        set: (root, value) =>
            root.copyWith(referrerPolicyWire: value as Object?),
      ),
      integrityPointer => ZorphyLens<FetchRequest, Object?>(
        path: integrityPointer,
        get: (root) => root.integrity,
        set: (root, value) => root.copyWith(integrity: value as String?),
      ),
      keepalivePointer => ZorphyLens<FetchRequest, Object?>(
        path: keepalivePointer,
        get: (root) => root.keepalive,
        set: (root, value) => root.copyWith(keepalive: value as bool?),
      ),
      actionWirePointer => ZorphyLens<FetchRequest, Object?>(
        path: actionWirePointer,
        get: (root) => root.actionWire,
        set: (root, value) => root.copyWith(actionWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class FetchRequestCopyWith {
  FetchRequest call({
    Object? urlWire,
    String? method,
    Object? headersWire,
    Object? bodyWire,
    String? mode,
    Object? credentialsWire,
    String? cache,
    String? redirect,
    String? referrer,
    Object? referrerPolicyWire,
    String? integrity,
    bool? keepalive,
    Object? actionWire,
  });
}

final class _FetchRequestCopyWith implements FetchRequestCopyWith {
  const _FetchRequestCopyWith(this._value);

  final FetchRequest _value;

  @override
  FetchRequest call({
    Object? urlWire = _sentinel,
    Object? method = _sentinel,
    Object? headersWire = _sentinel,
    Object? bodyWire = _sentinel,
    Object? mode = _sentinel,
    Object? credentialsWire = _sentinel,
    Object? cache = _sentinel,
    Object? redirect = _sentinel,
    Object? referrer = _sentinel,
    Object? referrerPolicyWire = _sentinel,
    Object? integrity = _sentinel,
    Object? keepalive = _sentinel,
    Object? actionWire = _sentinel,
  }) {
    _value;
    return FetchRequest.fromTrusted(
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
      mode: _zorphyCopyWithIdentical(mode, _sentinel)
          ? _value.mode
          : mode as String?,
      credentialsWire: _zorphyCopyWithIdentical(credentialsWire, _sentinel)
          ? _value.credentialsWire
          : credentialsWire as Object?,
      cache: _zorphyCopyWithIdentical(cache, _sentinel)
          ? _value.cache
          : cache as String?,
      redirect: _zorphyCopyWithIdentical(redirect, _sentinel)
          ? _value.redirect
          : redirect as String?,
      referrer: _zorphyCopyWithIdentical(referrer, _sentinel)
          ? _value.referrer
          : referrer as String?,
      referrerPolicyWire:
          _zorphyCopyWithIdentical(referrerPolicyWire, _sentinel)
          ? _value.referrerPolicyWire
          : referrerPolicyWire as Object?,
      integrity: _zorphyCopyWithIdentical(integrity, _sentinel)
          ? _value.integrity
          : integrity as String?,
      keepalive: _zorphyCopyWithIdentical(keepalive, _sentinel)
          ? _value.keepalive
          : keepalive as bool?,
      actionWire: _zorphyCopyWithIdentical(actionWire, _sentinel)
          ? _value.actionWire
          : actionWire as Object?,
    );
  }
}

class FetchRequestMockData {
  FetchRequestMockData._();

  static FetchRequest single({int seed = 0, int depth = 0}) {
    return FetchRequest.fromTrusted(
      method: 'method-${seed}',
      mode: 'mode-${seed}',
      cache: 'cache-${seed}',
      redirect: 'redirect-${seed}',
      referrer: 'referrer-${seed}',
      integrity: 'integrity-${seed}',
      keepalive: seed.isEven,
    );
  }

  static FetchRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<FetchRequest> list({int count = 10}) {
    return List<FetchRequest>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [FetchRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `FetchRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class FetchRequestLenses {
  const FetchRequestLenses();

  ZorphyLens<FetchRequest, Object?> get urlWire =>
      const ZorphyLens<FetchRequest, Object?>(
        path: FetchRequest.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(FetchRequest root) => root.urlWire;

  static FetchRequest _setUrlWire(FetchRequest root, Object? value) =>
      root.copyWith(urlWire: value);

  ZorphyLens<FetchRequest, String?> get method =>
      const ZorphyLens<FetchRequest, String?>(
        path: FetchRequest.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static String? _getMethod(FetchRequest root) => root.method;

  static FetchRequest _setMethod(FetchRequest root, String? value) =>
      root.copyWith(method: value);

  ZorphyLens<FetchRequest, Object?> get headersWire =>
      const ZorphyLens<FetchRequest, Object?>(
        path: FetchRequest.headersWirePointer,
        get: _getHeadersWire,
        set: _setHeadersWire,
      );

  static Object? _getHeadersWire(FetchRequest root) => root.headersWire;

  static FetchRequest _setHeadersWire(FetchRequest root, Object? value) =>
      root.copyWith(headersWire: value);

  ZorphyLens<FetchRequest, Object?> get bodyWire =>
      const ZorphyLens<FetchRequest, Object?>(
        path: FetchRequest.bodyWirePointer,
        get: _getBodyWire,
        set: _setBodyWire,
      );

  static Object? _getBodyWire(FetchRequest root) => root.bodyWire;

  static FetchRequest _setBodyWire(FetchRequest root, Object? value) =>
      root.copyWith(bodyWire: value);

  ZorphyLens<FetchRequest, String?> get mode =>
      const ZorphyLens<FetchRequest, String?>(
        path: FetchRequest.modePointer,
        get: _getMode,
        set: _setMode,
      );

  static String? _getMode(FetchRequest root) => root.mode;

  static FetchRequest _setMode(FetchRequest root, String? value) =>
      root.copyWith(mode: value);

  ZorphyLens<FetchRequest, Object?> get credentialsWire =>
      const ZorphyLens<FetchRequest, Object?>(
        path: FetchRequest.credentialsWirePointer,
        get: _getCredentialsWire,
        set: _setCredentialsWire,
      );

  static Object? _getCredentialsWire(FetchRequest root) => root.credentialsWire;

  static FetchRequest _setCredentialsWire(FetchRequest root, Object? value) =>
      root.copyWith(credentialsWire: value);

  ZorphyLens<FetchRequest, String?> get cache =>
      const ZorphyLens<FetchRequest, String?>(
        path: FetchRequest.cachePointer,
        get: _getCache,
        set: _setCache,
      );

  static String? _getCache(FetchRequest root) => root.cache;

  static FetchRequest _setCache(FetchRequest root, String? value) =>
      root.copyWith(cache: value);

  ZorphyLens<FetchRequest, String?> get redirect =>
      const ZorphyLens<FetchRequest, String?>(
        path: FetchRequest.redirectPointer,
        get: _getRedirect,
        set: _setRedirect,
      );

  static String? _getRedirect(FetchRequest root) => root.redirect;

  static FetchRequest _setRedirect(FetchRequest root, String? value) =>
      root.copyWith(redirect: value);

  ZorphyLens<FetchRequest, String?> get referrer =>
      const ZorphyLens<FetchRequest, String?>(
        path: FetchRequest.referrerPointer,
        get: _getReferrer,
        set: _setReferrer,
      );

  static String? _getReferrer(FetchRequest root) => root.referrer;

  static FetchRequest _setReferrer(FetchRequest root, String? value) =>
      root.copyWith(referrer: value);

  ZorphyLens<FetchRequest, Object?> get referrerPolicyWire =>
      const ZorphyLens<FetchRequest, Object?>(
        path: FetchRequest.referrerPolicyWirePointer,
        get: _getReferrerPolicyWire,
        set: _setReferrerPolicyWire,
      );

  static Object? _getReferrerPolicyWire(FetchRequest root) =>
      root.referrerPolicyWire;

  static FetchRequest _setReferrerPolicyWire(
    FetchRequest root,
    Object? value,
  ) => root.copyWith(referrerPolicyWire: value);

  ZorphyLens<FetchRequest, String?> get integrity =>
      const ZorphyLens<FetchRequest, String?>(
        path: FetchRequest.integrityPointer,
        get: _getIntegrity,
        set: _setIntegrity,
      );

  static String? _getIntegrity(FetchRequest root) => root.integrity;

  static FetchRequest _setIntegrity(FetchRequest root, String? value) =>
      root.copyWith(integrity: value);

  ZorphyLens<FetchRequest, bool?> get keepalive =>
      const ZorphyLens<FetchRequest, bool?>(
        path: FetchRequest.keepalivePointer,
        get: _getKeepalive,
        set: _setKeepalive,
      );

  static bool? _getKeepalive(FetchRequest root) => root.keepalive;

  static FetchRequest _setKeepalive(FetchRequest root, bool? value) =>
      root.copyWith(keepalive: value);

  ZorphyLens<FetchRequest, Object?> get actionWire =>
      const ZorphyLens<FetchRequest, Object?>(
        path: FetchRequest.actionWirePointer,
        get: _getActionWire,
        set: _setActionWire,
      );

  static Object? _getActionWire(FetchRequest root) => root.actionWire;

  static FetchRequest _setActionWire(FetchRequest root, Object? value) =>
      root.copyWith(actionWire: value);
}

/// Typed field descriptors over [FetchRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `FetchRequestFields.all`.
abstract final class FetchRequestFields {
  static const ZorphyField<FetchRequest, Object?> urlWire =
      ZorphyField<FetchRequest, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: FetchRequest.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<FetchRequest, String?> method =
      ZorphyField<FetchRequest, String?>(
        name: 'method',
        jsonKey: 'method',
        pointer: FetchRequest.methodPointer,
        get: _getMethod,
        set: _setMethod,
      );

  static const ZorphyField<FetchRequest, Object?> headersWire =
      ZorphyField<FetchRequest, Object?>(
        name: 'headersWire',
        jsonKey: 'headers',
        pointer: FetchRequest.headersWirePointer,
        wireName: 'headers',
        get: _getHeadersWire,
        set: _setHeadersWire,
      );

  static const ZorphyField<FetchRequest, Object?> bodyWire =
      ZorphyField<FetchRequest, Object?>(
        name: 'bodyWire',
        jsonKey: 'body',
        pointer: FetchRequest.bodyWirePointer,
        wireName: 'body',
        get: _getBodyWire,
        set: _setBodyWire,
      );

  static const ZorphyField<FetchRequest, String?> mode =
      ZorphyField<FetchRequest, String?>(
        name: 'mode',
        jsonKey: 'mode',
        pointer: FetchRequest.modePointer,
        get: _getMode,
        set: _setMode,
      );

  static const ZorphyField<FetchRequest, Object?> credentialsWire =
      ZorphyField<FetchRequest, Object?>(
        name: 'credentialsWire',
        jsonKey: 'credentials',
        pointer: FetchRequest.credentialsWirePointer,
        wireName: 'credentials',
        get: _getCredentialsWire,
        set: _setCredentialsWire,
      );

  static const ZorphyField<FetchRequest, String?> cache =
      ZorphyField<FetchRequest, String?>(
        name: 'cache',
        jsonKey: 'cache',
        pointer: FetchRequest.cachePointer,
        get: _getCache,
        set: _setCache,
      );

  static const ZorphyField<FetchRequest, String?> redirect =
      ZorphyField<FetchRequest, String?>(
        name: 'redirect',
        jsonKey: 'redirect',
        pointer: FetchRequest.redirectPointer,
        get: _getRedirect,
        set: _setRedirect,
      );

  static const ZorphyField<FetchRequest, String?> referrer =
      ZorphyField<FetchRequest, String?>(
        name: 'referrer',
        jsonKey: 'referrer',
        pointer: FetchRequest.referrerPointer,
        get: _getReferrer,
        set: _setReferrer,
      );

  static const ZorphyField<FetchRequest, Object?> referrerPolicyWire =
      ZorphyField<FetchRequest, Object?>(
        name: 'referrerPolicyWire',
        jsonKey: 'referrerPolicy',
        pointer: FetchRequest.referrerPolicyWirePointer,
        wireName: 'referrerPolicy',
        get: _getReferrerPolicyWire,
        set: _setReferrerPolicyWire,
      );

  static const ZorphyField<FetchRequest, String?> integrity =
      ZorphyField<FetchRequest, String?>(
        name: 'integrity',
        jsonKey: 'integrity',
        pointer: FetchRequest.integrityPointer,
        get: _getIntegrity,
        set: _setIntegrity,
      );

  static const ZorphyField<FetchRequest, bool?> keepalive =
      ZorphyField<FetchRequest, bool?>(
        name: 'keepalive',
        jsonKey: 'keepalive',
        pointer: FetchRequest.keepalivePointer,
        get: _getKeepalive,
        set: _setKeepalive,
      );

  static const ZorphyField<FetchRequest, Object?> actionWire =
      ZorphyField<FetchRequest, Object?>(
        name: 'actionWire',
        jsonKey: 'action',
        pointer: FetchRequest.actionWirePointer,
        wireName: 'action',
        get: _getActionWire,
        set: _setActionWire,
      );

  static final List<ZorphyField<FetchRequest, Object?>> all = List.unmodifiable(
    [
      urlWire.asObject,
      method.asObject,
      headersWire.asObject,
      bodyWire.asObject,
      mode.asObject,
      credentialsWire.asObject,
      cache.asObject,
      redirect.asObject,
      referrer.asObject,
      referrerPolicyWire.asObject,
      integrity.asObject,
      keepalive.asObject,
      actionWire.asObject,
    ],
  );

  static Object? _getUrlWire(FetchRequest root) => root.urlWire;

  static FetchRequest _setUrlWire(FetchRequest root, Object? value) =>
      root.copyWith(urlWire: value);

  static String? _getMethod(FetchRequest root) => root.method;

  static FetchRequest _setMethod(FetchRequest root, String? value) =>
      root.copyWith(method: value);

  static Object? _getHeadersWire(FetchRequest root) => root.headersWire;

  static FetchRequest _setHeadersWire(FetchRequest root, Object? value) =>
      root.copyWith(headersWire: value);

  static Object? _getBodyWire(FetchRequest root) => root.bodyWire;

  static FetchRequest _setBodyWire(FetchRequest root, Object? value) =>
      root.copyWith(bodyWire: value);

  static String? _getMode(FetchRequest root) => root.mode;

  static FetchRequest _setMode(FetchRequest root, String? value) =>
      root.copyWith(mode: value);

  static Object? _getCredentialsWire(FetchRequest root) => root.credentialsWire;

  static FetchRequest _setCredentialsWire(FetchRequest root, Object? value) =>
      root.copyWith(credentialsWire: value);

  static String? _getCache(FetchRequest root) => root.cache;

  static FetchRequest _setCache(FetchRequest root, String? value) =>
      root.copyWith(cache: value);

  static String? _getRedirect(FetchRequest root) => root.redirect;

  static FetchRequest _setRedirect(FetchRequest root, String? value) =>
      root.copyWith(redirect: value);

  static String? _getReferrer(FetchRequest root) => root.referrer;

  static FetchRequest _setReferrer(FetchRequest root, String? value) =>
      root.copyWith(referrer: value);

  static Object? _getReferrerPolicyWire(FetchRequest root) =>
      root.referrerPolicyWire;

  static FetchRequest _setReferrerPolicyWire(
    FetchRequest root,
    Object? value,
  ) => root.copyWith(referrerPolicyWire: value);

  static String? _getIntegrity(FetchRequest root) => root.integrity;

  static FetchRequest _setIntegrity(FetchRequest root, String? value) =>
      root.copyWith(integrity: value);

  static bool? _getKeepalive(FetchRequest root) => root.keepalive;

  static FetchRequest _setKeepalive(FetchRequest root, bool? value) =>
      root.copyWith(keepalive: value);

  static Object? _getActionWire(FetchRequest root) => root.actionWire;

  static FetchRequest _setActionWire(FetchRequest root, Object? value) =>
      root.copyWith(actionWire: value);
}
