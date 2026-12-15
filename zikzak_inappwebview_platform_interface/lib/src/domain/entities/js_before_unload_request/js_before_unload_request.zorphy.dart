// dart format width=80
part of 'js_before_unload_request.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class JsBeforeUnloadRequest
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$JsBeforeUnloadRequestRich {
  const JsBeforeUnloadRequest.fromTrusted({this.urlWire, this.message});

  final Object? urlWire;

  final String? message;

  static const JsBeforeUnloadRequestLenses lenses =
      JsBeforeUnloadRequestLenses();

  static const String urlWirePointer = '/url';

  static const String messagePointer = '/message';

  JsBeforeUnloadRequestCopyWith get copyWith =>
      _JsBeforeUnloadRequestCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JsBeforeUnloadRequest &&
        this.urlWire == other.urlWire &&
        this.message == other.message;
  }

  @override
  int get hashCode => Object.hashAll([urlWire, message]);

  @override
  String toString() =>
      'JsBeforeUnloadRequest(urlWire: ${urlWire}, message: ${message})';

  WebUri? get url => _urlFromJson(urlWire);

  static ZorphyBoundaryResult<JsBeforeUnloadRequest> fromWire(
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
      return BoundaryErr<JsBeforeUnloadRequest>(
        targetType: 'JsBeforeUnloadRequest',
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
        if (!<String>{'url', 'message'}.contains(key)) {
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
    if (violations.isNotEmpty) {
      return BoundaryErr<JsBeforeUnloadRequest>(
        targetType: 'JsBeforeUnloadRequest',
        violations: violations,
      );
    }
    return BoundaryOk<JsBeforeUnloadRequest>(
      JsBeforeUnloadRequest.fromTrusted(urlWire: _urlWire, message: _message),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding JsBeforeUnloadRequest',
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
    return map;
  }

  static ZorphyBoundaryResult<JsBeforeUnloadRequest> fromJson(
    Map<String, dynamic> json,
  ) {
    return JsBeforeUnloadRequest.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [JsBeforeUnloadRequest].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<JsBeforeUnloadRequest, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      urlWirePointer => ZorphyLens<JsBeforeUnloadRequest, Object?>(
        path: urlWirePointer,
        get: (root) => root.urlWire,
        set: (root, value) => root.copyWith(urlWire: value as Object?),
      ),
      messagePointer => ZorphyLens<JsBeforeUnloadRequest, Object?>(
        path: messagePointer,
        get: (root) => root.message,
        set: (root, value) => root.copyWith(message: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class JsBeforeUnloadRequestCopyWith {
  JsBeforeUnloadRequest call({Object? urlWire, String? message});
}

final class _JsBeforeUnloadRequestCopyWith
    implements JsBeforeUnloadRequestCopyWith {
  const _JsBeforeUnloadRequestCopyWith(this._value);

  final JsBeforeUnloadRequest _value;

  @override
  JsBeforeUnloadRequest call({
    Object? urlWire = _sentinel,
    Object? message = _sentinel,
  }) {
    _value;
    return JsBeforeUnloadRequest.fromTrusted(
      urlWire: _zorphyCopyWithIdentical(urlWire, _sentinel)
          ? _value.urlWire
          : urlWire as Object?,
      message: _zorphyCopyWithIdentical(message, _sentinel)
          ? _value.message
          : message as String?,
    );
  }
}

class JsBeforeUnloadRequestMockData {
  JsBeforeUnloadRequestMockData._();

  static JsBeforeUnloadRequest single({int seed = 0, int depth = 0}) {
    return JsBeforeUnloadRequest.fromTrusted(message: 'message-${seed}');
  }

  static JsBeforeUnloadRequest? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<JsBeforeUnloadRequest> list({int count = 10}) {
    return List<JsBeforeUnloadRequest>.generate(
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

/// Typed lenses over [JsBeforeUnloadRequest] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `JsBeforeUnloadRequest.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class JsBeforeUnloadRequestLenses {
  const JsBeforeUnloadRequestLenses();

  ZorphyLens<JsBeforeUnloadRequest, Object?> get urlWire =>
      const ZorphyLens<JsBeforeUnloadRequest, Object?>(
        path: JsBeforeUnloadRequest.urlWirePointer,
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static Object? _getUrlWire(JsBeforeUnloadRequest root) => root.urlWire;

  static JsBeforeUnloadRequest _setUrlWire(
    JsBeforeUnloadRequest root,
    Object? value,
  ) => root.copyWith(urlWire: value);

  ZorphyLens<JsBeforeUnloadRequest, String?> get message =>
      const ZorphyLens<JsBeforeUnloadRequest, String?>(
        path: JsBeforeUnloadRequest.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static String? _getMessage(JsBeforeUnloadRequest root) => root.message;

  static JsBeforeUnloadRequest _setMessage(
    JsBeforeUnloadRequest root,
    String? value,
  ) => root.copyWith(message: value);
}

/// Typed field descriptors over [JsBeforeUnloadRequest] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `JsBeforeUnloadRequestFields.all`.
abstract final class JsBeforeUnloadRequestFields {
  static const ZorphyField<JsBeforeUnloadRequest, Object?> urlWire =
      ZorphyField<JsBeforeUnloadRequest, Object?>(
        name: 'urlWire',
        jsonKey: 'url',
        pointer: JsBeforeUnloadRequest.urlWirePointer,
        wireName: 'url',
        get: _getUrlWire,
        set: _setUrlWire,
      );

  static const ZorphyField<JsBeforeUnloadRequest, String?> message =
      ZorphyField<JsBeforeUnloadRequest, String?>(
        name: 'message',
        jsonKey: 'message',
        pointer: JsBeforeUnloadRequest.messagePointer,
        get: _getMessage,
        set: _setMessage,
      );

  static final List<ZorphyField<JsBeforeUnloadRequest, Object?>> all =
      List.unmodifiable([urlWire.asObject, message.asObject]);

  static Object? _getUrlWire(JsBeforeUnloadRequest root) => root.urlWire;

  static JsBeforeUnloadRequest _setUrlWire(
    JsBeforeUnloadRequest root,
    Object? value,
  ) => root.copyWith(urlWire: value);

  static String? _getMessage(JsBeforeUnloadRequest root) => root.message;

  static JsBeforeUnloadRequest _setMessage(
    JsBeforeUnloadRequest root,
    String? value,
  ) => root.copyWith(message: value);
}
