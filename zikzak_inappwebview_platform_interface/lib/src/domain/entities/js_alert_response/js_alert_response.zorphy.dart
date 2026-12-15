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
    this.messageWire,
    this.confirmButtonTitleWire,
    this.handledByClientWire,
    this.actionWire,
  });

  final Object? messageWire;

  final Object? confirmButtonTitleWire;

  final Object? handledByClientWire;

  final Object? actionWire;

  static const JsAlertResponseLenses lenses = JsAlertResponseLenses();

  static const String messageWirePointer = '/message';

  static const String confirmButtonTitleWirePointer = '/confirmButtonTitle';

  static const String handledByClientWirePointer = '/handledByClient';

  static const String actionWirePointer = '/action';

  JsAlertResponseCopyWith get copyWith => _JsAlertResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JsAlertResponse &&
        this.messageWire == other.messageWire &&
        this.confirmButtonTitleWire == other.confirmButtonTitleWire &&
        this.handledByClientWire == other.handledByClientWire &&
        this.actionWire == other.actionWire;
  }

  @override
  int get hashCode => Object.hashAll([
    messageWire,
    confirmButtonTitleWire,
    handledByClientWire,
    actionWire,
  ]);

  @override
  String toString() =>
      'JsAlertResponse(messageWire: ${messageWire}, confirmButtonTitleWire: ${confirmButtonTitleWire}, handledByClientWire: ${handledByClientWire}, actionWire: ${actionWire})';

  String get message => messageWire as String? ?? '';

  String get confirmButtonTitle => confirmButtonTitleWire as String? ?? '';

  bool get handledByClient => handledByClientWire as bool? ?? false;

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
    final Object? raw_messageWire = rawMap['message'];
    Object? _messageWire;
    if (raw_messageWire != null) {
      _messageWire = _boundaryAs<Object>(
        raw_messageWire,
        messageWirePointer,
        violations,
      );
    }
    final Object? raw_confirmButtonTitleWire = rawMap['confirmButtonTitle'];
    Object? _confirmButtonTitleWire;
    if (raw_confirmButtonTitleWire != null) {
      _confirmButtonTitleWire = _boundaryAs<Object>(
        raw_confirmButtonTitleWire,
        confirmButtonTitleWirePointer,
        violations,
      );
    }
    final Object? raw_handledByClientWire = rawMap['handledByClient'];
    Object? _handledByClientWire;
    if (raw_handledByClientWire != null) {
      _handledByClientWire = _boundaryAs<Object>(
        raw_handledByClientWire,
        handledByClientWirePointer,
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
        messageWire: _messageWire,
        confirmButtonTitleWire: _confirmButtonTitleWire,
        handledByClientWire: _handledByClientWire,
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
    final _messageWire = this.messageWire;
    if (_messageWire != null) {
      map['message'] = _messageWire;
    }
    final _confirmButtonTitleWire = this.confirmButtonTitleWire;
    if (_confirmButtonTitleWire != null) {
      map['confirmButtonTitle'] = _confirmButtonTitleWire;
    }
    final _handledByClientWire = this.handledByClientWire;
    if (_handledByClientWire != null) {
      map['handledByClient'] = _handledByClientWire;
    }
    final _actionWire = this.actionWire;
    if (_actionWire != null) {
      map['action'] = _actionWire;
    }
    return map;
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
      messageWirePointer => ZorphyLens<JsAlertResponse, Object?>(
        path: messageWirePointer,
        get: (root) => root.messageWire,
        set: (root, value) => root.copyWith(messageWire: value as Object?),
      ),
      confirmButtonTitleWirePointer => ZorphyLens<JsAlertResponse, Object?>(
        path: confirmButtonTitleWirePointer,
        get: (root) => root.confirmButtonTitleWire,
        set: (root, value) =>
            root.copyWith(confirmButtonTitleWire: value as Object?),
      ),
      handledByClientWirePointer => ZorphyLens<JsAlertResponse, Object?>(
        path: handledByClientWirePointer,
        get: (root) => root.handledByClientWire,
        set: (root, value) =>
            root.copyWith(handledByClientWire: value as Object?),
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
    Object? messageWire,
    Object? confirmButtonTitleWire,
    Object? handledByClientWire,
    Object? actionWire,
  });
}

final class _JsAlertResponseCopyWith implements JsAlertResponseCopyWith {
  const _JsAlertResponseCopyWith(this._value);

  final JsAlertResponse _value;

  @override
  JsAlertResponse call({
    Object? messageWire = _sentinel,
    Object? confirmButtonTitleWire = _sentinel,
    Object? handledByClientWire = _sentinel,
    Object? actionWire = _sentinel,
  }) {
    _value;
    return JsAlertResponse.fromTrusted(
      messageWire: _zorphyCopyWithIdentical(messageWire, _sentinel)
          ? _value.messageWire
          : messageWire as Object?,
      confirmButtonTitleWire:
          _zorphyCopyWithIdentical(confirmButtonTitleWire, _sentinel)
          ? _value.confirmButtonTitleWire
          : confirmButtonTitleWire as Object?,
      handledByClientWire:
          _zorphyCopyWithIdentical(handledByClientWire, _sentinel)
          ? _value.handledByClientWire
          : handledByClientWire as Object?,
      actionWire: _zorphyCopyWithIdentical(actionWire, _sentinel)
          ? _value.actionWire
          : actionWire as Object?,
    );
  }
}

class JsAlertResponseMockData {
  JsAlertResponseMockData._();

  static JsAlertResponse single({int seed = 0, int depth = 0}) {
    return JsAlertResponse.fromTrusted();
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

  ZorphyLens<JsAlertResponse, Object?> get messageWire =>
      const ZorphyLens<JsAlertResponse, Object?>(
        path: JsAlertResponse.messageWirePointer,
        get: _getMessageWire,
        set: _setMessageWire,
      );

  static Object? _getMessageWire(JsAlertResponse root) => root.messageWire;

  static JsAlertResponse _setMessageWire(JsAlertResponse root, Object? value) =>
      root.copyWith(messageWire: value);

  ZorphyLens<JsAlertResponse, Object?> get confirmButtonTitleWire =>
      const ZorphyLens<JsAlertResponse, Object?>(
        path: JsAlertResponse.confirmButtonTitleWirePointer,
        get: _getConfirmButtonTitleWire,
        set: _setConfirmButtonTitleWire,
      );

  static Object? _getConfirmButtonTitleWire(JsAlertResponse root) =>
      root.confirmButtonTitleWire;

  static JsAlertResponse _setConfirmButtonTitleWire(
    JsAlertResponse root,
    Object? value,
  ) => root.copyWith(confirmButtonTitleWire: value);

  ZorphyLens<JsAlertResponse, Object?> get handledByClientWire =>
      const ZorphyLens<JsAlertResponse, Object?>(
        path: JsAlertResponse.handledByClientWirePointer,
        get: _getHandledByClientWire,
        set: _setHandledByClientWire,
      );

  static Object? _getHandledByClientWire(JsAlertResponse root) =>
      root.handledByClientWire;

  static JsAlertResponse _setHandledByClientWire(
    JsAlertResponse root,
    Object? value,
  ) => root.copyWith(handledByClientWire: value);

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
  static const ZorphyField<JsAlertResponse, Object?> messageWire =
      ZorphyField<JsAlertResponse, Object?>(
        name: 'messageWire',
        jsonKey: 'message',
        pointer: JsAlertResponse.messageWirePointer,
        wireName: 'message',
        get: _getMessageWire,
        set: _setMessageWire,
      );

  static const ZorphyField<JsAlertResponse, Object?> confirmButtonTitleWire =
      ZorphyField<JsAlertResponse, Object?>(
        name: 'confirmButtonTitleWire',
        jsonKey: 'confirmButtonTitle',
        pointer: JsAlertResponse.confirmButtonTitleWirePointer,
        wireName: 'confirmButtonTitle',
        get: _getConfirmButtonTitleWire,
        set: _setConfirmButtonTitleWire,
      );

  static const ZorphyField<JsAlertResponse, Object?> handledByClientWire =
      ZorphyField<JsAlertResponse, Object?>(
        name: 'handledByClientWire',
        jsonKey: 'handledByClient',
        pointer: JsAlertResponse.handledByClientWirePointer,
        wireName: 'handledByClient',
        get: _getHandledByClientWire,
        set: _setHandledByClientWire,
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
        messageWire.asObject,
        confirmButtonTitleWire.asObject,
        handledByClientWire.asObject,
        actionWire.asObject,
      ]);

  static Object? _getMessageWire(JsAlertResponse root) => root.messageWire;

  static JsAlertResponse _setMessageWire(JsAlertResponse root, Object? value) =>
      root.copyWith(messageWire: value);

  static Object? _getConfirmButtonTitleWire(JsAlertResponse root) =>
      root.confirmButtonTitleWire;

  static JsAlertResponse _setConfirmButtonTitleWire(
    JsAlertResponse root,
    Object? value,
  ) => root.copyWith(confirmButtonTitleWire: value);

  static Object? _getHandledByClientWire(JsAlertResponse root) =>
      root.handledByClientWire;

  static JsAlertResponse _setHandledByClientWire(
    JsAlertResponse root,
    Object? value,
  ) => root.copyWith(handledByClientWire: value);

  static Object? _getActionWire(JsAlertResponse root) => root.actionWire;

  static JsAlertResponse _setActionWire(JsAlertResponse root, Object? value) =>
      root.copyWith(actionWire: value);
}
