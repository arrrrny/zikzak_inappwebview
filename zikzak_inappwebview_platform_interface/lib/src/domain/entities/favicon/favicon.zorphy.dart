// dart format width=80
part of 'favicon.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class Favicon
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$FaviconRich {
  const Favicon.fromTrusted({this.urlWire, this.rel, this.width, this.height});

  final Object? urlWire;

  final String? rel;

  final int? width;

  final int? height;

  static const FaviconLenses lenses = FaviconLenses();

  static const String urlWirePointer = '/url';

  static const String relPointer = '/rel';

  static const String widthPointer = '/width';

  static const String heightPointer = '/height';

  FaviconCopyWith get copyWith => _FaviconCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Favicon &&
        this.urlWire == other.urlWire &&
        this.rel == other.rel &&
        this.width == other.width &&
        this.height == other.height;
  }

  @override
  int get hashCode => Object.hashAll([urlWire, rel, width, height]);

  @override
  String toString() =>
      'Favicon(urlWire: ${urlWire}, rel: ${rel}, width: ${width}, height: ${height})';

  WebUri get url => _urlFromJson(urlWire);

  static ZorphyBoundaryResult<Favicon> fromWire(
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
      return BoundaryErr<Favicon>(
        targetType: 'Favicon',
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
        if (!<String>{'url', 'rel', 'width', 'height'}.contains(key)) {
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
    final Object? raw_rel = rawMap['rel'];
    String? _rel;
    if (raw_rel != null) {
      _rel = _boundaryAs<String>(raw_rel, relPointer, violations);
    }
    final Object? raw_width = rawMap['width'];
    int? _width;
    if (raw_width != null) {
      _width = _boundaryAs<int>(raw_width, widthPointer, violations);
    }
    final Object? raw_height = rawMap['height'];
    int? _height;
    if (raw_height != null) {
      _height = _boundaryAs<int>(raw_height, heightPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<Favicon>(
        targetType: 'Favicon',
        violations: violations,
      );
    }
    return BoundaryOk<Favicon>(
      Favicon.fromTrusted(
        urlWire: _urlWire,
        rel: _rel,
        width: _width,
        height: _height,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding Favicon',
      );
    }
    final map = <String, Object?>{};
    final _urlWire = this.urlWire;
    if (_urlWire != null) {
      map['url'] = _urlWire;
    }
    final _rel = this.rel;
    if (_rel != null) {
      map['rel'] = _rel;
    }
    final _width = this.width;
    if (_width != null) {
      map['width'] = _width;
    }
    final _height = this.height;
    if (_height != null) {
      map['height'] = _height;
    }
    return map;
  }

  static ZorphyBoundaryResult<Favicon> fromJson(Map<String, dynamic> json) {
    return Favicon.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [Favicon].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<Favicon, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlWirePointer => ZorphyLens<Favicon, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      relPointer => ZorphyLens<Favicon, Object?>(
        path: relPointer,
        get: (root) => root.rel,
        set: (root, value) => root.copyWith(rel: value as String?),
      ),
      widthPointer => ZorphyLens<Favicon, Object?>(
        path: widthPointer,
        get: (root) => root.width,
        set: (root, value) => root.copyWith(width: value as int?),
      ),
      heightPointer => ZorphyLens<Favicon, Object?>(
        path: heightPointer,
        get: (root) => root.height,
        set: (root, value) => root.copyWith(height: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class FaviconCopyWith {
  Favicon call({Object? urlWire, String? rel, int? width, int? height});
}

final class _FaviconCopyWith implements FaviconCopyWith {
  const _FaviconCopyWith(this._value);

  final Favicon _value;

  @override
  Favicon call({
    Object? urlWire = _sentinel,
    Object? rel = _sentinel,
    Object? width = _sentinel,
    Object? height = _sentinel,
  }) {
    _value;
    return Favicon.fromTrusted(
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      rel: _zorphyCopyWithIdentical(rel, _sentinel)
          ? _value.rel
          : rel as String?,
      width: _zorphyCopyWithIdentical(width, _sentinel)
          ? _value.width
          : width as int?,
      height: _zorphyCopyWithIdentical(height, _sentinel)
          ? _value.height
          : height as int?,
    );
  }
}

class FaviconMockData {
  FaviconMockData._();

  static Favicon single({int seed = 0, int depth = 0}) {
    return Favicon.fromTrusted(
      rel: 'rel-${seed}',
      width: seed % 97 + 854,
      height: seed % 97 + 703,
    );
  }

  static Favicon? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<Favicon> list({int count = 10}) {
    return List<Favicon>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [Favicon] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `Favicon.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class FaviconLenses {
  const FaviconLenses();

  ZorphyLens<Favicon, Object?> get urlWire =>
      const ZorphyLens<Favicon, Object?>(
        path: Favicon.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(Favicon root) => root.urlWire;

  static Favicon _setUrlWire(Favicon root, Object? value) =>
      root.copyWith(urlWire: value);

  ZorphyLens<Favicon, String?> get rel => const ZorphyLens<Favicon, String?>(
    path: Favicon.relPointer,
    get: _getRel,
    set: _setRel,
  );

  static String? _getRel(Favicon root) => root.rel;

  static Favicon _setRel(Favicon root, String? value) =>
      root.copyWith(rel: value);

  ZorphyLens<Favicon, int?> get width => const ZorphyLens<Favicon, int?>(
    path: Favicon.widthPointer,
    get: _getWidth,
    set: _setWidth,
  );

  static int? _getWidth(Favicon root) => root.width;

  static Favicon _setWidth(Favicon root, int? value) =>
      root.copyWith(width: value);

  ZorphyLens<Favicon, int?> get height => const ZorphyLens<Favicon, int?>(
    path: Favicon.heightPointer,
    get: _getHeight,
    set: _setHeight,
  );

  static int? _getHeight(Favicon root) => root.height;

  static Favicon _setHeight(Favicon root, int? value) =>
      root.copyWith(height: value);
}

/// Typed field descriptors over [Favicon] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `FaviconFields.all`.
abstract final class FaviconFields {
  static const ZorphyField<Favicon, Object?> urlWire =
      ZorphyField<Favicon, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: Favicon.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<Favicon, String?> rel =
      ZorphyField<Favicon, String?>(
        name: 'rel',
        jsonKey: 'rel',
        pointer: Favicon.relPointer,
        get: _getRel,
        set: _setRel,
      );

  static const ZorphyField<Favicon, int?> width = ZorphyField<Favicon, int?>(
    name: 'width',
    jsonKey: 'width',
    pointer: Favicon.widthPointer,
    get: _getWidth,
    set: _setWidth,
  );

  static const ZorphyField<Favicon, int?> height = ZorphyField<Favicon, int?>(
    name: 'height',
    jsonKey: 'height',
    pointer: Favicon.heightPointer,
    get: _getHeight,
    set: _setHeight,
  );

  static final List<ZorphyField<Favicon, Object?>> all = List.unmodifiable([
    urlWire.asObject,
    rel.asObject,
    width.asObject,
    height.asObject,
  ]);

  static Object? _getUrlWire(Favicon root) => root.urlWire;

  static Favicon _setUrlWire(Favicon root, Object? value) =>
      root.copyWith(urlWire: value);

  static String? _getRel(Favicon root) => root.rel;

  static Favicon _setRel(Favicon root, String? value) =>
      root.copyWith(rel: value);

  static int? _getWidth(Favicon root) => root.width;

  static Favicon _setWidth(Favicon root, int? value) =>
      root.copyWith(width: value);

  static int? _getHeight(Favicon root) => root.height;

  static Favicon _setHeight(Favicon root, int? value) =>
      root.copyWith(height: value);
}
