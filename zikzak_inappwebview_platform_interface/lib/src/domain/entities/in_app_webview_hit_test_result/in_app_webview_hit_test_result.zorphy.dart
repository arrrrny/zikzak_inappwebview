// dart format width=80
part of 'in_app_webview_hit_test_result.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class InAppWebViewHitTestResult
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$InAppWebViewHitTestResultRich {
  const InAppWebViewHitTestResult.fromTrusted({this.typeWire, this.extra});

  final Object? typeWire;

  final String? extra;

  static const InAppWebViewHitTestResultLenses lenses =
      InAppWebViewHitTestResultLenses();

  static const String typeWirePointer = '/type';

  static const String extraPointer = '/extra';

  InAppWebViewHitTestResultCopyWith get copyWith =>
      _InAppWebViewHitTestResultCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InAppWebViewHitTestResult &&
        this.typeWire == other.typeWire &&
        this.extra == other.extra;
  }

  @override
  int get hashCode => Object.hashAll([typeWire, extra]);

  @override
  String toString() =>
      'InAppWebViewHitTestResult(typeWire: ${typeWire}, extra: ${extra})';

  InAppWebViewHitTestResultType? get type => _typeFromJson(typeWire);

  static ZorphyBoundaryResult<InAppWebViewHitTestResult> fromWire(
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
      return BoundaryErr<InAppWebViewHitTestResult>(
        targetType: 'InAppWebViewHitTestResult',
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
        if (!<String>{'type', 'extra'}.contains(key)) {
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
    final Object? raw_extra = rawMap['extra'];
    String? _extra;
    if (raw_extra != null) {
      _extra = _boundaryAs<String>(raw_extra, extraPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<InAppWebViewHitTestResult>(
        targetType: 'InAppWebViewHitTestResult',
        violations: violations,
      );
    }
    return BoundaryOk<InAppWebViewHitTestResult>(
      InAppWebViewHitTestResult.fromTrusted(typeWire: _typeWire, extra: _extra),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding InAppWebViewHitTestResult',
      );
    }
    final map = <String, Object?>{};
    final _typeWire = this.typeWire;
    if (_typeWire != null) {
      map['type'] = _typeWire;
    }
    final _extra = this.extra;
    if (_extra != null) {
      map['extra'] = _extra;
    }
    return map;
  }

  static ZorphyBoundaryResult<InAppWebViewHitTestResult> fromJson(
    Map<String, dynamic> json,
  ) {
    return InAppWebViewHitTestResult.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [InAppWebViewHitTestResult].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<InAppWebViewHitTestResult, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      typeWirePointer => ZorphyLens<InAppWebViewHitTestResult, Object?>(
        path: typeWirePointer,
        get: (root) => root.typeWire,
        set: (root, value) => root.copyWith(typeWire: value as Object?),
      ),
      extraPointer => ZorphyLens<InAppWebViewHitTestResult, Object?>(
        path: extraPointer,
        get: (root) => root.extra,
        set: (root, value) => root.copyWith(extra: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class InAppWebViewHitTestResultCopyWith {
  InAppWebViewHitTestResult call({Object? typeWire, String? extra});
}

final class _InAppWebViewHitTestResultCopyWith
    implements InAppWebViewHitTestResultCopyWith {
  const _InAppWebViewHitTestResultCopyWith(this._value);

  final InAppWebViewHitTestResult _value;

  @override
  InAppWebViewHitTestResult call({
    Object? typeWire = _sentinel,
    Object? extra = _sentinel,
  }) {
    _value;
    return InAppWebViewHitTestResult.fromTrusted(
      typeWire: _zorphyCopyWithIdentical(typeWire, _sentinel)
          ? _value.typeWire
          : typeWire as Object?,
      extra: _zorphyCopyWithIdentical(extra, _sentinel)
          ? _value.extra
          : extra as String?,
    );
  }
}

class InAppWebViewHitTestResultMockData {
  InAppWebViewHitTestResultMockData._();

  static InAppWebViewHitTestResult single({int seed = 0, int depth = 0}) {
    return InAppWebViewHitTestResult.fromTrusted(extra: 'extra-${seed}');
  }

  static InAppWebViewHitTestResult? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<InAppWebViewHitTestResult> list({int count = 10}) {
    return List<InAppWebViewHitTestResult>.generate(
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

/// Typed lenses over [InAppWebViewHitTestResult] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `InAppWebViewHitTestResult.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class InAppWebViewHitTestResultLenses {
  const InAppWebViewHitTestResultLenses();

  ZorphyLens<InAppWebViewHitTestResult, Object?> get typeWire =>
      const ZorphyLens<InAppWebViewHitTestResult, Object?>(
        path: InAppWebViewHitTestResult.typeWirePointer,
        get: _getTypeWire,
        set: _setTypeWire,
      );

  static Object? _getTypeWire(InAppWebViewHitTestResult root) => root.typeWire;

  static InAppWebViewHitTestResult _setTypeWire(
    InAppWebViewHitTestResult root,
    Object? value,
  ) => root.copyWith(typeWire: value);

  ZorphyLens<InAppWebViewHitTestResult, String?> get extra =>
      const ZorphyLens<InAppWebViewHitTestResult, String?>(
        path: InAppWebViewHitTestResult.extraPointer,
        get: _getExtra,
        set: _setExtra,
      );

  static String? _getExtra(InAppWebViewHitTestResult root) => root.extra;

  static InAppWebViewHitTestResult _setExtra(
    InAppWebViewHitTestResult root,
    String? value,
  ) => root.copyWith(extra: value);
}

/// Typed field descriptors over [InAppWebViewHitTestResult] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `InAppWebViewHitTestResultFields.all`.
abstract final class InAppWebViewHitTestResultFields {
  static const ZorphyField<InAppWebViewHitTestResult, Object?> typeWire =
      ZorphyField<InAppWebViewHitTestResult, Object?>(
        name: 'typeWire',
        jsonKey: 'type',
        pointer: InAppWebViewHitTestResult.typeWirePointer,
        wireName: 'type',
        get: _getTypeWire,
        set: _setTypeWire,
      );

  static const ZorphyField<InAppWebViewHitTestResult, String?> extra =
      ZorphyField<InAppWebViewHitTestResult, String?>(
        name: 'extra',
        jsonKey: 'extra',
        pointer: InAppWebViewHitTestResult.extraPointer,
        get: _getExtra,
        set: _setExtra,
      );

  static final List<ZorphyField<InAppWebViewHitTestResult, Object?>> all =
      List.unmodifiable([typeWire.asObject, extra.asObject]);

  static Object? _getTypeWire(InAppWebViewHitTestResult root) => root.typeWire;

  static InAppWebViewHitTestResult _setTypeWire(
    InAppWebViewHitTestResult root,
    Object? value,
  ) => root.copyWith(typeWire: value);

  static String? _getExtra(InAppWebViewHitTestResult root) => root.extra;

  static InAppWebViewHitTestResult _setExtra(
    InAppWebViewHitTestResult root,
    String? value,
  ) => root.copyWith(extra: value);
}
