// dart format width=80
part of 'renderer_priority_policy.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class RendererPriorityPolicy
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$RendererPriorityPolicyRich {
  const RendererPriorityPolicy.fromTrusted({
    this.rendererRequestedPriorityWire,
    required this.waivedWhenNotVisible,
  });

  final Object? rendererRequestedPriorityWire;

  final bool waivedWhenNotVisible;

  static const RendererPriorityPolicyLenses lenses =
      RendererPriorityPolicyLenses();

  static const String rendererRequestedPriorityWirePointer =
      '/rendererRequestedPriority';

  static const String waivedWhenNotVisiblePointer = '/waivedWhenNotVisible';

  RendererPriorityPolicyCopyWith get copyWith =>
      _RendererPriorityPolicyCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RendererPriorityPolicy &&
        this.rendererRequestedPriorityWire ==
            other.rendererRequestedPriorityWire &&
        this.waivedWhenNotVisible == other.waivedWhenNotVisible;
  }

  @override
  int get hashCode =>
      Object.hashAll([rendererRequestedPriorityWire, waivedWhenNotVisible]);

  @override
  String toString() =>
      'RendererPriorityPolicy(rendererRequestedPriorityWire: ${rendererRequestedPriorityWire}, waivedWhenNotVisible: ${waivedWhenNotVisible})';

  RendererPriority? get rendererRequestedPriority =>
      _rendererRequestedPriorityFromJson(rendererRequestedPriorityWire);

  static ZorphyBoundaryResult<RendererPriorityPolicy> fromWire(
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
      return BoundaryErr<RendererPriorityPolicy>(
        targetType: 'RendererPriorityPolicy',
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
        if (!<String>{
          'rendererRequestedPriority',
          'waivedWhenNotVisible',
        }.contains(key)) {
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
    final Object? raw_rendererRequestedPriorityWire =
        rawMap['rendererRequestedPriority'];
    Object? _rendererRequestedPriorityWire;
    if (raw_rendererRequestedPriorityWire != null) {
      _rendererRequestedPriorityWire = _boundaryAs<Object>(
        raw_rendererRequestedPriorityWire,
        rendererRequestedPriorityWirePointer,
        violations,
      );
    }
    final Object? raw_waivedWhenNotVisible = rawMap['waivedWhenNotVisible'];
    final bool? _waivedWhenNotVisible = _boundaryAs<bool>(
      raw_waivedWhenNotVisible,
      waivedWhenNotVisiblePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<RendererPriorityPolicy>(
        targetType: 'RendererPriorityPolicy',
        violations: violations,
      );
    }
    return BoundaryOk<RendererPriorityPolicy>(
      RendererPriorityPolicy.fromTrusted(
        rendererRequestedPriorityWire: _rendererRequestedPriorityWire,
        waivedWhenNotVisible: _waivedWhenNotVisible!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding RendererPriorityPolicy',
      );
    }
    final map = <String, Object?>{};
    final _rendererRequestedPriorityWire = this.rendererRequestedPriorityWire;
    if (_rendererRequestedPriorityWire != null) {
      map['rendererRequestedPriority'] = _rendererRequestedPriorityWire;
    }
    map['waivedWhenNotVisible'] = this.waivedWhenNotVisible;
    return map;
  }

  static ZorphyBoundaryResult<RendererPriorityPolicy> fromJson(
    Map<String, dynamic> json,
  ) {
    return RendererPriorityPolicy.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [RendererPriorityPolicy].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<RendererPriorityPolicy, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      rendererRequestedPriorityWirePointer =>
        ZorphyLens<RendererPriorityPolicy, Object?>(
          path: rendererRequestedPriorityWirePointer,
          get: (root) => root.rendererRequestedPriorityWire,
          set: (root, value) =>
              root.copyWith(rendererRequestedPriorityWire: value as Object?),
        ),
      waivedWhenNotVisiblePointer =>
        ZorphyLens<RendererPriorityPolicy, Object?>(
          path: waivedWhenNotVisiblePointer,
          get: (root) => root.waivedWhenNotVisible,
          set: (root, value) =>
              root.copyWith(waivedWhenNotVisible: value as bool),
        ),
      _ => null,
    };
  }
}

abstract interface class RendererPriorityPolicyCopyWith {
  RendererPriorityPolicy call({
    Object? rendererRequestedPriorityWire,
    bool? waivedWhenNotVisible,
  });
}

final class _RendererPriorityPolicyCopyWith
    implements RendererPriorityPolicyCopyWith {
  const _RendererPriorityPolicyCopyWith(this._value);

  final RendererPriorityPolicy _value;

  @override
  RendererPriorityPolicy call({
    Object? rendererRequestedPriorityWire = _sentinel,
    Object? waivedWhenNotVisible,
  }) {
    _value;
    return RendererPriorityPolicy.fromTrusted(
      rendererRequestedPriorityWire:
          _zorphyCopyWithIdentical(rendererRequestedPriorityWire, _sentinel)
          ? _value.rendererRequestedPriorityWire
          : rendererRequestedPriorityWire as Object?,
      waivedWhenNotVisible: waivedWhenNotVisible == null
          ? _value.waivedWhenNotVisible
          : waivedWhenNotVisible as bool,
    );
  }
}

class RendererPriorityPolicyMockData {
  RendererPriorityPolicyMockData._();

  static RendererPriorityPolicy single({int seed = 0, int depth = 0}) {
    return RendererPriorityPolicy.fromTrusted(
      waivedWhenNotVisible: (seed + 775) % 2 == 0,
    );
  }

  static RendererPriorityPolicy? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<RendererPriorityPolicy> list({int count = 10}) {
    return List<RendererPriorityPolicy>.generate(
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

/// Typed lenses over [RendererPriorityPolicy] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `RendererPriorityPolicy.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class RendererPriorityPolicyLenses {
  const RendererPriorityPolicyLenses();

  ZorphyLens<RendererPriorityPolicy, Object?>
  get rendererRequestedPriorityWire =>
      const ZorphyLens<RendererPriorityPolicy, Object?>(
        path: RendererPriorityPolicy.rendererRequestedPriorityWirePointer,
        get: _getRendererRequestedPriorityWire,
        set: _setRendererRequestedPriorityWire,
      );

  static Object? _getRendererRequestedPriorityWire(
    RendererPriorityPolicy root,
  ) => root.rendererRequestedPriorityWire;

  static RendererPriorityPolicy _setRendererRequestedPriorityWire(
    RendererPriorityPolicy root,
    Object? value,
  ) => root.copyWith(rendererRequestedPriorityWire: value);

  ZorphyLens<RendererPriorityPolicy, bool> get waivedWhenNotVisible =>
      const ZorphyLens<RendererPriorityPolicy, bool>(
        path: RendererPriorityPolicy.waivedWhenNotVisiblePointer,
        get: _getWaivedWhenNotVisible,
        set: _setWaivedWhenNotVisible,
      );

  static bool _getWaivedWhenNotVisible(RendererPriorityPolicy root) =>
      root.waivedWhenNotVisible;

  static RendererPriorityPolicy _setWaivedWhenNotVisible(
    RendererPriorityPolicy root,
    bool value,
  ) => root.copyWith(waivedWhenNotVisible: value);
}

/// Typed field descriptors over [RendererPriorityPolicy] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `RendererPriorityPolicyFields.all`.
abstract final class RendererPriorityPolicyFields {
  static const ZorphyField<RendererPriorityPolicy, Object?>
  rendererRequestedPriorityWire = ZorphyField<RendererPriorityPolicy, Object?>(
    name: 'rendererRequestedPriorityWire',
    jsonKey: 'rendererRequestedPriority',
    pointer: RendererPriorityPolicy.rendererRequestedPriorityWirePointer,
    wireName: 'rendererRequestedPriority',
    get: _getRendererRequestedPriorityWire,
    set: _setRendererRequestedPriorityWire,
  );

  static const ZorphyField<RendererPriorityPolicy, bool> waivedWhenNotVisible =
      ZorphyField<RendererPriorityPolicy, bool>(
        name: 'waivedWhenNotVisible',
        jsonKey: 'waivedWhenNotVisible',
        pointer: RendererPriorityPolicy.waivedWhenNotVisiblePointer,
        get: _getWaivedWhenNotVisible,
        set: _setWaivedWhenNotVisible,
      );

  static final List<ZorphyField<RendererPriorityPolicy, Object?>> all =
      List.unmodifiable([
        rendererRequestedPriorityWire.asObject,
        waivedWhenNotVisible.asObject,
      ]);

  static Object? _getRendererRequestedPriorityWire(
    RendererPriorityPolicy root,
  ) => root.rendererRequestedPriorityWire;

  static RendererPriorityPolicy _setRendererRequestedPriorityWire(
    RendererPriorityPolicy root,
    Object? value,
  ) => root.copyWith(rendererRequestedPriorityWire: value);

  static bool _getWaivedWhenNotVisible(RendererPriorityPolicy root) =>
      root.waivedWhenNotVisible;

  static RendererPriorityPolicy _setWaivedWhenNotVisible(
    RendererPriorityPolicy root,
    bool value,
  ) => root.copyWith(waivedWhenNotVisible: value);
}
