// dart format width=80
part of 'render_process_gone_detail.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class RenderProcessGoneDetail
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$RenderProcessGoneDetailRich {
  const RenderProcessGoneDetail.fromTrusted({
    required this.didCrash,
    this.rendererPriorityAtExitWire,
  });

  final bool didCrash;

  final Object? rendererPriorityAtExitWire;

  static const RenderProcessGoneDetailLenses lenses =
      RenderProcessGoneDetailLenses();

  static const String didCrashPointer = '/didCrash';

  static const String rendererPriorityAtExitWirePointer =
      '/rendererPriorityAtExit';

  RenderProcessGoneDetailCopyWith get copyWith =>
      _RenderProcessGoneDetailCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RenderProcessGoneDetail &&
        this.didCrash == other.didCrash &&
        this.rendererPriorityAtExitWire == other.rendererPriorityAtExitWire;
  }

  @override
  int get hashCode => Object.hashAll([didCrash, rendererPriorityAtExitWire]);

  @override
  String toString() =>
      'RenderProcessGoneDetail(didCrash: ${didCrash}, rendererPriorityAtExitWire: ${rendererPriorityAtExitWire})';

  RendererPriority? get rendererPriorityAtExit =>
      _rendererPriorityAtExitFromJson(rendererPriorityAtExitWire);

  static ZorphyBoundaryResult<RenderProcessGoneDetail> fromWire(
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
      return BoundaryErr<RenderProcessGoneDetail>(
        targetType: 'RenderProcessGoneDetail',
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
        if (!<String>{'didCrash', 'rendererPriorityAtExit'}.contains(key)) {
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
    final Object? raw_didCrash = rawMap['didCrash'];
    final bool? _didCrash = _boundaryAs<bool>(
      raw_didCrash,
      didCrashPointer,
      violations,
    );
    final Object? raw_rendererPriorityAtExitWire =
        rawMap['rendererPriorityAtExit'];
    Object? _rendererPriorityAtExitWire;
    if (raw_rendererPriorityAtExitWire != null) {
      _rendererPriorityAtExitWire = _boundaryAs<Object>(
        raw_rendererPriorityAtExitWire,
        rendererPriorityAtExitWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<RenderProcessGoneDetail>(
        targetType: 'RenderProcessGoneDetail',
        violations: violations,
      );
    }
    return BoundaryOk<RenderProcessGoneDetail>(
      RenderProcessGoneDetail.fromTrusted(
        didCrash: _didCrash!,
        rendererPriorityAtExitWire: _rendererPriorityAtExitWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding RenderProcessGoneDetail',
      );
    }
    final map = <String, Object?>{};
    map['didCrash'] = this.didCrash;
    final _rendererPriorityAtExitWire = this.rendererPriorityAtExitWire;
    if (_rendererPriorityAtExitWire != null) {
      map['rendererPriorityAtExit'] = _rendererPriorityAtExitWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<RenderProcessGoneDetail> fromJson(
    Map<String, dynamic> json,
  ) {
    return RenderProcessGoneDetail.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [RenderProcessGoneDetail].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<RenderProcessGoneDetail, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      didCrashPointer => ZorphyLens<RenderProcessGoneDetail, Object?>(
        path: didCrashPointer,
        get: (root) => root.didCrash,
        set: (root, value) => root.copyWith(didCrash: value as bool),
      ),
      rendererPriorityAtExitWirePointer =>
        ZorphyLens<RenderProcessGoneDetail, Object?>(
          path: rendererPriorityAtExitWirePointer,
          get: (root) => root.rendererPriorityAtExitWire,
          set: (root, value) =>
              root.copyWith(rendererPriorityAtExitWire: value as Object?),
        ),
      _ => null,
    };
  }
}

abstract interface class RenderProcessGoneDetailCopyWith {
  RenderProcessGoneDetail call({
    bool? didCrash,
    Object? rendererPriorityAtExitWire,
  });
}

final class _RenderProcessGoneDetailCopyWith
    implements RenderProcessGoneDetailCopyWith {
  const _RenderProcessGoneDetailCopyWith(this._value);

  final RenderProcessGoneDetail _value;

  @override
  RenderProcessGoneDetail call({
    Object? didCrash,
    Object? rendererPriorityAtExitWire = _sentinel,
  }) {
    _value;
    return RenderProcessGoneDetail.fromTrusted(
      didCrash: didCrash == null ? _value.didCrash : didCrash as bool,
      rendererPriorityAtExitWire:
          _zorphyCopyWithIdentical(rendererPriorityAtExitWire, _sentinel)
          ? _value.rendererPriorityAtExitWire
          : rendererPriorityAtExitWire as Object?,
    );
  }
}

class RenderProcessGoneDetailMockData {
  RenderProcessGoneDetailMockData._();

  static RenderProcessGoneDetail single({int seed = 0, int depth = 0}) {
    return RenderProcessGoneDetail.fromTrusted(didCrash: seed.isEven);
  }

  static RenderProcessGoneDetail? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<RenderProcessGoneDetail> list({int count = 10}) {
    return List<RenderProcessGoneDetail>.generate(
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

/// Typed lenses over [RenderProcessGoneDetail] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `RenderProcessGoneDetail.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class RenderProcessGoneDetailLenses {
  const RenderProcessGoneDetailLenses();

  ZorphyLens<RenderProcessGoneDetail, bool> get didCrash =>
      const ZorphyLens<RenderProcessGoneDetail, bool>(
        path: RenderProcessGoneDetail.didCrashPointer,
        get: _getDidCrash,
        set: _setDidCrash,
      );

  static bool _getDidCrash(RenderProcessGoneDetail root) => root.didCrash;

  static RenderProcessGoneDetail _setDidCrash(
    RenderProcessGoneDetail root,
    bool value,
  ) => root.copyWith(didCrash: value);

  ZorphyLens<RenderProcessGoneDetail, Object?> get rendererPriorityAtExitWire =>
      const ZorphyLens<RenderProcessGoneDetail, Object?>(
        path: RenderProcessGoneDetail.rendererPriorityAtExitWirePointer,
        get: _getRendererPriorityAtExitWire,
        set: _setRendererPriorityAtExitWire,
      );

  static Object? _getRendererPriorityAtExitWire(RenderProcessGoneDetail root) =>
      root.rendererPriorityAtExitWire;

  static RenderProcessGoneDetail _setRendererPriorityAtExitWire(
    RenderProcessGoneDetail root,
    Object? value,
  ) => root.copyWith(rendererPriorityAtExitWire: value);
}

/// Typed field descriptors over [RenderProcessGoneDetail] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `RenderProcessGoneDetailFields.all`.
abstract final class RenderProcessGoneDetailFields {
  static const ZorphyField<RenderProcessGoneDetail, bool> didCrash =
      ZorphyField<RenderProcessGoneDetail, bool>(
        name: 'didCrash',
        jsonKey: 'didCrash',
        pointer: RenderProcessGoneDetail.didCrashPointer,
        get: _getDidCrash,
        set: _setDidCrash,
      );

  static const ZorphyField<RenderProcessGoneDetail, Object?>
  rendererPriorityAtExitWire = ZorphyField<RenderProcessGoneDetail, Object?>(
    name: 'rendererPriorityAtExitWire',
    jsonKey: 'rendererPriorityAtExit',
    pointer: RenderProcessGoneDetail.rendererPriorityAtExitWirePointer,
    wireName: 'rendererPriorityAtExit',
    get: _getRendererPriorityAtExitWire,
    set: _setRendererPriorityAtExitWire,
  );

  static final List<ZorphyField<RenderProcessGoneDetail, Object?>> all =
      List.unmodifiable([
        didCrash.asObject,
        rendererPriorityAtExitWire.asObject,
      ]);

  static bool _getDidCrash(RenderProcessGoneDetail root) => root.didCrash;

  static RenderProcessGoneDetail _setDidCrash(
    RenderProcessGoneDetail root,
    bool value,
  ) => root.copyWith(didCrash: value);

  static Object? _getRendererPriorityAtExitWire(RenderProcessGoneDetail root) =>
      root.rendererPriorityAtExitWire;

  static RenderProcessGoneDetail _setRendererPriorityAtExitWire(
    RenderProcessGoneDetail root,
    Object? value,
  ) => root.copyWith(rendererPriorityAtExitWire: value);
}
