// dart format width=80
part of 'url_protection_space.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class URLProtectionSpace
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$URLProtectionSpaceRich {
  const URLProtectionSpace.fromTrusted({
    required this.host,
    this.protocol,
    this.realm,
    this.port,
    this.sslCertificateWire,
    this.sslErrorWire,
    this.authenticationMethodWire,
    this.distinguishedNamesWire,
    this.proxyTypeWire,
    this.receivesCredentialSecurely,
  });

  final String host;

  final String? protocol;

  final String? realm;

  final int? port;

  final Object? sslCertificateWire;

  final Object? sslErrorWire;

  final Object? authenticationMethodWire;

  final Object? distinguishedNamesWire;

  final Object? proxyTypeWire;

  final bool? receivesCredentialSecurely;

  static const URLProtectionSpaceLenses lenses = URLProtectionSpaceLenses();

  static const String hostPointer = '/host';

  static const String protocolPointer = '/protocol';

  static const String realmPointer = '/realm';

  static const String portPointer = '/port';

  static const String sslCertificateWirePointer = '/sslCertificate';

  static const String sslErrorWirePointer = '/sslError';

  static const String authenticationMethodWirePointer = '/authenticationMethod';

  static const String distinguishedNamesWirePointer = '/distinguishedNames';

  static const String proxyTypeWirePointer = '/proxyType';

  static const String receivesCredentialSecurelyPointer =
      '/receivesCredentialSecurely';

  URLProtectionSpaceCopyWith get copyWith => _URLProtectionSpaceCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is URLProtectionSpace &&
        this.host == other.host &&
        this.protocol == other.protocol &&
        this.realm == other.realm &&
        this.port == other.port &&
        this.sslCertificateWire == other.sslCertificateWire &&
        this.sslErrorWire == other.sslErrorWire &&
        this.authenticationMethodWire == other.authenticationMethodWire &&
        this.distinguishedNamesWire == other.distinguishedNamesWire &&
        this.proxyTypeWire == other.proxyTypeWire &&
        this.receivesCredentialSecurely == other.receivesCredentialSecurely;
  }

  @override
  int get hashCode => Object.hashAll([
    host,
    protocol,
    realm,
    port,
    sslCertificateWire,
    sslErrorWire,
    authenticationMethodWire,
    distinguishedNamesWire,
    proxyTypeWire,
    receivesCredentialSecurely,
  ]);

  @override
  String toString() =>
      'URLProtectionSpace(host: ${host}, protocol: ${protocol}, realm: ${realm}, port: ${port}, sslCertificateWire: ${sslCertificateWire}, sslErrorWire: ${sslErrorWire}, authenticationMethodWire: ${authenticationMethodWire}, distinguishedNamesWire: ${distinguishedNamesWire}, proxyTypeWire: ${proxyTypeWire}, receivesCredentialSecurely: ${receivesCredentialSecurely})';

  SslCertificate? get sslCertificate =>
      _sslCertificateFromJson(sslCertificateWire);

  SslError? get sslError => _sslErrorFromJson(sslErrorWire);

  URLProtectionSpaceAuthenticationMethod? get authenticationMethod =>
      _authenticationMethodFromJson(authenticationMethodWire);

  List<X509Certificate>? get distinguishedNames =>
      _distinguishedNamesFromJson(distinguishedNamesWire);

  URLProtectionSpaceProxyType? get proxyType =>
      _proxyTypeFromJson(proxyTypeWire);

  static ZorphyBoundaryResult<URLProtectionSpace> fromWire(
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
      return BoundaryErr<URLProtectionSpace>(
        targetType: 'URLProtectionSpace',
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
          'host',
          'protocol',
          'realm',
          'port',
          'sslCertificate',
          'sslError',
          'authenticationMethod',
          'distinguishedNames',
          'proxyType',
          'receivesCredentialSecurely',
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
    final Object? raw_host = rawMap['host'];
    final String? _host = _boundaryAs<String>(
      raw_host,
      hostPointer,
      violations,
    );
    final Object? raw_protocol = rawMap['protocol'];
    String? _protocol;
    if (raw_protocol != null) {
      _protocol = _boundaryAs<String>(
        raw_protocol,
        protocolPointer,
        violations,
      );
    }
    final Object? raw_realm = rawMap['realm'];
    String? _realm;
    if (raw_realm != null) {
      _realm = _boundaryAs<String>(raw_realm, realmPointer, violations);
    }
    final Object? raw_port = rawMap['port'];
    int? _port;
    if (raw_port != null) {
      _port = _boundaryAs<int>(raw_port, portPointer, violations);
    }
    final Object? raw_sslCertificateWire = rawMap['sslCertificate'];
    Object? _sslCertificateWire;
    if (raw_sslCertificateWire != null) {
      _sslCertificateWire = _boundaryAs<Object>(
        raw_sslCertificateWire,
        sslCertificateWirePointer,
        violations,
      );
    }
    final Object? raw_sslErrorWire = rawMap['sslError'];
    Object? _sslErrorWire;
    if (raw_sslErrorWire != null) {
      _sslErrorWire = _boundaryAs<Object>(
        raw_sslErrorWire,
        sslErrorWirePointer,
        violations,
      );
    }
    final Object? raw_authenticationMethodWire = rawMap['authenticationMethod'];
    Object? _authenticationMethodWire;
    if (raw_authenticationMethodWire != null) {
      _authenticationMethodWire = _boundaryAs<Object>(
        raw_authenticationMethodWire,
        authenticationMethodWirePointer,
        violations,
      );
    }
    final Object? raw_distinguishedNamesWire = rawMap['distinguishedNames'];
    Object? _distinguishedNamesWire;
    if (raw_distinguishedNamesWire != null) {
      _distinguishedNamesWire = _boundaryAs<Object>(
        raw_distinguishedNamesWire,
        distinguishedNamesWirePointer,
        violations,
      );
    }
    final Object? raw_proxyTypeWire = rawMap['proxyType'];
    Object? _proxyTypeWire;
    if (raw_proxyTypeWire != null) {
      _proxyTypeWire = _boundaryAs<Object>(
        raw_proxyTypeWire,
        proxyTypeWirePointer,
        violations,
      );
    }
    final Object? raw_receivesCredentialSecurely =
        rawMap['receivesCredentialSecurely'];
    bool? _receivesCredentialSecurely;
    if (raw_receivesCredentialSecurely != null) {
      _receivesCredentialSecurely = _boundaryAs<bool>(
        raw_receivesCredentialSecurely,
        receivesCredentialSecurelyPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<URLProtectionSpace>(
        targetType: 'URLProtectionSpace',
        violations: violations,
      );
    }
    return BoundaryOk<URLProtectionSpace>(
      URLProtectionSpace.fromTrusted(
        host: _host!,
        protocol: _protocol,
        realm: _realm,
        port: _port,
        sslCertificateWire: _sslCertificateWire,
        sslErrorWire: _sslErrorWire,
        authenticationMethodWire: _authenticationMethodWire,
        distinguishedNamesWire: _distinguishedNamesWire,
        proxyTypeWire: _proxyTypeWire,
        receivesCredentialSecurely: _receivesCredentialSecurely,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding URLProtectionSpace',
      );
    }
    final map = <String, Object?>{};
    map['host'] = this.host;
    final _protocol = this.protocol;
    if (_protocol != null) {
      map['protocol'] = _protocol;
    }
    final _realm = this.realm;
    if (_realm != null) {
      map['realm'] = _realm;
    }
    final _port = this.port;
    if (_port != null) {
      map['port'] = _port;
    }
    final _sslCertificateWire = this.sslCertificateWire;
    if (_sslCertificateWire != null) {
      map['sslCertificate'] = _sslCertificateWire;
    }
    final _sslErrorWire = this.sslErrorWire;
    if (_sslErrorWire != null) {
      map['sslError'] = _sslErrorWire;
    }
    final _authenticationMethodWire = this.authenticationMethodWire;
    if (_authenticationMethodWire != null) {
      map['authenticationMethod'] = _authenticationMethodWire;
    }
    final _distinguishedNamesWire = this.distinguishedNamesWire;
    if (_distinguishedNamesWire != null) {
      map['distinguishedNames'] = _distinguishedNamesWire;
    }
    final _proxyTypeWire = this.proxyTypeWire;
    if (_proxyTypeWire != null) {
      map['proxyType'] = _proxyTypeWire;
    }
    final _receivesCredentialSecurely = this.receivesCredentialSecurely;
    if (_receivesCredentialSecurely != null) {
      map['receivesCredentialSecurely'] = _receivesCredentialSecurely;
    }
    return map;
  }

  static ZorphyBoundaryResult<URLProtectionSpace> fromJson(
    Map<String, dynamic> json,
  ) {
    return URLProtectionSpace.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [URLProtectionSpace].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<URLProtectionSpace, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      hostPointer => ZorphyLens<URLProtectionSpace, Object?>(
        path: hostPointer,
        get: (root) => root.host,
        set: (root, value) => root.copyWith(host: value as String),
      ),
      protocolPointer => ZorphyLens<URLProtectionSpace, Object?>(
        path: protocolPointer,
        get: (root) => root.protocol,
        set: (root, value) => root.copyWith(protocol: value as String?),
      ),
      realmPointer => ZorphyLens<URLProtectionSpace, Object?>(
        path: realmPointer,
        get: (root) => root.realm,
        set: (root, value) => root.copyWith(realm: value as String?),
      ),
      portPointer => ZorphyLens<URLProtectionSpace, Object?>(
        path: portPointer,
        get: (root) => root.port,
        set: (root, value) => root.copyWith(port: value as int?),
      ),
      sslCertificateWirePointer => ZorphyLens<URLProtectionSpace, Object?>(
        path: sslCertificateWirePointer,
        get: (root) => root.sslCertificateWire,
        set: (root, value) =>
            root.copyWith(sslCertificateWire: value as Object?),
      ),
      sslErrorWirePointer => ZorphyLens<URLProtectionSpace, Object?>(
        path: sslErrorWirePointer,
        get: (root) => root.sslErrorWire,
        set: (root, value) => root.copyWith(sslErrorWire: value as Object?),
      ),
      authenticationMethodWirePointer =>
        ZorphyLens<URLProtectionSpace, Object?>(
          path: authenticationMethodWirePointer,
          get: (root) => root.authenticationMethodWire,
          set: (root, value) =>
              root.copyWith(authenticationMethodWire: value as Object?),
        ),
      distinguishedNamesWirePointer => ZorphyLens<URLProtectionSpace, Object?>(
        path: distinguishedNamesWirePointer,
        get: (root) => root.distinguishedNamesWire,
        set: (root, value) =>
            root.copyWith(distinguishedNamesWire: value as Object?),
      ),
      proxyTypeWirePointer => ZorphyLens<URLProtectionSpace, Object?>(
        path: proxyTypeWirePointer,
        get: (root) => root.proxyTypeWire,
        set: (root, value) => root.copyWith(proxyTypeWire: value as Object?),
      ),
      receivesCredentialSecurelyPointer =>
        ZorphyLens<URLProtectionSpace, Object?>(
          path: receivesCredentialSecurelyPointer,
          get: (root) => root.receivesCredentialSecurely,
          set: (root, value) =>
              root.copyWith(receivesCredentialSecurely: value as bool?),
        ),
      _ => null,
    };
  }
}

abstract interface class URLProtectionSpaceCopyWith {
  URLProtectionSpace call({
    String? host,
    String? protocol,
    String? realm,
    int? port,
    Object? sslCertificateWire,
    Object? sslErrorWire,
    Object? authenticationMethodWire,
    Object? distinguishedNamesWire,
    Object? proxyTypeWire,
    bool? receivesCredentialSecurely,
  });
}

final class _URLProtectionSpaceCopyWith implements URLProtectionSpaceCopyWith {
  const _URLProtectionSpaceCopyWith(this._value);

  final URLProtectionSpace _value;

  @override
  URLProtectionSpace call({
    Object? host,
    Object? protocol = _sentinel,
    Object? realm = _sentinel,
    Object? port = _sentinel,
    Object? sslCertificateWire = _sentinel,
    Object? sslErrorWire = _sentinel,
    Object? authenticationMethodWire = _sentinel,
    Object? distinguishedNamesWire = _sentinel,
    Object? proxyTypeWire = _sentinel,
    Object? receivesCredentialSecurely = _sentinel,
  }) {
    _value;
    return URLProtectionSpace.fromTrusted(
      host: host == null ? _value.host : host as String,
      protocol: _zorphyCopyWithIdentical(protocol, _sentinel)
          ? _value.protocol
          : protocol as String?,
      realm: _zorphyCopyWithIdentical(realm, _sentinel)
          ? _value.realm
          : realm as String?,
      port: _zorphyCopyWithIdentical(port, _sentinel)
          ? _value.port
          : port as int?,
      sslCertificateWire:
          _zorphyCopyWithIdentical(sslCertificateWire, _sentinel)
          ? _value.sslCertificateWire
          : sslCertificateWire as Object?,
      sslErrorWire: _zorphyCopyWithIdentical(sslErrorWire, _sentinel)
          ? _value.sslErrorWire
          : sslErrorWire as Object?,
      authenticationMethodWire:
          _zorphyCopyWithIdentical(authenticationMethodWire, _sentinel)
          ? _value.authenticationMethodWire
          : authenticationMethodWire as Object?,
      distinguishedNamesWire:
          _zorphyCopyWithIdentical(distinguishedNamesWire, _sentinel)
          ? _value.distinguishedNamesWire
          : distinguishedNamesWire as Object?,
      proxyTypeWire: _zorphyCopyWithIdentical(proxyTypeWire, _sentinel)
          ? _value.proxyTypeWire
          : proxyTypeWire as Object?,
      receivesCredentialSecurely:
          _zorphyCopyWithIdentical(receivesCredentialSecurely, _sentinel)
          ? _value.receivesCredentialSecurely
          : receivesCredentialSecurely as bool?,
    );
  }
}

class URLProtectionSpaceMockData {
  URLProtectionSpaceMockData._();

  static URLProtectionSpace single({int seed = 0, int depth = 0}) {
    return URLProtectionSpace.fromTrusted(
      host: 'host-${seed}',
      protocol: 'protocol-${seed}',
      realm: 'realm-${seed}',
      port: seed % 97 + 913,
      receivesCredentialSecurely: (seed + 907) % 2 == 0,
    );
  }

  static URLProtectionSpace? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<URLProtectionSpace> list({int count = 10}) {
    return List<URLProtectionSpace>.generate(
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

/// Typed lenses over [URLProtectionSpace] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `URLProtectionSpace.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class URLProtectionSpaceLenses {
  const URLProtectionSpaceLenses();

  ZorphyLens<URLProtectionSpace, String> get host =>
      const ZorphyLens<URLProtectionSpace, String>(
        path: URLProtectionSpace.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static String _getHost(URLProtectionSpace root) => root.host;

  static URLProtectionSpace _setHost(URLProtectionSpace root, String value) =>
      root.copyWith(host: value);

  ZorphyLens<URLProtectionSpace, String?> get protocol =>
      const ZorphyLens<URLProtectionSpace, String?>(
        path: URLProtectionSpace.protocolPointer,
        get: _getProtocol,
        set: _setProtocol,
      );

  static String? _getProtocol(URLProtectionSpace root) => root.protocol;

  static URLProtectionSpace _setProtocol(
    URLProtectionSpace root,
    String? value,
  ) => root.copyWith(protocol: value);

  ZorphyLens<URLProtectionSpace, String?> get realm =>
      const ZorphyLens<URLProtectionSpace, String?>(
        path: URLProtectionSpace.realmPointer,
        get: _getRealm,
        set: _setRealm,
      );

  static String? _getRealm(URLProtectionSpace root) => root.realm;

  static URLProtectionSpace _setRealm(URLProtectionSpace root, String? value) =>
      root.copyWith(realm: value);

  ZorphyLens<URLProtectionSpace, int?> get port =>
      const ZorphyLens<URLProtectionSpace, int?>(
        path: URLProtectionSpace.portPointer,
        get: _getPort,
        set: _setPort,
      );

  static int? _getPort(URLProtectionSpace root) => root.port;

  static URLProtectionSpace _setPort(URLProtectionSpace root, int? value) =>
      root.copyWith(port: value);

  ZorphyLens<URLProtectionSpace, Object?> get sslCertificateWire =>
      const ZorphyLens<URLProtectionSpace, Object?>(
        path: URLProtectionSpace.sslCertificateWirePointer,
        get: _getSslCertificateWire,
        set: _setSslCertificateWire,
      );

  static Object? _getSslCertificateWire(URLProtectionSpace root) =>
      root.sslCertificateWire;

  static URLProtectionSpace _setSslCertificateWire(
    URLProtectionSpace root,
    Object? value,
  ) => root.copyWith(sslCertificateWire: value);

  ZorphyLens<URLProtectionSpace, Object?> get sslErrorWire =>
      const ZorphyLens<URLProtectionSpace, Object?>(
        path: URLProtectionSpace.sslErrorWirePointer,
        get: _getSslErrorWire,
        set: _setSslErrorWire,
      );

  static Object? _getSslErrorWire(URLProtectionSpace root) => root.sslErrorWire;

  static URLProtectionSpace _setSslErrorWire(
    URLProtectionSpace root,
    Object? value,
  ) => root.copyWith(sslErrorWire: value);

  ZorphyLens<URLProtectionSpace, Object?> get authenticationMethodWire =>
      const ZorphyLens<URLProtectionSpace, Object?>(
        path: URLProtectionSpace.authenticationMethodWirePointer,
        get: _getAuthenticationMethodWire,
        set: _setAuthenticationMethodWire,
      );

  static Object? _getAuthenticationMethodWire(URLProtectionSpace root) =>
      root.authenticationMethodWire;

  static URLProtectionSpace _setAuthenticationMethodWire(
    URLProtectionSpace root,
    Object? value,
  ) => root.copyWith(authenticationMethodWire: value);

  ZorphyLens<URLProtectionSpace, Object?> get distinguishedNamesWire =>
      const ZorphyLens<URLProtectionSpace, Object?>(
        path: URLProtectionSpace.distinguishedNamesWirePointer,
        get: _getDistinguishedNamesWire,
        set: _setDistinguishedNamesWire,
      );

  static Object? _getDistinguishedNamesWire(URLProtectionSpace root) =>
      root.distinguishedNamesWire;

  static URLProtectionSpace _setDistinguishedNamesWire(
    URLProtectionSpace root,
    Object? value,
  ) => root.copyWith(distinguishedNamesWire: value);

  ZorphyLens<URLProtectionSpace, Object?> get proxyTypeWire =>
      const ZorphyLens<URLProtectionSpace, Object?>(
        path: URLProtectionSpace.proxyTypeWirePointer,
        get: _getProxyTypeWire,
        set: _setProxyTypeWire,
      );

  static Object? _getProxyTypeWire(URLProtectionSpace root) =>
      root.proxyTypeWire;

  static URLProtectionSpace _setProxyTypeWire(
    URLProtectionSpace root,
    Object? value,
  ) => root.copyWith(proxyTypeWire: value);

  ZorphyLens<URLProtectionSpace, bool?> get receivesCredentialSecurely =>
      const ZorphyLens<URLProtectionSpace, bool?>(
        path: URLProtectionSpace.receivesCredentialSecurelyPointer,
        get: _getReceivesCredentialSecurely,
        set: _setReceivesCredentialSecurely,
      );

  static bool? _getReceivesCredentialSecurely(URLProtectionSpace root) =>
      root.receivesCredentialSecurely;

  static URLProtectionSpace _setReceivesCredentialSecurely(
    URLProtectionSpace root,
    bool? value,
  ) => root.copyWith(receivesCredentialSecurely: value);
}

/// Typed field descriptors over [URLProtectionSpace] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `URLProtectionSpaceFields.all`.
abstract final class URLProtectionSpaceFields {
  static const ZorphyField<URLProtectionSpace, String> host =
      ZorphyField<URLProtectionSpace, String>(
        name: 'host',
        jsonKey: 'host',
        pointer: URLProtectionSpace.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static const ZorphyField<URLProtectionSpace, String?> protocol =
      ZorphyField<URLProtectionSpace, String?>(
        name: 'protocol',
        jsonKey: 'protocol',
        pointer: URLProtectionSpace.protocolPointer,
        get: _getProtocol,
        set: _setProtocol,
      );

  static const ZorphyField<URLProtectionSpace, String?> realm =
      ZorphyField<URLProtectionSpace, String?>(
        name: 'realm',
        jsonKey: 'realm',
        pointer: URLProtectionSpace.realmPointer,
        get: _getRealm,
        set: _setRealm,
      );

  static const ZorphyField<URLProtectionSpace, int?> port =
      ZorphyField<URLProtectionSpace, int?>(
        name: 'port',
        jsonKey: 'port',
        pointer: URLProtectionSpace.portPointer,
        get: _getPort,
        set: _setPort,
      );

  static const ZorphyField<URLProtectionSpace, Object?> sslCertificateWire =
      ZorphyField<URLProtectionSpace, Object?>(
        name: 'sslCertificateWire',
        jsonKey: 'sslCertificate',
        pointer: URLProtectionSpace.sslCertificateWirePointer,
        wireName: 'sslCertificate',
        get: _getSslCertificateWire,
        set: _setSslCertificateWire,
      );

  static const ZorphyField<URLProtectionSpace, Object?> sslErrorWire =
      ZorphyField<URLProtectionSpace, Object?>(
        name: 'sslErrorWire',
        jsonKey: 'sslError',
        pointer: URLProtectionSpace.sslErrorWirePointer,
        wireName: 'sslError',
        get: _getSslErrorWire,
        set: _setSslErrorWire,
      );

  static const ZorphyField<URLProtectionSpace, Object?>
  authenticationMethodWire = ZorphyField<URLProtectionSpace, Object?>(
    name: 'authenticationMethodWire',
    jsonKey: 'authenticationMethod',
    pointer: URLProtectionSpace.authenticationMethodWirePointer,
    wireName: 'authenticationMethod',
    get: _getAuthenticationMethodWire,
    set: _setAuthenticationMethodWire,
  );

  static const ZorphyField<URLProtectionSpace, Object?> distinguishedNamesWire =
      ZorphyField<URLProtectionSpace, Object?>(
        name: 'distinguishedNamesWire',
        jsonKey: 'distinguishedNames',
        pointer: URLProtectionSpace.distinguishedNamesWirePointer,
        wireName: 'distinguishedNames',
        get: _getDistinguishedNamesWire,
        set: _setDistinguishedNamesWire,
      );

  static const ZorphyField<URLProtectionSpace, Object?> proxyTypeWire =
      ZorphyField<URLProtectionSpace, Object?>(
        name: 'proxyTypeWire',
        jsonKey: 'proxyType',
        pointer: URLProtectionSpace.proxyTypeWirePointer,
        wireName: 'proxyType',
        get: _getProxyTypeWire,
        set: _setProxyTypeWire,
      );

  static const ZorphyField<URLProtectionSpace, bool?>
  receivesCredentialSecurely = ZorphyField<URLProtectionSpace, bool?>(
    name: 'receivesCredentialSecurely',
    jsonKey: 'receivesCredentialSecurely',
    pointer: URLProtectionSpace.receivesCredentialSecurelyPointer,
    get: _getReceivesCredentialSecurely,
    set: _setReceivesCredentialSecurely,
  );

  static final List<ZorphyField<URLProtectionSpace, Object?>> all =
      List.unmodifiable([
        host.asObject,
        protocol.asObject,
        realm.asObject,
        port.asObject,
        sslCertificateWire.asObject,
        sslErrorWire.asObject,
        authenticationMethodWire.asObject,
        distinguishedNamesWire.asObject,
        proxyTypeWire.asObject,
        receivesCredentialSecurely.asObject,
      ]);

  static String _getHost(URLProtectionSpace root) => root.host;

  static URLProtectionSpace _setHost(URLProtectionSpace root, String value) =>
      root.copyWith(host: value);

  static String? _getProtocol(URLProtectionSpace root) => root.protocol;

  static URLProtectionSpace _setProtocol(
    URLProtectionSpace root,
    String? value,
  ) => root.copyWith(protocol: value);

  static String? _getRealm(URLProtectionSpace root) => root.realm;

  static URLProtectionSpace _setRealm(URLProtectionSpace root, String? value) =>
      root.copyWith(realm: value);

  static int? _getPort(URLProtectionSpace root) => root.port;

  static URLProtectionSpace _setPort(URLProtectionSpace root, int? value) =>
      root.copyWith(port: value);

  static Object? _getSslCertificateWire(URLProtectionSpace root) =>
      root.sslCertificateWire;

  static URLProtectionSpace _setSslCertificateWire(
    URLProtectionSpace root,
    Object? value,
  ) => root.copyWith(sslCertificateWire: value);

  static Object? _getSslErrorWire(URLProtectionSpace root) => root.sslErrorWire;

  static URLProtectionSpace _setSslErrorWire(
    URLProtectionSpace root,
    Object? value,
  ) => root.copyWith(sslErrorWire: value);

  static Object? _getAuthenticationMethodWire(URLProtectionSpace root) =>
      root.authenticationMethodWire;

  static URLProtectionSpace _setAuthenticationMethodWire(
    URLProtectionSpace root,
    Object? value,
  ) => root.copyWith(authenticationMethodWire: value);

  static Object? _getDistinguishedNamesWire(URLProtectionSpace root) =>
      root.distinguishedNamesWire;

  static URLProtectionSpace _setDistinguishedNamesWire(
    URLProtectionSpace root,
    Object? value,
  ) => root.copyWith(distinguishedNamesWire: value);

  static Object? _getProxyTypeWire(URLProtectionSpace root) =>
      root.proxyTypeWire;

  static URLProtectionSpace _setProxyTypeWire(
    URLProtectionSpace root,
    Object? value,
  ) => root.copyWith(proxyTypeWire: value);

  static bool? _getReceivesCredentialSecurely(URLProtectionSpace root) =>
      root.receivesCredentialSecurely;

  static URLProtectionSpace _setReceivesCredentialSecurely(
    URLProtectionSpace root,
    bool? value,
  ) => root.copyWith(receivesCredentialSecurely: value);
}
