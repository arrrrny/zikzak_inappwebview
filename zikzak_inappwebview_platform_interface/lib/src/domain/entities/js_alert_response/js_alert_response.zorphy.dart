// dart format width=80
part of 'js_alert_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class JsAlertResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$JsAlertResponseRich {
  const JsAlertResponse.fromTrusted({
    this.message = '',
    this.confirmButtonTitle = '',
    this.handledByClient = false,
    this.actionWire,
  });

  final String message;

  final String confirmButtonTitle;

  final bool handledByClient;

  final Object? actionWire;

  static const JsAlertResponseLenses lenses = JsAlertResponseLenses();

  static const String messagePointer = '/message';

  static const String confirmButtonTitlePointer = '/confirmButtonTitle';

  static const String handledByClientPointer = '/handledByClient';

  static const String actionWirePointer = '/action';

  JsAlertResponseCopyWith get copyWith => _JsAlertResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JsAlertResponse &&
        this.message == other.message &&
        this.confirmButtonTitle == other.confirmButtonTitle &&
        this.handledByClient == other.handledByClient &&
        this.actionWire == other.actionWire;
  }

  @override
  int get hashCode => Object.hashAll([
    message,
    confirmButtonTitle,
    handledByClient,
    actionWire,
  ]);

  @override
  String toString() =>
      'JsAlertResponse(message: ${message}, confirmButtonTitle: ${confirmButtonTitle}, handledByClient: ${handledByClient}, actionWire: ${actionWire})';

  JsAlertResponseAction? get action => actionWire == null
      ? JsAlertResponseAction.CONFIRM
      : _actionFromJson(actionWire);

  static ZorphyBoundaryResult<JsAlertResponse> fromWire(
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
      return BoundaryErr<JsAlertResponse>(
        targetType: 'JsAlertResponse',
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
          'confirmButtonTitle',
          'handledByClient',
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
    final Object? raw_confirmButtonTitle = rawMap['confirmButtonTitle'];
    String? _confirmButtonTitle;
    if (rawMap.containsKey('confirmButtonTitle')) {
      _confirmButtonTitle = _boundaryAs<String>(
        raw_confirmButtonTitle,
        confirmButtonTitlePointer,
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
      return BoundaryErr<JsAlertResponse>(
        targetType: 'JsAlertResponse',
        violations: violations,
      );
    }
    return BoundaryOk<JsAlertResponse>(
      JsAlertResponse.fromTrusted(
        message: rawMap.containsKey('message')
            ? _message!
            : _zorphyDefault_message(),
        confirmButtonTitle: rawMap.containsKey('confirmButtonTitle')
            ? _confirmButtonTitle!
            : _zorphyDefault_confirmButtonTitle(),
        handledByClient: rawMap.containsKey('handledByClient')
            ? _handledByClient!
            : _zorphyDefault_handledByClient(),
        actionWire: _actionWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JsAlertResponse',
      );
    }
    final map = <String, Object?>{};
    map['message'] = this.message;
    map['confirmButtonTitle'] = this.confirmButtonTitle;
    map['handledByClient'] = this.handledByClient;
    final _actionWire = this.actionWire;
    if (_actionWire != null) {
      map['action'] = _actionWire;
    }
    return map;
  }

  static String _zorphyDefault_message() {
    return '';
  }

  static String _zorphyDefault_confirmButtonTitle() {
    return '';
  }

  static bool _zorphyDefault_handledByClient() {
    return false;
  }

  static ZorphyBoundaryResult<JsAlertResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return JsAlertResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JsAlertResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JsAlertResponse, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<JsAlertResponse, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      confirmButtonTitlePointer => ZorphyLens<JsAlertResponse, Object?>(
        path: confirmButtonTitlePointer,
        get: (root) => root.confirmButtonTitle,
        set: (root, value) =>
            root.copyWith(confirmButtonTitle: value as String),
      ),
      handledByClientPointer => ZorphyLens<JsAlertResponse, Object?>(
        path: handledByClientPointer,
        get: (root) => root.handledByClient,
        set: (root, value) => root.copyWith(handledByClient: value as bool),
      ),
      actionWirePointer => ZorphyLens<JsAlertResponse, Object?>(
        path: actionWirePointer,
        get: (root) => root.actionWire,
        set: (root, value) => root.copyWith(actionWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class JsAlertResponseCopyWith {
  JsAlertResponse call({
    String? message,
    String? confirmButtonTitle,
    bool? handledByClient,
    Object? actionWire,
  });
}

final class _JsAlertResponseCopyWith implements JsAlertResponseCopyWith {
  const _JsAlertResponseCopyWith(this._value);

  final JsAlertResponse _value;

  @override
  JsAlertResponse call({
    Object? message,
    Object? confirmButtonTitle,
    Object? handledByClient,
    Object? actionWire = _sentinel,
  }) {
    _value;
    return JsAlertResponse.fromTrusted(
      message: message == null ? _value.message : message as String,
      confirmButtonTitle: confirmButtonTitle == null
          ? _value.confirmButtonTitle
          : confirmButtonTitle as String,
      handledByClient: handledByClient == null
          ? _value.handledByClient
          : handledByClient as bool,
      actionWire: _zorphyCopyWithIdentical(actionWire, _sentinel)
          ? _value.actionWire
          : actionWire as Object?,
    );
  }
}

class JsAlertResponseMockData {
  JsAlertResponseMockData._();

  static JsAlertResponse single({int seed = 0, int depth = 0}) {
    return JsAlertResponse.fromTrusted(
      message: 'message-${seed}',
      confirmButtonTitle: 'confirmbuttontitle-${seed}',
      handledByClient: seed.isEven,
    );
  }

  static JsAlertResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JsAlertResponse> list({int count = 10}) {
    return List<JsAlertResponse>.generate(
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

/// Typed lenses over [JsAlertResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JsAlertResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JsAlertResponseLenses {
  const JsAlertResponseLenses();

  ZorphyLens<JsAlertResponse, String> get message =>
      const ZorphyLens<JsAlertResponse, String>(
        path: JsAlertResponse.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(JsAlertResponse root) => root.message;

  static JsAlertResponse _setMessage(JsAlertResponse root, String value) =>
      root.copyWith(message: value);

  ZorphyLens<JsAlertResponse, String> get confirmButtonTitle =>
      const ZorphyLens<JsAlertResponse, String>(
        path: JsAlertResponse.confirmButtonTitlePointer,
        get: _getConfirmButtonTitle,
        set: _setConfirmButtonTitle,
      );

  static String _getConfirmButtonTitle(JsAlertResponse root) =>
      root.confirmButtonTitle;

  static JsAlertResponse _setConfirmButtonTitle(
    JsAlertResponse root,
    String value,
  ) => root.copyWith(confirmButtonTitle: value);

  ZorphyLens<JsAlertResponse, bool> get handledByClient =>
      const ZorphyLens<JsAlertResponse, bool>(
        path: JsAlertResponse.handledByClientPointer,
        get: _getHandledByClient,
        set: _setHandledByClient,
      );

  static bool _getHandledByClient(JsAlertResponse root) => root.handledByClient;

  static JsAlertResponse _setHandledByClient(
    JsAlertResponse root,
    bool value,
  ) => root.copyWith(handledByClient: value);

  ZorphyLens<JsAlertResponse, Object?> get actionWire =>
      const ZorphyLens<JsAlertResponse, Object?>(
        path: JsAlertResponse.actionWirePointer,
        get: _getActionWire,
        set: _setActionWire,
      );

  static Object? _getActionWire(JsAlertResponse root) => root.actionWire;

  static JsAlertResponse _setActionWire(JsAlertResponse root, Object? value) =>
      root.copyWith(actionWire: value);
}

/// Typed field descriptors over [JsAlertResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JsAlertResponseFields.all`.
abstract final class JsAlertResponseFields {
  static const ZorphyField<JsAlertResponse, String> message =
      ZorphyField<JsAlertResponse, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: JsAlertResponse.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<JsAlertResponse, String> confirmButtonTitle =
      ZorphyField<JsAlertResponse, String>(
        name: 'confirmButtonTitle',
        jsonKey: 'confirmButtonTitle',
        pointer: JsAlertResponse.confirmButtonTitlePointer,
        get: _getConfirmButtonTitle,
        set: _setConfirmButtonTitle,
      );

  static const ZorphyField<JsAlertResponse, bool> handledByClient =
      ZorphyField<JsAlertResponse, bool>(
        name: 'handledByClient',
        jsonKey: 'handledByClient',
        pointer: JsAlertResponse.handledByClientPointer,
        get: _getHandledByClient,
        set: _setHandledByClient,
      );

  static const ZorphyField<JsAlertResponse, Object?> actionWire =
      ZorphyField<JsAlertResponse, Object?>(
        name: 'actionWire',
        jsonKey: 'action',
        pointer: JsAlertResponse.actionWirePointer,
        wireName: 'action',
        get: _getActionWire,
        set: _setActionWire,
      );

  static final List<ZorphyField<JsAlertResponse, Object?>> all =
      List.unmodifiable([
        message.asObject,
        confirmButtonTitle.asObject,
        handledByClient.asObject,
        actionWire.asObject,
      ]);

  static String _getMessage(JsAlertResponse root) => root.message;

  static JsAlertResponse _setMessage(JsAlertResponse root, String value) =>
      root.copyWith(message: value);

  static String _getConfirmButtonTitle(JsAlertResponse root) =>
      root.confirmButtonTitle;

  static JsAlertResponse _setConfirmButtonTitle(
    JsAlertResponse root,
    String value,
  ) => root.copyWith(confirmButtonTitle: value);

  static bool _getHandledByClient(JsAlertResponse root) => root.handledByClient;

  static JsAlertResponse _setHandledByClient(
    JsAlertResponse root,
    bool value,
  ) => root.copyWith(handledByClient: value);

  static Object? _getActionWire(JsAlertResponse root) => root.actionWire;

  static JsAlertResponse _setActionWire(JsAlertResponse root, Object? value) =>
      root.copyWith(actionWire: value);
}
