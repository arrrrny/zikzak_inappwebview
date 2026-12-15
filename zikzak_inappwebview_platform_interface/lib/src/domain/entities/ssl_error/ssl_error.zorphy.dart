// dart format width=80
part of 'ssl_error.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class SslError
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$SslErrorRich {
  const SslError.fromTrusted({this.codeWire, this.message});

  final Object? codeWire;

  final String? message;

  static const SslErrorLenses lenses = SslErrorLenses();

  static const String codeWirePointer = '/code';

  static const String messagePointer = '/message';

  SslErrorCopyWith get copyWith => _SslErrorCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SslError &&
        this.codeWire == other.codeWire &&
        this.message == other.message;
  }

  @override
  int get hashCode => Object.hashAll([codeWire, message]);

  @override
  String toString() => 'SslError(codeWire: ${codeWire}, message: ${message})';

  SslErrorType? get code => _codeFromJson(codeWire);

  static ZorphyBoundaryResult<SslError> fromWire(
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
      return BoundaryErr<SslError>(
        targetType: 'SslError',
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
        if (!<String>{'code', 'message'}.contains(key)) {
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
    final Object? raw_codeWire = rawMap['code'];
    Object? _codeWire;
    if (raw_codeWire != null) {
      _codeWire = _boundaryAs<Object>(
        raw_codeWire,
        codeWirePointer,
        violations,
      );
    }
    final Object? raw_message = rawMap['message'];
    String? _message;
    if (raw_message != null) {
      _message = _boundaryAs<String>(raw_message, messagePointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<SslError>(
        targetType: 'SslError',
        violations: violations,
      );
    }
    return BoundaryOk<SslError>(
      SslError.fromTrusted(codeWire: _codeWire, message: _message),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding SslError',
      );
    }
    final map = <String, Object?>{};
    final _codeWire = this.codeWire;
    if (_codeWire != null) {
      map['code'] = _codeWire;
    }
    final _message = this.message;
    if (_message != null) {
      map['message'] = _message;
    }
    return map;
  }

  static ZorphyBoundaryResult<SslError> fromJson(Map<String, dynamic> json) {
    return SslError.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SslError].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SslError, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      codeWirePointer => ZorphyLens<SslError, Object?>(
        path: codeWirePointer,
        get: (root) => root.codeWire,
        set: (root, value) => root.copyWith(codeWire: value as Object?),
      ),
      messagePointer => ZorphyLens<SslError, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class SslErrorCopyWith {
  SslError call({Object? codeWire, String? message});
}

final class _SslErrorCopyWith implements SslErrorCopyWith {
  const _SslErrorCopyWith(this._value);

  final SslError _value;

  @override
  SslError call({Object? codeWire = _sentinel, Object? message = _sentinel}) {
    _value;
    return SslError.fromTrusted(
      codeWire: _zorphyCopyWithIdentical(codeWire, _sentinel)
          ? _value.codeWire
          : codeWire as Object?,
      message: _zorphyCopyWithIdentical(message, _sentinel)
          ? _value.message
          : message as String?,
    );
  }
}

class SslErrorMockData {
  SslErrorMockData._();

  static SslError single({int seed = 0, int depth = 0}) {
    return SslError.fromTrusted(message: 'message-${seed}');
  }

  static SslError? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SslError> list({int count = 10}) {
    return List<SslError>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [SslError] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `SslError.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class SslErrorLenses {
  const SslErrorLenses();

  ZorphyLens<SslError, Object?> get codeWire =>
      const ZorphyLens<SslError, Object?>(
        path: SslError.codeWirePointer,
        get: _getCodeWire,
        set: _setCodeWire,
      );

  static Object? _getCodeWire(SslError root) => root.codeWire;

  static SslError _setCodeWire(SslError root, Object? value) =>
      root.copyWith(codeWire: value);

  ZorphyLens<SslError, String?> get message =>
      const ZorphyLens<SslError, String?>(
        path: SslError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String? _getMessage(SslError root) => root.message;

  static SslError _setMessage(SslError root, String? value) =>
      root.copyWith(message: value);
}

/// Typed field descriptors over [SslError] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `SslErrorFields.all`.
abstract final class SslErrorFields {
  static const ZorphyField<SslError, Object?> codeWire =
      ZorphyField<SslError, Object?>(
        name: 'codeWire',
        jsonKey: 'code',
        pointer: SslError.codeWirePointer,
        wireName: 'code',
        get: _getCodeWire,
        set: _setCodeWire,
      );

  static const ZorphyField<SslError, String?> message =
      ZorphyField<SslError, String?>(
        name: 'message',
        jsonKey: 'message',
        pointer: SslError.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static final List<ZorphyField<SslError, Object?>> all = List.unmodifiable([
    codeWire.asObject,
    message.asObject,
  ]);

  static Object? _getCodeWire(SslError root) => root.codeWire;

  static SslError _setCodeWire(SslError root, Object? value) =>
      root.copyWith(codeWire: value);

  static String? _getMessage(SslError root) => root.message;

  static SslError _setMessage(SslError root, String? value) =>
      root.copyWith(message: value);
}
