// dart format width=80
part of 'permission_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class PermissionResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$PermissionResponseRich {
  const PermissionResponse.fromTrusted({this.resourcesWire, this.actionWire});

  final Object? resourcesWire;

  final Object? actionWire;

  static const PermissionResponseLenses lenses = PermissionResponseLenses();

  static const String resourcesWirePointer = '/resources';

  static const String actionWirePointer = '/action';

  PermissionResponseCopyWith get copyWith => _PermissionResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PermissionResponse &&
        this.resourcesWire == other.resourcesWire &&
        this.actionWire == other.actionWire;
  }

  @override
  int get hashCode => Object.hashAll([resourcesWire, actionWire]);

  @override
  String toString() =>
      'PermissionResponse(resourcesWire: ${resourcesWire}, actionWire: ${actionWire})';

  List<PermissionResourceType>? get resources =>
      resourcesWire == null ? [] : _resourcesFromJson(resourcesWire);

  PermissionResponseAction? get action => actionWire == null
      ? PermissionResponseAction.DENY
      : _actionFromJson(actionWire);

  static ZorphyBoundaryResult<PermissionResponse> fromWire(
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
      return BoundaryErr<PermissionResponse>(
        targetType: 'PermissionResponse',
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
        if (!<String>{'resources', 'action'}.contains(key)) {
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
    final Object? raw_resourcesWire = rawMap['resources'];
    Object? _resourcesWire;
    if (raw_resourcesWire != null) {
      _resourcesWire = _boundaryAs<Object>(
        raw_resourcesWire,
        resourcesWirePointer,
        violations,
      );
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
      return BoundaryErr<PermissionResponse>(
        targetType: 'PermissionResponse',
        violations: violations,
      );
    }
    return BoundaryOk<PermissionResponse>(
      PermissionResponse.fromTrusted(
        resourcesWire: _resourcesWire,
        actionWire: _actionWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PermissionResponse',
      );
    }
    final map = <String, Object?>{};
    final _resourcesWire = this.resourcesWire;
    if (_resourcesWire != null) {
      map['resources'] = _resourcesWire;
    }
    final _actionWire = this.actionWire;
    if (_actionWire != null) {
      map['action'] = _actionWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<PermissionResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return PermissionResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PermissionResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PermissionResponse, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      resourcesWirePointer => ZorphyLens<PermissionResponse, Object?>(
        path: resourcesWirePointer,
        get: (root) => root.resourcesWire,
        set: (root, value) => root.copyWith(resourcesWire: value as Object?),
      ),
      actionWirePointer => ZorphyLens<PermissionResponse, Object?>(
        path: actionWirePointer,
        get: (root) => root.actionWire,
        set: (root, value) => root.copyWith(actionWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class PermissionResponseCopyWith {
  PermissionResponse call({Object? resourcesWire, Object? actionWire});
}

final class _PermissionResponseCopyWith implements PermissionResponseCopyWith {
  const _PermissionResponseCopyWith(this._value);

  final PermissionResponse _value;

  @override
  PermissionResponse call({
    Object? resourcesWire = _sentinel,
    Object? actionWire = _sentinel,
  }) {
    _value;
    return PermissionResponse.fromTrusted(
      resourcesWire: _zorphyCopyWithIdentical(resourcesWire, _sentinel)
          ? _value.resourcesWire
          : resourcesWire as Object?,
      actionWire: _zorphyCopyWithIdentical(actionWire, _sentinel)
          ? _value.actionWire
          : actionWire as Object?,
    );
  }
}

class PermissionResponseMockData {
  PermissionResponseMockData._();

  static PermissionResponse single({int seed = 0, int depth = 0}) {
    return PermissionResponse.fromTrusted();
  }

  static PermissionResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PermissionResponse> list({int count = 10}) {
    return List<PermissionResponse>.generate(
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

/// Typed lenses over [PermissionResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PermissionResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PermissionResponseLenses {
  const PermissionResponseLenses();

  ZorphyLens<PermissionResponse, Object?> get resourcesWire =>
      const ZorphyLens<PermissionResponse, Object?>(
        path: PermissionResponse.resourcesWirePointer,
        get: _getResourcesWire,
        set: _setResourcesWire,
      );

  static Object? _getResourcesWire(PermissionResponse root) =>
      root.resourcesWire;

  static PermissionResponse _setResourcesWire(
    PermissionResponse root,
    Object? value,
  ) => root.copyWith(resourcesWire: value);

  ZorphyLens<PermissionResponse, Object?> get actionWire =>
      const ZorphyLens<PermissionResponse, Object?>(
        path: PermissionResponse.actionWirePointer,
        get: _getActionWire,
        set: _setActionWire,
      );

  static Object? _getActionWire(PermissionResponse root) => root.actionWire;

  static PermissionResponse _setActionWire(
    PermissionResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}

/// Typed field descriptors over [PermissionResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PermissionResponseFields.all`.
abstract final class PermissionResponseFields {
  static const ZorphyField<PermissionResponse, Object?> resourcesWire =
      ZorphyField<PermissionResponse, Object?>(
        name: 'resourcesWire',
        jsonKey: 'resources',
        pointer: PermissionResponse.resourcesWirePointer,
        wireName: 'resources',
        get: _getResourcesWire,
        set: _setResourcesWire,
      );

  static const ZorphyField<PermissionResponse, Object?> actionWire =
      ZorphyField<PermissionResponse, Object?>(
        name: 'actionWire',
        jsonKey: 'action',
        pointer: PermissionResponse.actionWirePointer,
        wireName: 'action',
        get: _getActionWire,
        set: _setActionWire,
      );

  static final List<ZorphyField<PermissionResponse, Object?>> all =
      List.unmodifiable([resourcesWire.asObject, actionWire.asObject]);

  static Object? _getResourcesWire(PermissionResponse root) =>
      root.resourcesWire;

  static PermissionResponse _setResourcesWire(
    PermissionResponse root,
    Object? value,
  ) => root.copyWith(resourcesWire: value);

  static Object? _getActionWire(PermissionResponse root) => root.actionWire;

  static PermissionResponse _setActionWire(
    PermissionResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}
