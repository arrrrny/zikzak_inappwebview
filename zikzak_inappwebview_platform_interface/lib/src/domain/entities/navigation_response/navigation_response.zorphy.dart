// dart format width=80
part of 'navigation_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class NavigationResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$NavigationResponseRich {
  const NavigationResponse.fromTrusted({
    this.responseWire,
    required this.isForMainFrame,
    required this.canShowMIMEType,
  });

  final Object? responseWire;

  final bool isForMainFrame;

  final bool canShowMIMEType;

  static const NavigationResponseLenses lenses = NavigationResponseLenses();

  static const String responseWirePointer = '/response';

  static const String isForMainFramePointer = '/isForMainFrame';

  static const String canShowMIMETypePointer = '/canShowMIMEType';

  NavigationResponseCopyWith get copyWith => _NavigationResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NavigationResponse &&
        this.responseWire == other.responseWire &&
        this.isForMainFrame == other.isForMainFrame &&
        this.canShowMIMEType == other.canShowMIMEType;
  }

  @override
  int get hashCode =>
      Object.hashAll([responseWire, isForMainFrame, canShowMIMEType]);

  @override
  String toString() =>
      'NavigationResponse(responseWire: ${responseWire}, isForMainFrame: ${isForMainFrame}, canShowMIMEType: ${canShowMIMEType})';

  URLResponse? get response => _responseFromJson(responseWire);

  static ZorphyBoundaryResult<NavigationResponse> fromWire(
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
      return BoundaryErr<NavigationResponse>(
        targetType: 'NavigationResponse',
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
          'response',
          'isForMainFrame',
          'canShowMIMEType',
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
    final Object? raw_responseWire = rawMap['response'];
    Object? _responseWire;
    if (raw_responseWire != null) {
      _responseWire = _boundaryAs<Object>(
        raw_responseWire,
        responseWirePointer,
        violations,
      );
    }
    final Object? raw_isForMainFrame = rawMap['isForMainFrame'];
    final bool? _isForMainFrame = _boundaryAs<bool>(
      raw_isForMainFrame,
      isForMainFramePointer,
      violations,
    );
    final Object? raw_canShowMIMEType = rawMap['canShowMIMEType'];
    final bool? _canShowMIMEType = _boundaryAs<bool>(
      raw_canShowMIMEType,
      canShowMIMETypePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<NavigationResponse>(
        targetType: 'NavigationResponse',
        violations: violations,
      );
    }
    return BoundaryOk<NavigationResponse>(
      NavigationResponse.fromTrusted(
        responseWire: _responseWire,
        isForMainFrame: _isForMainFrame!,
        canShowMIMEType: _canShowMIMEType!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding NavigationResponse',
      );
    }
    final map = <String, Object?>{};
    final _responseWire = this.responseWire;
    if (_responseWire != null) {
      map['response'] = _responseWire;
    }
    map['isForMainFrame'] = this.isForMainFrame;
    map['canShowMIMEType'] = this.canShowMIMEType;
    return map;
  }

  static ZorphyBoundaryResult<NavigationResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return NavigationResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [NavigationResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<NavigationResponse, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      responseWirePointer => ZorphyLens<NavigationResponse, Object?>(
        path: responseWirePointer,
        get: (root) => root.responseWire,
        set: (root, value) => root.copyWith(responseWire: value as Object?),
      ),
      isForMainFramePointer => ZorphyLens<NavigationResponse, Object?>(
        path: isForMainFramePointer,
        get: (root) => root.isForMainFrame,
        set: (root, value) => root.copyWith(isForMainFrame: value as bool),
      ),
      canShowMIMETypePointer => ZorphyLens<NavigationResponse, Object?>(
        path: canShowMIMETypePointer,
        get: (root) => root.canShowMIMEType,
        set: (root, value) => root.copyWith(canShowMIMEType: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class NavigationResponseCopyWith {
  NavigationResponse call({
    Object? responseWire,
    bool? isForMainFrame,
    bool? canShowMIMEType,
  });
}

final class _NavigationResponseCopyWith implements NavigationResponseCopyWith {
  const _NavigationResponseCopyWith(this._value);

  final NavigationResponse _value;

  @override
  NavigationResponse call({
    Object? responseWire = _sentinel,
    Object? isForMainFrame,
    Object? canShowMIMEType,
  }) {
    _value;
    return NavigationResponse.fromTrusted(
      responseWire: _zorphyCopyWithIdentical(responseWire, _sentinel)
          ? _value.responseWire
          : responseWire as Object?,
      isForMainFrame: isForMainFrame == null
          ? _value.isForMainFrame
          : isForMainFrame as bool,
      canShowMIMEType: canShowMIMEType == null
          ? _value.canShowMIMEType
          : canShowMIMEType as bool,
    );
  }
}

class NavigationResponseMockData {
  NavigationResponseMockData._();

  static NavigationResponse single({int seed = 0, int depth = 0}) {
    return NavigationResponse.fromTrusted(
      isForMainFrame: (seed + 325) % 2 == 0,
      canShowMIMEType: (seed + 187) % 2 == 0,
    );
  }

  static NavigationResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<NavigationResponse> list({int count = 10}) {
    return List<NavigationResponse>.generate(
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

/// Typed lenses over [NavigationResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `NavigationResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class NavigationResponseLenses {
  const NavigationResponseLenses();

  ZorphyLens<NavigationResponse, Object?> get responseWire =>
      const ZorphyLens<NavigationResponse, Object?>(
        path: NavigationResponse.responseWirePointer,
        get: _getResponseWire,
        set: _setResponseWire,
      );

  static Object? _getResponseWire(NavigationResponse root) => root.responseWire;

  static NavigationResponse _setResponseWire(
    NavigationResponse root,
    Object? value,
  ) => root.copyWith(responseWire: value);

  ZorphyLens<NavigationResponse, bool> get isForMainFrame =>
      const ZorphyLens<NavigationResponse, bool>(
        path: NavigationResponse.isForMainFramePointer,
        get: _getIsForMainFrame,
        set: _setIsForMainFrame,
      );

  static bool _getIsForMainFrame(NavigationResponse root) =>
      root.isForMainFrame;

  static NavigationResponse _setIsForMainFrame(
    NavigationResponse root,
    bool value,
  ) => root.copyWith(isForMainFrame: value);

  ZorphyLens<NavigationResponse, bool> get canShowMIMEType =>
      const ZorphyLens<NavigationResponse, bool>(
        path: NavigationResponse.canShowMIMETypePointer,
        get: _getCanShowMIMEType,
        set: _setCanShowMIMEType,
      );

  static bool _getCanShowMIMEType(NavigationResponse root) =>
      root.canShowMIMEType;

  static NavigationResponse _setCanShowMIMEType(
    NavigationResponse root,
    bool value,
  ) => root.copyWith(canShowMIMEType: value);
}

/// Typed field descriptors over [NavigationResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `NavigationResponseFields.all`.
abstract final class NavigationResponseFields {
  static const ZorphyField<NavigationResponse, Object?> responseWire =
      ZorphyField<NavigationResponse, Object?>(
        name: 'responseWire',
        jsonKey: 'response',
        pointer: NavigationResponse.responseWirePointer,
        wireName: 'response',
        get: _getResponseWire,
        set: _setResponseWire,
      );

  static const ZorphyField<NavigationResponse, bool> isForMainFrame =
      ZorphyField<NavigationResponse, bool>(
        name: 'isForMainFrame',
        jsonKey: 'isForMainFrame',
        pointer: NavigationResponse.isForMainFramePointer,
        get: _getIsForMainFrame,
        set: _setIsForMainFrame,
      );

  static const ZorphyField<NavigationResponse, bool> canShowMIMEType =
      ZorphyField<NavigationResponse, bool>(
        name: 'canShowMIMEType',
        jsonKey: 'canShowMIMEType',
        pointer: NavigationResponse.canShowMIMETypePointer,
        get: _getCanShowMIMEType,
        set: _setCanShowMIMEType,
      );

  static final List<ZorphyField<NavigationResponse, Object?>> all =
      List.unmodifiable([
        responseWire.asObject,
        isForMainFrame.asObject,
        canShowMIMEType.asObject,
      ]);

  static Object? _getResponseWire(NavigationResponse root) => root.responseWire;

  static NavigationResponse _setResponseWire(
    NavigationResponse root,
    Object? value,
  ) => root.copyWith(responseWire: value);

  static bool _getIsForMainFrame(NavigationResponse root) =>
      root.isForMainFrame;

  static NavigationResponse _setIsForMainFrame(
    NavigationResponse root,
    bool value,
  ) => root.copyWith(isForMainFrame: value);

  static bool _getCanShowMIMEType(NavigationResponse root) =>
      root.canShowMIMEType;

  static NavigationResponse _setCanShowMIMEType(
    NavigationResponse root,
    bool value,
  ) => root.copyWith(canShowMIMEType: value);
}
