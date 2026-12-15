// dart format width=80
part of 'web_authenticate_session_settings.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebAuthenticationSessionSettings
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$WebAuthenticationSessionSettingsRich {
  const WebAuthenticationSessionSettings.fromTrusted({
    this.prefersEphemeralWebBrowserSession = false,
    this.additionalHeaderFieldsWire,
  });

  final bool? prefersEphemeralWebBrowserSession;

  final Object? additionalHeaderFieldsWire;

  static const WebAuthenticationSessionSettingsLenses lenses =
      WebAuthenticationSessionSettingsLenses();

  static const String prefersEphemeralWebBrowserSessionPointer =
      '/prefersEphemeralWebBrowserSession';

  static const String additionalHeaderFieldsWirePointer =
      '/additionalHeaderFields';

  WebAuthenticationSessionSettingsCopyWith get copyWith =>
      _WebAuthenticationSessionSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebAuthenticationSessionSettings &&
        this.prefersEphemeralWebBrowserSession ==
            other.prefersEphemeralWebBrowserSession &&
        this.additionalHeaderFieldsWire == other.additionalHeaderFieldsWire;
  }

  @override
  int get hashCode => Object.hashAll([
    prefersEphemeralWebBrowserSession,
    additionalHeaderFieldsWire,
  ]);

  @override
  String toString() =>
      'WebAuthenticationSessionSettings(prefersEphemeralWebBrowserSession: ${prefersEphemeralWebBrowserSession}, additionalHeaderFieldsWire: ${additionalHeaderFieldsWire})';

  Map<String, String>? get additionalHeaderFields =>
      _additionalHeaderFieldsFromJson(additionalHeaderFieldsWire);

  static ZorphyBoundaryResult<WebAuthenticationSessionSettings> fromWire(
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
      return BoundaryErr<WebAuthenticationSessionSettings>(
        targetType: 'WebAuthenticationSessionSettings',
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
          'prefersEphemeralWebBrowserSession',
          'additionalHeaderFields',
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
    final Object? raw_prefersEphemeralWebBrowserSession =
        rawMap['prefersEphemeralWebBrowserSession'];
    bool? _prefersEphemeralWebBrowserSession;
    if (raw_prefersEphemeralWebBrowserSession != null) {
      _prefersEphemeralWebBrowserSession = _boundaryAs<bool>(
        raw_prefersEphemeralWebBrowserSession,
        prefersEphemeralWebBrowserSessionPointer,
        violations,
      );
    }
    final Object? raw_additionalHeaderFieldsWire =
        rawMap['additionalHeaderFields'];
    Object? _additionalHeaderFieldsWire;
    if (raw_additionalHeaderFieldsWire != null) {
      _additionalHeaderFieldsWire = _boundaryAs<Object>(
        raw_additionalHeaderFieldsWire,
        additionalHeaderFieldsWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebAuthenticationSessionSettings>(
        targetType: 'WebAuthenticationSessionSettings',
        violations: violations,
      );
    }
    return BoundaryOk<WebAuthenticationSessionSettings>(
      WebAuthenticationSessionSettings.fromTrusted(
        prefersEphemeralWebBrowserSession:
            rawMap.containsKey('prefersEphemeralWebBrowserSession')
            ? _prefersEphemeralWebBrowserSession
            : _zorphyDefault_prefersEphemeralWebBrowserSession(),
        additionalHeaderFieldsWire: _additionalHeaderFieldsWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebAuthenticationSessionSettings',
      );
    }
    final map = <String, Object?>{};
    final _prefersEphemeralWebBrowserSession =
        this.prefersEphemeralWebBrowserSession;
    map['prefersEphemeralWebBrowserSession'] =
        _prefersEphemeralWebBrowserSession == null
        ? null
        : _prefersEphemeralWebBrowserSession;
    final _additionalHeaderFieldsWire = this.additionalHeaderFieldsWire;
    if (_additionalHeaderFieldsWire != null) {
      map['additionalHeaderFields'] = _additionalHeaderFieldsWire;
    }
    return map;
  }

  static bool? _zorphyDefault_prefersEphemeralWebBrowserSession() {
    return false;
  }

  static ZorphyBoundaryResult<WebAuthenticationSessionSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebAuthenticationSessionSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebAuthenticationSessionSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebAuthenticationSessionSettings, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      prefersEphemeralWebBrowserSessionPointer =>
        ZorphyLens<WebAuthenticationSessionSettings, Object?>(
          path: prefersEphemeralWebBrowserSessionPointer,
          get: (root) => root.prefersEphemeralWebBrowserSession,
          set: (root, value) =>
              root.copyWith(prefersEphemeralWebBrowserSession: value as bool?),
        ),
      additionalHeaderFieldsWirePointer =>
        ZorphyLens<WebAuthenticationSessionSettings, Object?>(
          path: additionalHeaderFieldsWirePointer,
          get: (root) => root.additionalHeaderFieldsWire,
          set: (root, value) =>
              root.copyWith(additionalHeaderFieldsWire: value as Object?),
        ),
      _ => null,
    };
  }
}

abstract interface class WebAuthenticationSessionSettingsCopyWith {
  WebAuthenticationSessionSettings call({
    bool? prefersEphemeralWebBrowserSession,
    Object? additionalHeaderFieldsWire,
  });
}

final class _WebAuthenticationSessionSettingsCopyWith
    implements WebAuthenticationSessionSettingsCopyWith {
  const _WebAuthenticationSessionSettingsCopyWith(this._value);

  final WebAuthenticationSessionSettings _value;

  @override
  WebAuthenticationSessionSettings call({
    Object? prefersEphemeralWebBrowserSession = _sentinel,
    Object? additionalHeaderFieldsWire = _sentinel,
  }) {
    _value;
    return WebAuthenticationSessionSettings.fromTrusted(
      prefersEphemeralWebBrowserSession:
          _zorphyCopyWithIdentical(prefersEphemeralWebBrowserSession, _sentinel)
          ? _value.prefersEphemeralWebBrowserSession
          : prefersEphemeralWebBrowserSession as bool?,
      additionalHeaderFieldsWire:
          _zorphyCopyWithIdentical(additionalHeaderFieldsWire, _sentinel)
          ? _value.additionalHeaderFieldsWire
          : additionalHeaderFieldsWire as Object?,
    );
  }
}

class WebAuthenticationSessionSettingsMockData {
  WebAuthenticationSessionSettingsMockData._();

  static WebAuthenticationSessionSettings single({
    int seed = 0,
    int depth = 0,
  }) {
    return WebAuthenticationSessionSettings.fromTrusted(
      prefersEphemeralWebBrowserSession: seed.isEven,
    );
  }

  static WebAuthenticationSessionSettings? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebAuthenticationSessionSettings> list({int count = 10}) {
    return List<WebAuthenticationSessionSettings>.generate(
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

/// Typed lenses over [WebAuthenticationSessionSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebAuthenticationSessionSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebAuthenticationSessionSettingsLenses {
  const WebAuthenticationSessionSettingsLenses();

  ZorphyLens<WebAuthenticationSessionSettings, bool?>
  get prefersEphemeralWebBrowserSession =>
      const ZorphyLens<WebAuthenticationSessionSettings, bool?>(
        path: WebAuthenticationSessionSettings
            .prefersEphemeralWebBrowserSessionPointer,
        get: _getPrefersEphemeralWebBrowserSession,
        set: _setPrefersEphemeralWebBrowserSession,
      );

  static bool? _getPrefersEphemeralWebBrowserSession(
    WebAuthenticationSessionSettings root,
  ) => root.prefersEphemeralWebBrowserSession;

  static WebAuthenticationSessionSettings _setPrefersEphemeralWebBrowserSession(
    WebAuthenticationSessionSettings root,
    bool? value,
  ) => root.copyWith(prefersEphemeralWebBrowserSession: value);

  ZorphyLens<WebAuthenticationSessionSettings, Object?>
  get additionalHeaderFieldsWire =>
      const ZorphyLens<WebAuthenticationSessionSettings, Object?>(
        path:
            WebAuthenticationSessionSettings.additionalHeaderFieldsWirePointer,
        get: _getAdditionalHeaderFieldsWire,
        set: _setAdditionalHeaderFieldsWire,
      );

  static Object? _getAdditionalHeaderFieldsWire(
    WebAuthenticationSessionSettings root,
  ) => root.additionalHeaderFieldsWire;

  static WebAuthenticationSessionSettings _setAdditionalHeaderFieldsWire(
    WebAuthenticationSessionSettings root,
    Object? value,
  ) => root.copyWith(additionalHeaderFieldsWire: value);
}

/// Typed field descriptors over [WebAuthenticationSessionSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebAuthenticationSessionSettingsFields.all`.
abstract final class WebAuthenticationSessionSettingsFields {
  static const ZorphyField<WebAuthenticationSessionSettings, bool?>
  prefersEphemeralWebBrowserSession =
      ZorphyField<WebAuthenticationSessionSettings, bool?>(
        name: 'prefersEphemeralWebBrowserSession',
        jsonKey: 'prefersEphemeralWebBrowserSession',
        pointer: WebAuthenticationSessionSettings
            .prefersEphemeralWebBrowserSessionPointer,
        get: _getPrefersEphemeralWebBrowserSession,
        set: _setPrefersEphemeralWebBrowserSession,
      );

  static const ZorphyField<WebAuthenticationSessionSettings, Object?>
  additionalHeaderFieldsWire =
      ZorphyField<WebAuthenticationSessionSettings, Object?>(
        name: 'additionalHeaderFieldsWire',
        jsonKey: 'additionalHeaderFields',
        pointer:
            WebAuthenticationSessionSettings.additionalHeaderFieldsWirePointer,
        wireName: 'additionalHeaderFields',
        get: _getAdditionalHeaderFieldsWire,
        set: _setAdditionalHeaderFieldsWire,
      );

  static final List<ZorphyField<WebAuthenticationSessionSettings, Object?>>
  all = List.unmodifiable([
    prefersEphemeralWebBrowserSession.asObject,
    additionalHeaderFieldsWire.asObject,
  ]);

  static bool? _getPrefersEphemeralWebBrowserSession(
    WebAuthenticationSessionSettings root,
  ) => root.prefersEphemeralWebBrowserSession;

  static WebAuthenticationSessionSettings _setPrefersEphemeralWebBrowserSession(
    WebAuthenticationSessionSettings root,
    bool? value,
  ) => root.copyWith(prefersEphemeralWebBrowserSession: value);

  static Object? _getAdditionalHeaderFieldsWire(
    WebAuthenticationSessionSettings root,
  ) => root.additionalHeaderFieldsWire;

  static WebAuthenticationSessionSettings _setAdditionalHeaderFieldsWire(
    WebAuthenticationSessionSettings root,
    Object? value,
  ) => root.copyWith(additionalHeaderFieldsWire: value);
}
