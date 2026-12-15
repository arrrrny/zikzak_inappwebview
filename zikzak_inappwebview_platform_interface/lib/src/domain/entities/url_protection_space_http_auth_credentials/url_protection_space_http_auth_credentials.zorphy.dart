// dart format width=80
part of 'url_protection_space_http_auth_credentials.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class URLProtectionSpaceHttpAuthCredentials
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$URLProtectionSpaceHttpAuthCredentialsRich {
  const URLProtectionSpaceHttpAuthCredentials.fromTrusted({
    this.protectionSpaceWire,
    this.credentialsWire,
  });

  final Object? protectionSpaceWire;

  final Object? credentialsWire;

  static const URLProtectionSpaceHttpAuthCredentialsLenses lenses =
      URLProtectionSpaceHttpAuthCredentialsLenses();

  static const String protectionSpaceWirePointer = '/protectionSpace';

  static const String credentialsWirePointer = '/credentials';

  URLProtectionSpaceHttpAuthCredentialsCopyWith get copyWith =>
      _URLProtectionSpaceHttpAuthCredentialsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is URLProtectionSpaceHttpAuthCredentials &&
        this.protectionSpaceWire == other.protectionSpaceWire &&
        this.credentialsWire == other.credentialsWire;
  }

  @override
  int get hashCode => Object.hashAll([protectionSpaceWire, credentialsWire]);

  @override
  String toString() =>
      'URLProtectionSpaceHttpAuthCredentials(protectionSpaceWire: ${protectionSpaceWire}, credentialsWire: ${credentialsWire})';

  URLProtectionSpace? get protectionSpace =>
      _protectionSpaceFromJson(protectionSpaceWire);

  List<URLCredential>? get credentials => _credentialsFromJson(credentialsWire);

  static ZorphyBoundaryResult<URLProtectionSpaceHttpAuthCredentials> fromWire(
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
      return BoundaryErr<URLProtectionSpaceHttpAuthCredentials>(
        targetType: 'URLProtectionSpaceHttpAuthCredentials',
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
        if (!<String>{'protectionSpace', 'credentials'}.contains(key)) {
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
    final Object? raw_protectionSpaceWire = rawMap['protectionSpace'];
    Object? _protectionSpaceWire;
    if (raw_protectionSpaceWire != null) {
      _protectionSpaceWire = _boundaryAs<Object>(
        raw_protectionSpaceWire,
        protectionSpaceWirePointer,
        violations,
      );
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
    if (violations.isNotEmpty) {
      return BoundaryErr<URLProtectionSpaceHttpAuthCredentials>(
        targetType: 'URLProtectionSpaceHttpAuthCredentials',
        violations: violations,
      );
    }
    return BoundaryOk<URLProtectionSpaceHttpAuthCredentials>(
      URLProtectionSpaceHttpAuthCredentials.fromTrusted(
        protectionSpaceWire: _protectionSpaceWire,
        credentialsWire: _credentialsWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding URLProtectionSpaceHttpAuthCredentials',
      );
    }
    final map = <String, Object?>{};
    final _protectionSpaceWire = this.protectionSpaceWire;
    if (_protectionSpaceWire != null) {
      map['protectionSpace'] = _protectionSpaceWire;
    }
    final _credentialsWire = this.credentialsWire;
    if (_credentialsWire != null) {
      map['credentials'] = _credentialsWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<URLProtectionSpaceHttpAuthCredentials> fromJson(
    Map<String, dynamic> json,
  ) {
    return URLProtectionSpaceHttpAuthCredentials.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [URLProtectionSpaceHttpAuthCredentials].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<URLProtectionSpaceHttpAuthCredentials, Object?>?
  resolvePath(String pointer) {
    return switch (pointer) {
      protectionSpaceWirePointer =>
        ZorphyLens<URLProtectionSpaceHttpAuthCredentials, Object?>(
          path: protectionSpaceWirePointer,
          get: (root) => root.protectionSpaceWire,
          set: (root, value) =>
              root.copyWith(protectionSpaceWire: value as Object?),
        ),
      credentialsWirePointer =>
        ZorphyLens<URLProtectionSpaceHttpAuthCredentials, Object?>(
          path: credentialsWirePointer,
          get: (root) => root.credentialsWire,
          set: (root, value) =>
              root.copyWith(credentialsWire: value as Object?),
        ),
      _ => null,
    };
  }
}

abstract interface class URLProtectionSpaceHttpAuthCredentialsCopyWith {
  URLProtectionSpaceHttpAuthCredentials call({
    Object? protectionSpaceWire,
    Object? credentialsWire,
  });
}

final class _URLProtectionSpaceHttpAuthCredentialsCopyWith
    implements URLProtectionSpaceHttpAuthCredentialsCopyWith {
  const _URLProtectionSpaceHttpAuthCredentialsCopyWith(this._value);

  final URLProtectionSpaceHttpAuthCredentials _value;

  @override
  URLProtectionSpaceHttpAuthCredentials call({
    Object? protectionSpaceWire = _sentinel,
    Object? credentialsWire = _sentinel,
  }) {
    _value;
    return URLProtectionSpaceHttpAuthCredentials.fromTrusted(
      protectionSpaceWire:
          _zorphyCopyWithIdentical(protectionSpaceWire, _sentinel)
          ? _value.protectionSpaceWire
          : protectionSpaceWire as Object?,
      credentialsWire: _zorphyCopyWithIdentical(credentialsWire, _sentinel)
          ? _value.credentialsWire
          : credentialsWire as Object?,
    );
  }
}

class URLProtectionSpaceHttpAuthCredentialsMockData {
  URLProtectionSpaceHttpAuthCredentialsMockData._();

  static URLProtectionSpaceHttpAuthCredentials single({
    int seed = 0,
    int depth = 0,
  }) {
    return URLProtectionSpaceHttpAuthCredentials.fromTrusted();
  }

  static URLProtectionSpaceHttpAuthCredentials? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<URLProtectionSpaceHttpAuthCredentials> list({int count = 10}) {
    return List<URLProtectionSpaceHttpAuthCredentials>.generate(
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

/// Typed lenses over [URLProtectionSpaceHttpAuthCredentials] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `URLProtectionSpaceHttpAuthCredentials.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class URLProtectionSpaceHttpAuthCredentialsLenses {
  const URLProtectionSpaceHttpAuthCredentialsLenses();

  ZorphyLens<URLProtectionSpaceHttpAuthCredentials, Object?>
  get protectionSpaceWire =>
      const ZorphyLens<URLProtectionSpaceHttpAuthCredentials, Object?>(
        path: URLProtectionSpaceHttpAuthCredentials.protectionSpaceWirePointer,
        get: _getProtectionSpaceWire,
        set: _setProtectionSpaceWire,
      );

  static Object? _getProtectionSpaceWire(
    URLProtectionSpaceHttpAuthCredentials root,
  ) => root.protectionSpaceWire;

  static URLProtectionSpaceHttpAuthCredentials _setProtectionSpaceWire(
    URLProtectionSpaceHttpAuthCredentials root,
    Object? value,
  ) => root.copyWith(protectionSpaceWire: value);

  ZorphyLens<URLProtectionSpaceHttpAuthCredentials, Object?>
  get credentialsWire =>
      const ZorphyLens<URLProtectionSpaceHttpAuthCredentials, Object?>(
        path: URLProtectionSpaceHttpAuthCredentials.credentialsWirePointer,
        get: _getCredentialsWire,
        set: _setCredentialsWire,
      );

  static Object? _getCredentialsWire(
    URLProtectionSpaceHttpAuthCredentials root,
  ) => root.credentialsWire;

  static URLProtectionSpaceHttpAuthCredentials _setCredentialsWire(
    URLProtectionSpaceHttpAuthCredentials root,
    Object? value,
  ) => root.copyWith(credentialsWire: value);
}

/// Typed field descriptors over [URLProtectionSpaceHttpAuthCredentials] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `URLProtectionSpaceHttpAuthCredentialsFields.all`.
abstract final class URLProtectionSpaceHttpAuthCredentialsFields {
  static const ZorphyField<URLProtectionSpaceHttpAuthCredentials, Object?>
  protectionSpaceWire =
      ZorphyField<URLProtectionSpaceHttpAuthCredentials, Object?>(
        name: 'protectionSpaceWire',
        jsonKey: 'protectionSpace',
        pointer:
            URLProtectionSpaceHttpAuthCredentials.protectionSpaceWirePointer,
        wireName: 'protectionSpace',
        get: _getProtectionSpaceWire,
        set: _setProtectionSpaceWire,
      );

  static const ZorphyField<URLProtectionSpaceHttpAuthCredentials, Object?>
  credentialsWire = ZorphyField<URLProtectionSpaceHttpAuthCredentials, Object?>(
    name: 'credentialsWire',
    jsonKey: 'credentials',
    pointer: URLProtectionSpaceHttpAuthCredentials.credentialsWirePointer,
    wireName: 'credentials',
    get: _getCredentialsWire,
    set: _setCredentialsWire,
  );

  static final List<ZorphyField<URLProtectionSpaceHttpAuthCredentials, Object?>>
  all = List.unmodifiable([
    protectionSpaceWire.asObject,
    credentialsWire.asObject,
  ]);

  static Object? _getProtectionSpaceWire(
    URLProtectionSpaceHttpAuthCredentials root,
  ) => root.protectionSpaceWire;

  static URLProtectionSpaceHttpAuthCredentials _setProtectionSpaceWire(
    URLProtectionSpaceHttpAuthCredentials root,
    Object? value,
  ) => root.copyWith(protectionSpaceWire: value);

  static Object? _getCredentialsWire(
    URLProtectionSpaceHttpAuthCredentials root,
  ) => root.credentialsWire;

  static URLProtectionSpaceHttpAuthCredentials _setCredentialsWire(
    URLProtectionSpaceHttpAuthCredentials root,
    Object? value,
  ) => root.copyWith(credentialsWire: value);
}
