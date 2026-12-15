// dart format width=80
part of 'js_prompt_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class JsPromptResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$JsPromptResponseRich {
  const JsPromptResponse.fromTrusted({
    this.message = '',
    this.defaultValue = '',
    this.confirmButtonTitle = '',
    this.cancelButtonTitle = '',
    this.handledByClient = false,
    this.value,
    this.actionWire,
  });

  final String message;

  final String defaultValue;

  final String confirmButtonTitle;

  final String cancelButtonTitle;

  final bool handledByClient;

  final String? value;

  final Object? actionWire;

  static const JsPromptResponseLenses lenses = JsPromptResponseLenses();

  static const String messagePointer = '/message';

  static const String defaultValuePointer = '/defaultValue';

  static const String confirmButtonTitlePointer = '/confirmButtonTitle';

  static const String cancelButtonTitlePointer = '/cancelButtonTitle';

  static const String handledByClientPointer = '/handledByClient';

  static const String valuePointer = '/value';

  static const String actionWirePointer = '/action';

  JsPromptResponseCopyWith get copyWith => _JsPromptResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JsPromptResponse &&
        this.message == other.message &&
        this.defaultValue == other.defaultValue &&
        this.confirmButtonTitle == other.confirmButtonTitle &&
        this.cancelButtonTitle == other.cancelButtonTitle &&
        this.handledByClient == other.handledByClient &&
        this.value == other.value &&
        this.actionWire == other.actionWire;
  }

  @override
  int get hashCode => Object.hashAll([
    message,
    defaultValue,
    confirmButtonTitle,
    cancelButtonTitle,
    handledByClient,
    value,
    actionWire,
  ]);

  @override
  String toString() =>
      'JsPromptResponse(message: ${message}, defaultValue: ${defaultValue}, confirmButtonTitle: ${confirmButtonTitle}, cancelButtonTitle: ${cancelButtonTitle}, handledByClient: ${handledByClient}, value: ${value}, actionWire: ${actionWire})';

  JsPromptResponseAction? get action => actionWire == null
      ? JsPromptResponseAction.CANCEL
      : _actionFromJson(actionWire);

  static ZorphyBoundaryResult<JsPromptResponse> fromWire(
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
      return BoundaryErr<JsPromptResponse>(
        targetType: 'JsPromptResponse',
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
          'message',
          'defaultValue',
          'confirmButtonTitle',
          'cancelButtonTitle',
          'handledByClient',
          'value',
          'action',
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
    final Object? raw_message = rawMap['message'];
    String? _message;
    if (rawMap.containsKey('message')) {
      _message = _boundaryAs<String>(raw_message, messagePointer, violations);
    }
    final Object? raw_defaultValue = rawMap['defaultValue'];
    String? _defaultValue;
    if (rawMap.containsKey('defaultValue')) {
      _defaultValue = _boundaryAs<String>(
        raw_defaultValue,
        defaultValuePointer,
        violations,
      );
    }
    final Object? raw_confirmButtonTitle = rawMap['confirmButtonTitle'];
    String? _confirmButtonTitle;
    if (rawMap.containsKey('confirmButtonTitle')) {
      _confirmButtonTitle = _boundaryAs<String>(
        raw_confirmButtonTitle,
        confirmButtonTitlePointer,
        violations,
      );
    }
    final Object? raw_cancelButtonTitle = rawMap['cancelButtonTitle'];
    String? _cancelButtonTitle;
    if (rawMap.containsKey('cancelButtonTitle')) {
      _cancelButtonTitle = _boundaryAs<String>(
        raw_cancelButtonTitle,
        cancelButtonTitlePointer,
        violations,
      );
    }
    final Object? raw_handledByClient = rawMap['handledByClient'];
    bool? _handledByClient;
    if (rawMap.containsKey('handledByClient')) {
      _handledByClient = _boundaryAs<bool>(
        raw_handledByClient,
        handledByClientPointer,
        violations,
      );
    }
    final Object? raw_value = rawMap['value'];
    String? _value;
    if (raw_value != null) {
      _value = _boundaryAs<String>(raw_value, valuePointer, violations);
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
      return BoundaryErr<JsPromptResponse>(
        targetType: 'JsPromptResponse',
        violations: violations,
      );
    }
    return BoundaryOk<JsPromptResponse>(
      JsPromptResponse.fromTrusted(
        message: rawMap.containsKey('message')
            ? _message!
            : _zorphyDefault_message(),
        defaultValue: rawMap.containsKey('defaultValue')
            ? _defaultValue!
            : _zorphyDefault_defaultValue(),
        confirmButtonTitle: rawMap.containsKey('confirmButtonTitle')
            ? _confirmButtonTitle!
            : _zorphyDefault_confirmButtonTitle(),
        cancelButtonTitle: rawMap.containsKey('cancelButtonTitle')
            ? _cancelButtonTitle!
            : _zorphyDefault_cancelButtonTitle(),
        handledByClient: rawMap.containsKey('handledByClient')
            ? _handledByClient!
            : _zorphyDefault_handledByClient(),
        value: _value,
        actionWire: _actionWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JsPromptResponse',
      );
    }
    final map = <String, Object?>{};
    map['message'] = this.message;
    map['defaultValue'] = this.defaultValue;
    map['confirmButtonTitle'] = this.confirmButtonTitle;
    map['cancelButtonTitle'] = this.cancelButtonTitle;
    map['handledByClient'] = this.handledByClient;
    final _value = this.value;
    if (_value != null) {
      map['value'] = _value;
    }
    final _actionWire = this.actionWire;
    if (_actionWire != null) {
      map['action'] = _actionWire;
    }
    return map;
  }

  static String _zorphyDefault_message() {
    return '';
  }

  static String _zorphyDefault_defaultValue() {
    return '';
  }

  static String _zorphyDefault_confirmButtonTitle() {
    return '';
  }

  static String _zorphyDefault_cancelButtonTitle() {
    return '';
  }

  static bool _zorphyDefault_handledByClient() {
    return false;
  }

  static ZorphyBoundaryResult<JsPromptResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return JsPromptResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JsPromptResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JsPromptResponse, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<JsPromptResponse, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      defaultValuePointer => ZorphyLens<JsPromptResponse, Object?>(
        path: defaultValuePointer,
        get: (root) => root.defaultValue,
        set: (root, value) => root.copyWith(defaultValue: value as String),
      ),
      confirmButtonTitlePointer => ZorphyLens<JsPromptResponse, Object?>(
        path: confirmButtonTitlePointer,
        get: (root) => root.confirmButtonTitle,
        set: (root, value) =>
            root.copyWith(confirmButtonTitle: value as String),
      ),
      cancelButtonTitlePointer => ZorphyLens<JsPromptResponse, Object?>(
        path: cancelButtonTitlePointer,
        get: (root) => root.cancelButtonTitle,
        set: (root, value) => root.copyWith(cancelButtonTitle: value as String),
      ),
      handledByClientPointer => ZorphyLens<JsPromptResponse, Object?>(
        path: handledByClientPointer,
        get: (root) => root.handledByClient,
        set: (root, value) => root.copyWith(handledByClient: value as bool),
      ),
      valuePointer => ZorphyLens<JsPromptResponse, Object?>(
        path: valuePointer,
        get: (root) => root.value,
        set: (root, value) => root.copyWith(value: value as String?),
      ),
      actionWirePointer => ZorphyLens<JsPromptResponse, Object?>(
        path: actionWirePointer,
        get: (root) => root.actionWire,
        set: (root, value) => root.copyWith(actionWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class JsPromptResponseCopyWith {
  JsPromptResponse call({
    String? message,
    String? defaultValue,
    String? confirmButtonTitle,
    String? cancelButtonTitle,
    bool? handledByClient,
    String? value,
    Object? actionWire,
  });
}

final class _JsPromptResponseCopyWith implements JsPromptResponseCopyWith {
  const _JsPromptResponseCopyWith(this._value);

  final JsPromptResponse _value;

  @override
  JsPromptResponse call({
    Object? message,
    Object? defaultValue,
    Object? confirmButtonTitle,
    Object? cancelButtonTitle,
    Object? handledByClient,
    Object? value = _sentinel,
    Object? actionWire = _sentinel,
  }) {
    _value;
    return JsPromptResponse.fromTrusted(
      message: message == null ? _value.message : message as String,
      defaultValue: defaultValue == null
          ? _value.defaultValue
          : defaultValue as String,
      confirmButtonTitle: confirmButtonTitle == null
          ? _value.confirmButtonTitle
          : confirmButtonTitle as String,
      cancelButtonTitle: cancelButtonTitle == null
          ? _value.cancelButtonTitle
          : cancelButtonTitle as String,
      handledByClient: handledByClient == null
          ? _value.handledByClient
          : handledByClient as bool,
      value: _zorphyCopyWithIdentical(value, _sentinel)
          ? _value.value
          : value as String?,
      actionWire: _zorphyCopyWithIdentical(actionWire, _sentinel)
          ? _value.actionWire
          : actionWire as Object?,
    );
  }
}

class JsPromptResponseMockData {
  JsPromptResponseMockData._();

  static JsPromptResponse single({int seed = 0, int depth = 0}) {
    return JsPromptResponse.fromTrusted(
      message: 'message-${seed}',
      defaultValue: 'defaultvalue-${seed}',
      confirmButtonTitle: 'confirmbuttontitle-${seed}',
      cancelButtonTitle: 'cancelbuttontitle-${seed}',
      handledByClient: seed.isEven,
      value: 'value-${seed}',
    );
  }

  static JsPromptResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JsPromptResponse> list({int count = 10}) {
    return List<JsPromptResponse>.generate(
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

/// Typed lenses over [JsPromptResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JsPromptResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JsPromptResponseLenses {
  const JsPromptResponseLenses();

  ZorphyLens<JsPromptResponse, String> get message =>
      const ZorphyLens<JsPromptResponse, String>(
        path: JsPromptResponse.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(JsPromptResponse root) => root.message;

  static JsPromptResponse _setMessage(JsPromptResponse root, String value) =>
      root.copyWith(message: value);

  ZorphyLens<JsPromptResponse, String> get defaultValue =>
      const ZorphyLens<JsPromptResponse, String>(
        path: JsPromptResponse.defaultValuePointer,
        get: _getDefaultValue,
        set: _setDefaultValue,
      );

  static String _getDefaultValue(JsPromptResponse root) => root.defaultValue;

  static JsPromptResponse _setDefaultValue(
    JsPromptResponse root,
    String value,
  ) => root.copyWith(defaultValue: value);

  ZorphyLens<JsPromptResponse, String> get confirmButtonTitle =>
      const ZorphyLens<JsPromptResponse, String>(
        path: JsPromptResponse.confirmButtonTitlePointer,
        get: _getConfirmButtonTitle,
        set: _setConfirmButtonTitle,
      );

  static String _getConfirmButtonTitle(JsPromptResponse root) =>
      root.confirmButtonTitle;

  static JsPromptResponse _setConfirmButtonTitle(
    JsPromptResponse root,
    String value,
  ) => root.copyWith(confirmButtonTitle: value);

  ZorphyLens<JsPromptResponse, String> get cancelButtonTitle =>
      const ZorphyLens<JsPromptResponse, String>(
        path: JsPromptResponse.cancelButtonTitlePointer,
        get: _getCancelButtonTitle,
        set: _setCancelButtonTitle,
      );

  static String _getCancelButtonTitle(JsPromptResponse root) =>
      root.cancelButtonTitle;

  static JsPromptResponse _setCancelButtonTitle(
    JsPromptResponse root,
    String value,
  ) => root.copyWith(cancelButtonTitle: value);

  ZorphyLens<JsPromptResponse, bool> get handledByClient =>
      const ZorphyLens<JsPromptResponse, bool>(
        path: JsPromptResponse.handledByClientPointer,
        get: _getHandledByClient,
        set: _setHandledByClient,
      );

  static bool _getHandledByClient(JsPromptResponse root) =>
      root.handledByClient;

  static JsPromptResponse _setHandledByClient(
    JsPromptResponse root,
    bool value,
  ) => root.copyWith(handledByClient: value);

  ZorphyLens<JsPromptResponse, String?> get value =>
      const ZorphyLens<JsPromptResponse, String?>(
        path: JsPromptResponse.valuePointer,
        get: _getValue,
        set: _setValue,
      );

  static String? _getValue(JsPromptResponse root) => root.value;

  static JsPromptResponse _setValue(JsPromptResponse root, String? value) =>
      root.copyWith(value: value);

  ZorphyLens<JsPromptResponse, Object?> get actionWire =>
      const ZorphyLens<JsPromptResponse, Object?>(
        path: JsPromptResponse.actionWirePointer,
        get: _getActionWire,
        set: _setActionWire,
      );

  static Object? _getActionWire(JsPromptResponse root) => root.actionWire;

  static JsPromptResponse _setActionWire(
    JsPromptResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}

/// Typed field descriptors over [JsPromptResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JsPromptResponseFields.all`.
abstract final class JsPromptResponseFields {
  static const ZorphyField<JsPromptResponse, String> message =
      ZorphyField<JsPromptResponse, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: JsPromptResponse.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<JsPromptResponse, String> defaultValue =
      ZorphyField<JsPromptResponse, String>(
        name: 'defaultValue',
        jsonKey: 'defaultValue',
        pointer: JsPromptResponse.defaultValuePointer,
        get: _getDefaultValue,
        set: _setDefaultValue,
      );

  static const ZorphyField<JsPromptResponse, String> confirmButtonTitle =
      ZorphyField<JsPromptResponse, String>(
        name: 'confirmButtonTitle',
        jsonKey: 'confirmButtonTitle',
        pointer: JsPromptResponse.confirmButtonTitlePointer,
        get: _getConfirmButtonTitle,
        set: _setConfirmButtonTitle,
      );

  static const ZorphyField<JsPromptResponse, String> cancelButtonTitle =
      ZorphyField<JsPromptResponse, String>(
        name: 'cancelButtonTitle',
        jsonKey: 'cancelButtonTitle',
        pointer: JsPromptResponse.cancelButtonTitlePointer,
        get: _getCancelButtonTitle,
        set: _setCancelButtonTitle,
      );

  static const ZorphyField<JsPromptResponse, bool> handledByClient =
      ZorphyField<JsPromptResponse, bool>(
        name: 'handledByClient',
        jsonKey: 'handledByClient',
        pointer: JsPromptResponse.handledByClientPointer,
        get: _getHandledByClient,
        set: _setHandledByClient,
      );

  static const ZorphyField<JsPromptResponse, String?> value =
      ZorphyField<JsPromptResponse, String?>(
        name: 'value',
        jsonKey: 'value',
        pointer: JsPromptResponse.valuePointer,
        get: _getValue,
        set: _setValue,
      );

  static const ZorphyField<JsPromptResponse, Object?> actionWire =
      ZorphyField<JsPromptResponse, Object?>(
        name: 'actionWire',
        jsonKey: 'action',
        pointer: JsPromptResponse.actionWirePointer,
        wireName: 'action',
        get: _getActionWire,
        set: _setActionWire,
      );

  static final List<ZorphyField<JsPromptResponse, Object?>> all =
      List.unmodifiable([
        message.asObject,
        defaultValue.asObject,
        confirmButtonTitle.asObject,
        cancelButtonTitle.asObject,
        handledByClient.asObject,
        value.asObject,
        actionWire.asObject,
      ]);

  static String _getMessage(JsPromptResponse root) => root.message;

  static JsPromptResponse _setMessage(JsPromptResponse root, String value) =>
      root.copyWith(message: value);

  static String _getDefaultValue(JsPromptResponse root) => root.defaultValue;

  static JsPromptResponse _setDefaultValue(
    JsPromptResponse root,
    String value,
  ) => root.copyWith(defaultValue: value);

  static String _getConfirmButtonTitle(JsPromptResponse root) =>
      root.confirmButtonTitle;

  static JsPromptResponse _setConfirmButtonTitle(
    JsPromptResponse root,
    String value,
  ) => root.copyWith(confirmButtonTitle: value);

  static String _getCancelButtonTitle(JsPromptResponse root) =>
      root.cancelButtonTitle;

  static JsPromptResponse _setCancelButtonTitle(
    JsPromptResponse root,
    String value,
  ) => root.copyWith(cancelButtonTitle: value);

  static bool _getHandledByClient(JsPromptResponse root) =>
      root.handledByClient;

  static JsPromptResponse _setHandledByClient(
    JsPromptResponse root,
    bool value,
  ) => root.copyWith(handledByClient: value);

  static String? _getValue(JsPromptResponse root) => root.value;

  static JsPromptResponse _setValue(JsPromptResponse root, String? value) =>
      root.copyWith(value: value);

  static Object? _getActionWire(JsPromptResponse root) => root.actionWire;

  static JsPromptResponse _setActionWire(
    JsPromptResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}
