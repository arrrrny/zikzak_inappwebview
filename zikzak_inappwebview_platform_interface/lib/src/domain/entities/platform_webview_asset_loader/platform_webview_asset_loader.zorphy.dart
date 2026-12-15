// dart format width=80
part of 'platform_webview_asset_loader.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebViewAssetLoader
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$WebViewAssetLoaderRich {
  const WebViewAssetLoader.fromTrusted({
    this.domain,
    this.httpAllowed,
    this.pathHandlersWire,
  });

  final String? domain;

  final bool? httpAllowed;

  final Object? pathHandlersWire;

  static const WebViewAssetLoaderLenses lenses = WebViewAssetLoaderLenses();

  static const String domainPointer = '/domain';

  static const String httpAllowedPointer = '/httpAllowed';

  static const String pathHandlersWirePointer = '/pathHandlers';

  WebViewAssetLoaderCopyWith get copyWith => _WebViewAssetLoaderCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebViewAssetLoader &&
        this.domain == other.domain &&
        this.httpAllowed == other.httpAllowed &&
        this.pathHandlersWire == other.pathHandlersWire;
  }

  @override
  int get hashCode => Object.hashAll([domain, httpAllowed, pathHandlersWire]);

  @override
  String toString() =>
      'WebViewAssetLoader(domain: ${domain}, httpAllowed: ${httpAllowed}, pathHandlersWire: ${pathHandlersWire})';

  List<PlatformPathHandler>? get pathHandlers =>
      _pathHandlersFromJson(pathHandlersWire);

  static ZorphyBoundaryResult<WebViewAssetLoader> fromWire(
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
      return BoundaryErr<WebViewAssetLoader>(
        targetType: 'WebViewAssetLoader',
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
        if (!<String>{'domain', 'httpAllowed', 'pathHandlers'}.contains(key)) {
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
    final Object? raw_domain = rawMap['domain'];
    String? _domain;
    if (raw_domain != null) {
      _domain = _boundaryAs<String>(raw_domain, domainPointer, violations);
    }
    final Object? raw_httpAllowed = rawMap['httpAllowed'];
    bool? _httpAllowed;
    if (raw_httpAllowed != null) {
      _httpAllowed = _boundaryAs<bool>(
        raw_httpAllowed,
        httpAllowedPointer,
        violations,
      );
    }
    final Object? raw_pathHandlersWire = rawMap['pathHandlers'];
    Object? _pathHandlersWire;
    if (raw_pathHandlersWire != null) {
      _pathHandlersWire = _boundaryAs<Object>(
        raw_pathHandlersWire,
        pathHandlersWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebViewAssetLoader>(
        targetType: 'WebViewAssetLoader',
        violations: violations,
      );
    }
    return BoundaryOk<WebViewAssetLoader>(
      WebViewAssetLoader.fromTrusted(
        domain: _domain,
        httpAllowed: _httpAllowed,
        pathHandlersWire: _pathHandlersWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebViewAssetLoader',
      );
    }
    final map = <String, Object?>{};
    final _domain = this.domain;
    if (_domain != null) {
      map['domain'] = _domain;
    }
    final _httpAllowed = this.httpAllowed;
    if (_httpAllowed != null) {
      map['httpAllowed'] = _httpAllowed;
    }
    final _pathHandlersWire = this.pathHandlersWire;
    if (_pathHandlersWire != null) {
      map['pathHandlers'] = _pathHandlersWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebViewAssetLoader> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebViewAssetLoader.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebViewAssetLoader].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebViewAssetLoader, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      domainPointer => ZorphyLens<WebViewAssetLoader, Object?>(
        path: domainPointer,
        get: (root) => root.domain,
        set: (root, value) => root.copyWith(domain: value as String?),
      ),
      httpAllowedPointer => ZorphyLens<WebViewAssetLoader, Object?>(
        path: httpAllowedPointer,
        get: (root) => root.httpAllowed,
        set: (root, value) => root.copyWith(httpAllowed: value as bool?),
      ),
      pathHandlersWirePointer => ZorphyLens<WebViewAssetLoader, Object?>(
        path: pathHandlersWirePointer,
        get: (root) => root.pathHandlersWire,
        set: (root, value) => root.copyWith(pathHandlersWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebViewAssetLoaderCopyWith {
  WebViewAssetLoader call({
    String? domain,
    bool? httpAllowed,
    Object? pathHandlersWire,
  });
}

final class _WebViewAssetLoaderCopyWith implements WebViewAssetLoaderCopyWith {
  const _WebViewAssetLoaderCopyWith(this._value);

  final WebViewAssetLoader _value;

  @override
  WebViewAssetLoader call({
    Object? domain = _sentinel,
    Object? httpAllowed = _sentinel,
    Object? pathHandlersWire = _sentinel,
  }) {
    _value;
    return WebViewAssetLoader.fromTrusted(
      domain: _zorphyCopyWithIdentical(domain, _sentinel)
          ? _value.domain
          : domain as String?,
      httpAllowed: _zorphyCopyWithIdentical(httpAllowed, _sentinel)
          ? _value.httpAllowed
          : httpAllowed as bool?,
      pathHandlersWire: _zorphyCopyWithIdentical(pathHandlersWire, _sentinel)
          ? _value.pathHandlersWire
          : pathHandlersWire as Object?,
    );
  }
}

class WebViewAssetLoaderMockData {
  WebViewAssetLoaderMockData._();

  static WebViewAssetLoader single({int seed = 0, int depth = 0}) {
    return WebViewAssetLoader.fromTrusted(
      domain: 'domain-${seed}',
      httpAllowed: seed.isEven,
    );
  }

  static WebViewAssetLoader? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebViewAssetLoader> list({int count = 10}) {
    return List<WebViewAssetLoader>.generate(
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

/// Typed lenses over [WebViewAssetLoader] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebViewAssetLoader.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebViewAssetLoaderLenses {
  const WebViewAssetLoaderLenses();

  ZorphyLens<WebViewAssetLoader, String?> get domain =>
      const ZorphyLens<WebViewAssetLoader, String?>(
        path: WebViewAssetLoader.domainPointer,
        get: _getDomain,
        set: _setDomain,
      );

  static String? _getDomain(WebViewAssetLoader root) => root.domain;

  static WebViewAssetLoader _setDomain(
    WebViewAssetLoader root,
    String? value,
  ) => root.copyWith(domain: value);

  ZorphyLens<WebViewAssetLoader, bool?> get httpAllowed =>
      const ZorphyLens<WebViewAssetLoader, bool?>(
        path: WebViewAssetLoader.httpAllowedPointer,
        get: _getHttpAllowed,
        set: _setHttpAllowed,
      );

  static bool? _getHttpAllowed(WebViewAssetLoader root) => root.httpAllowed;

  static WebViewAssetLoader _setHttpAllowed(
    WebViewAssetLoader root,
    bool? value,
  ) => root.copyWith(httpAllowed: value);

  ZorphyLens<WebViewAssetLoader, Object?> get pathHandlersWire =>
      const ZorphyLens<WebViewAssetLoader, Object?>(
        path: WebViewAssetLoader.pathHandlersWirePointer,
        get: _getPathHandlersWire,
        set: _setPathHandlersWire,
      );

  static Object? _getPathHandlersWire(WebViewAssetLoader root) =>
      root.pathHandlersWire;

  static WebViewAssetLoader _setPathHandlersWire(
    WebViewAssetLoader root,
    Object? value,
  ) => root.copyWith(pathHandlersWire: value);
}

/// Typed field descriptors over [WebViewAssetLoader] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebViewAssetLoaderFields.all`.
abstract final class WebViewAssetLoaderFields {
  static const ZorphyField<WebViewAssetLoader, String?> domain =
      ZorphyField<WebViewAssetLoader, String?>(
        name: 'domain',
        jsonKey: 'domain',
        pointer: WebViewAssetLoader.domainPointer,
        get: _getDomain,
        set: _setDomain,
      );

  static const ZorphyField<WebViewAssetLoader, bool?> httpAllowed =
      ZorphyField<WebViewAssetLoader, bool?>(
        name: 'httpAllowed',
        jsonKey: 'httpAllowed',
        pointer: WebViewAssetLoader.httpAllowedPointer,
        get: _getHttpAllowed,
        set: _setHttpAllowed,
      );

  static const ZorphyField<WebViewAssetLoader, Object?> pathHandlersWire =
      ZorphyField<WebViewAssetLoader, Object?>(
        name: 'pathHandlersWire',
        jsonKey: 'pathHandlers',
        pointer: WebViewAssetLoader.pathHandlersWirePointer,
        wireName: 'pathHandlers',
        get: _getPathHandlersWire,
        set: _setPathHandlersWire,
      );

  static final List<ZorphyField<WebViewAssetLoader, Object?>> all =
      List.unmodifiable([
        domain.asObject,
        httpAllowed.asObject,
        pathHandlersWire.asObject,
      ]);

  static String? _getDomain(WebViewAssetLoader root) => root.domain;

  static WebViewAssetLoader _setDomain(
    WebViewAssetLoader root,
    String? value,
  ) => root.copyWith(domain: value);

  static bool? _getHttpAllowed(WebViewAssetLoader root) => root.httpAllowed;

  static WebViewAssetLoader _setHttpAllowed(
    WebViewAssetLoader root,
    bool? value,
  ) => root.copyWith(httpAllowed: value);

  static Object? _getPathHandlersWire(WebViewAssetLoader root) =>
      root.pathHandlersWire;

  static WebViewAssetLoader _setPathHandlersWire(
    WebViewAssetLoader root,
    Object? value,
  ) => root.copyWith(pathHandlersWire: value);
}
