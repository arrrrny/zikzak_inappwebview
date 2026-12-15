// dart format width=80
part of 'web_resource_error.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebResourceError
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$WebResourceErrorRich {
  const WebResourceError.fromTrusted({this.typeWire, this.description});

  final Object? typeWire;

  final String? description;

  static const WebResourceErrorLenses lenses = WebResourceErrorLenses();

  static const String typeWirePointer = '/type';

  static const String descriptionPointer = '/description';

  WebResourceErrorCopyWith get copyWith => _WebResourceErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebResourceError &&
        this.typeWire == other.typeWire &&
        this.description == other.description;
  }

  @override
  int get hashCode => Object.hashAll([typeWire, description]);

  @override
  String toString() =>
      'WebResourceError(typeWire: ${typeWire}, description: ${description})';

  WebResourceErrorType? get type => _typeFromJson(typeWire);

  static ZorphyBoundaryResult<WebResourceError> fromWire(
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
      return BoundaryErr<WebResourceError>(
        targetType: 'WebResourceError',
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
        if (!<String>{'type', 'description'}.contains(key)) {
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
    final Object? raw_typeWire = rawMap['type'];
    Object? _typeWire;
    if (raw_typeWire != null) {
      _typeWire = _boundaryAs<Object>(
        raw_typeWire,
        typeWirePointer,
        violations,
      );
    }
    final Object? raw_description = rawMap['description'];
    String? _description;
    if (raw_description != null) {
      _description = _boundaryAs<String>(
        raw_description,
        descriptionPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebResourceError>(
        targetType: 'WebResourceError',
        violations: violations,
      );
    }
    return BoundaryOk<WebResourceError>(
      WebResourceError.fromTrusted(
        typeWire: _typeWire,
        description: _description,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebResourceError',
      );
    }
    final map = <String, Object?>{};
    final _typeWire = this.typeWire;
    if (_typeWire != null) {
      map['type'] = _typeWire;
    }
    final _description = this.description;
    if (_description != null) {
      map['description'] = _description;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebResourceError> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebResourceError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebResourceError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebResourceError, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      typeWirePointer => ZorphyLens<WebResourceError, Object?>(
        path: typeWirePointer,
        get: (root) => root.typeWire,
        set: (root, value) => root.copyWith(typeWire: value as Object?),
      ),
      descriptionPointer => ZorphyLens<WebResourceError, Object?>(
        path: descriptionPointer,
        get: (root) => root.description,
        set: (root, value) => root.copyWith(description: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebResourceErrorCopyWith {
  WebResourceError call({Object? typeWire, String? description});
}

final class _WebResourceErrorCopyWith implements WebResourceErrorCopyWith {
  const _WebResourceErrorCopyWith(this._value);

  final WebResourceError _value;

  @override
  WebResourceError call({
    Object? typeWire = _sentinel,
    Object? description = _sentinel,
  }) {
    _value;
    return WebResourceError.fromTrusted(
      typeWire: _zorphyCopyWithIdentical(typeWire, _sentinel)
          ? _value.typeWire
          : typeWire as Object?,
      description: _zorphyCopyWithIdentical(description, _sentinel)
          ? _value.description
          : description as String?,
    );
  }
}

class WebResourceErrorMockData {
  WebResourceErrorMockData._();

  static WebResourceError single({int seed = 0, int depth = 0}) {
    return WebResourceError.fromTrusted(description: 'description-${seed}');
  }

  static WebResourceError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebResourceError> list({int count = 10}) {
    return List<WebResourceError>.generate(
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

/// Typed lenses over [WebResourceError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebResourceError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebResourceErrorLenses {
  const WebResourceErrorLenses();

  ZorphyLens<WebResourceError, Object?> get typeWire =>
      const ZorphyLens<WebResourceError, Object?>(
        path: WebResourceError.typeWirePointer,
        get: _getTypeWire,
        set: _setTypeWire,
      );

  static Object? _getTypeWire(WebResourceError root) => root.typeWire;

  static WebResourceError _setTypeWire(WebResourceError root, Object? value) =>
      root.copyWith(typeWire: value);

  ZorphyLens<WebResourceError, String?> get description =>
      const ZorphyLens<WebResourceError, String?>(
        path: WebResourceError.descriptionPointer,
        get: _getDescription,
        set: _setDescription,
      );

  static String? _getDescription(WebResourceError root) => root.description;

  static WebResourceError _setDescription(
    WebResourceError root,
    String? value,
  ) => root.copyWith(description: value);
}

/// Typed field descriptors over [WebResourceError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebResourceErrorFields.all`.
abstract final class WebResourceErrorFields {
  static const ZorphyField<WebResourceError, Object?> typeWire =
      ZorphyField<WebResourceError, Object?>(
        name: 'typeWire',
        jsonKey: 'type',
        pointer: WebResourceError.typeWirePointer,
        wireName: 'type',
        get: _getTypeWire,
        set: _setTypeWire,
      );

  static const ZorphyField<WebResourceError, String?> description =
      ZorphyField<WebResourceError, String?>(
        name: 'description',
        jsonKey: 'description',
        pointer: WebResourceError.descriptionPointer,
        get: _getDescription,
        set: _setDescription,
      );

  static final List<ZorphyField<WebResourceError, Object?>> all =
      List.unmodifiable([typeWire.asObject, description.asObject]);

  static Object? _getTypeWire(WebResourceError root) => root.typeWire;

  static WebResourceError _setTypeWire(WebResourceError root, Object? value) =>
      root.copyWith(typeWire: value);

  static String? _getDescription(WebResourceError root) => root.description;

  static WebResourceError _setDescription(
    WebResourceError root,
    String? value,
  ) => root.copyWith(description: value);
}
