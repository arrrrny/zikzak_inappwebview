// dart format width=80
part of 'js_before_unload_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class JsBeforeUnloadResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$JsBeforeUnloadResponseRich {
  const JsBeforeUnloadResponse.fromTrusted({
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

  static const JsBeforeUnloadResponseLenses lenses =
      JsBeforeUnloadResponseLenses();

  static const String messagePointer = '/message';

  static const String confirmButtonTitlePointer = '/confirmButtonTitle';

  static const String cancelButtonTitlePointer = '/cancelButtonTitle';

  static const String handledByClientPointer = '/handledByClient';

  static const String actionWirePointer = '/action';

  JsBeforeUnloadResponseCopyWith get copyWith =>
      _JsBeforeUnloadResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JsBeforeUnloadResponse &&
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
      'JsBeforeUnloadResponse(message: ${message}, confirmButtonTitle: ${confirmButtonTitle}, cancelButtonTitle: ${cancelButtonTitle}, handledByClient: ${handledByClient}, actionWire: ${actionWire})';

  JsBeforeUnloadResponseAction? get action => actionWire == null
      ? JsBeforeUnloadResponseAction.CONFIRM
      : _actionFromJson(actionWire);

  static ZorphyBoundaryResult<JsBeforeUnloadResponse> fromWire(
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
      return BoundaryErr<JsBeforeUnloadResponse>(
        targetType: 'JsBeforeUnloadResponse',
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
      return BoundaryErr<JsBeforeUnloadResponse>(
        targetType: 'JsBeforeUnloadResponse',
        violations: violations,
      );
    }
    return BoundaryOk<JsBeforeUnloadResponse>(
      JsBeforeUnloadResponse.fromTrusted(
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
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JsBeforeUnloadResponse',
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

  static ZorphyBoundaryResult<JsBeforeUnloadResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return JsBeforeUnloadResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JsBeforeUnloadResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JsBeforeUnloadResponse, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      messagePointer => ZorphyLens<JsBeforeUnloadResponse, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String),
      ),
      confirmButtonTitlePointer => ZorphyLens<JsBeforeUnloadResponse, Object?>(
        path: confirmButtonTitlePointer,
        get: (root) => root.confirmButtonTitle,
        set: (root, value) =>
            root.copyWith(confirmButtonTitle: value as String),
      ),
      cancelButtonTitlePointer => ZorphyLens<JsBeforeUnloadResponse, Object?>(
        path: cancelButtonTitlePointer,
        get: (root) => root.cancelButtonTitle,
        set: (root, value) => root.copyWith(cancelButtonTitle: value as String),
      ),
      handledByClientPointer => ZorphyLens<JsBeforeUnloadResponse, Object?>(
        path: handledByClientPointer,
        get: (root) => root.handledByClient,
        set: (root, value) => root.copyWith(handledByClient: value as bool),
      ),
      actionWirePointer => ZorphyLens<JsBeforeUnloadResponse, Object?>(
        path: actionWirePointer,
        get: (root) => root.actionWire,
        set: (root, value) => root.copyWith(actionWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class JsBeforeUnloadResponseCopyWith {
  JsBeforeUnloadResponse call({
    String? message,
    String? confirmButtonTitle,
    String? cancelButtonTitle,
    bool? handledByClient,
    Object? actionWire,
  });
}

final class _JsBeforeUnloadResponseCopyWith
    implements JsBeforeUnloadResponseCopyWith {
  const _JsBeforeUnloadResponseCopyWith(this._value);

  final JsBeforeUnloadResponse _value;

  @override
  JsBeforeUnloadResponse call({
    Object? message,
    Object? confirmButtonTitle,
    Object? cancelButtonTitle,
    Object? handledByClient,
    Object? actionWire = _sentinel,
  }) {
    _value;
    return JsBeforeUnloadResponse.fromTrusted(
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

class JsBeforeUnloadResponseMockData {
  JsBeforeUnloadResponseMockData._();

  static JsBeforeUnloadResponse single({int seed = 0, int depth = 0}) {
    return JsBeforeUnloadResponse.fromTrusted(
      message: 'message-${seed}',
      confirmButtonTitle: 'confirmbuttontitle-${seed}',
      cancelButtonTitle: 'cancelbuttontitle-${seed}',
      handledByClient: seed.isEven,
    );
  }

  static JsBeforeUnloadResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JsBeforeUnloadResponse> list({int count = 10}) {
    return List<JsBeforeUnloadResponse>.generate(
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

/// Typed lenses over [JsBeforeUnloadResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JsBeforeUnloadResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JsBeforeUnloadResponseLenses {
  const JsBeforeUnloadResponseLenses();

  ZorphyLens<JsBeforeUnloadResponse, String> get message =>
      const ZorphyLens<JsBeforeUnloadResponse, String>(
        path: JsBeforeUnloadResponse.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String _getMessage(JsBeforeUnloadResponse root) => root.message;

  static JsBeforeUnloadResponse _setMessage(
    JsBeforeUnloadResponse root,
    String value,
  ) => root.copyWith(message: value);

  ZorphyLens<JsBeforeUnloadResponse, String> get confirmButtonTitle =>
      const ZorphyLens<JsBeforeUnloadResponse, String>(
        path: JsBeforeUnloadResponse.confirmButtonTitlePointer,
        get: _getConfirmButtonTitle,
        set: _setConfirmButtonTitle,
      );

  static String _getConfirmButtonTitle(JsBeforeUnloadResponse root) =>
      root.confirmButtonTitle;

  static JsBeforeUnloadResponse _setConfirmButtonTitle(
    JsBeforeUnloadResponse root,
    String value,
  ) => root.copyWith(confirmButtonTitle: value);

  ZorphyLens<JsBeforeUnloadResponse, String> get cancelButtonTitle =>
      const ZorphyLens<JsBeforeUnloadResponse, String>(
        path: JsBeforeUnloadResponse.cancelButtonTitlePointer,
        get: _getCancelButtonTitle,
        set: _setCancelButtonTitle,
      );

  static String _getCancelButtonTitle(JsBeforeUnloadResponse root) =>
      root.cancelButtonTitle;

  static JsBeforeUnloadResponse _setCancelButtonTitle(
    JsBeforeUnloadResponse root,
    String value,
  ) => root.copyWith(cancelButtonTitle: value);

  ZorphyLens<JsBeforeUnloadResponse, bool> get handledByClient =>
      const ZorphyLens<JsBeforeUnloadResponse, bool>(
        path: JsBeforeUnloadResponse.handledByClientPointer,
        get: _getHandledByClient,
        set: _setHandledByClient,
      );

  static bool _getHandledByClient(JsBeforeUnloadResponse root) =>
      root.handledByClient;

  static JsBeforeUnloadResponse _setHandledByClient(
    JsBeforeUnloadResponse root,
    bool value,
  ) => root.copyWith(handledByClient: value);

  ZorphyLens<JsBeforeUnloadResponse, Object?> get actionWire =>
      const ZorphyLens<JsBeforeUnloadResponse, Object?>(
        path: JsBeforeUnloadResponse.actionWirePointer,
        get: _getActionWire,
        set: _setActionWire,
      );

  static Object? _getActionWire(JsBeforeUnloadResponse root) => root.actionWire;

  static JsBeforeUnloadResponse _setActionWire(
    JsBeforeUnloadResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}

/// Typed field descriptors over [JsBeforeUnloadResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JsBeforeUnloadResponseFields.all`.
abstract final class JsBeforeUnloadResponseFields {
  static const ZorphyField<JsBeforeUnloadResponse, String> message =
      ZorphyField<JsBeforeUnloadResponse, String>(
        name: 'message',
        jsonKey: 'message',
        pointer: JsBeforeUnloadResponse.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static const ZorphyField<JsBeforeUnloadResponse, String> confirmButtonTitle =
      ZorphyField<JsBeforeUnloadResponse, String>(
        name: 'confirmButtonTitle',
        jsonKey: 'confirmButtonTitle',
        pointer: JsBeforeUnloadResponse.confirmButtonTitlePointer,
        get: _getConfirmButtonTitle,
        set: _setConfirmButtonTitle,
      );

  static const ZorphyField<JsBeforeUnloadResponse, String> cancelButtonTitle =
      ZorphyField<JsBeforeUnloadResponse, String>(
        name: 'cancelButtonTitle',
        jsonKey: 'cancelButtonTitle',
        pointer: JsBeforeUnloadResponse.cancelButtonTitlePointer,
        get: _getCancelButtonTitle,
        set: _setCancelButtonTitle,
      );

  static const ZorphyField<JsBeforeUnloadResponse, bool> handledByClient =
      ZorphyField<JsBeforeUnloadResponse, bool>(
        name: 'handledByClient',
        jsonKey: 'handledByClient',
        pointer: JsBeforeUnloadResponse.handledByClientPointer,
        get: _getHandledByClient,
        set: _setHandledByClient,
      );

  static const ZorphyField<JsBeforeUnloadResponse, Object?> actionWire =
      ZorphyField<JsBeforeUnloadResponse, Object?>(
        name: 'actionWire',
        jsonKey: 'action',
        pointer: JsBeforeUnloadResponse.actionWirePointer,
        wireName: 'action',
        get: _getActionWire,
        set: _setActionWire,
      );

  static final List<ZorphyField<JsBeforeUnloadResponse, Object?>> all =
      List.unmodifiable([
        message.asObject,
        confirmButtonTitle.asObject,
        cancelButtonTitle.asObject,
        handledByClient.asObject,
        actionWire.asObject,
      ]);

  static String _getMessage(JsBeforeUnloadResponse root) => root.message;

  static JsBeforeUnloadResponse _setMessage(
    JsBeforeUnloadResponse root,
    String value,
  ) => root.copyWith(message: value);

  static String _getConfirmButtonTitle(JsBeforeUnloadResponse root) =>
      root.confirmButtonTitle;

  static JsBeforeUnloadResponse _setConfirmButtonTitle(
    JsBeforeUnloadResponse root,
    String value,
  ) => root.copyWith(confirmButtonTitle: value);

  static String _getCancelButtonTitle(JsBeforeUnloadResponse root) =>
      root.cancelButtonTitle;

  static JsBeforeUnloadResponse _setCancelButtonTitle(
    JsBeforeUnloadResponse root,
    String value,
  ) => root.copyWith(cancelButtonTitle: value);

  static bool _getHandledByClient(JsBeforeUnloadResponse root) =>
      root.handledByClient;

  static JsBeforeUnloadResponse _setHandledByClient(
    JsBeforeUnloadResponse root,
    bool value,
  ) => root.copyWith(handledByClient: value);

  static Object? _getActionWire(JsBeforeUnloadResponse root) => root.actionWire;

  static JsBeforeUnloadResponse _setActionWire(
    JsBeforeUnloadResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}
