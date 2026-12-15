// dart format width=80
part of 'client_cert_response.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class ClientCertResponse
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$ClientCertResponseRich {
  const ClientCertResponse.fromTrusted({
    required this.certificatePath,
    this.certificatePassword = "",
    this.keyStoreType = "PKCS12",
    this.actionWire,
  });

  final String certificatePath;

  final String? certificatePassword;

  final String? keyStoreType;

  final Object? actionWire;

  static const ClientCertResponseLenses lenses = ClientCertResponseLenses();

  static const String certificatePathPointer = '/certificatePath';

  static const String certificatePasswordPointer = '/certificatePassword';

  static const String keyStoreTypePointer = '/keyStoreType';

  static const String actionWirePointer = '/action';

  ClientCertResponseCopyWith get copyWith => _ClientCertResponseCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ClientCertResponse &&
        this.certificatePath == other.certificatePath &&
        this.certificatePassword == other.certificatePassword &&
        this.keyStoreType == other.keyStoreType &&
        this.actionWire == other.actionWire;
  }

  @override
  int get hashCode => Object.hashAll([
    certificatePath,
    certificatePassword,
    keyStoreType,
    actionWire,
  ]);

  @override
  String toString() =>
      'ClientCertResponse(certificatePath: ${certificatePath}, certificatePassword: ${certificatePassword}, keyStoreType: ${keyStoreType}, actionWire: ${actionWire})';

  ClientCertResponseAction? get action => actionWire == null
      ? ClientCertResponseAction.CANCEL
      : _actionFromJson(actionWire);

  static ZorphyBoundaryResult<ClientCertResponse> fromWire(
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
      return BoundaryErr<ClientCertResponse>(
        targetType: 'ClientCertResponse',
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
          'certificatePath',
          'certificatePassword',
          'keyStoreType',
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
    final Object? raw_certificatePath = rawMap['certificatePath'];
    final String? _certificatePath = _boundaryAs<String>(
      raw_certificatePath,
      certificatePathPointer,
      violations,
    );
    final Object? raw_certificatePassword = rawMap['certificatePassword'];
    String? _certificatePassword;
    if (raw_certificatePassword != null) {
      _certificatePassword = _boundaryAs<String>(
        raw_certificatePassword,
        certificatePasswordPointer,
        violations,
      );
    }
    final Object? raw_keyStoreType = rawMap['keyStoreType'];
    String? _keyStoreType;
    if (raw_keyStoreType != null) {
      _keyStoreType = _boundaryAs<String>(
        raw_keyStoreType,
        keyStoreTypePointer,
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
      return BoundaryErr<ClientCertResponse>(
        targetType: 'ClientCertResponse',
        violations: violations,
      );
    }
    return BoundaryOk<ClientCertResponse>(
      ClientCertResponse.fromTrusted(
        certificatePath: _certificatePath!,
        certificatePassword: rawMap.containsKey('certificatePassword')
            ? _certificatePassword
            : _zorphyDefault_certificatePassword(),
        keyStoreType: rawMap.containsKey('keyStoreType')
            ? _keyStoreType
            : _zorphyDefault_keyStoreType(),
        actionWire: _actionWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ClientCertResponse',
      );
    }
    final map = <String, Object?>{};
    map['certificatePath'] = this.certificatePath;
    final _certificatePassword = this.certificatePassword;
    map['certificatePassword'] = _certificatePassword == null
        ? null
        : _certificatePassword;
    final _keyStoreType = this.keyStoreType;
    map['keyStoreType'] = _keyStoreType == null ? null : _keyStoreType;
    final _actionWire = this.actionWire;
    if (_actionWire != null) {
      map['action'] = _actionWire;
    }
    return map;
  }

  static String? _zorphyDefault_certificatePassword() {
    return "";
  }

  static String? _zorphyDefault_keyStoreType() {
    return "PKCS12";
  }

  static ZorphyBoundaryResult<ClientCertResponse> fromJson(
    Map<String, dynamic> json,
  ) {
    return ClientCertResponse.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ClientCertResponse].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ClientCertResponse, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      certificatePathPointer => ZorphyLens<ClientCertResponse, Object?>(
        path: certificatePathPointer,
        get: (root) => root.certificatePath,
        set: (root, value) => root.copyWith(certificatePath: value as String),
      ),
      certificatePasswordPointer => ZorphyLens<ClientCertResponse, Object?>(
        path: certificatePasswordPointer,
        get: (root) => root.certificatePassword,
        set: (root, value) =>
            root.copyWith(certificatePassword: value as String?),
      ),
      keyStoreTypePointer => ZorphyLens<ClientCertResponse, Object?>(
        path: keyStoreTypePointer,
        get: (root) => root.keyStoreType,
        set: (root, value) => root.copyWith(keyStoreType: value as String?),
      ),
      actionWirePointer => ZorphyLens<ClientCertResponse, Object?>(
        path: actionWirePointer,
        get: (root) => root.actionWire,
        set: (root, value) => root.copyWith(actionWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class ClientCertResponseCopyWith {
  ClientCertResponse call({
    String? certificatePath,
    String? certificatePassword,
    String? keyStoreType,
    Object? actionWire,
  });
}

final class _ClientCertResponseCopyWith implements ClientCertResponseCopyWith {
  const _ClientCertResponseCopyWith(this._value);

  final ClientCertResponse _value;

  @override
  ClientCertResponse call({
    Object? certificatePath,
    Object? certificatePassword = _sentinel,
    Object? keyStoreType = _sentinel,
    Object? actionWire = _sentinel,
  }) {
    _value;
    return ClientCertResponse.fromTrusted(
      certificatePath: certificatePath == null
          ? _value.certificatePath
          : certificatePath as String,
      certificatePassword:
          _zorphyCopyWithIdentical(certificatePassword, _sentinel)
          ? _value.certificatePassword
          : certificatePassword as String?,
      keyStoreType: _zorphyCopyWithIdentical(keyStoreType, _sentinel)
          ? _value.keyStoreType
          : keyStoreType as String?,
      actionWire: _zorphyCopyWithIdentical(actionWire, _sentinel)
          ? _value.actionWire
          : actionWire as Object?,
    );
  }
}

class ClientCertResponseMockData {
  ClientCertResponseMockData._();

  static ClientCertResponse single({int seed = 0, int depth = 0}) {
    return ClientCertResponse.fromTrusted(
      certificatePath: 'certificatepath-${seed}',
      certificatePassword: 'certificatepassword-${seed}',
      keyStoreType: 'keystoretype-${seed}',
    );
  }

  static ClientCertResponse? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ClientCertResponse> list({int count = 10}) {
    return List<ClientCertResponse>.generate(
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

/// Typed lenses over [ClientCertResponse] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ClientCertResponse.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ClientCertResponseLenses {
  const ClientCertResponseLenses();

  ZorphyLens<ClientCertResponse, String> get certificatePath =>
      const ZorphyLens<ClientCertResponse, String>(
        path: ClientCertResponse.certificatePathPointer,
        get: _getCertificatePath,
        set: _setCertificatePath,
      );

  static String _getCertificatePath(ClientCertResponse root) =>
      root.certificatePath;

  static ClientCertResponse _setCertificatePath(
    ClientCertResponse root,
    String value,
  ) => root.copyWith(certificatePath: value);

  ZorphyLens<ClientCertResponse, String?> get certificatePassword =>
      const ZorphyLens<ClientCertResponse, String?>(
        path: ClientCertResponse.certificatePasswordPointer,
        get: _getCertificatePassword,
        set: _setCertificatePassword,
      );

  static String? _getCertificatePassword(ClientCertResponse root) =>
      root.certificatePassword;

  static ClientCertResponse _setCertificatePassword(
    ClientCertResponse root,
    String? value,
  ) => root.copyWith(certificatePassword: value);

  ZorphyLens<ClientCertResponse, String?> get keyStoreType =>
      const ZorphyLens<ClientCertResponse, String?>(
        path: ClientCertResponse.keyStoreTypePointer,
        get: _getKeyStoreType,
        set: _setKeyStoreType,
      );

  static String? _getKeyStoreType(ClientCertResponse root) => root.keyStoreType;

  static ClientCertResponse _setKeyStoreType(
    ClientCertResponse root,
    String? value,
  ) => root.copyWith(keyStoreType: value);

  ZorphyLens<ClientCertResponse, Object?> get actionWire =>
      const ZorphyLens<ClientCertResponse, Object?>(
        path: ClientCertResponse.actionWirePointer,
        get: _getActionWire,
        set: _setActionWire,
      );

  static Object? _getActionWire(ClientCertResponse root) => root.actionWire;

  static ClientCertResponse _setActionWire(
    ClientCertResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}

/// Typed field descriptors over [ClientCertResponse] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ClientCertResponseFields.all`.
abstract final class ClientCertResponseFields {
  static const ZorphyField<ClientCertResponse, String> certificatePath =
      ZorphyField<ClientCertResponse, String>(
        name: 'certificatePath',
        jsonKey: 'certificatePath',
        pointer: ClientCertResponse.certificatePathPointer,
        get: _getCertificatePath,
        set: _setCertificatePath,
      );

  static const ZorphyField<ClientCertResponse, String?> certificatePassword =
      ZorphyField<ClientCertResponse, String?>(
        name: 'certificatePassword',
        jsonKey: 'certificatePassword',
        pointer: ClientCertResponse.certificatePasswordPointer,
        get: _getCertificatePassword,
        set: _setCertificatePassword,
      );

  static const ZorphyField<ClientCertResponse, String?> keyStoreType =
      ZorphyField<ClientCertResponse, String?>(
        name: 'keyStoreType',
        jsonKey: 'keyStoreType',
        pointer: ClientCertResponse.keyStoreTypePointer,
        get: _getKeyStoreType,
        set: _setKeyStoreType,
      );

  static const ZorphyField<ClientCertResponse, Object?> actionWire =
      ZorphyField<ClientCertResponse, Object?>(
        name: 'actionWire',
        jsonKey: 'action',
        pointer: ClientCertResponse.actionWirePointer,
        wireName: 'action',
        get: _getActionWire,
        set: _setActionWire,
      );

  static final List<ZorphyField<ClientCertResponse, Object?>> all =
      List.unmodifiable([
        certificatePath.asObject,
        certificatePassword.asObject,
        keyStoreType.asObject,
        actionWire.asObject,
      ]);

  static String _getCertificatePath(ClientCertResponse root) =>
      root.certificatePath;

  static ClientCertResponse _setCertificatePath(
    ClientCertResponse root,
    String value,
  ) => root.copyWith(certificatePath: value);

  static String? _getCertificatePassword(ClientCertResponse root) =>
      root.certificatePassword;

  static ClientCertResponse _setCertificatePassword(
    ClientCertResponse root,
    String? value,
  ) => root.copyWith(certificatePassword: value);

  static String? _getKeyStoreType(ClientCertResponse root) => root.keyStoreType;

  static ClientCertResponse _setKeyStoreType(
    ClientCertResponse root,
    String? value,
  ) => root.copyWith(keyStoreType: value);

  static Object? _getActionWire(ClientCertResponse root) => root.actionWire;

  static ClientCertResponse _setActionWire(
    ClientCertResponse root,
    Object? value,
  ) => root.copyWith(actionWire: value);
}
