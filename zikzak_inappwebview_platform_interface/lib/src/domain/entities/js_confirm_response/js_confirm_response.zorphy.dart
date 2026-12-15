// dart format width=80
part of 'js_confirm_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class JsConfirmResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$JsConfirmResponseRich {
  const JsConfirmResponse.fromTrusted({
    this.message = '',
    this.confirmButtonTitle = '',
    this.cancelButtonTitle = '',
    this.handledByClient = false,
    this.actionWire,
  });

  final String message;

  final String confirmButtonTitle;

  final String cancelButtonTitle;

  final bool handledByClient;

  final Object? actionWire;

  static const JsConfirmResponseLenses lenses = JsConfirmResponseLenses();

  static const String messagePointer = '/message';

  static const String confirmButtonTitlePointer = '/confirmButtonTitle';

  static const String cancelButtonTitlePointer = '/cancelButtonTitle';

  static const String handledByClientPointer = '/handledByClient';

  static const String actionWirePointer = '/action';

  JsConfirmResponseCopyWith get copyWith => _JsConfirmResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JsConfirmResponse &&
        this.message == other.message &&
        this.confirmButtonTitle == other.confirmButtonTitle &&
        this.cancelButtonTitle == other.cancelButtonTitle &&
        this.handledByClient == other.handledByClient &&
        this.actionWire == other.actionWire;
  }

  @override
  int get hashCode => Object.hashAll([
    message,
    confirmButtonTitle,
    cancelButtonTitle,
    handledByClient,
    actionWire,
  ]);

  @override
  String toString() =>
      'JsConfirmResponse(message: ${message}, confirmButtonTitle: ${confirmButtonTitle}, cancelButtonTitle: ${cancelButtonTitle}, handledByClient: ${handledByClient}, actionWire: ${actionWire})';

  JsConfirmResponseAction? get action => actionWire == null
      ? JsConfirmResponseAction.CANCEL
      : _actionFromJson(actionWire);

  static ZorphyBoundaryResult<JsConfirmResponse> fromWire(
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
      return BoundaryErr<JsConfirmResponse>(
        targetType: 'JsConfirmResponse',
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
          'cancelButtonTitle',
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
      return BoundaryErr<JsConfirmResponse>(
        targetType: 'JsConfirmResponse',
        violations: violations,
      );
    }
    return BoundaryOk<JsConfirmResponse>(
      JsConfirmResponse.fromTrusted(
        message: rawMap.containsKey('message')
            ? _message!
            : _zorphyDefault_message(),
        confirmButtonTitle: rawMap.containsKey('confirmButtonTitle')
            ? _confirmButtonTitle!
            : _zorphyDefault_confirmButtonTitle(),
        cancelButtonTitle: rawMap.containsKey('cancelButtonTitle')
            ? _cancelButtonTitle!
            : _zorphyDefault_cancelButtonTitle(),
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
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JsConfirmResponse',
      );
    }
    final map = <String, Object?>{};
    map['message'] = this.message;
    map['confirmButtonTitle'] = this.confirmButtonTitle;
    map['cancelButtonTitle'] = this.cancelButtonTitle;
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

  static String _zorphyDefault_cancelButtonTitle() {
    return '';
  }

  static bool _zorphyDefault_handledByClient() {
    return false;
  }

  static ZorphyBoundaryResult<JsConfirmResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return JsConfirmResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JsConfirmResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JsConfirmResponse, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messagePointer => ZorphyLens<JsConfirmResponse, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      confirmButtonTitlePointer => ZorphyLens<JsConfirmResponse, Object?>(
        path: confirmButtonTitlePointer,
        get: (root) => root.confirmButtonTitle,
        set: (root, value) =>
            root.copyWith(confirmButtonTitle: value as String),
      ),
      cancelButtonTitlePointer => ZorphyLens<JsConfirmResponse, Object?>(
        path: cancelButtonTitlePointer,
        get: (root) => root.cancelButtonTitle,
        set: (root, value) => root.copyWith(cancelButtonTitle: value as String),
      ),
      handledByClientPointer => ZorphyLens<JsConfirmResponse, Object?>(
        path: handledByClientPointer,
        get: (root) => root.handledByClient,
        set: (root, value) => root.copyWith(handledByClient: value as bool),
      ),
      actionWirePointer => ZorphyLens<JsConfirmResponse, Object?>(
        path: actionWirePointer,
        get: (root) => root.actionWire,
        set: (root, value) => root.copyWith(actionWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class JsConfirmResponseCopyWith {
  JsConfirmResponse call({
    String? message,
    String? confirmButtonTitle,
    String? cancelButtonTitle,
    bool? handledByClient,
    Object? actionWire,
  });
}

final class _JsConfirmResponseCopyWith implements JsConfirmResponseCopyWith {
  const _JsConfirmResponseCopyWith(this._value);

  final JsConfirmResponse _value;

  @override
  JsConfirmResponse call({
    Object? message,
    Object? confirmButtonTitle,
    Object? cancelButtonTitle,
    Object? handledByClient,
    Object? actionWire = _sentinel,
  }) {
    _value;
    return JsConfirmResponse.fromTrusted(
      message: message == null ? _value.message : message as String,
      confirmButtonTitle: confirmButtonTitle == null
          ? _value.confirmButtonTitle
          : confirmButtonTitle as String,
      cancelButtonTitle: cancelButtonTitle == null
          ? _value.cancelButtonTitle
          : cancelButtonTitle as String,
      handledByClient: handledByClient == null
          ? _value.handledByClient
          : handledByClient as bool,
      actionWire: _zorphyCopyWithIdentical(actionWire, _sentinel)
          ? _value.actionWire
          : actionWire as Object?,
    );
  }
}

class JsConfirmResponseMockData {
  JsConfirmResponseMockData._();

  static JsConfirmResponse single({int seed = 0, int depth = 0}) {
    return JsConfirmResponse.fromTrusted(
      message: 'message-${seed}',
      confirmButtonTitle: 'confirmbuttontitle-${seed}',
      cancelButtonTitle: 'cancelbuttontitle-${seed}',
      handledByClient: seed.isEven,
    );
  }

  static JsConfirmResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JsConfirmResponse> list({int count = 10}) {
    return List<JsConfirmResponse>.generate(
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

/// Typed lenses over [JsConfirmResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JsConfirmResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JsConfirmResponseLenses {
  const JsConfirmResponseLenses();

  ZorphyLens<JsConfirmResponse, String> get message =>
      const ZorphyLens<JsConfirmResponse, String>(
        path: JsConfirmResponse.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(JsConfirmResponse root) => root.message;

  static JsConfirmResponse _setMessage(JsConfirmResponse root, String value) =>
      root.copyWith(message: value);

  ZorphyLens<JsConfirmResponse, String> get confirmButtonTitle =>
      const ZorphyLens<JsConfirmResponse, String>(
        path: JsConfirmResponse.confirmButtonTitlePointer,
        get: _getConfirmButtonTitle,
        set: _setConfirmButtonTitle,
      );

  static String _getConfirmButtonTitle(JsConfirmResponse root) =>
      root.confirmButtonTitle;

  static JsConfirmResponse _setConfirmButtonTitle(
    JsConfirmResponse root,
    String value,
  ) => root.copyWith(confirmButtonTitle: value);

  ZorphyLens<JsConfirmResponse, String> get cancelButtonTitle =>
      const ZorphyLens<JsConfirmResponse, String>(
        path: JsConfirmResponse.cancelButtonTitlePointer,
        get: _getCancelButtonTitle,
        set: _setCancelButtonTitle,
      );

  static String _getCancelButtonTitle(JsConfirmResponse root) =>
      root.cancelButtonTitle;

  static JsConfirmResponse _setCancelButtonTitle(
    JsConfirmResponse root,
    String value,
  ) => root.copyWith(cancelButtonTitle: value);

  ZorphyLens<JsConfirmResponse, bool> get handledByClient =>
      const ZorphyLens<JsConfirmResponse, bool>(
        path: JsConfirmResponse.handledByClientPointer,
        get: _getHandledByClient,
        set: _setHandledByClient,
      );

  static bool _getHandledByClient(JsConfirmResponse root) =>
      root.handledByClient;

  static JsConfirmResponse _setHandledByClient(
    JsConfirmResponse root,
    bool value,
  ) => root.copyWith(handledByClient: value);

  ZorphyLens<JsConfirmResponse, Object?> get actionWire =>
      const ZorphyLens<JsConfirmResponse, Object?>(
        path: JsConfirmResponse.actionWirePointer,
        get: _getActionWire,
        set: _setActionWire,
      );

  static Object? _getActionWire(JsConfirmResponse root) => root.actionWire;

  static JsConfirmResponse _setActionWire(
    JsConfirmResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}

/// Typed field descriptors over [JsConfirmResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JsConfirmResponseFields.all`.
abstract final class JsConfirmResponseFields {
  static const ZorphyField<JsConfirmResponse, String> message =
      ZorphyField<JsConfirmResponse, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: JsConfirmResponse.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<JsConfirmResponse, String> confirmButtonTitle =
      ZorphyField<JsConfirmResponse, String>(
        name: 'confirmButtonTitle',
        jsonKey: 'confirmButtonTitle',
        pointer: JsConfirmResponse.confirmButtonTitlePointer,
        get: _getConfirmButtonTitle,
        set: _setConfirmButtonTitle,
      );

  static const ZorphyField<JsConfirmResponse, String> cancelButtonTitle =
      ZorphyField<JsConfirmResponse, String>(
        name: 'cancelButtonTitle',
        jsonKey: 'cancelButtonTitle',
        pointer: JsConfirmResponse.cancelButtonTitlePointer,
        get: _getCancelButtonTitle,
        set: _setCancelButtonTitle,
      );

  static const ZorphyField<JsConfirmResponse, bool> handledByClient =
      ZorphyField<JsConfirmResponse, bool>(
        name: 'handledByClient',
        jsonKey: 'handledByClient',
        pointer: JsConfirmResponse.handledByClientPointer,
        get: _getHandledByClient,
        set: _setHandledByClient,
      );

  static const ZorphyField<JsConfirmResponse, Object?> actionWire =
      ZorphyField<JsConfirmResponse, Object?>(
        name: 'actionWire',
        jsonKey: 'action',
        pointer: JsConfirmResponse.actionWirePointer,
        wireName: 'action',
        get: _getActionWire,
        set: _setActionWire,
      );

  static final List<ZorphyField<JsConfirmResponse, Object?>> all =
      List.unmodifiable([
        message.asObject,
        confirmButtonTitle.asObject,
        cancelButtonTitle.asObject,
        handledByClient.asObject,
        actionWire.asObject,
      ]);

  static String _getMessage(JsConfirmResponse root) => root.message;

  static JsConfirmResponse _setMessage(JsConfirmResponse root, String value) =>
      root.copyWith(message: value);

  static String _getConfirmButtonTitle(JsConfirmResponse root) =>
      root.confirmButtonTitle;

  static JsConfirmResponse _setConfirmButtonTitle(
    JsConfirmResponse root,
    String value,
  ) => root.copyWith(confirmButtonTitle: value);

  static String _getCancelButtonTitle(JsConfirmResponse root) =>
      root.cancelButtonTitle;

  static JsConfirmResponse _setCancelButtonTitle(
    JsConfirmResponse root,
    String value,
  ) => root.copyWith(cancelButtonTitle: value);

  static bool _getHandledByClient(JsConfirmResponse root) =>
      root.handledByClient;

  static JsConfirmResponse _setHandledByClient(
    JsConfirmResponse root,
    bool value,
  ) => root.copyWith(handledByClient: value);

  static Object? _getActionWire(JsConfirmResponse root) => root.actionWire;

  static JsConfirmResponse _setActionWire(
    JsConfirmResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}
