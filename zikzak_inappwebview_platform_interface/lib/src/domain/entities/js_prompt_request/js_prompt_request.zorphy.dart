// dart format width=80
part of 'js_prompt_request.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class JsPromptRequest
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$JsPromptRequestRich {
  const JsPromptRequest.fromTrusted({
    this.urlWire,
    this.message,
    this.defaultValue,
    this.isMainFrame,
  });

  final Object? urlWire;

  final String? message;

  final String? defaultValue;

  final bool? isMainFrame;

  static const JsPromptRequestLenses lenses = JsPromptRequestLenses();

  static const String urlWirePointer = '/url';

  static const String messagePointer = '/message';

  static const String defaultValuePointer = '/defaultValue';

  static const String isMainFramePointer = '/isMainFrame';

  JsPromptRequestCopyWith get copyWith => _JsPromptRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JsPromptRequest &&
        this.urlWire == other.urlWire &&
        this.message == other.message &&
        this.defaultValue == other.defaultValue &&
        this.isMainFrame == other.isMainFrame;
  }

  @override
  int get hashCode =>
      Object.hashAll([urlWire, message, defaultValue, isMainFrame]);

  @override
  String toString() =>
      'JsPromptRequest(urlWire: ${urlWire}, message: ${message}, defaultValue: ${defaultValue}, isMainFrame: ${isMainFrame})';

  WebUri? get url => _urlFromJson(urlWire);

  static ZorphyBoundaryResult<JsPromptRequest> fromWire(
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
      return BoundaryErr<JsPromptRequest>(
        targetType: 'JsPromptRequest',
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
          'url',
          'message',
          'defaultValue',
          'isMainFrame',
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
    final Object? raw_defaultValue = rawMap['defaultValue'];
    String? _defaultValue;
    if (raw_defaultValue != null) {
      _defaultValue = _boundaryAs<String>(
        raw_defaultValue,
        defaultValuePointer,
        violations,
      );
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
      return BoundaryErr<JsPromptRequest>(
        targetType: 'JsPromptRequest',
        violations: violations,
      );
    }
    return BoundaryOk<JsPromptRequest>(
      JsPromptRequest.fromTrusted(
        urlWire: _urlWire,
        message: _message,
        defaultValue: _defaultValue,
        isMainFrame: _isMainFrame,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JsPromptRequest',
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
    final _defaultValue = this.defaultValue;
    if (_defaultValue != null) {
      map['defaultValue'] = _defaultValue;
    }
    final _isMainFrame = this.isMainFrame;
    if (_isMainFrame != null) {
      map['isMainFrame'] = _isMainFrame;
    }
    return map;
  }

  static ZorphyBoundaryResult<JsPromptRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return JsPromptRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JsPromptRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JsPromptRequest, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      urlWirePointer => ZorphyLens<JsPromptRequest, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      messagePointer => ZorphyLens<JsPromptRequest, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String?),
      ),
      defaultValuePointer => ZorphyLens<JsPromptRequest, Object?>(
        path: defaultValuePointer,
        get: (root) => root.defaultValue,
        set: (root, value) => root.copyWith(defaultValue: value as String?),
      ),
      isMainFramePointer => ZorphyLens<JsPromptRequest, Object?>(
        path: isMainFramePointer,
        get: (root) => root.isMainFrame,
        set: (root, value) => root.copyWith(isMainFrame: value as bool?),
      ),
      _ => null,
    };
  }
}

abstract interface class JsPromptRequestCopyWith {
  JsPromptRequest call({
    Object? urlWire,
    String? message,
    String? defaultValue,
    bool? isMainFrame,
  });
}

final class _JsPromptRequestCopyWith implements JsPromptRequestCopyWith {
  const _JsPromptRequestCopyWith(this._value);

  final JsPromptRequest _value;

  @override
  JsPromptRequest call({
    Object? urlWire = _sentinel,
    Object? message = _sentinel,
    Object? defaultValue = _sentinel,
    Object? isMainFrame = _sentinel,
  }) {
    _value;
    return JsPromptRequest.fromTrusted(
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      message: _zorphyCopyWithIdentical(message, _sentinel)
          ? _value.message
          : message as String?,
      defaultValue: _zorphyCopyWithIdentical(defaultValue, _sentinel)
          ? _value.defaultValue
          : defaultValue as String?,
      isMainFrame: _zorphyCopyWithIdentical(isMainFrame, _sentinel)
          ? _value.isMainFrame
          : isMainFrame as bool?,
    );
  }
}

class JsPromptRequestMockData {
  JsPromptRequestMockData._();

  static JsPromptRequest single({int seed = 0, int depth = 0}) {
    return JsPromptRequest.fromTrusted(
      message: 'message-${seed}',
      defaultValue: 'defaultvalue-${seed}',
      isMainFrame: seed.isEven,
    );
  }

  static JsPromptRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JsPromptRequest> list({int count = 10}) {
    return List<JsPromptRequest>.generate(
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

/// Typed lenses over [JsPromptRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JsPromptRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JsPromptRequestLenses {
  const JsPromptRequestLenses();

  ZorphyLens<JsPromptRequest, Object?> get urlWire =>
      const ZorphyLens<JsPromptRequest, Object?>(
        path: JsPromptRequest.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(JsPromptRequest root) => root.urlWire;

  static JsPromptRequest _setUrlWire(JsPromptRequest root, Object? value) =>
      root.copyWith(urlWire: value);

  ZorphyLens<JsPromptRequest, String?> get message =>
      const ZorphyLens<JsPromptRequest, String?>(
        path: JsPromptRequest.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String? _getMessage(JsPromptRequest root) => root.message;

  static JsPromptRequest _setMessage(JsPromptRequest root, String? value) =>
      root.copyWith(message: value);

  ZorphyLens<JsPromptRequest, String?> get defaultValue =>
      const ZorphyLens<JsPromptRequest, String?>(
        path: JsPromptRequest.defaultValuePointer,
        get: _getDefaultValue,
        set: _setDefaultValue,
      );

  static String? _getDefaultValue(JsPromptRequest root) => root.defaultValue;

  static JsPromptRequest _setDefaultValue(
    JsPromptRequest root,
    String? value,
  ) => root.copyWith(defaultValue: value);

  ZorphyLens<JsPromptRequest, bool?> get isMainFrame =>
      const ZorphyLens<JsPromptRequest, bool?>(
        path: JsPromptRequest.isMainFramePointer,
        get: _getIsMainFrame,
        set: _setIsMainFrame,
      );

  static bool? _getIsMainFrame(JsPromptRequest root) => root.isMainFrame;

  static JsPromptRequest _setIsMainFrame(JsPromptRequest root, bool? value) =>
      root.copyWith(isMainFrame: value);
}

/// Typed field descriptors over [JsPromptRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JsPromptRequestFields.all`.
abstract final class JsPromptRequestFields {
  static const ZorphyField<JsPromptRequest, Object?> urlWire =
      ZorphyField<JsPromptRequest, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: JsPromptRequest.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<JsPromptRequest, String?> message =
      ZorphyField<JsPromptRequest, String?>(
        name: 'message',
        jsonKey: 'message',
        pointer: JsPromptRequest.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<JsPromptRequest, String?> defaultValue =
      ZorphyField<JsPromptRequest, String?>(
        name: 'defaultValue',
        jsonKey: 'defaultValue',
        pointer: JsPromptRequest.defaultValuePointer,
        get: _getDefaultValue,
        set: _setDefaultValue,
      );

  static const ZorphyField<JsPromptRequest, bool?> isMainFrame =
      ZorphyField<JsPromptRequest, bool?>(
        name: 'isMainFrame',
        jsonKey: 'isMainFrame',
        pointer: JsPromptRequest.isMainFramePointer,
        get: _getIsMainFrame,
        set: _setIsMainFrame,
      );

  static final List<ZorphyField<JsPromptRequest, Object?>> all =
      List.unmodifiable([
        urlWire.asObject,
        message.asObject,
        defaultValue.asObject,
        isMainFrame.asObject,
      ]);

  static Object? _getUrlWire(JsPromptRequest root) => root.urlWire;

  static JsPromptRequest _setUrlWire(JsPromptRequest root, Object? value) =>
      root.copyWith(urlWire: value);

  static String? _getMessage(JsPromptRequest root) => root.message;

  static JsPromptRequest _setMessage(JsPromptRequest root, String? value) =>
      root.copyWith(message: value);

  static String? _getDefaultValue(JsPromptRequest root) => root.defaultValue;

  static JsPromptRequest _setDefaultValue(
    JsPromptRequest root,
    String? value,
  ) => root.copyWith(defaultValue: value);

  static bool? _getIsMainFrame(JsPromptRequest root) => root.isMainFrame;

  static JsPromptRequest _setIsMainFrame(JsPromptRequest root, bool? value) =>
      root.copyWith(isMainFrame: value);
}
