// dart format width=80
part of 'cookie.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class Cookie
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$CookieRich {
  const Cookie.fromTrusted({
    required this.name,
    this.valueWire,
    this.expiresDate,
    this.isSessionOnly,
    this.domain,
    this.sameSiteWire,
    this.isSecure,
    this.isHttpOnly,
    this.path,
  });

  final String name;

  final Object? valueWire;

  final int? expiresDate;

  final bool? isSessionOnly;

  final String? domain;

  final Object? sameSiteWire;

  final bool? isSecure;

  final bool? isHttpOnly;

  final String? path;

  static const CookieLenses lenses = CookieLenses();

  static const String namePointer = '/name';

  static const String valueWirePointer = '/value';

  static const String expiresDatePointer = '/expiresDate';

  static const String isSessionOnlyPointer = '/isSessionOnly';

  static const String domainPointer = '/domain';

  static const String sameSiteWirePointer = '/sameSite';

  static const String isSecurePointer = '/isSecure';

  static const String isHttpOnlyPointer = '/isHttpOnly';

  static const String pathPointer = '/path';

  CookieCopyWith get copyWith => _CookieCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Cookie &&
        this.name == other.name &&
        this.valueWire == other.valueWire &&
        this.expiresDate == other.expiresDate &&
        this.isSessionOnly == other.isSessionOnly &&
        this.domain == other.domain &&
        this.sameSiteWire == other.sameSiteWire &&
        this.isSecure == other.isSecure &&
        this.isHttpOnly == other.isHttpOnly &&
        this.path == other.path;
  }

  @override
  int get hashCode => Object.hashAll([
    name,
    valueWire,
    expiresDate,
    isSessionOnly,
    domain,
    sameSiteWire,
    isSecure,
    isHttpOnly,
    path,
  ]);

  @override
  String toString() =>
      'Cookie(name: ${name}, valueWire: ${valueWire}, expiresDate: ${expiresDate}, isSessionOnly: ${isSessionOnly}, domain: ${domain}, sameSiteWire: ${sameSiteWire}, isSecure: ${isSecure}, isHttpOnly: ${isHttpOnly}, path: ${path})';

  dynamic get value => valueWire;

  HTTPCookieSameSitePolicy? get sameSite => _sameSiteFromJson(sameSiteWire);

  static ZorphyBoundaryResult<Cookie> fromWire(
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
      return BoundaryErr<Cookie>(
        targetType: 'Cookie',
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
          'name',
          'value',
          'expiresDate',
          'isSessionOnly',
          'domain',
          'sameSite',
          'isSecure',
          'isHttpOnly',
          'path',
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
    final Object? raw_name = rawMap['name'];
    final String? _name = _boundaryAs<String>(
      raw_name,
      namePointer,
      violations,
    );
    final Object? raw_valueWire = rawMap['value'];
    Object? _valueWire;
    if (raw_valueWire != null) {
      _valueWire = _boundaryAs<Object>(
        raw_valueWire,
        valueWirePointer,
        violations,
      );
    }
    final Object? raw_expiresDate = rawMap['expiresDate'];
    int? _expiresDate;
    if (raw_expiresDate != null) {
      _expiresDate = _boundaryAs<int>(
        raw_expiresDate,
        expiresDatePointer,
        violations,
      );
    }
    final Object? raw_isSessionOnly = rawMap['isSessionOnly'];
    bool? _isSessionOnly;
    if (raw_isSessionOnly != null) {
      _isSessionOnly = _boundaryAs<bool>(
        raw_isSessionOnly,
        isSessionOnlyPointer,
        violations,
      );
    }
    final Object? raw_domain = rawMap['domain'];
    String? _domain;
    if (raw_domain != null) {
      _domain = _boundaryAs<String>(raw_domain, domainPointer, violations);
    }
    final Object? raw_sameSiteWire = rawMap['sameSite'];
    Object? _sameSiteWire;
    if (raw_sameSiteWire != null) {
      _sameSiteWire = _boundaryAs<Object>(
        raw_sameSiteWire,
        sameSiteWirePointer,
        violations,
      );
    }
    final Object? raw_isSecure = rawMap['isSecure'];
    bool? _isSecure;
    if (raw_isSecure != null) {
      _isSecure = _boundaryAs<bool>(raw_isSecure, isSecurePointer, violations);
    }
    final Object? raw_isHttpOnly = rawMap['isHttpOnly'];
    bool? _isHttpOnly;
    if (raw_isHttpOnly != null) {
      _isHttpOnly = _boundaryAs<bool>(
        raw_isHttpOnly,
        isHttpOnlyPointer,
        violations,
      );
    }
    final Object? raw_path = rawMap['path'];
    String? _path;
    if (raw_path != null) {
      _path = _boundaryAs<String>(raw_path, pathPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<Cookie>(targetType: 'Cookie', violations: violations);
    }
    return BoundaryOk<Cookie>(
      Cookie.fromTrusted(
        name: _name!,
        valueWire: _valueWire,
        expiresDate: _expiresDate,
        isSessionOnly: _isSessionOnly,
        domain: _domain,
        sameSiteWire: _sameSiteWire,
        isSecure: _isSecure,
        isHttpOnly: _isHttpOnly,
        path: _path,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Cookie',
      );
    }
    final map = <String, Object?>{};
    map['name'] = this.name;
    final _valueWire = this.valueWire;
    if (_valueWire != null) {
      map['value'] = _valueWire;
    }
    final _expiresDate = this.expiresDate;
    if (_expiresDate != null) {
      map['expiresDate'] = _expiresDate;
    }
    final _isSessionOnly = this.isSessionOnly;
    if (_isSessionOnly != null) {
      map['isSessionOnly'] = _isSessionOnly;
    }
    final _domain = this.domain;
    if (_domain != null) {
      map['domain'] = _domain;
    }
    final _sameSiteWire = this.sameSiteWire;
    if (_sameSiteWire != null) {
      map['sameSite'] = _sameSiteWire;
    }
    final _isSecure = this.isSecure;
    if (_isSecure != null) {
      map['isSecure'] = _isSecure;
    }
    final _isHttpOnly = this.isHttpOnly;
    if (_isHttpOnly != null) {
      map['isHttpOnly'] = _isHttpOnly;
    }
    final _path = this.path;
    if (_path != null) {
      map['path'] = _path;
    }
    return map;
  }

  static ZorphyBoundaryResult<Cookie> fromJson(Map<String, dynamic> json) {
    return Cookie.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Cookie].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Cookie, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      namePointer => ZorphyLens<Cookie, Object?>(
        path: namePointer,
        get: (root) => root.name,
        set: (root, value) => root.copyWith(name: value as String),
      ),
      valueWirePointer => ZorphyLens<Cookie, Object?>(
        path: valueWirePointer,
        get: (root) => root.valueWire,
        set: (root, value) => root.copyWith(valueWire: value as Object?),
      ),
      expiresDatePointer => ZorphyLens<Cookie, Object?>(
        path: expiresDatePointer,
        get: (root) => root.expiresDate,
        set: (root, value) => root.copyWith(expiresDate: value as int?),
      ),
      isSessionOnlyPointer => ZorphyLens<Cookie, Object?>(
        path: isSessionOnlyPointer,
        get: (root) => root.isSessionOnly,
        set: (root, value) => root.copyWith(isSessionOnly: value as bool?),
      ),
      domainPointer => ZorphyLens<Cookie, Object?>(
        path: domainPointer,
        get: (root) => root.domain,
        set: (root, value) => root.copyWith(domain: value as String?),
      ),
      sameSiteWirePointer => ZorphyLens<Cookie, Object?>(
        path: sameSiteWirePointer,
        get: (root) => root.sameSiteWire,
        set: (root, value) => root.copyWith(sameSiteWire: value as Object?),
      ),
      isSecurePointer => ZorphyLens<Cookie, Object?>(
        path: isSecurePointer,
        get: (root) => root.isSecure,
        set: (root, value) => root.copyWith(isSecure: value as bool?),
      ),
      isHttpOnlyPointer => ZorphyLens<Cookie, Object?>(
        path: isHttpOnlyPointer,
        get: (root) => root.isHttpOnly,
        set: (root, value) => root.copyWith(isHttpOnly: value as bool?),
      ),
      pathPointer => ZorphyLens<Cookie, Object?>(
        path: pathPointer,
        get: (root) => root.path,
        set: (root, value) => root.copyWith(path: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class CookieCopyWith {
  Cookie call({
    String? name,
    Object? valueWire,
    int? expiresDate,
    bool? isSessionOnly,
    String? domain,
    Object? sameSiteWire,
    bool? isSecure,
    bool? isHttpOnly,
    String? path,
  });
}

final class _CookieCopyWith implements CookieCopyWith {
  const _CookieCopyWith(this._value);

  final Cookie _value;

  @override
  Cookie call({
    Object? name,
    Object? valueWire = _sentinel,
    Object? expiresDate = _sentinel,
    Object? isSessionOnly = _sentinel,
    Object? domain = _sentinel,
    Object? sameSiteWire = _sentinel,
    Object? isSecure = _sentinel,
    Object? isHttpOnly = _sentinel,
    Object? path = _sentinel,
  }) {
    _value;
    return Cookie.fromTrusted(
      name: name == null ? _value.name : name as String,
      valueWire: _zorphyCopyWithIdentical(valueWire, _sentinel)
          ? _value.valueWire
          : valueWire as Object?,
      expiresDate: _zorphyCopyWithIdentical(expiresDate, _sentinel)
          ? _value.expiresDate
          : expiresDate as int?,
      isSessionOnly: _zorphyCopyWithIdentical(isSessionOnly, _sentinel)
          ? _value.isSessionOnly
          : isSessionOnly as bool?,
      domain: _zorphyCopyWithIdentical(domain, _sentinel)
          ? _value.domain
          : domain as String?,
      sameSiteWire: _zorphyCopyWithIdentical(sameSiteWire, _sentinel)
          ? _value.sameSiteWire
          : sameSiteWire as Object?,
      isSecure: _zorphyCopyWithIdentical(isSecure, _sentinel)
          ? _value.isSecure
          : isSecure as bool?,
      isHttpOnly: _zorphyCopyWithIdentical(isHttpOnly, _sentinel)
          ? _value.isHttpOnly
          : isHttpOnly as bool?,
      path: _zorphyCopyWithIdentical(path, _sentinel)
          ? _value.path
          : path as String?,
    );
  }
}

class CookieMockData {
  CookieMockData._();

  static Cookie single({int seed = 0, int depth = 0}) {
    return Cookie.fromTrusted(
      name: 'name-${seed}',
      expiresDate: seed % 97 + 970,
      isSessionOnly: seed.isEven,
      domain: 'domain-${seed}',
      isSecure: (seed + 505) % 2 == 0,
      isHttpOnly: seed.isEven,
      path: 'path-${seed}',
    );
  }

  static Cookie? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Cookie> list({int count = 10}) {
    return List<Cookie>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [Cookie] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `Cookie.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CookieLenses {
  const CookieLenses();

  ZorphyLens<Cookie, String> get name => const ZorphyLens<Cookie, String>(
    path: Cookie.namePointer,
    get: _getName,
    set: _setName,
  );

  static String _getName(Cookie root) => root.name;

  static Cookie _setName(Cookie root, String value) =>
      root.copyWith(name: value);

  ZorphyLens<Cookie, Object?> get valueWire =>
      const ZorphyLens<Cookie, Object?>(
        path: Cookie.valueWirePointer,
        get: _getValueWire,
        set: _setValueWire,
      );

  static Object? _getValueWire(Cookie root) => root.valueWire;

  static Cookie _setValueWire(Cookie root, Object? value) =>
      root.copyWith(valueWire: value);

  ZorphyLens<Cookie, int?> get expiresDate => const ZorphyLens<Cookie, int?>(
    path: Cookie.expiresDatePointer,
    get: _getExpiresDate,
    set: _setExpiresDate,
  );

  static int? _getExpiresDate(Cookie root) => root.expiresDate;

  static Cookie _setExpiresDate(Cookie root, int? value) =>
      root.copyWith(expiresDate: value);

  ZorphyLens<Cookie, bool?> get isSessionOnly =>
      const ZorphyLens<Cookie, bool?>(
        path: Cookie.isSessionOnlyPointer,
        get: _getIsSessionOnly,
        set: _setIsSessionOnly,
      );

  static bool? _getIsSessionOnly(Cookie root) => root.isSessionOnly;

  static Cookie _setIsSessionOnly(Cookie root, bool? value) =>
      root.copyWith(isSessionOnly: value);

  ZorphyLens<Cookie, String?> get domain => const ZorphyLens<Cookie, String?>(
    path: Cookie.domainPointer,
    get: _getDomain,
    set: _setDomain,
  );

  static String? _getDomain(Cookie root) => root.domain;

  static Cookie _setDomain(Cookie root, String? value) =>
      root.copyWith(domain: value);

  ZorphyLens<Cookie, Object?> get sameSiteWire =>
      const ZorphyLens<Cookie, Object?>(
        path: Cookie.sameSiteWirePointer,
        get: _getSameSiteWire,
        set: _setSameSiteWire,
      );

  static Object? _getSameSiteWire(Cookie root) => root.sameSiteWire;

  static Cookie _setSameSiteWire(Cookie root, Object? value) =>
      root.copyWith(sameSiteWire: value);

  ZorphyLens<Cookie, bool?> get isSecure => const ZorphyLens<Cookie, bool?>(
    path: Cookie.isSecurePointer,
    get: _getIsSecure,
    set: _setIsSecure,
  );

  static bool? _getIsSecure(Cookie root) => root.isSecure;

  static Cookie _setIsSecure(Cookie root, bool? value) =>
      root.copyWith(isSecure: value);

  ZorphyLens<Cookie, bool?> get isHttpOnly => const ZorphyLens<Cookie, bool?>(
    path: Cookie.isHttpOnlyPointer,
    get: _getIsHttpOnly,
    set: _setIsHttpOnly,
  );

  static bool? _getIsHttpOnly(Cookie root) => root.isHttpOnly;

  static Cookie _setIsHttpOnly(Cookie root, bool? value) =>
      root.copyWith(isHttpOnly: value);

  ZorphyLens<Cookie, String?> get path => const ZorphyLens<Cookie, String?>(
    path: Cookie.pathPointer,
    get: _getPath,
    set: _setPath,
  );

  static String? _getPath(Cookie root) => root.path;

  static Cookie _setPath(Cookie root, String? value) =>
      root.copyWith(path: value);
}

/// Typed field descriptors over [Cookie] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CookieFields.all`.
abstract final class CookieFields {
  static const ZorphyField<Cookie, String> name = ZorphyField<Cookie, String>(
    name: 'name',
    jsonKey: 'name',
    pointer: Cookie.namePointer,
    get: _getName,
    set: _setName,
  );

  static const ZorphyField<Cookie, Object?> valueWire =
      ZorphyField<Cookie, Object?>(
        name: 'valueWire',
        jsonKey: 'value',
        pointer: Cookie.valueWirePointer,
        wireName: 'value',
        get: _getValueWire,
        set: _setValueWire,
      );

  static const ZorphyField<Cookie, int?> expiresDate =
      ZorphyField<Cookie, int?>(
        name: 'expiresDate',
        jsonKey: 'expiresDate',
        pointer: Cookie.expiresDatePointer,
        get: _getExpiresDate,
        set: _setExpiresDate,
      );

  static const ZorphyField<Cookie, bool?> isSessionOnly =
      ZorphyField<Cookie, bool?>(
        name: 'isSessionOnly',
        jsonKey: 'isSessionOnly',
        pointer: Cookie.isSessionOnlyPointer,
        get: _getIsSessionOnly,
        set: _setIsSessionOnly,
      );

  static const ZorphyField<Cookie, String?> domain =
      ZorphyField<Cookie, String?>(
        name: 'domain',
        jsonKey: 'domain',
        pointer: Cookie.domainPointer,
        get: _getDomain,
        set: _setDomain,
      );

  static const ZorphyField<Cookie, Object?> sameSiteWire =
      ZorphyField<Cookie, Object?>(
        name: 'sameSiteWire',
        jsonKey: 'sameSite',
        pointer: Cookie.sameSiteWirePointer,
        wireName: 'sameSite',
        get: _getSameSiteWire,
        set: _setSameSiteWire,
      );

  static const ZorphyField<Cookie, bool?> isSecure = ZorphyField<Cookie, bool?>(
    name: 'isSecure',
    jsonKey: 'isSecure',
    pointer: Cookie.isSecurePointer,
    get: _getIsSecure,
    set: _setIsSecure,
  );

  static const ZorphyField<Cookie, bool?> isHttpOnly =
      ZorphyField<Cookie, bool?>(
        name: 'isHttpOnly',
        jsonKey: 'isHttpOnly',
        pointer: Cookie.isHttpOnlyPointer,
        get: _getIsHttpOnly,
        set: _setIsHttpOnly,
      );

  static const ZorphyField<Cookie, String?> path = ZorphyField<Cookie, String?>(
    name: 'path',
    jsonKey: 'path',
    pointer: Cookie.pathPointer,
    get: _getPath,
    set: _setPath,
  );

  static final List<ZorphyField<Cookie, Object?>> all = List.unmodifiable([
    name.asObject,
    valueWire.asObject,
    expiresDate.asObject,
    isSessionOnly.asObject,
    domain.asObject,
    sameSiteWire.asObject,
    isSecure.asObject,
    isHttpOnly.asObject,
    path.asObject,
  ]);

  static String _getName(Cookie root) => root.name;

  static Cookie _setName(Cookie root, String value) =>
      root.copyWith(name: value);

  static Object? _getValueWire(Cookie root) => root.valueWire;

  static Cookie _setValueWire(Cookie root, Object? value) =>
      root.copyWith(valueWire: value);

  static int? _getExpiresDate(Cookie root) => root.expiresDate;

  static Cookie _setExpiresDate(Cookie root, int? value) =>
      root.copyWith(expiresDate: value);

  static bool? _getIsSessionOnly(Cookie root) => root.isSessionOnly;

  static Cookie _setIsSessionOnly(Cookie root, bool? value) =>
      root.copyWith(isSessionOnly: value);

  static String? _getDomain(Cookie root) => root.domain;

  static Cookie _setDomain(Cookie root, String? value) =>
      root.copyWith(domain: value);

  static Object? _getSameSiteWire(Cookie root) => root.sameSiteWire;

  static Cookie _setSameSiteWire(Cookie root, Object? value) =>
      root.copyWith(sameSiteWire: value);

  static bool? _getIsSecure(Cookie root) => root.isSecure;

  static Cookie _setIsSecure(Cookie root, bool? value) =>
      root.copyWith(isSecure: value);

  static bool? _getIsHttpOnly(Cookie root) => root.isHttpOnly;

  static Cookie _setIsHttpOnly(Cookie root, bool? value) =>
      root.copyWith(isHttpOnly: value);

  static String? _getPath(Cookie root) => root.path;

  static Cookie _setPath(Cookie root, String? value) =>
      root.copyWith(path: value);
}
