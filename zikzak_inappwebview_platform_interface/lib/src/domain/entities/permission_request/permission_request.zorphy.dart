// dart format width=80
part of 'permission_request.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class PermissionRequest
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$PermissionRequestRich {
  const PermissionRequest.fromTrusted({
    this.originWire,
    this.resourcesWire,
    this.frameWire,
  });

  final Object? originWire;

  final Object? resourcesWire;

  final Object? frameWire;

  static const PermissionRequestLenses lenses = PermissionRequestLenses();

  static const String originWirePointer = '/origin';

  static const String resourcesWirePointer = '/resources';

  static const String frameWirePointer = '/frame';

  PermissionRequestCopyWith get copyWith => _PermissionRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PermissionRequest &&
        this.originWire == other.originWire &&
        this.resourcesWire == other.resourcesWire &&
        this.frameWire == other.frameWire;
  }

  @override
  int get hashCode => Object.hashAll([originWire, resourcesWire, frameWire]);

  @override
  String toString() =>
      'PermissionRequest(originWire: ${originWire}, resourcesWire: ${resourcesWire}, frameWire: ${frameWire})';

  WebUri? get origin => _originFromJson(originWire);

  List<PermissionResourceType>? get resources =>
      resourcesWire == null ? [] : _resourcesFromJson(resourcesWire);

  FrameInfo? get frame => _frameFromJson(frameWire);

  static ZorphyBoundaryResult<PermissionRequest> fromWire(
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
      return BoundaryErr<PermissionRequest>(
        targetType: 'PermissionRequest',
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
        if (!<String>{'origin', 'resources', 'frame'}.contains(key)) {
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
    final Object? raw_originWire = rawMap['origin'];
    Object? _originWire;
    if (raw_originWire != null) {
      _originWire = _boundaryAs<Object>(
        raw_originWire,
        originWirePointer,
        violations,
      );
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
    final Object? raw_frameWire = rawMap['frame'];
    Object? _frameWire;
    if (raw_frameWire != null) {
      _frameWire = _boundaryAs<Object>(
        raw_frameWire,
        frameWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PermissionRequest>(
        targetType: 'PermissionRequest',
        violations: violations,
      );
    }
    return BoundaryOk<PermissionRequest>(
      PermissionRequest.fromTrusted(
        originWire: _originWire,
        resourcesWire: _resourcesWire,
        frameWire: _frameWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PermissionRequest',
      );
    }
    final map = <String, Object?>{};
    final _originWire = this.originWire;
    if (_originWire != null) {
      map['origin'] = _originWire;
    }
    final _resourcesWire = this.resourcesWire;
    if (_resourcesWire != null) {
      map['resources'] = _resourcesWire;
    }
    final _frameWire = this.frameWire;
    if (_frameWire != null) {
      map['frame'] = _frameWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<PermissionRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return PermissionRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PermissionRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PermissionRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      originWirePointer => ZorphyLens<PermissionRequest, Object?>(
        path: originWirePointer,
        get: (root) => root.originWire,
        set: (root, value) => root.copyWith(originWire: value as Object?),
      ),
      resourcesWirePointer => ZorphyLens<PermissionRequest, Object?>(
        path: resourcesWirePointer,
        get: (root) => root.resourcesWire,
        set: (root, value) => root.copyWith(resourcesWire: value as Object?),
      ),
      frameWirePointer => ZorphyLens<PermissionRequest, Object?>(
        path: frameWirePointer,
        get: (root) => root.frameWire,
        set: (root, value) => root.copyWith(frameWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class PermissionRequestCopyWith {
  PermissionRequest call({
    Object? originWire,
    Object? resourcesWire,
    Object? frameWire,
  });
}

final class _PermissionRequestCopyWith implements PermissionRequestCopyWith {
  const _PermissionRequestCopyWith(this._value);

  final PermissionRequest _value;

  @override
  PermissionRequest call({
    Object? originWire = _sentinel,
    Object? resourcesWire = _sentinel,
    Object? frameWire = _sentinel,
  }) {
    _value;
    return PermissionRequest.fromTrusted(
      originWire: _zorphyCopyWithIdentical(originWire, _sentinel)
          ? _value.originWire
          : originWire as Object?,
      resourcesWire: _zorphyCopyWithIdentical(resourcesWire, _sentinel)
          ? _value.resourcesWire
          : resourcesWire as Object?,
      frameWire: _zorphyCopyWithIdentical(frameWire, _sentinel)
          ? _value.frameWire
          : frameWire as Object?,
    );
  }
}

class PermissionRequestMockData {
  PermissionRequestMockData._();

  static PermissionRequest single({int seed = 0, int depth = 0}) {
    return PermissionRequest.fromTrusted();
  }

  static PermissionRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PermissionRequest> list({int count = 10}) {
    return List<PermissionRequest>.generate(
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

/// Typed lenses over [PermissionRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PermissionRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PermissionRequestLenses {
  const PermissionRequestLenses();

  ZorphyLens<PermissionRequest, Object?> get originWire =>
      const ZorphyLens<PermissionRequest, Object?>(
        path: PermissionRequest.originWirePointer,
        get: _getOriginWire,
        set: _setOriginWire,
      );

  static Object? _getOriginWire(PermissionRequest root) => root.originWire;

  static PermissionRequest _setOriginWire(
    PermissionRequest root,
    Object? value,
  ) => root.copyWith(originWire: value);

  ZorphyLens<PermissionRequest, Object?> get resourcesWire =>
      const ZorphyLens<PermissionRequest, Object?>(
        path: PermissionRequest.resourcesWirePointer,
        get: _getResourcesWire,
        set: _setResourcesWire,
      );

  static Object? _getResourcesWire(PermissionRequest root) =>
      root.resourcesWire;

  static PermissionRequest _setResourcesWire(
    PermissionRequest root,
    Object? value,
  ) => root.copyWith(resourcesWire: value);

  ZorphyLens<PermissionRequest, Object?> get frameWire =>
      const ZorphyLens<PermissionRequest, Object?>(
        path: PermissionRequest.frameWirePointer,
        get: _getFrameWire,
        set: _setFrameWire,
      );

  static Object? _getFrameWire(PermissionRequest root) => root.frameWire;

  static PermissionRequest _setFrameWire(
    PermissionRequest root,
    Object? value,
  ) => root.copyWith(frameWire: value);
}

/// Typed field descriptors over [PermissionRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PermissionRequestFields.all`.
abstract final class PermissionRequestFields {
  static const ZorphyField<PermissionRequest, Object?> originWire =
      ZorphyField<PermissionRequest, Object?>(
        name: 'originWire',
        jsonKey: 'origin',
        pointer: PermissionRequest.originWirePointer,
        wireName: 'origin',
        get: _getOriginWire,
        set: _setOriginWire,
      );

  static const ZorphyField<PermissionRequest, Object?> resourcesWire =
      ZorphyField<PermissionRequest, Object?>(
        name: 'resourcesWire',
        jsonKey: 'resources',
        pointer: PermissionRequest.resourcesWirePointer,
        wireName: 'resources',
        get: _getResourcesWire,
        set: _setResourcesWire,
      );

  static const ZorphyField<PermissionRequest, Object?> frameWire =
      ZorphyField<PermissionRequest, Object?>(
        name: 'frameWire',
        jsonKey: 'frame',
        pointer: PermissionRequest.frameWirePointer,
        wireName: 'frame',
        get: _getFrameWire,
        set: _setFrameWire,
      );

  static final List<ZorphyField<PermissionRequest, Object?>> all =
      List.unmodifiable([
        originWire.asObject,
        resourcesWire.asObject,
        frameWire.asObject,
      ]);

  static Object? _getOriginWire(PermissionRequest root) => root.originWire;

  static PermissionRequest _setOriginWire(
    PermissionRequest root,
    Object? value,
  ) => root.copyWith(originWire: value);

  static Object? _getResourcesWire(PermissionRequest root) =>
      root.resourcesWire;

  static PermissionRequest _setResourcesWire(
    PermissionRequest root,
    Object? value,
  ) => root.copyWith(resourcesWire: value);

  static Object? _getFrameWire(PermissionRequest root) => root.frameWire;

  static PermissionRequest _setFrameWire(
    PermissionRequest root,
    Object? value,
  ) => root.copyWith(frameWire: value);
}
