// dart format width=80
part of 'console_message.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class ConsoleMessage
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, ConsoleMessageApi {
  const ConsoleMessage.fromTrusted({this.messageWire, this.messageLevelWire});

  final String? messageWire;

  final int? messageLevelWire;

  static const ConsoleMessageLenses lenses = ConsoleMessageLenses();

  static const String messageWirePointer = '/message';

  static const String messageLevelWirePointer = '/messageLevel';

  ConsoleMessageCopyWith get copyWith => _ConsoleMessageCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ConsoleMessage &&
        this.messageWire == other.messageWire &&
        this.messageLevelWire == other.messageLevelWire;
  }

  @override
  int get hashCode => Object.hashAll([messageWire, messageLevelWire]);

  @override
  String toString() =>
      'ConsoleMessage(messageWire: ${messageWire}, messageLevelWire: ${messageLevelWire})';

  String? get message => messageWire ?? '';

  ConsoleMessageLevel? get messageLevel =>
      _messageLevelFromJson(messageLevelWire) ?? ConsoleMessageLevel.LOG;

  static ZorphyBoundaryResult<ConsoleMessage> fromWire(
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
      return BoundaryErr<ConsoleMessage>(
        targetType: 'ConsoleMessage',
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
        if (!<String>{'message', 'messageLevel'}.contains(key)) {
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
    String? _messageWire;
    if (raw_messageWire != null) {
      _messageWire = _boundaryAs<String>(
        raw_messageWire,
        messageWirePointer,
        violations,
      );
    }
    final Object? raw_messageLevelWire = rawMap['messageLevel'];
    int? _messageLevelWire;
    if (raw_messageLevelWire != null) {
      _messageLevelWire = _boundaryAs<int>(
        raw_messageLevelWire,
        messageLevelWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ConsoleMessage>(
        targetType: 'ConsoleMessage',
        violations: violations,
      );
    }
    return BoundaryOk<ConsoleMessage>(
      ConsoleMessage.fromTrusted(
        messageWire: _messageWire,
        messageLevelWire: _messageLevelWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ConsoleMessage',
      );
    }
    final map = <String, Object?>{};
    final _messageWire = this.messageWire;
    if (_messageWire != null) {
      map['message'] = _messageWire;
    }
    final _messageLevelWire = this.messageLevelWire;
    if (_messageLevelWire != null) {
      map['messageLevel'] = _messageLevelWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<ConsoleMessage> fromJson(
    Map<String, dynamic> json,
  ) {
    return ConsoleMessage.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ConsoleMessage].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ConsoleMessage, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      messageWirePointer => ZorphyLens<ConsoleMessage, Object?>(
        path: messageWirePointer,
        get: (root) => root.messageWire,
        set: (root, value) => root.copyWith(messageWire: value as String?),
      ),
      messageLevelWirePointer => ZorphyLens<ConsoleMessage, Object?>(
        path: messageLevelWirePointer,
        get: (root) => root.messageLevelWire,
        set: (root, value) => root.copyWith(messageLevelWire: value as int?),
      ),
      _ => null,
    };
  }
}

abstract interface class ConsoleMessageCopyWith {
  ConsoleMessage call({String? messageWire, int? messageLevelWire});
}

final class _ConsoleMessageCopyWith implements ConsoleMessageCopyWith {
  const _ConsoleMessageCopyWith(this._value);

  final ConsoleMessage _value;

  @override
  ConsoleMessage call({
    Object? messageWire = _sentinel,
    Object? messageLevelWire = _sentinel,
  }) {
    _value;
    return ConsoleMessage.fromTrusted(
      messageWire: _zorphyCopyWithIdentical(messageWire, _sentinel)
          ? _value.messageWire
          : messageWire as String?,
      messageLevelWire: _zorphyCopyWithIdentical(messageLevelWire, _sentinel)
          ? _value.messageLevelWire
          : messageLevelWire as int?,
    );
  }
}

class ConsoleMessageMockData {
  ConsoleMessageMockData._();

  static ConsoleMessage single({int seed = 0, int depth = 0}) {
    return ConsoleMessage.fromTrusted(
      messageWire: 'messagewire-${seed}',
      messageLevelWire: seed % 97 + 402,
    );
  }

  static ConsoleMessage? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ConsoleMessage> list({int count = 10}) {
    return List<ConsoleMessage>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [ConsoleMessage] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ConsoleMessage.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ConsoleMessageLenses {
  const ConsoleMessageLenses();

  ZorphyLens<ConsoleMessage, String?> get messageWire =>
      const ZorphyLens<ConsoleMessage, String?>(
        path: ConsoleMessage.messageWirePointer,
        get: _getMessageWire,
        set: _setMessageWire,
      );

  static String? _getMessageWire(ConsoleMessage root) => root.messageWire;

  static ConsoleMessage _setMessageWire(ConsoleMessage root, String? value) =>
      root.copyWith(messageWire: value);

  ZorphyLens<ConsoleMessage, int?> get messageLevelWire =>
      const ZorphyLens<ConsoleMessage, int?>(
        path: ConsoleMessage.messageLevelWirePointer,
        get: _getMessageLevelWire,
        set: _setMessageLevelWire,
      );

  static int? _getMessageLevelWire(ConsoleMessage root) =>
      root.messageLevelWire;

  static ConsoleMessage _setMessageLevelWire(ConsoleMessage root, int? value) =>
      root.copyWith(messageLevelWire: value);
}

/// Typed field descriptors over [ConsoleMessage] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ConsoleMessageFields.all`.
abstract final class ConsoleMessageFields {
  static const ZorphyField<ConsoleMessage, String?> messageWire =
      ZorphyField<ConsoleMessage, String?>(
        name: 'messageWire',
        jsonKey: 'message',
        pointer: ConsoleMessage.messageWirePointer,
        wireName: 'message',
        get: _getMessageWire,
        set: _setMessageWire,
      );

  static const ZorphyField<ConsoleMessage, int?> messageLevelWire =
      ZorphyField<ConsoleMessage, int?>(
        name: 'messageLevelWire',
        jsonKey: 'messageLevel',
        pointer: ConsoleMessage.messageLevelWirePointer,
        wireName: 'messageLevel',
        get: _getMessageLevelWire,
        set: _setMessageLevelWire,
      );

  static final List<ZorphyField<ConsoleMessage, Object?>> all =
      List.unmodifiable([messageWire.asObject, messageLevelWire.asObject]);

  static String? _getMessageWire(ConsoleMessage root) => root.messageWire;

  static ConsoleMessage _setMessageWire(ConsoleMessage root, String? value) =>
      root.copyWith(messageWire: value);

  static int? _getMessageLevelWire(ConsoleMessage root) =>
      root.messageLevelWire;

  static ConsoleMessage _setMessageLevelWire(ConsoleMessage root, int? value) =>
      root.copyWith(messageLevelWire: value);
}
