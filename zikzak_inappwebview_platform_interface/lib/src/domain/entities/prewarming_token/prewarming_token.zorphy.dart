// dart format width=80
part of 'prewarming_token.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class PrewarmingToken
    implements ZorphyEntityBase<String>, ZorphyBoundedWireEncodable {
  const PrewarmingToken.fromTrusted({required this.id});

  final String id;

  static const PrewarmingTokenLenses lenses = PrewarmingTokenLenses();

  static const ZorphySingleKeyDescriptor<PrewarmingToken> descriptor =
      _PrewarmingTokenDescriptor._();

  static const String idPointer = '/id';

  PrewarmingTokenCopyWith get copyWith => _PrewarmingTokenCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PrewarmingToken && this.id == other.id;
  }

  @override
  int get hashCode => Object.hashAll([id]);

  @override
  String toString() => 'PrewarmingToken(id: ${id})';

  String get principalKey => id;

  static ZorphyBoundaryResult<PrewarmingToken> fromWire(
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
      return BoundaryErr<PrewarmingToken>(
        targetType: 'PrewarmingToken',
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
        if (!<String>{'id'}.contains(key)) {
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
    final Object? raw_id = rawMap['id'];
    final String? _id = _boundaryAs<String>(raw_id, idPointer, violations);
    if (violations.isNotEmpty) {
      return BoundaryErr<PrewarmingToken>(
        targetType: 'PrewarmingToken',
        violations: violations,
      );
    }
    return BoundaryOk<PrewarmingToken>(PrewarmingToken.fromTrusted(id: _id!));
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PrewarmingToken',
      );
    }
    final map = <String, Object?>{};
    map['id'] = this.id;
    return map;
  }

  static ZorphyBoundaryResult<PrewarmingToken> fromJson(
    Map<String, dynamic> json,
  ) {
    return PrewarmingToken.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PrewarmingToken].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PrewarmingToken, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      idPointer => ZorphyLens<PrewarmingToken, Object?>(
        path: idPointer,
        get: (root) => root.id,
        set: (root, value) => root.copyWith(id: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class PrewarmingTokenCopyWith {
  PrewarmingToken call({String? id});
}

final class _PrewarmingTokenCopyWith implements PrewarmingTokenCopyWith {
  const _PrewarmingTokenCopyWith(this._value);

  final PrewarmingToken _value;

  @override
  PrewarmingToken call({Object? id}) {
    _value;
    return PrewarmingToken.fromTrusted(
      id: id == null ? _value.id : id as String,
    );
  }
}

final class PrewarmingTokenPatch implements ZorphyPatch<PrewarmingToken> {
  PrewarmingTokenPatch({PatchValue<String> id = const PatchValue.unchanged()})
    : id = id;

  final PatchValue<String> id;

  PrewarmingTokenPatch withId(String value) {
    return PrewarmingTokenPatch(id: PatchValue.set(value));
  }

  @override
  bool get isEmpty {
    return id.isUnchanged;
  }

  @override
  bool get isNotEmpty {
    return !isEmpty;
  }

  @override
  Set<String> get changedPaths {
    final paths = <String>{};
    for (final pointer in this.id.changedPaths) {
      paths.add(
        pointer.isEmpty
            ? PrewarmingToken.idPointer
            : '${PrewarmingToken.idPointer}$pointer',
      );
    }
    return paths;
  }

  @override
  PrewarmingToken apply(covariant PrewarmingToken target) {
    if (isEmpty) return target;
    return target.copyWith(
      id: this.id.isUnchanged ? target.id : this.id.valueOrNull,
    );
  }

  @override
  PrewarmingTokenPatch compose(ZorphyPatch<PrewarmingToken> next) {
    if (next.isEmpty) return this;
    if (next is! PrewarmingTokenPatch) {
      throw ArgumentError.value(
        next,
        'next',
        'PrewarmingTokenPatch cannot compose ${next.runtimeType}',
      );
    }
    if (isEmpty) return next;
    return PrewarmingTokenPatch(id: next.id.isUnchanged ? this.id : next.id);
  }

  @override
  PrewarmingTokenPatch invert(PrewarmingToken before) {
    return PrewarmingTokenPatch(
      id: this.id.isUnchanged
          ? const PatchValue.unchanged()
          : PatchValue.set(before.id),
    );
  }

  @override
  Map<String, Object?> toWire() {
    final wire = <String, Object?>{};
    if (this.id.isSet) wire['id'] = this.id.valueOrNull;
    return wire;
  }

  Map<String, Object?> toEnvelope({Object? principalKey}) {
    return <String, Object?>{
      'entityType': 'PrewarmingToken',
      'patchKind': 'PrewarmingToken',
      'principalKey': principalKey,
      'ops': toWire(),
    };
  }

  static PrewarmingTokenPatch diff(
    PrewarmingToken previous,
    PrewarmingToken next,
  ) {
    if (identical(previous, next)) return PrewarmingTokenPatch();
    final patch_id = previous.id != next.id
        ? PatchValue<String>.set(next.id)
        : const PatchValue<String>.unchanged();
    return PrewarmingTokenPatch(id: patch_id);
  }

  static ZorphyBoundaryResult<PrewarmingTokenPatch> fromWire(
    Map<String, Object?> raw,
  ) {
    final violations = <FieldViolation>[];
    final ops = ZorphyPatchWire.opsOf(raw, '', violations);
    final prefix = ZorphyPatchWire.opsPathOf(raw);
    PatchValue<String>? idValue;
    if (ops != null && ops.containsKey('id')) {
      final Object? rawValue = ZorphyPatchWire.fieldValue(
        ops['id'],
        '$prefix/id',
        violations,
      );
      idValue = (() {
        final idDecoded = ZorphyPatchWire.as<String>(
          rawValue,
          '$prefix/id',
          violations,
        );
        return idDecoded == null ? null : PatchValue<String>.set(idDecoded);
      })();
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PrewarmingTokenPatch>(
        targetType: 'PrewarmingTokenPatch',
        violations: violations,
      );
    }
    return BoundaryOk<PrewarmingTokenPatch>(
      PrewarmingTokenPatch(id: idValue ?? const PatchValue<String>.unchanged()),
    );
  }
}

class PrewarmingTokenMockData {
  PrewarmingTokenMockData._();

  static PrewarmingToken single({int seed = 0, int depth = 0}) {
    return PrewarmingToken.fromTrusted(id: 'id-${seed}');
  }

  static PrewarmingToken? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PrewarmingToken> list({int count = 10}) {
    return List<PrewarmingToken>.generate(
      count,
      (index) => single(seed: index),
    );
  }

  static PrewarmingTokenPatch samplePatch() {
    var patch = PrewarmingTokenPatch();
    patch = patch.withId('id-${0}');
    return patch;
  }
}

class PrewarmingTokenWireFixtures {
  PrewarmingTokenWireFixtures._();

  static Map<String, Object?> validMap({int seed = 0}) {
    return PrewarmingTokenMockData.single(seed: seed).toWire();
  }

  static List<Map<String, Object?>> corruptMaps() {
    final base = validMap();
    final maps = <Map<String, Object?>>[];
    maps.add(Map<String, Object?>.of(base)..remove('id'));
    maps.add(Map<String, Object?>.of(base)..['id'] = 12345);
    return maps;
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

/// Typed lenses over [PrewarmingToken] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PrewarmingToken.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PrewarmingTokenLenses {
  const PrewarmingTokenLenses();

  ZorphyLens<PrewarmingToken, String> get id =>
      const ZorphyLens<PrewarmingToken, String>(
        path: PrewarmingToken.idPointer,
        get: _getId,
        set: _setId,
      );

  static String _getId(PrewarmingToken root) => root.id;

  static PrewarmingToken _setId(PrewarmingToken root, String value) =>
      root.copyWith(id: value);
}

/// Typed field descriptors over [PrewarmingToken] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PrewarmingTokenFields.all`.
abstract final class PrewarmingTokenFields {
  static const ZorphyField<PrewarmingToken, String> id =
      ZorphyField<PrewarmingToken, String>(
        name: 'id',
        jsonKey: 'id',
        pointer: PrewarmingToken.idPointer,
        get: _getId,
        set: _setId,
      );

  static final List<ZorphyField<PrewarmingToken, Object?>> all =
      List.unmodifiable([id.asObject]);

  static String _getId(PrewarmingToken root) => root.id;

  static PrewarmingToken _setId(PrewarmingToken root, String value) =>
      root.copyWith(id: value);
}

/// The reflection-free descriptor for [PrewarmingToken] (issue #251).
final class _PrewarmingTokenDescriptor
    implements ZorphySingleKeyDescriptor<PrewarmingToken> {
  const _PrewarmingTokenDescriptor._();

  String get typeName {
    return 'PrewarmingToken';
  }

  int get schemaVersion {
    return 1;
  }

  Map<String, Object?> Function(Map<String, Object?> raw, int fromVersion)?
  get migrateWire {
    return null;
  }

  List<Field<PrewarmingToken, Object?>> get principalKeyFields {
    return [
      Field<PrewarmingToken, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  Field<PrewarmingToken, Object?> get principalKeyField {
    return principalKeyFields.single;
  }

  Map<String, Object?> encodeKey(PrewarmingToken entity) {
    return <String, Object?>{'id': entity.id};
  }

  ZorphyBoundaryResult<void> validateKey(PrewarmingToken entity) {
    final violations = <FieldViolation>[];
    if (violations.isEmpty) return const BoundaryOk<void>(null);
    return BoundaryErr<void>(
      targetType: 'PrewarmingToken',
      violations: List<FieldViolation>.unmodifiable(violations),
    );
  }

  String keyDigest(PrewarmingToken entity) {
    return _keySegment('id', entity.id);
  }

  static String _keySegment(String field, Object? value) {
    final text = value == null ? '' : value.toString();
    final tag = value == null ? '~' : '=';
    return '${field.length}:$field^@$tag${text.length}:$text|';
  }

  Object? keyComponent(PrewarmingToken entity, String field) {
    switch (field) {
      case 'id':
        return entity.id;
    }
    return null;
  }

  ZorphyBoundaryResult<String> decodeKey(Map<String, Object?> key) {
    final violations = <FieldViolation>[];
    final c0 = key['id'];
    if (c0 is! String) {
      violations.add(
        FieldViolation(
          path: PrewarmingToken.idPointer,
          expected: 'String',
          actual: c0 == null ? 'null' : c0.runtimeType.toString(),
          code: c0 == null ? 'missing_principal_key' : 'invalid_principal_key',
        ),
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr(
        targetType: 'PrewarmingToken',
        violations: List<FieldViolation>.unmodifiable(violations),
      );
    }
    return BoundaryOk(c0 as String);
  }

  List<Field<PrewarmingToken, Object?>> get fields {
    return [
      Field<PrewarmingToken, Object?>(
        'id',
        (entity) => entity.id,
        (entity, value) => entity.copyWith(id: value as String),
      ),
    ];
  }

  List<ZorphyIndex<PrewarmingToken>> get indexes {
    return const <ZorphyIndex<PrewarmingToken>>[];
  }

  ZorphyPatch<PrewarmingToken> diff(
    PrewarmingToken previous,
    PrewarmingToken next,
  ) {
    return PrewarmingTokenPatch.diff(previous, next);
  }

  PrewarmingToken applyPatch(
    PrewarmingToken entity,
    ZorphyPatch<PrewarmingToken> patch,
  ) {
    return patch.apply(entity);
  }

  Map<String, Object?> toWire(PrewarmingToken entity) {
    return entity.toWire();
  }

  ZorphyBoundaryResult<PrewarmingToken> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
  }) {
    return PrewarmingToken.fromWire(raw, mode: mode);
  }

  Object principalKeyOf(PrewarmingToken entity) {
    return entity.id;
  }

  Field<PrewarmingToken, Object?>? fieldByPath(String jsonPointer) {
    final name = jsonPointer.startsWith('/')
        ? jsonPointer.substring(1)
        : jsonPointer;
    for (final field in fields) {
      if (field.name == name) return field;
    }
    return null;
  }

  Set<String> conflictingPaths(
    ZorphyPatch<PrewarmingToken> a,
    ZorphyPatch<PrewarmingToken> b,
  ) {
    final mine = a.toWire().keys.toSet();
    final theirs = b.toWire().keys.toSet();
    return <String>{for (final key in mine.intersection(theirs)) '/$key'};
  }

  ZorphyPatch<PrewarmingToken> composePatches(
    ZorphyPatch<PrewarmingToken> base,
    ZorphyPatch<PrewarmingToken> next,
  ) {
    return base.compose(next);
  }
}
