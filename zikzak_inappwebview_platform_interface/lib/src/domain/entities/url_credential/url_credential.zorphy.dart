// dart format width=80
part of 'url_credential.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class URLCredential
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$URLCredentialRich {
  const URLCredential.fromTrusted({
    this.username,
    this.password,
    this.certificatesWire,
    this.persistenceWire,
  });

  final String? username;

  final String? password;

  final Object? certificatesWire;

  final Object? persistenceWire;

  static const URLCredentialLenses lenses = URLCredentialLenses();

  static const String usernamePointer = '/username';

  static const String passwordPointer = '/password';

  static const String certificatesWirePointer = '/certificates';

  static const String persistenceWirePointer = '/persistence';

  URLCredentialCopyWith get copyWith => _URLCredentialCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is URLCredential &&
        this.username == other.username &&
        this.password == other.password &&
        this.certificatesWire == other.certificatesWire &&
        this.persistenceWire == other.persistenceWire;
  }

  @override
  int get hashCode =>
      Object.hashAll([username, password, certificatesWire, persistenceWire]);

  @override
  String toString() =>
      'URLCredential(username: ${username}, password: ${password}, certificatesWire: ${certificatesWire}, persistenceWire: ${persistenceWire})';

  List<X509Certificate>? get certificates =>
      _certificatesFromJson(certificatesWire);

  URLCredentialPersistence? get persistence =>
      _persistenceFromJson(persistenceWire);

  static ZorphyBoundaryResult<URLCredential> fromWire(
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
      return BoundaryErr<URLCredential>(
        targetType: 'URLCredential',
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
          'username',
          'password',
          'certificates',
          'persistence',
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
    final Object? raw_username = rawMap['username'];
    String? _username;
    if (raw_username != null) {
      _username = _boundaryAs<String>(
        raw_username,
        usernamePointer,
        violations,
      );
    }
    final Object? raw_password = rawMap['password'];
    String? _password;
    if (raw_password != null) {
      _password = _boundaryAs<String>(
        raw_password,
        passwordPointer,
        violations,
      );
    }
    final Object? raw_certificatesWire = rawMap['certificates'];
    Object? _certificatesWire;
    if (raw_certificatesWire != null) {
      _certificatesWire = _boundaryAs<Object>(
        raw_certificatesWire,
        certificatesWirePointer,
        violations,
      );
    }
    final Object? raw_persistenceWire = rawMap['persistence'];
    Object? _persistenceWire;
    if (raw_persistenceWire != null) {
      _persistenceWire = _boundaryAs<Object>(
        raw_persistenceWire,
        persistenceWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<URLCredential>(
        targetType: 'URLCredential',
        violations: violations,
      );
    }
    return BoundaryOk<URLCredential>(
      URLCredential.fromTrusted(
        username: _username,
        password: _password,
        certificatesWire: _certificatesWire,
        persistenceWire: _persistenceWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding URLCredential',
      );
    }
    final map = <String, Object?>{};
    final _username = this.username;
    if (_username != null) {
      map['username'] = _username;
    }
    final _password = this.password;
    if (_password != null) {
      map['password'] = _password;
    }
    final _certificatesWire = this.certificatesWire;
    if (_certificatesWire != null) {
      map['certificates'] = _certificatesWire;
    }
    final _persistenceWire = this.persistenceWire;
    if (_persistenceWire != null) {
      map['persistence'] = _persistenceWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<URLCredential> fromJson(
    Map<String, dynamic> json,
  ) {
    return URLCredential.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [URLCredential].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<URLCredential, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      usernamePointer => ZorphyLens<URLCredential, Object?>(
        path: usernamePointer,
        get: (root) => root.username,
        set: (root, value) => root.copyWith(username: value as String?),
      ),
      passwordPointer => ZorphyLens<URLCredential, Object?>(
        path: passwordPointer,
        get: (root) => root.password,
        set: (root, value) => root.copyWith(password: value as String?),
      ),
      certificatesWirePointer => ZorphyLens<URLCredential, Object?>(
        path: certificatesWirePointer,
        get: (root) => root.certificatesWire,
        set: (root, value) => root.copyWith(certificatesWire: value as Object?),
      ),
      persistenceWirePointer => ZorphyLens<URLCredential, Object?>(
        path: persistenceWirePointer,
        get: (root) => root.persistenceWire,
        set: (root, value) => root.copyWith(persistenceWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class URLCredentialCopyWith {
  URLCredential call({
    String? username,
    String? password,
    Object? certificatesWire,
    Object? persistenceWire,
  });
}

final class _URLCredentialCopyWith implements URLCredentialCopyWith {
  const _URLCredentialCopyWith(this._value);

  final URLCredential _value;

  @override
  URLCredential call({
    Object? username = _sentinel,
    Object? password = _sentinel,
    Object? certificatesWire = _sentinel,
    Object? persistenceWire = _sentinel,
  }) {
    _value;
    return URLCredential.fromTrusted(
      username: _zorphyCopyWithIdentical(username, _sentinel)
          ? _value.username
          : username as String?,
      password: _zorphyCopyWithIdentical(password, _sentinel)
          ? _value.password
          : password as String?,
      certificatesWire: _zorphyCopyWithIdentical(certificatesWire, _sentinel)
          ? _value.certificatesWire
          : certificatesWire as Object?,
      persistenceWire: _zorphyCopyWithIdentical(persistenceWire, _sentinel)
          ? _value.persistenceWire
          : persistenceWire as Object?,
    );
  }
}

class URLCredentialMockData {
  URLCredentialMockData._();

  static URLCredential single({int seed = 0, int depth = 0}) {
    return URLCredential.fromTrusted(
      username: 'username-${seed}',
      password: 'password-${seed}',
    );
  }

  static URLCredential? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<URLCredential> list({int count = 10}) {
    return List<URLCredential>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [URLCredential] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `URLCredential.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class URLCredentialLenses {
  const URLCredentialLenses();

  ZorphyLens<URLCredential, String?> get username =>
      const ZorphyLens<URLCredential, String?>(
        path: URLCredential.usernamePointer,
        get: _getUsername,
        set: _setUsername,
      );

  static String? _getUsername(URLCredential root) => root.username;

  static URLCredential _setUsername(URLCredential root, String? value) =>
      root.copyWith(username: value);

  ZorphyLens<URLCredential, String?> get password =>
      const ZorphyLens<URLCredential, String?>(
        path: URLCredential.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static String? _getPassword(URLCredential root) => root.password;

  static URLCredential _setPassword(URLCredential root, String? value) =>
      root.copyWith(password: value);

  ZorphyLens<URLCredential, Object?> get certificatesWire =>
      const ZorphyLens<URLCredential, Object?>(
        path: URLCredential.certificatesWirePointer,
        get: _getCertificatesWire,
        set: _setCertificatesWire,
      );

  static Object? _getCertificatesWire(URLCredential root) =>
      root.certificatesWire;

  static URLCredential _setCertificatesWire(
    URLCredential root,
    Object? value,
  ) => root.copyWith(certificatesWire: value);

  ZorphyLens<URLCredential, Object?> get persistenceWire =>
      const ZorphyLens<URLCredential, Object?>(
        path: URLCredential.persistenceWirePointer,
        get: _getPersistenceWire,
        set: _setPersistenceWire,
      );

  static Object? _getPersistenceWire(URLCredential root) =>
      root.persistenceWire;

  static URLCredential _setPersistenceWire(URLCredential root, Object? value) =>
      root.copyWith(persistenceWire: value);
}

/// Typed field descriptors over [URLCredential] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `URLCredentialFields.all`.
abstract final class URLCredentialFields {
  static const ZorphyField<URLCredential, String?> username =
      ZorphyField<URLCredential, String?>(
        name: 'username',
        jsonKey: 'username',
        pointer: URLCredential.usernamePointer,
        get: _getUsername,
        set: _setUsername,
      );

  static const ZorphyField<URLCredential, String?> password =
      ZorphyField<URLCredential, String?>(
        name: 'password',
        jsonKey: 'password',
        pointer: URLCredential.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static const ZorphyField<URLCredential, Object?> certificatesWire =
      ZorphyField<URLCredential, Object?>(
        name: 'certificatesWire',
        jsonKey: 'certificates',
        pointer: URLCredential.certificatesWirePointer,
        wireName: 'certificates',
        get: _getCertificatesWire,
        set: _setCertificatesWire,
      );

  static const ZorphyField<URLCredential, Object?> persistenceWire =
      ZorphyField<URLCredential, Object?>(
        name: 'persistenceWire',
        jsonKey: 'persistence',
        pointer: URLCredential.persistenceWirePointer,
        wireName: 'persistence',
        get: _getPersistenceWire,
        set: _setPersistenceWire,
      );

  static final List<ZorphyField<URLCredential, Object?>> all =
      List.unmodifiable([
        username.asObject,
        password.asObject,
        certificatesWire.asObject,
        persistenceWire.asObject,
      ]);

  static String? _getUsername(URLCredential root) => root.username;

  static URLCredential _setUsername(URLCredential root, String? value) =>
      root.copyWith(username: value);

  static String? _getPassword(URLCredential root) => root.password;

  static URLCredential _setPassword(URLCredential root, String? value) =>
      root.copyWith(password: value);

  static Object? _getCertificatesWire(URLCredential root) =>
      root.certificatesWire;

  static URLCredential _setCertificatesWire(
    URLCredential root,
    Object? value,
  ) => root.copyWith(certificatesWire: value);

  static Object? _getPersistenceWire(URLCredential root) =>
      root.persistenceWire;

  static URLCredential _setPersistenceWire(URLCredential root, Object? value) =>
      root.copyWith(persistenceWire: value);
}
