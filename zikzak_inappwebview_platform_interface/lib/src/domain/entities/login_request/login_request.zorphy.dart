// dart format width=80
part of 'login_request.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class LoginRequest
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const LoginRequest.fromTrusted({
    required this.realm,
    this.account,
    required this.args,
  });

  final String realm;

  final String? account;

  final String args;

  static const LoginRequestLenses lenses = LoginRequestLenses();

  static const String realmPointer = '/realm';

  static const String accountPointer = '/account';

  static const String argsPointer = '/args';

  LoginRequestCopyWith get copyWith => _LoginRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LoginRequest &&
        this.realm == other.realm &&
        this.account == other.account &&
        this.args == other.args;
  }

  @override
  int get hashCode => Object.hashAll([realm, account, args]);

  @override
  String toString() =>
      'LoginRequest(realm: ${realm}, account: ${account}, args: ${args})';

  static ZorphyBoundaryResult<LoginRequest> fromWire(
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
      return BoundaryErr<LoginRequest>(
        targetType: 'LoginRequest',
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
        if (!<String>{'realm', 'account', 'args'}.contains(key)) {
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
    final Object? raw_realm = rawMap['realm'];
    final String? _realm = _boundaryAs<String>(
      raw_realm,
      realmPointer,
      violations,
    );
    final Object? raw_account = rawMap['account'];
    String? _account;
    if (raw_account != null) {
      _account = _boundaryAs<String>(raw_account, accountPointer, violations);
    }
    final Object? raw_args = rawMap['args'];
    final String? _args = _boundaryAs<String>(
      raw_args,
      argsPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<LoginRequest>(
        targetType: 'LoginRequest',
        violations: violations,
      );
    }
    return BoundaryOk<LoginRequest>(
      LoginRequest.fromTrusted(realm: _realm!, account: _account, args: _args!),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding LoginRequest',
      );
    }
    final map = <String, Object?>{};
    map['realm'] = this.realm;
    final _account = this.account;
    if (_account != null) {
      map['account'] = _account;
    }
    map['args'] = this.args;
    return map;
  }

  static ZorphyBoundaryResult<LoginRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return LoginRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [LoginRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<LoginRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      realmPointer => ZorphyLens<LoginRequest, Object?>(
        path: realmPointer,
        get: (root) => root.realm,
        set: (root, value) => root.copyWith(realm: value as String),
      ),
      accountPointer => ZorphyLens<LoginRequest, Object?>(
        path: accountPointer,
        get: (root) => root.account,
        set: (root, value) => root.copyWith(account: value as String?),
      ),
      argsPointer => ZorphyLens<LoginRequest, Object?>(
        path: argsPointer,
        get: (root) => root.args,
        set: (root, value) => root.copyWith(args: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class LoginRequestCopyWith {
  LoginRequest call({String? realm, String? account, String? args});
}

final class _LoginRequestCopyWith implements LoginRequestCopyWith {
  const _LoginRequestCopyWith(this._value);

  final LoginRequest _value;

  @override
  LoginRequest call({
    Object? realm,
    Object? account = _sentinel,
    Object? args,
  }) {
    _value;
    return LoginRequest.fromTrusted(
      realm: realm == null ? _value.realm : realm as String,
      account: _zorphyCopyWithIdentical(account, _sentinel)
          ? _value.account
          : account as String?,
      args: args == null ? _value.args : args as String,
    );
  }
}

class LoginRequestMockData {
  LoginRequestMockData._();

  static LoginRequest single({int seed = 0, int depth = 0}) {
    return LoginRequest.fromTrusted(
      realm: 'realm-${seed}',
      account: 'account-${seed}',
      args: 'args-${seed}',
    );
  }

  static LoginRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<LoginRequest> list({int count = 10}) {
    return List<LoginRequest>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [LoginRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `LoginRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class LoginRequestLenses {
  const LoginRequestLenses();

  ZorphyLens<LoginRequest, String> get realm =>
      const ZorphyLens<LoginRequest, String>(
        path: LoginRequest.realmPointer,
        get: _getRealm,
        set: _setRealm,
      );

  static String _getRealm(LoginRequest root) => root.realm;

  static LoginRequest _setRealm(LoginRequest root, String value) =>
      root.copyWith(realm: value);

  ZorphyLens<LoginRequest, String?> get account =>
      const ZorphyLens<LoginRequest, String?>(
        path: LoginRequest.accountPointer,
        get: _getAccount,
        set: _setAccount,
      );

  static String? _getAccount(LoginRequest root) => root.account;

  static LoginRequest _setAccount(LoginRequest root, String? value) =>
      root.copyWith(account: value);

  ZorphyLens<LoginRequest, String> get args =>
      const ZorphyLens<LoginRequest, String>(
        path: LoginRequest.argsPointer,
        get: _getArgs,
        set: _setArgs,
      );

  static String _getArgs(LoginRequest root) => root.args;

  static LoginRequest _setArgs(LoginRequest root, String value) =>
      root.copyWith(args: value);
}

/// Typed field descriptors over [LoginRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `LoginRequestFields.all`.
abstract final class LoginRequestFields {
  static const ZorphyField<LoginRequest, String> realm =
      ZorphyField<LoginRequest, String>(
        name: 'realm',
        jsonKey: 'realm',
        pointer: LoginRequest.realmPointer,
        get: _getRealm,
        set: _setRealm,
      );

  static const ZorphyField<LoginRequest, String?> account =
      ZorphyField<LoginRequest, String?>(
        name: 'account',
        jsonKey: 'account',
        pointer: LoginRequest.accountPointer,
        get: _getAccount,
        set: _setAccount,
      );

  static const ZorphyField<LoginRequest, String> args =
      ZorphyField<LoginRequest, String>(
        name: 'args',
        jsonKey: 'args',
        pointer: LoginRequest.argsPointer,
        get: _getArgs,
        set: _setArgs,
      );

  static final List<ZorphyField<LoginRequest, Object?>> all = List.unmodifiable(
    [realm.asObject, account.asObject, args.asObject],
  );

  static String _getRealm(LoginRequest root) => root.realm;

  static LoginRequest _setRealm(LoginRequest root, String value) =>
      root.copyWith(realm: value);

  static String? _getAccount(LoginRequest root) => root.account;

  static LoginRequest _setAccount(LoginRequest root, String? value) =>
      root.copyWith(account: value);

  static String _getArgs(LoginRequest root) => root.args;

  static LoginRequest _setArgs(LoginRequest root, String value) =>
      root.copyWith(args: value);
}
