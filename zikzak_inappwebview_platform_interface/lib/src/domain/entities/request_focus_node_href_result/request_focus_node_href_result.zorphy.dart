// dart format width=80
part of 'request_focus_node_href_result.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class RequestFocusNodeHrefResult
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$RequestFocusNodeHrefResultRich {
  const RequestFocusNodeHrefResult.fromTrusted({
    this.urlWire,
    this.title,
    this.src,
  });

  final Object? urlWire;

  final String? title;

  final String? src;

  static const RequestFocusNodeHrefResultLenses lenses =
      RequestFocusNodeHrefResultLenses();

  static const String urlWirePointer = '/url';

  static const String titlePointer = '/title';

  static const String srcPointer = '/src';

  RequestFocusNodeHrefResultCopyWith get copyWith =>
      _RequestFocusNodeHrefResultCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RequestFocusNodeHrefResult &&
        this.urlWire == other.urlWire &&
        this.title == other.title &&
        this.src == other.src;
  }

  @override
  int get hashCode => Object.hashAll([urlWire, title, src]);

  @override
  String toString() =>
      'RequestFocusNodeHrefResult(urlWire: ${urlWire}, title: ${title}, src: ${src})';

  WebUri? get url => _urlFromJson(urlWire);

  static ZorphyBoundaryResult<RequestFocusNodeHrefResult> fromWire(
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
      return BoundaryErr<RequestFocusNodeHrefResult>(
        targetType: 'RequestFocusNodeHrefResult',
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
        if (!<String>{'url', 'title', 'src'}.contains(key)) {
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
    final Object? raw_title = rawMap['title'];
    String? _title;
    if (raw_title != null) {
      _title = _boundaryAs<String>(raw_title, titlePointer, violations);
    }
    final Object? raw_src = rawMap['src'];
    String? _src;
    if (raw_src != null) {
      _src = _boundaryAs<String>(raw_src, srcPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<RequestFocusNodeHrefResult>(
        targetType: 'RequestFocusNodeHrefResult',
        violations: violations,
      );
    }
    return BoundaryOk<RequestFocusNodeHrefResult>(
      RequestFocusNodeHrefResult.fromTrusted(
        urlWire: _urlWire,
        title: _title,
        src: _src,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding RequestFocusNodeHrefResult',
      );
    }
    final map = <String, Object?>{};
    final _urlWire = this.urlWire;
    if (_urlWire != null) {
      map['url'] = _urlWire;
    }
    final _title = this.title;
    if (_title != null) {
      map['title'] = _title;
    }
    final _src = this.src;
    if (_src != null) {
      map['src'] = _src;
    }
    return map;
  }

  static ZorphyBoundaryResult<RequestFocusNodeHrefResult> fromJson(
    Map<String, dynamic> json,
  ) {
    return RequestFocusNodeHrefResult.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [RequestFocusNodeHrefResult].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<RequestFocusNodeHrefResult, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      urlWirePointer => ZorphyLens<RequestFocusNodeHrefResult, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      titlePointer => ZorphyLens<RequestFocusNodeHrefResult, Object?>(
        path: titlePointer,
        get: (root) => root.title,
        set: (root, value) => root.copyWith(title: value as String?),
      ),
      srcPointer => ZorphyLens<RequestFocusNodeHrefResult, Object?>(
        path: srcPointer,
        get: (root) => root.src,
        set: (root, value) => root.copyWith(src: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class RequestFocusNodeHrefResultCopyWith {
  RequestFocusNodeHrefResult call({
    Object? urlWire,
    String? title,
    String? src,
  });
}

final class _RequestFocusNodeHrefResultCopyWith
    implements RequestFocusNodeHrefResultCopyWith {
  const _RequestFocusNodeHrefResultCopyWith(this._value);

  final RequestFocusNodeHrefResult _value;

  @override
  RequestFocusNodeHrefResult call({
    Object? urlWire = _sentinel,
    Object? title = _sentinel,
    Object? src = _sentinel,
  }) {
    _value;
    return RequestFocusNodeHrefResult.fromTrusted(
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      title: _zorphyCopyWithIdentical(title, _sentinel)
          ? _value.title
          : title as String?,
      src: _zorphyCopyWithIdentical(src, _sentinel)
          ? _value.src
          : src as String?,
    );
  }
}

class RequestFocusNodeHrefResultMockData {
  RequestFocusNodeHrefResultMockData._();

  static RequestFocusNodeHrefResult single({int seed = 0, int depth = 0}) {
    return RequestFocusNodeHrefResult.fromTrusted(
      title: 'title-${seed}',
      src: 'src-${seed}',
    );
  }

  static RequestFocusNodeHrefResult? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<RequestFocusNodeHrefResult> list({int count = 10}) {
    return List<RequestFocusNodeHrefResult>.generate(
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

/// Typed lenses over [RequestFocusNodeHrefResult] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `RequestFocusNodeHrefResult.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class RequestFocusNodeHrefResultLenses {
  const RequestFocusNodeHrefResultLenses();

  ZorphyLens<RequestFocusNodeHrefResult, Object?> get urlWire =>
      const ZorphyLens<RequestFocusNodeHrefResult, Object?>(
        path: RequestFocusNodeHrefResult.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(RequestFocusNodeHrefResult root) => root.urlWire;

  static RequestFocusNodeHrefResult _setUrlWire(
    RequestFocusNodeHrefResult root,
    Object? value,
  ) => root.copyWith(urlWire: value);

  ZorphyLens<RequestFocusNodeHrefResult, String?> get title =>
      const ZorphyLens<RequestFocusNodeHrefResult, String?>(
        path: RequestFocusNodeHrefResult.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static String? _getTitle(RequestFocusNodeHrefResult root) => root.title;

  static RequestFocusNodeHrefResult _setTitle(
    RequestFocusNodeHrefResult root,
    String? value,
  ) => root.copyWith(title: value);

  ZorphyLens<RequestFocusNodeHrefResult, String?> get src =>
      const ZorphyLens<RequestFocusNodeHrefResult, String?>(
        path: RequestFocusNodeHrefResult.srcPointer,
        get: _getSrc,
        set: _setSrc,
      );

  static String? _getSrc(RequestFocusNodeHrefResult root) => root.src;

  static RequestFocusNodeHrefResult _setSrc(
    RequestFocusNodeHrefResult root,
    String? value,
  ) => root.copyWith(src: value);
}

/// Typed field descriptors over [RequestFocusNodeHrefResult] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `RequestFocusNodeHrefResultFields.all`.
abstract final class RequestFocusNodeHrefResultFields {
  static const ZorphyField<RequestFocusNodeHrefResult, Object?> urlWire =
      ZorphyField<RequestFocusNodeHrefResult, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: RequestFocusNodeHrefResult.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<RequestFocusNodeHrefResult, String?> title =
      ZorphyField<RequestFocusNodeHrefResult, String?>(
        name: 'title',
        jsonKey: 'title',
        pointer: RequestFocusNodeHrefResult.titlePointer,
        get: _getTitle,
        set: _setTitle,
      );

  static const ZorphyField<RequestFocusNodeHrefResult, String?> src =
      ZorphyField<RequestFocusNodeHrefResult, String?>(
        name: 'src',
        jsonKey: 'src',
        pointer: RequestFocusNodeHrefResult.srcPointer,
        get: _getSrc,
        set: _setSrc,
      );

  static final List<ZorphyField<RequestFocusNodeHrefResult, Object?>> all =
      List.unmodifiable([urlWire.asObject, title.asObject, src.asObject]);

  static Object? _getUrlWire(RequestFocusNodeHrefResult root) => root.urlWire;

  static RequestFocusNodeHrefResult _setUrlWire(
    RequestFocusNodeHrefResult root,
    Object? value,
  ) => root.copyWith(urlWire: value);

  static String? _getTitle(RequestFocusNodeHrefResult root) => root.title;

  static RequestFocusNodeHrefResult _setTitle(
    RequestFocusNodeHrefResult root,
    String? value,
  ) => root.copyWith(title: value);

  static String? _getSrc(RequestFocusNodeHrefResult root) => root.src;

  static RequestFocusNodeHrefResult _setSrc(
    RequestFocusNodeHrefResult root,
    String? value,
  ) => root.copyWith(src: value);
}
