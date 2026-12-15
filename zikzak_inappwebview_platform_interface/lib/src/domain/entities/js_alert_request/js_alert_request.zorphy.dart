// dart format width=80
part of 'js_alert_request.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class JsAlertRequest
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$JsAlertRequestRich {
  const JsAlertRequest.fromTrusted({
    this.urlWire,
    this.message,
    this.isMainFrame,
  });

  final Object? urlWire;

  final String? message;

  final bool? isMainFrame;

  static const JsAlertRequestLenses lenses = JsAlertRequestLenses();

  static const String urlWirePointer = '/url';

  static const String messagePointer = '/message';

  static const String isMainFramePointer = '/isMainFrame';

  JsAlertRequestCopyWith get copyWith => _JsAlertRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JsAlertRequest &&
        this.urlWire == other.urlWire &&
        this.message == other.message &&
        this.isMainFrame == other.isMainFrame;
  }

  @override
  int get hashCode => Object.hashAll([urlWire, message, isMainFrame]);

  @override
  String toString() =>
      'JsAlertRequest(urlWire: ${urlWire}, message: ${message}, isMainFrame: ${isMainFrame})';

  WebUri? get url => _urlFromJson(urlWire);

  static ZorphyBoundaryResult<JsAlertRequest> fromWire(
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
      return BoundaryErr<JsAlertRequest>(
        targetType: 'JsAlertRequest',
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
        if (!<String>{'url', 'message', 'isMainFrame'}.contains(key)) {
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
    final Object? raw_urlWire = rawMap['url'];
    Object? _urlWire;
    if (raw_urlWire != null) {
      _urlWire = _boundaryAs<Object>(raw_urlWire, urlWirePointer, violations);
    }
    final Object? raw_message = rawMap['message'];
    String? _message;
    if (raw_message != null) {
      _message = _boundaryAs<String>(raw_message, messagePointer, violations);
    }
    final Object? raw_isMainFrame = rawMap['isMainFrame'];
    bool? _isMainFrame;
    if (raw_isMainFrame != null) {
      _isMainFrame = _boundaryAs<bool>(
        raw_isMainFrame,
        isMainFramePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<JsAlertRequest>(
        targetType: 'JsAlertRequest',
        violations: violations,
      );
    }
    return BoundaryOk<JsAlertRequest>(
      JsAlertRequest.fromTrusted(
        urlWire: _urlWire,
        message: _message,
        isMainFrame: _isMainFrame,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JsAlertRequest',
      );
    }
    final map = <String, Object?>{};
    final _urlWire = this.urlWire;
    if (_urlWire != null) {
      map['url'] = _urlWire;
    }
    final _message = this.message;
    if (_message != null) {
      map['message'] = _message;
    }
    final _isMainFrame = this.isMainFrame;
    if (_isMainFrame != null) {
      map['isMainFrame'] = _isMainFrame;
    }
    return map;
  }

  static ZorphyBoundaryResult<JsAlertRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return JsAlertRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JsAlertRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JsAlertRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlWirePointer => ZorphyLens<JsAlertRequest, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      messagePointer => ZorphyLens<JsAlertRequest, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String?),
      ),
      isMainFramePointer => ZorphyLens<JsAlertRequest, Object?>(
        path: isMainFramePointer,
        get: (root) => root.isMainFrame,
        set: (root, value) => root.copyWith(isMainFrame: value as bool?),
      ),
      _ => null,
    };
  }
}

abstract interface class JsAlertRequestCopyWith {
  JsAlertRequest call({Object? urlWire, String? message, bool? isMainFrame});
}

final class _JsAlertRequestCopyWith implements JsAlertRequestCopyWith {
  const _JsAlertRequestCopyWith(this._value);

  final JsAlertRequest _value;

  @override
  JsAlertRequest call({
    Object? urlWire = _sentinel,
    Object? message = _sentinel,
    Object? isMainFrame = _sentinel,
  }) {
    _value;
    return JsAlertRequest.fromTrusted(
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      message: _zorphyCopyWithIdentical(message, _sentinel)
          ? _value.message
          : message as String?,
      isMainFrame: _zorphyCopyWithIdentical(isMainFrame, _sentinel)
          ? _value.isMainFrame
          : isMainFrame as bool?,
    );
  }
}

class JsAlertRequestMockData {
  JsAlertRequestMockData._();

  static JsAlertRequest single({int seed = 0, int depth = 0}) {
    return JsAlertRequest.fromTrusted(
      message: 'message-${seed}',
      isMainFrame: seed.isEven,
    );
  }

  static JsAlertRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JsAlertRequest> list({int count = 10}) {
    return List<JsAlertRequest>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [JsAlertRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JsAlertRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JsAlertRequestLenses {
  const JsAlertRequestLenses();

  ZorphyLens<JsAlertRequest, Object?> get urlWire =>
      const ZorphyLens<JsAlertRequest, Object?>(
        path: JsAlertRequest.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(JsAlertRequest root) => root.urlWire;

  static JsAlertRequest _setUrlWire(JsAlertRequest root, Object? value) =>
      root.copyWith(urlWire: value);

  ZorphyLens<JsAlertRequest, String?> get message =>
      const ZorphyLens<JsAlertRequest, String?>(
        path: JsAlertRequest.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String? _getMessage(JsAlertRequest root) => root.message;

  static JsAlertRequest _setMessage(JsAlertRequest root, String? value) =>
      root.copyWith(message: value);

  ZorphyLens<JsAlertRequest, bool?> get isMainFrame =>
      const ZorphyLens<JsAlertRequest, bool?>(
        path: JsAlertRequest.isMainFramePointer,
        get: _getIsMainFrame,
        set: _setIsMainFrame,
      );

  static bool? _getIsMainFrame(JsAlertRequest root) => root.isMainFrame;

  static JsAlertRequest _setIsMainFrame(JsAlertRequest root, bool? value) =>
      root.copyWith(isMainFrame: value);
}

/// Typed field descriptors over [JsAlertRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JsAlertRequestFields.all`.
abstract final class JsAlertRequestFields {
  static const ZorphyField<JsAlertRequest, Object?> urlWire =
      ZorphyField<JsAlertRequest, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: JsAlertRequest.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<JsAlertRequest, String?> message =
      ZorphyField<JsAlertRequest, String?>(
        name: 'message',
        jsonKey: 'message',
        pointer: JsAlertRequest.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<JsAlertRequest, bool?> isMainFrame =
      ZorphyField<JsAlertRequest, bool?>(
        name: 'isMainFrame',
        jsonKey: 'isMainFrame',
        pointer: JsAlertRequest.isMainFramePointer,
        get: _getIsMainFrame,
        set: _setIsMainFrame,
      );

  static final List<ZorphyField<JsAlertRequest, Object?>> all =
      List.unmodifiable([
        urlWire.asObject,
        message.asObject,
        isMainFrame.asObject,
      ]);

  static Object? _getUrlWire(JsAlertRequest root) => root.urlWire;

  static JsAlertRequest _setUrlWire(JsAlertRequest root, Object? value) =>
      root.copyWith(urlWire: value);

  static String? _getMessage(JsAlertRequest root) => root.message;

  static JsAlertRequest _setMessage(JsAlertRequest root, String? value) =>
      root.copyWith(message: value);

  static bool? _getIsMainFrame(JsAlertRequest root) => root.isMainFrame;

  static JsAlertRequest _setIsMainFrame(JsAlertRequest root, bool? value) =>
      root.copyWith(isMainFrame: value);
}
