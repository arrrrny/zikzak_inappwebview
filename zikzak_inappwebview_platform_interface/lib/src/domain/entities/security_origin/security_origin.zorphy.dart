// dart format width=80
part of 'security_origin.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class SecurityOrigin
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const SecurityOrigin.fromTrusted({
    required this.host,
    required this.port,
    required this.protocol,
  });

  final String host;

  final int port;

  final String protocol;

  static const SecurityOriginLenses lenses = SecurityOriginLenses();

  static const String hostPointer = '/host';

  static const String portPointer = '/port';

  static const String protocolPointer = '/protocol';

  SecurityOriginCopyWith get copyWith => _SecurityOriginCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SecurityOrigin &&
        this.host == other.host &&
        this.port == other.port &&
        this.protocol == other.protocol;
  }

  @override
  int get hashCode => Object.hashAll([host, port, protocol]);

  @override
  String toString() =>
      'SecurityOrigin(host: ${host}, port: ${port}, protocol: ${protocol})';

  static ZorphyBoundaryResult<SecurityOrigin> fromWire(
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
      return BoundaryErr<SecurityOrigin>(
        targetType: 'SecurityOrigin',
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
        if (!<String>{'host', 'port', 'protocol'}.contains(key)) {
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
    final Object? raw_host = rawMap['host'];
    final String? _host = _boundaryAs<String>(
      raw_host,
      hostPointer,
      violations,
    );
    final Object? raw_port = rawMap['port'];
    final int? _port = _boundaryAs<int>(raw_port, portPointer, violations);
    final Object? raw_protocol = rawMap['protocol'];
    final String? _protocol = _boundaryAs<String>(
      raw_protocol,
      protocolPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<SecurityOrigin>(
        targetType: 'SecurityOrigin',
        violations: violations,
      );
    }
    return BoundaryOk<SecurityOrigin>(
      SecurityOrigin.fromTrusted(
        host: _host!,
        port: _port!,
        protocol: _protocol!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding SecurityOrigin',
      );
    }
    final map = <String, Object?>{};
    map['host'] = this.host;
    map['port'] = this.port;
    map['protocol'] = this.protocol;
    return map;
  }

  static ZorphyBoundaryResult<SecurityOrigin> fromJson(
    Map<String, dynamic> json,
  ) {
    return SecurityOrigin.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SecurityOrigin].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SecurityOrigin, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      hostPointer => ZorphyLens<SecurityOrigin, Object?>(
        path: hostPointer,
        get: (root) => root.host,
        set: (root, value) => root.copyWith(host: value as String),
      ),
      portPointer => ZorphyLens<SecurityOrigin, Object?>(
        path: portPointer,
        get: (root) => root.port,
        set: (root, value) => root.copyWith(port: value as int),
      ),
      protocolPointer => ZorphyLens<SecurityOrigin, Object?>(
        path: protocolPointer,
        get: (root) => root.protocol,
        set: (root, value) => root.copyWith(protocol: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class SecurityOriginCopyWith {
  SecurityOrigin call({String? host, int? port, String? protocol});
}

final class _SecurityOriginCopyWith implements SecurityOriginCopyWith {
  const _SecurityOriginCopyWith(this._value);

  final SecurityOrigin _value;

  @override
  SecurityOrigin call({Object? host, Object? port, Object? protocol}) {
    _value;
    return SecurityOrigin.fromTrusted(
      host: host == null ? _value.host : host as String,
      port: port == null ? _value.port : port as int,
      protocol: protocol == null ? _value.protocol : protocol as String,
    );
  }
}

class SecurityOriginMockData {
  SecurityOriginMockData._();

  static SecurityOrigin single({int seed = 0, int depth = 0}) {
    return SecurityOrigin.fromTrusted(
      host: 'host-${seed}',
      port: seed % 97 + 913,
      protocol: 'protocol-${seed}',
    );
  }

  static SecurityOrigin? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SecurityOrigin> list({int count = 10}) {
    return List<SecurityOrigin>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [SecurityOrigin] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `SecurityOrigin.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class SecurityOriginLenses {
  const SecurityOriginLenses();

  ZorphyLens<SecurityOrigin, String> get host =>
      const ZorphyLens<SecurityOrigin, String>(
        path: SecurityOrigin.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static String _getHost(SecurityOrigin root) => root.host;

  static SecurityOrigin _setHost(SecurityOrigin root, String value) =>
      root.copyWith(host: value);

  ZorphyLens<SecurityOrigin, int> get port =>
      const ZorphyLens<SecurityOrigin, int>(
        path: SecurityOrigin.portPointer,
        get: _getPort,
        set: _setPort,
      );

  static int _getPort(SecurityOrigin root) => root.port;

  static SecurityOrigin _setPort(SecurityOrigin root, int value) =>
      root.copyWith(port: value);

  ZorphyLens<SecurityOrigin, String> get protocol =>
      const ZorphyLens<SecurityOrigin, String>(
        path: SecurityOrigin.protocolPointer,
        get: _getProtocol,
        set: _setProtocol,
      );

  static String _getProtocol(SecurityOrigin root) => root.protocol;

  static SecurityOrigin _setProtocol(SecurityOrigin root, String value) =>
      root.copyWith(protocol: value);
}

/// Typed field descriptors over [SecurityOrigin] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `SecurityOriginFields.all`.
abstract final class SecurityOriginFields {
  static const ZorphyField<SecurityOrigin, String> host =
      ZorphyField<SecurityOrigin, String>(
        name: 'host',
        jsonKey: 'host',
        pointer: SecurityOrigin.hostPointer,
        get: _getHost,
        set: _setHost,
      );

  static const ZorphyField<SecurityOrigin, int> port =
      ZorphyField<SecurityOrigin, int>(
        name: 'port',
        jsonKey: 'port',
        pointer: SecurityOrigin.portPointer,
        get: _getPort,
        set: _setPort,
      );

  static const ZorphyField<SecurityOrigin, String> protocol =
      ZorphyField<SecurityOrigin, String>(
        name: 'protocol',
        jsonKey: 'protocol',
        pointer: SecurityOrigin.protocolPointer,
        get: _getProtocol,
        set: _setProtocol,
      );

  static final List<ZorphyField<SecurityOrigin, Object?>> all =
      List.unmodifiable([host.asObject, port.asObject, protocol.asObject]);

  static String _getHost(SecurityOrigin root) => root.host;

  static SecurityOrigin _setHost(SecurityOrigin root, String value) =>
      root.copyWith(host: value);

  static int _getPort(SecurityOrigin root) => root.port;

  static SecurityOrigin _setPort(SecurityOrigin root, int value) =>
      root.copyWith(port: value);

  static String _getProtocol(SecurityOrigin root) => root.protocol;

  static SecurityOrigin _setProtocol(SecurityOrigin root, String value) =>
      root.copyWith(protocol: value);
}
