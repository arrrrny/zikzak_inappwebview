// dart format width=80
part of 'user_script.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class UserScript
    implements ZorphyValueBase, ZorphyBoundedWireEncodable, _$UserScriptRich {
  UserScript.fromTrusted({
    Set<String> allowedOriginRules = const {'*'},
    this.contentWorldWire,
    this.forMainFrameOnly = true,
    this.groupName,
    this.injectionTimeWire,
    required this.source,
  }) : allowedOriginRules = Set<String>.unmodifiable(allowedOriginRules);

  final Set<String> allowedOriginRules;

  final Object? contentWorldWire;

  final bool forMainFrameOnly;

  final String? groupName;

  final Object? injectionTimeWire;

  final String source;

  static const UserScriptLenses lenses = UserScriptLenses();

  static const String allowedOriginRulesPointer = '/allowedOriginRules';

  static const String contentWorldWirePointer = '/contentWorld';

  static const String forMainFrameOnlyPointer = '/forMainFrameOnly';

  static const String groupNamePointer = '/groupName';

  static const String injectionTimeWirePointer = '/injectionTime';

  static const String sourcePointer = '/source';

  UserScriptCopyWith get copyWith => _UserScriptCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserScript &&
        ZorphyCollections.equals(
          this.allowedOriginRules,
          other.allowedOriginRules,
        ) &&
        this.contentWorldWire == other.contentWorldWire &&
        this.forMainFrameOnly == other.forMainFrameOnly &&
        this.groupName == other.groupName &&
        this.injectionTimeWire == other.injectionTimeWire &&
        this.source == other.source;
  }

  @override
  int get hashCode => Object.hashAll([
    ZorphyCollections.hash(allowedOriginRules),
    contentWorldWire,
    forMainFrameOnly,
    groupName,
    injectionTimeWire,
    source,
  ]);

  @override
  String toString() =>
      'UserScript(allowedOriginRules: ${allowedOriginRules}, contentWorldWire: ${contentWorldWire}, forMainFrameOnly: ${forMainFrameOnly}, groupName: ${groupName}, injectionTimeWire: ${injectionTimeWire}, source: ${source})';

  ContentWorld? get contentWorld => _contentWorldFromJson(contentWorldWire);

  UserScriptInjectionTime get injectionTime =>
      _injectionTimeFromJson(injectionTimeWire);

  static ZorphyBoundaryResult<UserScript> fromWire(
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
      return BoundaryErr<UserScript>(
        targetType: 'UserScript',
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
          'allowedOriginRules',
          'contentWorld',
          'forMainFrameOnly',
          'groupName',
          'injectionTime',
          'source',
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
    final Object? raw_allowedOriginRules = rawMap['allowedOriginRules'];
    Set<String>? _allowedOriginRules;
    if (rawMap.containsKey('allowedOriginRules')) {
      final list_allowedOriginRules = _boundaryList(
        raw_allowedOriginRules,
        allowedOriginRulesPointer,
        violations,
      );
      if (list_allowedOriginRules != null) {
        final decoded_allowedOriginRules = <String>{};
        for (var i = 0; i < list_allowedOriginRules.length; i++) {
          final path_allowedOriginRules = allowedOriginRulesPointer + '[$i]';
          final element_allowedOriginRules = _boundaryAs<String>(
            list_allowedOriginRules[i],
            path_allowedOriginRules,
            violations,
          );
          if (element_allowedOriginRules != null) {
            _boundarySetAdd(
              decoded_allowedOriginRules,
              element_allowedOriginRules,
              path_allowedOriginRules,
              violations,
              mode == ZorphyWireMode.strict,
            );
          }
        }
        _allowedOriginRules = decoded_allowedOriginRules;
      }
    }
    final Object? raw_contentWorldWire = rawMap['contentWorld'];
    Object? _contentWorldWire;
    if (raw_contentWorldWire != null) {
      _contentWorldWire = _boundaryAs<Object>(
        raw_contentWorldWire,
        contentWorldWirePointer,
        violations,
      );
    }
    final Object? raw_forMainFrameOnly = rawMap['forMainFrameOnly'];
    bool? _forMainFrameOnly;
    if (rawMap.containsKey('forMainFrameOnly')) {
      _forMainFrameOnly = _boundaryAs<bool>(
        raw_forMainFrameOnly,
        forMainFrameOnlyPointer,
        violations,
      );
    }
    final Object? raw_groupName = rawMap['groupName'];
    String? _groupName;
    if (raw_groupName != null) {
      _groupName = _boundaryAs<String>(
        raw_groupName,
        groupNamePointer,
        violations,
      );
    }
    final Object? raw_injectionTimeWire = rawMap['injectionTime'];
    Object? _injectionTimeWire;
    if (raw_injectionTimeWire != null) {
      _injectionTimeWire = _boundaryAs<Object>(
        raw_injectionTimeWire,
        injectionTimeWirePointer,
        violations,
      );
    }
    final Object? raw_source = rawMap['source'];
    final String? _source = _boundaryAs<String>(
      raw_source,
      sourcePointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<UserScript>(
        targetType: 'UserScript',
        violations: violations,
      );
    }
    return BoundaryOk<UserScript>(
      UserScript.fromTrusted(
        allowedOriginRules: rawMap.containsKey('allowedOriginRules')
            ? _allowedOriginRules!
            : _zorphyDefault_allowedOriginRules(),
        contentWorldWire: _contentWorldWire,
        forMainFrameOnly: rawMap.containsKey('forMainFrameOnly')
            ? _forMainFrameOnly!
            : _zorphyDefault_forMainFrameOnly(),
        groupName: _groupName,
        injectionTimeWire: _injectionTimeWire,
        source: _source!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding UserScript',
      );
    }
    final map = <String, Object?>{};
    map['allowedOriginRules'] = (List<Object?>.of(
      this.allowedOriginRules,
      growable: false,
    )..sort());
    final _contentWorldWire = this.contentWorldWire;
    if (_contentWorldWire != null) {
      map['contentWorld'] = _contentWorldWire;
    }
    map['forMainFrameOnly'] = this.forMainFrameOnly;
    final _groupName = this.groupName;
    if (_groupName != null) {
      map['groupName'] = _groupName;
    }
    final _injectionTimeWire = this.injectionTimeWire;
    if (_injectionTimeWire != null) {
      map['injectionTime'] = _injectionTimeWire;
    }
    map['source'] = this.source;
    return map;
  }

  static Set<String> _zorphyDefault_allowedOriginRules() {
    return const {'*'};
  }

  static bool _zorphyDefault_forMainFrameOnly() {
    return true;
  }

  static ZorphyBoundaryResult<UserScript> fromJson(Map<String, dynamic> json) {
    return UserScript.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [UserScript].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<UserScript, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      allowedOriginRulesPointer => ZorphyLens<UserScript, Object?>(
        path: allowedOriginRulesPointer,
        get: (root) => root.allowedOriginRules,
        set: (root, value) =>
            root.copyWith(allowedOriginRules: value as Set<String>),
      ),
      contentWorldWirePointer => ZorphyLens<UserScript, Object?>(
        path: contentWorldWirePointer,
        get: (root) => root.contentWorldWire,
        set: (root, value) => root.copyWith(contentWorldWire: value as Object?),
      ),
      forMainFrameOnlyPointer => ZorphyLens<UserScript, Object?>(
        path: forMainFrameOnlyPointer,
        get: (root) => root.forMainFrameOnly,
        set: (root, value) => root.copyWith(forMainFrameOnly: value as bool),
      ),
      groupNamePointer => ZorphyLens<UserScript, Object?>(
        path: groupNamePointer,
        get: (root) => root.groupName,
        set: (root, value) => root.copyWith(groupName: value as String?),
      ),
      injectionTimeWirePointer => ZorphyLens<UserScript, Object?>(
        path: injectionTimeWirePointer,
        get: (root) => root.injectionTimeWire,
        set: (root, value) =>
            root.copyWith(injectionTimeWire: value as Object?),
      ),
      sourcePointer => ZorphyLens<UserScript, Object?>(
        path: sourcePointer,
        get: (root) => root.source,
        set: (root, value) => root.copyWith(source: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class UserScriptCopyWith {
  UserScript call({
    Set<String>? allowedOriginRules,
    Object? contentWorldWire,
    bool? forMainFrameOnly,
    String? groupName,
    Object? injectionTimeWire,
    String? source,
  });
}

final class _UserScriptCopyWith implements UserScriptCopyWith {
  const _UserScriptCopyWith(this._value);

  final UserScript _value;

  @override
  UserScript call({
    Object? allowedOriginRules,
    Object? contentWorldWire = _sentinel,
    Object? forMainFrameOnly,
    Object? groupName = _sentinel,
    Object? injectionTimeWire = _sentinel,
    Object? source,
  }) {
    _value;
    return UserScript.fromTrusted(
      allowedOriginRules: allowedOriginRules == null
          ? _value.allowedOriginRules
          : allowedOriginRules as Set<String>,
      contentWorldWire: _zorphyCopyWithIdentical(contentWorldWire, _sentinel)
          ? _value.contentWorldWire
          : contentWorldWire as Object?,
      forMainFrameOnly: forMainFrameOnly == null
          ? _value.forMainFrameOnly
          : forMainFrameOnly as bool,
      groupName: _zorphyCopyWithIdentical(groupName, _sentinel)
          ? _value.groupName
          : groupName as String?,
      injectionTimeWire: _zorphyCopyWithIdentical(injectionTimeWire, _sentinel)
          ? _value.injectionTimeWire
          : injectionTimeWire as Object?,
      source: source == null ? _value.source : source as String,
    );
  }
}

class UserScriptMockData {
  UserScriptMockData._();

  static UserScript single({int seed = 0, int depth = 0}) {
    return UserScript.fromTrusted(
      allowedOriginRules: {'allowedoriginrules-${seed}'},
      forMainFrameOnly: (seed + 455) % 2 == 0,
      groupName: 'groupname-${seed}',
      source: 'source-${seed}',
    );
  }

  static UserScript? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<UserScript> list({int count = 10}) {
    return List<UserScript>.generate(count, (index) => single(seed: index));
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

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) return value;
  if (value is List) return List<Object?>.of(value);
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

void _boundarySetAdd<T>(
  Set<T> target,
  T value,
  String path,
  List<FieldViolation> violations,
  bool strict,
) {
  if (target.add(value)) return;
  if (!strict) return;
  violations.add(
    FieldViolation(
      path: path,
      expected: 'unique Set<T> element',
      actual: _boundaryDescribe(value),
      code: 'duplicateElement',
    ),
  );
}

/// Typed lenses over [UserScript] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `UserScript.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class UserScriptLenses {
  const UserScriptLenses();

  ZorphyLens<UserScript, Set<String>> get allowedOriginRules =>
      const ZorphyLens<UserScript, Set<String>>(
        path: UserScript.allowedOriginRulesPointer,
        get: _getAllowedOriginRules,
        set: _setAllowedOriginRules,
      );

  static Set<String> _getAllowedOriginRules(UserScript root) =>
      root.allowedOriginRules;

  static UserScript _setAllowedOriginRules(
    UserScript root,
    Set<String> value,
  ) => root.copyWith(allowedOriginRules: value);

  ZorphyLens<UserScript, Object?> get contentWorldWire =>
      const ZorphyLens<UserScript, Object?>(
        path: UserScript.contentWorldWirePointer,
        get: _getContentWorldWire,
        set: _setContentWorldWire,
      );

  static Object? _getContentWorldWire(UserScript root) => root.contentWorldWire;

  static UserScript _setContentWorldWire(UserScript root, Object? value) =>
      root.copyWith(contentWorldWire: value);

  ZorphyLens<UserScript, bool> get forMainFrameOnly =>
      const ZorphyLens<UserScript, bool>(
        path: UserScript.forMainFrameOnlyPointer,
        get: _getForMainFrameOnly,
        set: _setForMainFrameOnly,
      );

  static bool _getForMainFrameOnly(UserScript root) => root.forMainFrameOnly;

  static UserScript _setForMainFrameOnly(UserScript root, bool value) =>
      root.copyWith(forMainFrameOnly: value);

  ZorphyLens<UserScript, String?> get groupName =>
      const ZorphyLens<UserScript, String?>(
        path: UserScript.groupNamePointer,
        get: _getGroupName,
        set: _setGroupName,
      );

  static String? _getGroupName(UserScript root) => root.groupName;

  static UserScript _setGroupName(UserScript root, String? value) =>
      root.copyWith(groupName: value);

  ZorphyLens<UserScript, Object?> get injectionTimeWire =>
      const ZorphyLens<UserScript, Object?>(
        path: UserScript.injectionTimeWirePointer,
        get: _getInjectionTimeWire,
        set: _setInjectionTimeWire,
      );

  static Object? _getInjectionTimeWire(UserScript root) =>
      root.injectionTimeWire;

  static UserScript _setInjectionTimeWire(UserScript root, Object? value) =>
      root.copyWith(injectionTimeWire: value);

  ZorphyLens<UserScript, String> get source =>
      const ZorphyLens<UserScript, String>(
        path: UserScript.sourcePointer,
        get: _getSource,
        set: _setSource,
      );

  static String _getSource(UserScript root) => root.source;

  static UserScript _setSource(UserScript root, String value) =>
      root.copyWith(source: value);
}

/// Typed field descriptors over [UserScript] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `UserScriptFields.all`.
abstract final class UserScriptFields {
  static const ZorphyField<UserScript, Set<String>> allowedOriginRules =
      ZorphyField<UserScript, Set<String>>(
        name: 'allowedOriginRules',
        jsonKey: 'allowedOriginRules',
        pointer: UserScript.allowedOriginRulesPointer,
        get: _getAllowedOriginRules,
        set: _setAllowedOriginRules,
      );

  static const ZorphyField<UserScript, Object?> contentWorldWire =
      ZorphyField<UserScript, Object?>(
        name: 'contentWorldWire',
        jsonKey: 'contentWorld',
        pointer: UserScript.contentWorldWirePointer,
        wireName: 'contentWorld',
        get: _getContentWorldWire,
        set: _setContentWorldWire,
      );

  static const ZorphyField<UserScript, bool> forMainFrameOnly =
      ZorphyField<UserScript, bool>(
        name: 'forMainFrameOnly',
        jsonKey: 'forMainFrameOnly',
        pointer: UserScript.forMainFrameOnlyPointer,
        get: _getForMainFrameOnly,
        set: _setForMainFrameOnly,
      );

  static const ZorphyField<UserScript, String?> groupName =
      ZorphyField<UserScript, String?>(
        name: 'groupName',
        jsonKey: 'groupName',
        pointer: UserScript.groupNamePointer,
        get: _getGroupName,
        set: _setGroupName,
      );

  static const ZorphyField<UserScript, Object?> injectionTimeWire =
      ZorphyField<UserScript, Object?>(
        name: 'injectionTimeWire',
        jsonKey: 'injectionTime',
        pointer: UserScript.injectionTimeWirePointer,
        wireName: 'injectionTime',
        get: _getInjectionTimeWire,
        set: _setInjectionTimeWire,
      );

  static const ZorphyField<UserScript, String> source =
      ZorphyField<UserScript, String>(
        name: 'source',
        jsonKey: 'source',
        pointer: UserScript.sourcePointer,
        get: _getSource,
        set: _setSource,
      );

  static final List<ZorphyField<UserScript, Object?>> all = List.unmodifiable([
    allowedOriginRules.asObject,
    contentWorldWire.asObject,
    forMainFrameOnly.asObject,
    groupName.asObject,
    injectionTimeWire.asObject,
    source.asObject,
  ]);

  static Set<String> _getAllowedOriginRules(UserScript root) =>
      root.allowedOriginRules;

  static UserScript _setAllowedOriginRules(
    UserScript root,
    Set<String> value,
  ) => root.copyWith(allowedOriginRules: value);

  static Object? _getContentWorldWire(UserScript root) => root.contentWorldWire;

  static UserScript _setContentWorldWire(UserScript root, Object? value) =>
      root.copyWith(contentWorldWire: value);

  static bool _getForMainFrameOnly(UserScript root) => root.forMainFrameOnly;

  static UserScript _setForMainFrameOnly(UserScript root, bool value) =>
      root.copyWith(forMainFrameOnly: value);

  static String? _getGroupName(UserScript root) => root.groupName;

  static UserScript _setGroupName(UserScript root, String? value) =>
      root.copyWith(groupName: value);

  static Object? _getInjectionTimeWire(UserScript root) =>
      root.injectionTimeWire;

  static UserScript _setInjectionTimeWire(UserScript root, Object? value) =>
      root.copyWith(injectionTimeWire: value);

  static String _getSource(UserScript root) => root.source;

  static UserScript _setSource(UserScript root, String value) =>
      root.copyWith(source: value);
}
