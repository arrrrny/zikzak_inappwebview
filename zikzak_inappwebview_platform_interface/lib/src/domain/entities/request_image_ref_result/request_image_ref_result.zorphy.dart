// dart format width=80
part of 'request_image_ref_result.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class RequestImageRefResult
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$RequestImageRefResultRich {
  const RequestImageRefResult.fromTrusted({this.urlWire});

  final Object? urlWire;

  static const RequestImageRefResultLenses lenses =
      RequestImageRefResultLenses();

  static const String urlWirePointer = '/url';

  RequestImageRefResultCopyWith get copyWith =>
      _RequestImageRefResultCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RequestImageRefResult && this.urlWire == other.urlWire;
  }

  @override
  int get hashCode => Object.hashAll([urlWire]);

  @override
  String toString() => 'RequestImageRefResult(urlWire: ${urlWire})';

  WebUri? get url => _urlFromJson(urlWire);

  static ZorphyBoundaryResult<RequestImageRefResult> fromWire(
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
      return BoundaryErr<RequestImageRefResult>(
        targetType: 'RequestImageRefResult',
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
        if (!<String>{'url'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<RequestImageRefResult>(
        targetType: 'RequestImageRefResult',
        violations: violations,
      );
    }
    return BoundaryOk<RequestImageRefResult>(
      RequestImageRefResult.fromTrusted(urlWire: _urlWire),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding RequestImageRefResult',
      );
    }
    final map = <String, Object?>{};
    final _urlWire = this.urlWire;
    if (_urlWire != null) {
      map['url'] = _urlWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<RequestImageRefResult> fromJson(
    Map<String, dynamic> json,
  ) {
    return RequestImageRefResult.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [RequestImageRefResult].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<RequestImageRefResult, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      urlWirePointer => ZorphyLens<RequestImageRefResult, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class RequestImageRefResultCopyWith {
  RequestImageRefResult call({Object? urlWire});
}

final class _RequestImageRefResultCopyWith
    implements RequestImageRefResultCopyWith {
  const _RequestImageRefResultCopyWith(this._value);

  final RequestImageRefResult _value;

  @override
  RequestImageRefResult call({Object? urlWire = _sentinel}) {
    _value;
    return RequestImageRefResult.fromTrusted(
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
    );
  }
}

class RequestImageRefResultMockData {
  RequestImageRefResultMockData._();

  static RequestImageRefResult single({int seed = 0, int depth = 0}) {
    return RequestImageRefResult.fromTrusted();
  }

  static RequestImageRefResult? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<RequestImageRefResult> list({int count = 10}) {
    return List<RequestImageRefResult>.generate(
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

/// Typed lenses over [RequestImageRefResult] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `RequestImageRefResult.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class RequestImageRefResultLenses {
  const RequestImageRefResultLenses();

  ZorphyLens<RequestImageRefResult, Object?> get urlWire =>
      const ZorphyLens<RequestImageRefResult, Object?>(
        path: RequestImageRefResult.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(RequestImageRefResult root) => root.urlWire;

  static RequestImageRefResult _setUrlWire(
    RequestImageRefResult root,
    Object? value,
  ) => root.copyWith(urlWire: value);
}

/// Typed field descriptors over [RequestImageRefResult] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `RequestImageRefResultFields.all`.
abstract final class RequestImageRefResultFields {
  static const ZorphyField<RequestImageRefResult, Object?> urlWire =
      ZorphyField<RequestImageRefResult, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: RequestImageRefResult.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static final List<ZorphyField<RequestImageRefResult, Object?>> all =
      List.unmodifiable([urlWire.asObject]);

  static Object? _getUrlWire(RequestImageRefResult root) => root.urlWire;

  static RequestImageRefResult _setUrlWire(
    RequestImageRefResult root,
    Object? value,
  ) => root.copyWith(urlWire: value);
}
