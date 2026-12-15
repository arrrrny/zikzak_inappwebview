// dart format width=80
part of 'call_async_javascript_result.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class CallAsyncJavaScriptResult
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$CallAsyncJavaScriptResultRich {
  const CallAsyncJavaScriptResult.fromTrusted({this.valueWire, this.error});

  final Object? valueWire;

  final String? error;

  static const CallAsyncJavaScriptResultLenses lenses =
      CallAsyncJavaScriptResultLenses();

  static const String valueWirePointer = '/value';

  static const String errorPointer = '/error';

  CallAsyncJavaScriptResultCopyWith get copyWith =>
      _CallAsyncJavaScriptResultCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CallAsyncJavaScriptResult &&
        this.valueWire == other.valueWire &&
        this.error == other.error;
  }

  @override
  int get hashCode => Object.hashAll([valueWire, error]);

  @override
  String toString() =>
      'CallAsyncJavaScriptResult(valueWire: ${valueWire}, error: ${error})';

  dynamic get value => valueWire;

  static ZorphyBoundaryResult<CallAsyncJavaScriptResult> fromWire(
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
      return BoundaryErr<CallAsyncJavaScriptResult>(
        targetType: 'CallAsyncJavaScriptResult',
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
        if (!<String>{'value', 'error'}.contains(key)) {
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
    final Object? raw_valueWire = rawMap['value'];
    Object? _valueWire;
    if (raw_valueWire != null) {
      _valueWire = _boundaryAs<Object>(
        raw_valueWire,
        valueWirePointer,
        violations,
      );
    }
    final Object? raw_error = rawMap['error'];
    String? _error;
    if (raw_error != null) {
      _error = _boundaryAs<String>(raw_error, errorPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<CallAsyncJavaScriptResult>(
        targetType: 'CallAsyncJavaScriptResult',
        violations: violations,
      );
    }
    return BoundaryOk<CallAsyncJavaScriptResult>(
      CallAsyncJavaScriptResult.fromTrusted(
        valueWire: _valueWire,
        error: _error,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding CallAsyncJavaScriptResult',
      );
    }
    final map = <String, Object?>{};
    final _valueWire = this.valueWire;
    if (_valueWire != null) {
      map['value'] = _valueWire;
    }
    final _error = this.error;
    if (_error != null) {
      map['error'] = _error;
    }
    return map;
  }

  static ZorphyBoundaryResult<CallAsyncJavaScriptResult> fromJson(
    Map<String, dynamic> json,
  ) {
    return CallAsyncJavaScriptResult.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [CallAsyncJavaScriptResult].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<CallAsyncJavaScriptResult, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      valueWirePointer => ZorphyLens<CallAsyncJavaScriptResult, Object?>(
        path: valueWirePointer,
        get: (root) => root.valueWire,
        set: (root, value) => root.copyWith(valueWire: value as Object?),
      ),
      errorPointer => ZorphyLens<CallAsyncJavaScriptResult, Object?>(
        path: errorPointer,
        get: (root) => root.error,
        set: (root, value) => root.copyWith(error: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class CallAsyncJavaScriptResultCopyWith {
  CallAsyncJavaScriptResult call({Object? valueWire, String? error});
}

final class _CallAsyncJavaScriptResultCopyWith
    implements CallAsyncJavaScriptResultCopyWith {
  const _CallAsyncJavaScriptResultCopyWith(this._value);

  final CallAsyncJavaScriptResult _value;

  @override
  CallAsyncJavaScriptResult call({
    Object? valueWire = _sentinel,
    Object? error = _sentinel,
  }) {
    _value;
    return CallAsyncJavaScriptResult.fromTrusted(
      valueWire: _zorphyCopyWithIdentical(valueWire, _sentinel)
          ? _value.valueWire
          : valueWire as Object?,
      error: _zorphyCopyWithIdentical(error, _sentinel)
          ? _value.error
          : error as String?,
    );
  }
}

class CallAsyncJavaScriptResultMockData {
  CallAsyncJavaScriptResultMockData._();

  static CallAsyncJavaScriptResult single({int seed = 0, int depth = 0}) {
    return CallAsyncJavaScriptResult.fromTrusted(error: 'error-${seed}');
  }

  static CallAsyncJavaScriptResult? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<CallAsyncJavaScriptResult> list({int count = 10}) {
    return List<CallAsyncJavaScriptResult>.generate(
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

/// Typed lenses over [CallAsyncJavaScriptResult] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `CallAsyncJavaScriptResult.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class CallAsyncJavaScriptResultLenses {
  const CallAsyncJavaScriptResultLenses();

  ZorphyLens<CallAsyncJavaScriptResult, Object?> get valueWire =>
      const ZorphyLens<CallAsyncJavaScriptResult, Object?>(
        path: CallAsyncJavaScriptResult.valueWirePointer,
        get: _getValueWire,
        set: _setValueWire,
      );

  static Object? _getValueWire(CallAsyncJavaScriptResult root) =>
      root.valueWire;

  static CallAsyncJavaScriptResult _setValueWire(
    CallAsyncJavaScriptResult root,
    Object? value,
  ) => root.copyWith(valueWire: value);

  ZorphyLens<CallAsyncJavaScriptResult, String?> get error =>
      const ZorphyLens<CallAsyncJavaScriptResult, String?>(
        path: CallAsyncJavaScriptResult.errorPointer,
        get: _getError,
        set: _setError,
      );

  static String? _getError(CallAsyncJavaScriptResult root) => root.error;

  static CallAsyncJavaScriptResult _setError(
    CallAsyncJavaScriptResult root,
    String? value,
  ) => root.copyWith(error: value);
}

/// Typed field descriptors over [CallAsyncJavaScriptResult] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `CallAsyncJavaScriptResultFields.all`.
abstract final class CallAsyncJavaScriptResultFields {
  static const ZorphyField<CallAsyncJavaScriptResult, Object?> valueWire =
      ZorphyField<CallAsyncJavaScriptResult, Object?>(
        name: 'valueWire',
        jsonKey: 'value',
        pointer: CallAsyncJavaScriptResult.valueWirePointer,
        wireName: 'value',
        get: _getValueWire,
        set: _setValueWire,
      );

  static const ZorphyField<CallAsyncJavaScriptResult, String?> error =
      ZorphyField<CallAsyncJavaScriptResult, String?>(
        name: 'error',
        jsonKey: 'error',
        pointer: CallAsyncJavaScriptResult.errorPointer,
        get: _getError,
        set: _setError,
      );

  static final List<ZorphyField<CallAsyncJavaScriptResult, Object?>> all =
      List.unmodifiable([valueWire.asObject, error.asObject]);

  static Object? _getValueWire(CallAsyncJavaScriptResult root) =>
      root.valueWire;

  static CallAsyncJavaScriptResult _setValueWire(
    CallAsyncJavaScriptResult root,
    Object? value,
  ) => root.copyWith(valueWire: value);

  static String? _getError(CallAsyncJavaScriptResult root) => root.error;

  static CallAsyncJavaScriptResult _setError(
    CallAsyncJavaScriptResult root,
    String? value,
  ) => root.copyWith(error: value);
}
