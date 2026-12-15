// dart format width=80
part of 'http_auth_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class HttpAuthResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$HttpAuthResponseRich {
  const HttpAuthResponse.fromTrusted({
    this.username = "",
    this.password = "",
    this.permanentPersistence = false,
    this.actionWire,
  });

  final String username;

  final String password;

  final bool permanentPersistence;

  final Object? actionWire;

  static const HttpAuthResponseLenses lenses = HttpAuthResponseLenses();

  static const String usernamePointer = '/username';

  static const String passwordPointer = '/password';

  static const String permanentPersistencePointer = '/permanentPersistence';

  static const String actionWirePointer = '/action';

  HttpAuthResponseCopyWith get copyWith => _HttpAuthResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HttpAuthResponse &&
        this.username == other.username &&
        this.password == other.password &&
        this.permanentPersistence == other.permanentPersistence &&
        this.actionWire == other.actionWire;
  }

  @override
  int get hashCode =>
      Object.hashAll([username, password, permanentPersistence, actionWire]);

  @override
  String toString() =>
      'HttpAuthResponse(username: ${username}, password: ${password}, permanentPersistence: ${permanentPersistence}, actionWire: ${actionWire})';

  HttpAuthResponseAction? get action => actionWire == null
      ? HttpAuthResponseAction.CANCEL
      : _actionFromJson(actionWire);

  static ZorphyBoundaryResult<HttpAuthResponse> fromWire(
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
      return BoundaryErr<HttpAuthResponse>(
        targetType: 'HttpAuthResponse',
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
          'permanentPersistence',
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
    final Object? raw_username = rawMap['username'];
    String? _username;
    if (rawMap.containsKey('username')) {
      _username = _boundaryAs<String>(
        raw_username,
        usernamePointer,
        violations,
      );
    }
    final Object? raw_password = rawMap['password'];
    String? _password;
    if (rawMap.containsKey('password')) {
      _password = _boundaryAs<String>(
        raw_password,
        passwordPointer,
        violations,
      );
    }
    final Object? raw_permanentPersistence = rawMap['permanentPersistence'];
    bool? _permanentPersistence;
    if (rawMap.containsKey('permanentPersistence')) {
      _permanentPersistence = _boundaryAs<bool>(
        raw_permanentPersistence,
        permanentPersistencePointer,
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
      return BoundaryErr<HttpAuthResponse>(
        targetType: 'HttpAuthResponse',
        violations: violations,
      );
    }
    return BoundaryOk<HttpAuthResponse>(
      HttpAuthResponse.fromTrusted(
        username: rawMap.containsKey('username')
            ? _username!
            : _zorphyDefault_username(),
        password: rawMap.containsKey('password')
            ? _password!
            : _zorphyDefault_password(),
        permanentPersistence: rawMap.containsKey('permanentPersistence')
            ? _permanentPersistence!
            : _zorphyDefault_permanentPersistence(),
        actionWire: _actionWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding HttpAuthResponse',
      );
    }
    final map = <String, Object?>{};
    map['username'] = this.username;
    map['password'] = this.password;
    map['permanentPersistence'] = this.permanentPersistence;
    final _actionWire = this.actionWire;
    if (_actionWire != null) {
      map['action'] = _actionWire;
    }
    return map;
  }

  static String _zorphyDefault_username() {
    return "";
  }

  static String _zorphyDefault_password() {
    return "";
  }

  static bool _zorphyDefault_permanentPersistence() {
    return false;
  }

  static ZorphyBoundaryResult<HttpAuthResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return HttpAuthResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [HttpAuthResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<HttpAuthResponse, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      usernamePointer => ZorphyLens<HttpAuthResponse, Object?>(
        path: usernamePointer,
        get: (root) => root.username,
        set: (root, value) => root.copyWith(username: value as String),
      ),
      passwordPointer => ZorphyLens<HttpAuthResponse, Object?>(
        path: passwordPointer,
        get: (root) => root.password,
        set: (root, value) => root.copyWith(password: value as String),
      ),
      permanentPersistencePointer => ZorphyLens<HttpAuthResponse, Object?>(
        path: permanentPersistencePointer,
        get: (root) => root.permanentPersistence,
        set: (root, value) =>
            root.copyWith(permanentPersistence: value as bool),
      ),
      actionWirePointer => ZorphyLens<HttpAuthResponse, Object?>(
        path: actionWirePointer,
        get: (root) => root.actionWire,
        set: (root, value) => root.copyWith(actionWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class HttpAuthResponseCopyWith {
  HttpAuthResponse call({
    String? username,
    String? password,
    bool? permanentPersistence,
    Object? actionWire,
  });
}

final class _HttpAuthResponseCopyWith implements HttpAuthResponseCopyWith {
  const _HttpAuthResponseCopyWith(this._value);

  final HttpAuthResponse _value;

  @override
  HttpAuthResponse call({
    Object? username,
    Object? password,
    Object? permanentPersistence,
    Object? actionWire = _sentinel,
  }) {
    _value;
    return HttpAuthResponse.fromTrusted(
      username: username == null ? _value.username : username as String,
      password: password == null ? _value.password : password as String,
      permanentPersistence: permanentPersistence == null
          ? _value.permanentPersistence
          : permanentPersistence as bool,
      actionWire: _zorphyCopyWithIdentical(actionWire, _sentinel)
          ? _value.actionWire
          : actionWire as Object?,
    );
  }
}

class HttpAuthResponseMockData {
  HttpAuthResponseMockData._();

  static HttpAuthResponse single({int seed = 0, int depth = 0}) {
    return HttpAuthResponse.fromTrusted(
      username: 'username-${seed}',
      password: 'password-${seed}',
      permanentPersistence: (seed + 697) % 2 == 0,
    );
  }

  static HttpAuthResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<HttpAuthResponse> list({int count = 10}) {
    return List<HttpAuthResponse>.generate(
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

/// Typed lenses over [HttpAuthResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `HttpAuthResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class HttpAuthResponseLenses {
  const HttpAuthResponseLenses();

  ZorphyLens<HttpAuthResponse, String> get username =>
      const ZorphyLens<HttpAuthResponse, String>(
        path: HttpAuthResponse.usernamePointer,
        get: _getUsername,
        set: _setUsername,
      );

  static String _getUsername(HttpAuthResponse root) => root.username;

  static HttpAuthResponse _setUsername(HttpAuthResponse root, String value) =>
      root.copyWith(username: value);

  ZorphyLens<HttpAuthResponse, String> get password =>
      const ZorphyLens<HttpAuthResponse, String>(
        path: HttpAuthResponse.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static String _getPassword(HttpAuthResponse root) => root.password;

  static HttpAuthResponse _setPassword(HttpAuthResponse root, String value) =>
      root.copyWith(password: value);

  ZorphyLens<HttpAuthResponse, bool> get permanentPersistence =>
      const ZorphyLens<HttpAuthResponse, bool>(
        path: HttpAuthResponse.permanentPersistencePointer,
        get: _getPermanentPersistence,
        set: _setPermanentPersistence,
      );

  static bool _getPermanentPersistence(HttpAuthResponse root) =>
      root.permanentPersistence;

  static HttpAuthResponse _setPermanentPersistence(
    HttpAuthResponse root,
    bool value,
  ) => root.copyWith(permanentPersistence: value);

  ZorphyLens<HttpAuthResponse, Object?> get actionWire =>
      const ZorphyLens<HttpAuthResponse, Object?>(
        path: HttpAuthResponse.actionWirePointer,
        get: _getActionWire,
        set: _setActionWire,
      );

  static Object? _getActionWire(HttpAuthResponse root) => root.actionWire;

  static HttpAuthResponse _setActionWire(
    HttpAuthResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}

/// Typed field descriptors over [HttpAuthResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `HttpAuthResponseFields.all`.
abstract final class HttpAuthResponseFields {
  static const ZorphyField<HttpAuthResponse, String> username =
      ZorphyField<HttpAuthResponse, String>(
        name: 'username',
        jsonKey: 'username',
        pointer: HttpAuthResponse.usernamePointer,
        get: _getUsername,
        set: _setUsername,
      );

  static const ZorphyField<HttpAuthResponse, String> password =
      ZorphyField<HttpAuthResponse, String>(
        name: 'password',
        jsonKey: 'password',
        pointer: HttpAuthResponse.passwordPointer,
        get: _getPassword,
        set: _setPassword,
      );

  static const ZorphyField<HttpAuthResponse, bool> permanentPersistence =
      ZorphyField<HttpAuthResponse, bool>(
        name: 'permanentPersistence',
        jsonKey: 'permanentPersistence',
        pointer: HttpAuthResponse.permanentPersistencePointer,
        get: _getPermanentPersistence,
        set: _setPermanentPersistence,
      );

  static const ZorphyField<HttpAuthResponse, Object?> actionWire =
      ZorphyField<HttpAuthResponse, Object?>(
        name: 'actionWire',
        jsonKey: 'action',
        pointer: HttpAuthResponse.actionWirePointer,
        wireName: 'action',
        get: _getActionWire,
        set: _setActionWire,
      );

  static final List<ZorphyField<HttpAuthResponse, Object?>> all =
      List.unmodifiable([
        username.asObject,
        password.asObject,
        permanentPersistence.asObject,
        actionWire.asObject,
      ]);

  static String _getUsername(HttpAuthResponse root) => root.username;

  static HttpAuthResponse _setUsername(HttpAuthResponse root, String value) =>
      root.copyWith(username: value);

  static String _getPassword(HttpAuthResponse root) => root.password;

  static HttpAuthResponse _setPassword(HttpAuthResponse root, String value) =>
      root.copyWith(password: value);

  static bool _getPermanentPersistence(HttpAuthResponse root) =>
      root.permanentPersistence;

  static HttpAuthResponse _setPermanentPersistence(
    HttpAuthResponse root,
    bool value,
  ) => root.copyWith(permanentPersistence: value);

  static Object? _getActionWire(HttpAuthResponse root) => root.actionWire;

  static HttpAuthResponse _setActionWire(
    HttpAuthResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}
