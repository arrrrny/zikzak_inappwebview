// dart format width=80
part of 'ssl_certificate_dname.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class SslCertificateDName
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  /// Mirrors the spec constructor, so a caller can build this value
  /// where a constant is required — an annotation, a `const` default.
  ///
  /// The parameters are FIELD FORMALS: no collection field is copied, so
  /// a mutable collection handed here becomes this value's contents.
  /// Pass an immutable collection, or use [fromTrusted], which snapshots
  /// every collection it is handed.
  const SslCertificateDName({
    this.CName = "",
    this.DName = "",
    this.OName = "",
    this.UName = "",
  });

  const SslCertificateDName.fromTrusted({
    this.CName = "",
    this.DName = "",
    this.OName = "",
    this.UName = "",
  });

  final String? CName;

  final String? DName;

  final String? OName;

  final String? UName;

  static const SslCertificateDNameLenses lenses = SslCertificateDNameLenses();

  static const String CNamePointer = '/CName';

  static const String DNamePointer = '/DName';

  static const String ONamePointer = '/OName';

  static const String UNamePointer = '/UName';

  SslCertificateDNameCopyWith get copyWith =>
      _SslCertificateDNameCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SslCertificateDName &&
        this.CName == other.CName &&
        this.DName == other.DName &&
        this.OName == other.OName &&
        this.UName == other.UName;
  }

  @override
  int get hashCode => Object.hashAll([CName, DName, OName, UName]);

  @override
  String toString() =>
      'SslCertificateDName(CName: ${CName}, DName: ${DName}, OName: ${OName}, UName: ${UName})';

  static ZorphyBoundaryResult<SslCertificateDName> fromWire(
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
      return BoundaryErr<SslCertificateDName>(
        targetType: 'SslCertificateDName',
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
        if (!<String>{'CName', 'DName', 'OName', 'UName'}.contains(key)) {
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
    final Object? raw_CName = rawMap['CName'];
    String? _CName;
    if (raw_CName != null) {
      _CName = _boundaryAs<String>(raw_CName, CNamePointer, violations);
    }
    final Object? raw_DName = rawMap['DName'];
    String? _DName;
    if (raw_DName != null) {
      _DName = _boundaryAs<String>(raw_DName, DNamePointer, violations);
    }
    final Object? raw_OName = rawMap['OName'];
    String? _OName;
    if (raw_OName != null) {
      _OName = _boundaryAs<String>(raw_OName, ONamePointer, violations);
    }
    final Object? raw_UName = rawMap['UName'];
    String? _UName;
    if (raw_UName != null) {
      _UName = _boundaryAs<String>(raw_UName, UNamePointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<SslCertificateDName>(
        targetType: 'SslCertificateDName',
        violations: violations,
      );
    }
    return BoundaryOk<SslCertificateDName>(
      SslCertificateDName.fromTrusted(
        CName: rawMap.containsKey('CName') ? _CName : _zorphyDefault_CName(),
        DName: rawMap.containsKey('DName') ? _DName : _zorphyDefault_DName(),
        OName: rawMap.containsKey('OName') ? _OName : _zorphyDefault_OName(),
        UName: rawMap.containsKey('UName') ? _UName : _zorphyDefault_UName(),
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding SslCertificateDName',
      );
    }
    final map = <String, Object?>{};
    final _CName = this.CName;
    map['CName'] = _CName == null ? null : _CName;
    final _DName = this.DName;
    map['DName'] = _DName == null ? null : _DName;
    final _OName = this.OName;
    map['OName'] = _OName == null ? null : _OName;
    final _UName = this.UName;
    map['UName'] = _UName == null ? null : _UName;
    return map;
  }

  static String? _zorphyDefault_CName() {
    return "";
  }

  static String? _zorphyDefault_DName() {
    return "";
  }

  static String? _zorphyDefault_OName() {
    return "";
  }

  static String? _zorphyDefault_UName() {
    return "";
  }

  static ZorphyBoundaryResult<SslCertificateDName> fromJson(
    Map<String, dynamic> json,
  ) {
    return SslCertificateDName.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [SslCertificateDName].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<SslCertificateDName, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      CNamePointer => ZorphyLens<SslCertificateDName, Object?>(
        path: CNamePointer,
        get: (root) => root.CName,
        set: (root, value) => root.copyWith(CName: value as String?),
      ),
      DNamePointer => ZorphyLens<SslCertificateDName, Object?>(
        path: DNamePointer,
        get: (root) => root.DName,
        set: (root, value) => root.copyWith(DName: value as String?),
      ),
      ONamePointer => ZorphyLens<SslCertificateDName, Object?>(
        path: ONamePointer,
        get: (root) => root.OName,
        set: (root, value) => root.copyWith(OName: value as String?),
      ),
      UNamePointer => ZorphyLens<SslCertificateDName, Object?>(
        path: UNamePointer,
        get: (root) => root.UName,
        set: (root, value) => root.copyWith(UName: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class SslCertificateDNameCopyWith {
  SslCertificateDName call({
    String? CName,
    String? DName,
    String? OName,
    String? UName,
  });
}

final class _SslCertificateDNameCopyWith
    implements SslCertificateDNameCopyWith {
  const _SslCertificateDNameCopyWith(this._value);

  final SslCertificateDName _value;

  @override
  SslCertificateDName call({
    Object? CName = _sentinel,
    Object? DName = _sentinel,
    Object? OName = _sentinel,
    Object? UName = _sentinel,
  }) {
    _value;
    return SslCertificateDName.fromTrusted(
      CName: _zorphyCopyWithIdentical(CName, _sentinel)
          ? _value.CName
          : CName as String?,
      DName: _zorphyCopyWithIdentical(DName, _sentinel)
          ? _value.DName
          : DName as String?,
      OName: _zorphyCopyWithIdentical(OName, _sentinel)
          ? _value.OName
          : OName as String?,
      UName: _zorphyCopyWithIdentical(UName, _sentinel)
          ? _value.UName
          : UName as String?,
    );
  }
}

class SslCertificateDNameMockData {
  SslCertificateDNameMockData._();

  static SslCertificateDName single({int seed = 0, int depth = 0}) {
    return SslCertificateDName.fromTrusted(
      CName: 'cname-${seed}',
      DName: 'dname-${seed}',
      OName: 'oname-${seed}',
      UName: 'uname-${seed}',
    );
  }

  static SslCertificateDName? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<SslCertificateDName> list({int count = 10}) {
    return List<SslCertificateDName>.generate(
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

/// Typed lenses over [SslCertificateDName] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `SslCertificateDName.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class SslCertificateDNameLenses {
  const SslCertificateDNameLenses();

  ZorphyLens<SslCertificateDName, String?> get CName =>
      const ZorphyLens<SslCertificateDName, String?>(
        path: SslCertificateDName.CNamePointer,
        get: _getCName,
        set: _setCName,
      );

  static String? _getCName(SslCertificateDName root) => root.CName;

  static SslCertificateDName _setCName(
    SslCertificateDName root,
    String? value,
  ) => root.copyWith(CName: value);

  ZorphyLens<SslCertificateDName, String?> get DName =>
      const ZorphyLens<SslCertificateDName, String?>(
        path: SslCertificateDName.DNamePointer,
        get: _getDName,
        set: _setDName,
      );

  static String? _getDName(SslCertificateDName root) => root.DName;

  static SslCertificateDName _setDName(
    SslCertificateDName root,
    String? value,
  ) => root.copyWith(DName: value);

  ZorphyLens<SslCertificateDName, String?> get OName =>
      const ZorphyLens<SslCertificateDName, String?>(
        path: SslCertificateDName.ONamePointer,
        get: _getOName,
        set: _setOName,
      );

  static String? _getOName(SslCertificateDName root) => root.OName;

  static SslCertificateDName _setOName(
    SslCertificateDName root,
    String? value,
  ) => root.copyWith(OName: value);

  ZorphyLens<SslCertificateDName, String?> get UName =>
      const ZorphyLens<SslCertificateDName, String?>(
        path: SslCertificateDName.UNamePointer,
        get: _getUName,
        set: _setUName,
      );

  static String? _getUName(SslCertificateDName root) => root.UName;

  static SslCertificateDName _setUName(
    SslCertificateDName root,
    String? value,
  ) => root.copyWith(UName: value);
}

/// Typed field descriptors over [SslCertificateDName] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `SslCertificateDNameFields.all`.
abstract final class SslCertificateDNameFields {
  static const ZorphyField<SslCertificateDName, String?> CName =
      ZorphyField<SslCertificateDName, String?>(
        name: 'CName',
        jsonKey: 'CName',
        pointer: SslCertificateDName.CNamePointer,
        get: _getCName,
        set: _setCName,
      );

  static const ZorphyField<SslCertificateDName, String?> DName =
      ZorphyField<SslCertificateDName, String?>(
        name: 'DName',
        jsonKey: 'DName',
        pointer: SslCertificateDName.DNamePointer,
        get: _getDName,
        set: _setDName,
      );

  static const ZorphyField<SslCertificateDName, String?> OName =
      ZorphyField<SslCertificateDName, String?>(
        name: 'OName',
        jsonKey: 'OName',
        pointer: SslCertificateDName.ONamePointer,
        get: _getOName,
        set: _setOName,
      );

  static const ZorphyField<SslCertificateDName, String?> UName =
      ZorphyField<SslCertificateDName, String?>(
        name: 'UName',
        jsonKey: 'UName',
        pointer: SslCertificateDName.UNamePointer,
        get: _getUName,
        set: _setUName,
      );

  static final List<ZorphyField<SslCertificateDName, Object?>> all =
      List.unmodifiable([
        CName.asObject,
        DName.asObject,
        OName.asObject,
        UName.asObject,
      ]);

  static String? _getCName(SslCertificateDName root) => root.CName;

  static SslCertificateDName _setCName(
    SslCertificateDName root,
    String? value,
  ) => root.copyWith(CName: value);

  static String? _getDName(SslCertificateDName root) => root.DName;

  static SslCertificateDName _setDName(
    SslCertificateDName root,
    String? value,
  ) => root.copyWith(DName: value);

  static String? _getOName(SslCertificateDName root) => root.OName;

  static SslCertificateDName _setOName(
    SslCertificateDName root,
    String? value,
  ) => root.copyWith(OName: value);

  static String? _getUName(SslCertificateDName root) => root.UName;

  static SslCertificateDName _setUName(
    SslCertificateDName root,
    String? value,
  ) => root.copyWith(UName: value);
}
