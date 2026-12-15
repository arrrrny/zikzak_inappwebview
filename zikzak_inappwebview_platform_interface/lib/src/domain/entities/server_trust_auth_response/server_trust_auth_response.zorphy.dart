// dart format width=80
part of 'server_trust_auth_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class ServerTrustAuthResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$ServerTrustAuthResponseRich {
  const ServerTrustAuthResponse.fromTrusted({this.actionWire});

  final Object? actionWire;

  static const ServerTrustAuthResponseLenses lenses =
      ServerTrustAuthResponseLenses();

  static const String actionWirePointer = '/action';

  ServerTrustAuthResponseCopyWith get copyWith =>
      _ServerTrustAuthResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ServerTrustAuthResponse &&
        this.actionWire == other.actionWire;
  }

  @override
  int get hashCode => Object.hashAll([actionWire]);

  @override
  String toString() => 'ServerTrustAuthResponse(actionWire: ${actionWire})';

  ServerTrustAuthResponseAction? get action => actionWire == null
      ? ServerTrustAuthResponseAction.CANCEL
      : _actionFromJson(actionWire);

  static ZorphyBoundaryResult<ServerTrustAuthResponse> fromWire(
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
      return BoundaryErr<ServerTrustAuthResponse>(
        targetType: 'ServerTrustAuthResponse',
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
        if (!<String>{'action'}.contains(key)) {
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
    final Object? raw_actionWire = rawMap['action'];
    Object? _actionWire;
    if (raw_actionWire != null) {
      _actionWire = _boundaryAs<Object>(
        raw_actionWire,
        actionWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ServerTrustAuthResponse>(
        targetType: 'ServerTrustAuthResponse',
        violations: violations,
      );
    }
    return BoundaryOk<ServerTrustAuthResponse>(
      ServerTrustAuthResponse.fromTrusted(actionWire: _actionWire),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ServerTrustAuthResponse',
      );
    }
    final map = <String, Object?>{};
    final _actionWire = this.actionWire;
    if (_actionWire != null) {
      map['action'] = _actionWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<ServerTrustAuthResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return ServerTrustAuthResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ServerTrustAuthResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ServerTrustAuthResponse, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      actionWirePointer => ZorphyLens<ServerTrustAuthResponse, Object?>(
        path: actionWirePointer,
        get: (root) => root.actionWire,
        set: (root, value) => root.copyWith(actionWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class ServerTrustAuthResponseCopyWith {
  ServerTrustAuthResponse call({Object? actionWire});
}

final class _ServerTrustAuthResponseCopyWith
    implements ServerTrustAuthResponseCopyWith {
  const _ServerTrustAuthResponseCopyWith(this._value);

  final ServerTrustAuthResponse _value;

  @override
  ServerTrustAuthResponse call({Object? actionWire = _sentinel}) {
    _value;
    return ServerTrustAuthResponse.fromTrusted(
      actionWire: _zorphyCopyWithIdentical(actionWire, _sentinel)
          ? _value.actionWire
          : actionWire as Object?,
    );
  }
}

class ServerTrustAuthResponseMockData {
  ServerTrustAuthResponseMockData._();

  static ServerTrustAuthResponse single({int seed = 0, int depth = 0}) {
    return ServerTrustAuthResponse.fromTrusted();
  }

  static ServerTrustAuthResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ServerTrustAuthResponse> list({int count = 10}) {
    return List<ServerTrustAuthResponse>.generate(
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

/// Typed lenses over [ServerTrustAuthResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ServerTrustAuthResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ServerTrustAuthResponseLenses {
  const ServerTrustAuthResponseLenses();

  ZorphyLens<ServerTrustAuthResponse, Object?> get actionWire =>
      const ZorphyLens<ServerTrustAuthResponse, Object?>(
        path: ServerTrustAuthResponse.actionWirePointer,
        get: _getActionWire,
        set: _setActionWire,
      );

  static Object? _getActionWire(ServerTrustAuthResponse root) =>
      root.actionWire;

  static ServerTrustAuthResponse _setActionWire(
    ServerTrustAuthResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}

/// Typed field descriptors over [ServerTrustAuthResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ServerTrustAuthResponseFields.all`.
abstract final class ServerTrustAuthResponseFields {
  static const ZorphyField<ServerTrustAuthResponse, Object?> actionWire =
      ZorphyField<ServerTrustAuthResponse, Object?>(
        name: 'actionWire',
        jsonKey: 'action',
        pointer: ServerTrustAuthResponse.actionWirePointer,
        wireName: 'action',
        get: _getActionWire,
        set: _setActionWire,
      );

  static final List<ZorphyField<ServerTrustAuthResponse, Object?>> all =
      List.unmodifiable([actionWire.asObject]);

  static Object? _getActionWire(ServerTrustAuthResponse root) =>
      root.actionWire;

  static ServerTrustAuthResponse _setActionWire(
    ServerTrustAuthResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}
