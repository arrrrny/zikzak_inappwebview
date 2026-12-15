// dart format width=80
part of 'platform_proxy_controller.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class IOSProxySettings
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  /// Mirrors the spec constructor, so a caller can build this value
  /// where a constant is required — an annotation, a `const` default.
  ///
  /// The parameters are FIELD FORMALS: no collection field is copied, so
  /// a mutable collection handed here becomes this value's contents.
  /// Pass an immutable collection, or use [fromTrusted], which snapshots
  /// every collection it is handed.
  const IOSProxySettings({
    this.proxyUrl = '',
    this.allowFailover = false,
    this.excludedDomains = const [],
    this.matchDomains = const [],
  });

  IOSProxySettings.fromTrusted({
    this.proxyUrl = '',
    this.allowFailover = false,
    List<String> excludedDomains = const [],
    List<String> matchDomains = const [],
  }) : excludedDomains = List<String>.unmodifiable(excludedDomains),
       matchDomains = List<String>.unmodifiable(matchDomains);

  final String proxyUrl;

  final bool allowFailover;

  final List<String> excludedDomains;

  final List<String> matchDomains;

  static const IOSProxySettingsLenses lenses = IOSProxySettingsLenses();

  static const String proxyUrlPointer = '/proxyUrl';

  static const String allowFailoverPointer = '/allowFailover';

  static const String excludedDomainsPointer = '/excludedDomains';

  static const String matchDomainsPointer = '/matchDomains';

  IOSProxySettingsCopyWith get copyWith => _IOSProxySettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is IOSProxySettings &&
        this.proxyUrl == other.proxyUrl &&
        this.allowFailover == other.allowFailover &&
        ZorphyCollections.equals(this.excludedDomains, other.excludedDomains) &&
        ZorphyCollections.equals(this.matchDomains, other.matchDomains);
  }

  @override
  int get hashCode => Object.hashAll([
    proxyUrl,
    allowFailover,
    ZorphyCollections.hash(excludedDomains),
    ZorphyCollections.hash(matchDomains),
  ]);

  @override
  String toString() =>
      'IOSProxySettings(proxyUrl: ${proxyUrl}, allowFailover: ${allowFailover}, excludedDomains: ${excludedDomains}, matchDomains: ${matchDomains})';

  static ZorphyBoundaryResult<IOSProxySettings> fromWire(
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
      return BoundaryErr<IOSProxySettings>(
        targetType: 'IOSProxySettings',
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
          'proxyUrl',
          'allowFailover',
          'excludedDomains',
          'matchDomains',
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
    final Object? raw_proxyUrl = rawMap['proxyUrl'];
    String? _proxyUrl;
    if (rawMap.containsKey('proxyUrl')) {
      _proxyUrl = _boundaryAs<String>(
        raw_proxyUrl,
        proxyUrlPointer,
        violations,
      );
    }
    final Object? raw_allowFailover = rawMap['allowFailover'];
    bool? _allowFailover;
    if (rawMap.containsKey('allowFailover')) {
      _allowFailover = _boundaryAs<bool>(
        raw_allowFailover,
        allowFailoverPointer,
        violations,
      );
    }
    final Object? raw_excludedDomains = rawMap['excludedDomains'];
    List<String>? _excludedDomains;
    if (rawMap.containsKey('excludedDomains')) {
      final list_excludedDomains = _boundaryList(
        raw_excludedDomains,
        excludedDomainsPointer,
        violations,
      );
      if (list_excludedDomains != null) {
        final decoded_excludedDomains = <String>[];
        for (var i = 0; i < list_excludedDomains.length; i++) {
          final path_excludedDomains = excludedDomainsPointer + '[$i]';
          final element_excludedDomains = _boundaryAs<String>(
            list_excludedDomains[i],
            path_excludedDomains,
            violations,
          );
          if (element_excludedDomains != null) {
            decoded_excludedDomains.add(element_excludedDomains);
          }
        }
        _excludedDomains = decoded_excludedDomains;
      }
    }
    final Object? raw_matchDomains = rawMap['matchDomains'];
    List<String>? _matchDomains;
    if (rawMap.containsKey('matchDomains')) {
      final list_matchDomains = _boundaryList(
        raw_matchDomains,
        matchDomainsPointer,
        violations,
      );
      if (list_matchDomains != null) {
        final decoded_matchDomains = <String>[];
        for (var i = 0; i < list_matchDomains.length; i++) {
          final path_matchDomains = matchDomainsPointer + '[$i]';
          final element_matchDomains = _boundaryAs<String>(
            list_matchDomains[i],
            path_matchDomains,
            violations,
          );
          if (element_matchDomains != null) {
            decoded_matchDomains.add(element_matchDomains);
          }
        }
        _matchDomains = decoded_matchDomains;
      }
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<IOSProxySettings>(
        targetType: 'IOSProxySettings',
        violations: violations,
      );
    }
    return BoundaryOk<IOSProxySettings>(
      IOSProxySettings.fromTrusted(
        proxyUrl: rawMap.containsKey('proxyUrl')
            ? _proxyUrl!
            : _zorphyDefault_proxyUrl(),
        allowFailover: rawMap.containsKey('allowFailover')
            ? _allowFailover!
            : _zorphyDefault_allowFailover(),
        excludedDomains: rawMap.containsKey('excludedDomains')
            ? _excludedDomains!
            : _zorphyDefault_excludedDomains(),
        matchDomains: rawMap.containsKey('matchDomains')
            ? _matchDomains!
            : _zorphyDefault_matchDomains(),
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding IOSProxySettings',
      );
    }
    final map = <String, Object?>{};
    map['proxyUrl'] = this.proxyUrl;
    map['allowFailover'] = this.allowFailover;
    map['excludedDomains'] = this.excludedDomains;
    map['matchDomains'] = this.matchDomains;
    return map;
  }

  static String _zorphyDefault_proxyUrl() {
    return '';
  }

  static bool _zorphyDefault_allowFailover() {
    return false;
  }

  static List<String> _zorphyDefault_excludedDomains() {
    return const [];
  }

  static List<String> _zorphyDefault_matchDomains() {
    return const [];
  }

  static ZorphyBoundaryResult<IOSProxySettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return IOSProxySettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [IOSProxySettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<IOSProxySettings, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      proxyUrlPointer => ZorphyLens<IOSProxySettings, Object?>(
        path: proxyUrlPointer,
        get: (root) => root.proxyUrl,
        set: (root, value) => root.copyWith(proxyUrl: value as String),
      ),
      allowFailoverPointer => ZorphyLens<IOSProxySettings, Object?>(
        path: allowFailoverPointer,
        get: (root) => root.allowFailover,
        set: (root, value) => root.copyWith(allowFailover: value as bool),
      ),
      excludedDomainsPointer => ZorphyLens<IOSProxySettings, Object?>(
        path: excludedDomainsPointer,
        get: (root) => root.excludedDomains,
        set: (root, value) =>
            root.copyWith(excludedDomains: value as List<String>),
      ),
      matchDomainsPointer => ZorphyLens<IOSProxySettings, Object?>(
        path: matchDomainsPointer,
        get: (root) => root.matchDomains,
        set: (root, value) =>
            root.copyWith(matchDomains: value as List<String>),
      ),
      _ => null,
    };
  }
}

abstract interface class IOSProxySettingsCopyWith {
  IOSProxySettings call({
    String? proxyUrl,
    bool? allowFailover,
    List<String>? excludedDomains,
    List<String>? matchDomains,
  });
}

final class _IOSProxySettingsCopyWith implements IOSProxySettingsCopyWith {
  const _IOSProxySettingsCopyWith(this._value);

  final IOSProxySettings _value;

  @override
  IOSProxySettings call({
    Object? proxyUrl,
    Object? allowFailover,
    Object? excludedDomains,
    Object? matchDomains,
  }) {
    _value;
    return IOSProxySettings.fromTrusted(
      proxyUrl: proxyUrl == null ? _value.proxyUrl : proxyUrl as String,
      allowFailover: allowFailover == null
          ? _value.allowFailover
          : allowFailover as bool,
      excludedDomains: excludedDomains == null
          ? _value.excludedDomains
          : excludedDomains as List<String>,
      matchDomains: matchDomains == null
          ? _value.matchDomains
          : matchDomains as List<String>,
    );
  }
}

class IOSProxySettingsMockData {
  IOSProxySettingsMockData._();

  static IOSProxySettings single({int seed = 0, int depth = 0}) {
    return IOSProxySettings.fromTrusted(
      proxyUrl: 'proxyurl-${seed}',
      allowFailover: (seed + 427) % 2 == 0,
      excludedDomains: ['excludeddomains-${seed}'],
      matchDomains: ['matchdomains-${seed}'],
    );
  }

  static IOSProxySettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<IOSProxySettings> list({int count = 10}) {
    return List<IOSProxySettings>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

final class AndroidProxySettings
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  AndroidProxySettings.fromTrusted({
    List<String> bypassRules = const [],
    List<String> directs = const [],
    List<ProxyRule> proxyRules = const [],
    this.bypassSimpleHostnames,
    this.removeImplicitRules,
    this.reverseBypassEnabled = false,
  }) : bypassRules = List<String>.unmodifiable(bypassRules),
       directs = List<String>.unmodifiable(directs),
       proxyRules = List<ProxyRule>.unmodifiable(proxyRules);

  final List<String> bypassRules;

  final List<String> directs;

  final List<ProxyRule> proxyRules;

  final bool? bypassSimpleHostnames;

  final bool? removeImplicitRules;

  final bool reverseBypassEnabled;

  static const AndroidProxySettingsLenses lenses = AndroidProxySettingsLenses();

  static const String bypassRulesPointer = '/bypassRules';

  static const String directsPointer = '/directs';

  static const String proxyRulesPointer = '/proxyRules';

  static const String bypassSimpleHostnamesPointer = '/bypassSimpleHostnames';

  static const String removeImplicitRulesPointer = '/removeImplicitRules';

  static const String reverseBypassEnabledPointer = '/reverseBypassEnabled';

  AndroidProxySettingsCopyWith get copyWith =>
      _AndroidProxySettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AndroidProxySettings &&
        ZorphyCollections.equals(this.bypassRules, other.bypassRules) &&
        ZorphyCollections.equals(this.directs, other.directs) &&
        ZorphyCollections.equals(this.proxyRules, other.proxyRules) &&
        this.bypassSimpleHostnames == other.bypassSimpleHostnames &&
        this.removeImplicitRules == other.removeImplicitRules &&
        this.reverseBypassEnabled == other.reverseBypassEnabled;
  }

  @override
  int get hashCode => Object.hashAll([
    ZorphyCollections.hash(bypassRules),
    ZorphyCollections.hash(directs),
    ZorphyCollections.hash(proxyRules),
    bypassSimpleHostnames,
    removeImplicitRules,
    reverseBypassEnabled,
  ]);

  @override
  String toString() =>
      'AndroidProxySettings(bypassRules: ${bypassRules}, directs: ${directs}, proxyRules: ${proxyRules}, bypassSimpleHostnames: ${bypassSimpleHostnames}, removeImplicitRules: ${removeImplicitRules}, reverseBypassEnabled: ${reverseBypassEnabled})';

  static ZorphyBoundaryResult<AndroidProxySettings> fromWire(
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
      return BoundaryErr<AndroidProxySettings>(
        targetType: 'AndroidProxySettings',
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
          'bypassRules',
          'directs',
          'proxyRules',
          'bypassSimpleHostnames',
          'removeImplicitRules',
          'reverseBypassEnabled',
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
    final Object? raw_bypassRules = rawMap['bypassRules'];
    List<String>? _bypassRules;
    if (rawMap.containsKey('bypassRules')) {
      final list_bypassRules = _boundaryList(
        raw_bypassRules,
        bypassRulesPointer,
        violations,
      );
      if (list_bypassRules != null) {
        final decoded_bypassRules = <String>[];
        for (var i = 0; i < list_bypassRules.length; i++) {
          final path_bypassRules = bypassRulesPointer + '[$i]';
          final element_bypassRules = _boundaryAs<String>(
            list_bypassRules[i],
            path_bypassRules,
            violations,
          );
          if (element_bypassRules != null) {
            decoded_bypassRules.add(element_bypassRules);
          }
        }
        _bypassRules = decoded_bypassRules;
      }
    }
    final Object? raw_directs = rawMap['directs'];
    List<String>? _directs;
    if (rawMap.containsKey('directs')) {
      final list_directs = _boundaryList(
        raw_directs,
        directsPointer,
        violations,
      );
      if (list_directs != null) {
        final decoded_directs = <String>[];
        for (var i = 0; i < list_directs.length; i++) {
          final path_directs = directsPointer + '[$i]';
          final element_directs = _boundaryAs<String>(
            list_directs[i],
            path_directs,
            violations,
          );
          if (element_directs != null) {
            decoded_directs.add(element_directs);
          }
        }
        _directs = decoded_directs;
      }
    }
    final Object? raw_proxyRules = rawMap['proxyRules'];
    List<ProxyRule>? _proxyRules;
    if (rawMap.containsKey('proxyRules')) {
      final list_proxyRules = _boundaryList(
        raw_proxyRules,
        proxyRulesPointer,
        violations,
      );
      if (list_proxyRules != null) {
        final decoded_proxyRules = <ProxyRule>[];
        for (var i = 0; i < list_proxyRules.length; i++) {
          final path_proxyRules = proxyRulesPointer + '[$i]';
          final element_proxyRules = _boundaryObject(
            list_proxyRules[i],
            path_proxyRules,
            violations,
          );
          if (element_proxyRules != null) {
            ProxyRule.fromWire(
              element_proxyRules,
              mode: mode,
              depth: depth + 1,
              maxDepth: maxDepth,
            ).fold(
              (value) => decoded_proxyRules.add(value),
              (error) => violations.addAll(
                _boundaryPrefix(error.violations, path_proxyRules),
              ),
            );
          }
        }
        _proxyRules = decoded_proxyRules;
      }
    }
    final Object? raw_bypassSimpleHostnames = rawMap['bypassSimpleHostnames'];
    bool? _bypassSimpleHostnames;
    if (raw_bypassSimpleHostnames != null) {
      _bypassSimpleHostnames = _boundaryAs<bool>(
        raw_bypassSimpleHostnames,
        bypassSimpleHostnamesPointer,
        violations,
      );
    }
    final Object? raw_removeImplicitRules = rawMap['removeImplicitRules'];
    bool? _removeImplicitRules;
    if (raw_removeImplicitRules != null) {
      _removeImplicitRules = _boundaryAs<bool>(
        raw_removeImplicitRules,
        removeImplicitRulesPointer,
        violations,
      );
    }
    final Object? raw_reverseBypassEnabled = rawMap['reverseBypassEnabled'];
    bool? _reverseBypassEnabled;
    if (rawMap.containsKey('reverseBypassEnabled')) {
      _reverseBypassEnabled = _boundaryAs<bool>(
        raw_reverseBypassEnabled,
        reverseBypassEnabledPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<AndroidProxySettings>(
        targetType: 'AndroidProxySettings',
        violations: violations,
      );
    }
    return BoundaryOk<AndroidProxySettings>(
      AndroidProxySettings.fromTrusted(
        bypassRules: rawMap.containsKey('bypassRules')
            ? _bypassRules!
            : _zorphyDefault_bypassRules(),
        directs: rawMap.containsKey('directs')
            ? _directs!
            : _zorphyDefault_directs(),
        proxyRules: rawMap.containsKey('proxyRules')
            ? _proxyRules!
            : _zorphyDefault_proxyRules(),
        bypassSimpleHostnames: _bypassSimpleHostnames,
        removeImplicitRules: _removeImplicitRules,
        reverseBypassEnabled: rawMap.containsKey('reverseBypassEnabled')
            ? _reverseBypassEnabled!
            : _zorphyDefault_reverseBypassEnabled(),
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding AndroidProxySettings',
      );
    }
    final map = <String, Object?>{};
    map['bypassRules'] = this.bypassRules;
    map['directs'] = this.directs;
    map['proxyRules'] = this.proxyRules
        .map((e) => e.toWire(depth: depth + 1, maxDepth: maxDepth))
        .toList();
    final _bypassSimpleHostnames = this.bypassSimpleHostnames;
    if (_bypassSimpleHostnames != null) {
      map['bypassSimpleHostnames'] = _bypassSimpleHostnames;
    }
    final _removeImplicitRules = this.removeImplicitRules;
    if (_removeImplicitRules != null) {
      map['removeImplicitRules'] = _removeImplicitRules;
    }
    map['reverseBypassEnabled'] = this.reverseBypassEnabled;
    return map;
  }

  static List<String> _zorphyDefault_bypassRules() {
    return const [];
  }

  static List<String> _zorphyDefault_directs() {
    return const [];
  }

  static List<ProxyRule> _zorphyDefault_proxyRules() {
    return const [];
  }

  static bool _zorphyDefault_reverseBypassEnabled() {
    return false;
  }

  static ZorphyBoundaryResult<AndroidProxySettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return AndroidProxySettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [AndroidProxySettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<AndroidProxySettings, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      bypassRulesPointer => ZorphyLens<AndroidProxySettings, Object?>(
        path: bypassRulesPointer,
        get: (root) => root.bypassRules,
        set: (root, value) => root.copyWith(bypassRules: value as List<String>),
      ),
      directsPointer => ZorphyLens<AndroidProxySettings, Object?>(
        path: directsPointer,
        get: (root) => root.directs,
        set: (root, value) => root.copyWith(directs: value as List<String>),
      ),
      proxyRulesPointer => ZorphyLens<AndroidProxySettings, Object?>(
        path: proxyRulesPointer,
        get: (root) => root.proxyRules,
        set: (root, value) =>
            root.copyWith(proxyRules: value as List<ProxyRule>),
      ),
      bypassSimpleHostnamesPointer => ZorphyLens<AndroidProxySettings, Object?>(
        path: bypassSimpleHostnamesPointer,
        get: (root) => root.bypassSimpleHostnames,
        set: (root, value) =>
            root.copyWith(bypassSimpleHostnames: value as bool?),
      ),
      removeImplicitRulesPointer => ZorphyLens<AndroidProxySettings, Object?>(
        path: removeImplicitRulesPointer,
        get: (root) => root.removeImplicitRules,
        set: (root, value) =>
            root.copyWith(removeImplicitRules: value as bool?),
      ),
      reverseBypassEnabledPointer => ZorphyLens<AndroidProxySettings, Object?>(
        path: reverseBypassEnabledPointer,
        get: (root) => root.reverseBypassEnabled,
        set: (root, value) =>
            root.copyWith(reverseBypassEnabled: value as bool),
      ),
      _ => null,
    };
  }
}

abstract interface class AndroidProxySettingsCopyWith {
  AndroidProxySettings call({
    List<String>? bypassRules,
    List<String>? directs,
    List<ProxyRule>? proxyRules,
    bool? bypassSimpleHostnames,
    bool? removeImplicitRules,
    bool? reverseBypassEnabled,
  });
}

final class _AndroidProxySettingsCopyWith
    implements AndroidProxySettingsCopyWith {
  const _AndroidProxySettingsCopyWith(this._value);

  final AndroidProxySettings _value;

  @override
  AndroidProxySettings call({
    Object? bypassRules,
    Object? directs,
    Object? proxyRules,
    Object? bypassSimpleHostnames = _sentinel,
    Object? removeImplicitRules = _sentinel,
    Object? reverseBypassEnabled,
  }) {
    _value;
    return AndroidProxySettings.fromTrusted(
      bypassRules: bypassRules == null
          ? _value.bypassRules
          : bypassRules as List<String>,
      directs: directs == null ? _value.directs : directs as List<String>,
      proxyRules: proxyRules == null
          ? _value.proxyRules
          : proxyRules as List<ProxyRule>,
      bypassSimpleHostnames:
          _zorphyCopyWithIdentical(bypassSimpleHostnames, _sentinel)
          ? _value.bypassSimpleHostnames
          : bypassSimpleHostnames as bool?,
      removeImplicitRules:
          _zorphyCopyWithIdentical(removeImplicitRules, _sentinel)
          ? _value.removeImplicitRules
          : removeImplicitRules as bool?,
      reverseBypassEnabled: reverseBypassEnabled == null
          ? _value.reverseBypassEnabled
          : reverseBypassEnabled as bool,
    );
  }
}

class AndroidProxySettingsMockData {
  AndroidProxySettingsMockData._();

  static AndroidProxySettings single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'AndroidProxySettingsMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return AndroidProxySettings.fromTrusted(
      bypassRules: ['bypassrules-${seed}'],
      directs: ['directs-${seed}'],
      proxyRules: [
        ?ProxyRuleMockData.maybeSingle(seed: seed, depth: depth + 1),
      ],
      bypassSimpleHostnames: seed.isEven,
      removeImplicitRules: seed.isEven,
      reverseBypassEnabled: (seed + 863) % 2 == 0,
    );
  }

  static AndroidProxySettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<AndroidProxySettings> list({int count = 10}) {
    return List<AndroidProxySettings>.generate(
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

List<FieldViolation> _boundaryPrefix(
  List<FieldViolation> violations,
  String path,
) {
  return violations
      .map(
        (violation) => FieldViolation(
          path: path + violation.path,
          expected: violation.expected,
          actual: violation.actual,
          code: violation.code,
        ),
      )
      .toList();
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

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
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

/// Typed lenses over [IOSProxySettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `IOSProxySettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class IOSProxySettingsLenses {
  const IOSProxySettingsLenses();

  ZorphyLens<IOSProxySettings, String> get proxyUrl =>
      const ZorphyLens<IOSProxySettings, String>(
        path: IOSProxySettings.proxyUrlPointer,
        get: _getProxyUrl,
        set: _setProxyUrl,
      );

  static String _getProxyUrl(IOSProxySettings root) => root.proxyUrl;

  static IOSProxySettings _setProxyUrl(IOSProxySettings root, String value) =>
      root.copyWith(proxyUrl: value);

  ZorphyLens<IOSProxySettings, bool> get allowFailover =>
      const ZorphyLens<IOSProxySettings, bool>(
        path: IOSProxySettings.allowFailoverPointer,
        get: _getAllowFailover,
        set: _setAllowFailover,
      );

  static bool _getAllowFailover(IOSProxySettings root) => root.allowFailover;

  static IOSProxySettings _setAllowFailover(
    IOSProxySettings root,
    bool value,
  ) => root.copyWith(allowFailover: value);

  ZorphyLens<IOSProxySettings, List<String>> get excludedDomains =>
      const ZorphyLens<IOSProxySettings, List<String>>(
        path: IOSProxySettings.excludedDomainsPointer,
        get: _getExcludedDomains,
        set: _setExcludedDomains,
      );

  static List<String> _getExcludedDomains(IOSProxySettings root) =>
      root.excludedDomains;

  static IOSProxySettings _setExcludedDomains(
    IOSProxySettings root,
    List<String> value,
  ) => root.copyWith(excludedDomains: value);

  ZorphyLens<IOSProxySettings, List<String>> get matchDomains =>
      const ZorphyLens<IOSProxySettings, List<String>>(
        path: IOSProxySettings.matchDomainsPointer,
        get: _getMatchDomains,
        set: _setMatchDomains,
      );

  static List<String> _getMatchDomains(IOSProxySettings root) =>
      root.matchDomains;

  static IOSProxySettings _setMatchDomains(
    IOSProxySettings root,
    List<String> value,
  ) => root.copyWith(matchDomains: value);
}

/// Typed lenses over [AndroidProxySettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `AndroidProxySettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class AndroidProxySettingsLenses {
  const AndroidProxySettingsLenses();

  ZorphyLens<AndroidProxySettings, List<String>> get bypassRules =>
      const ZorphyLens<AndroidProxySettings, List<String>>(
        path: AndroidProxySettings.bypassRulesPointer,
        get: _getBypassRules,
        set: _setBypassRules,
      );

  static List<String> _getBypassRules(AndroidProxySettings root) =>
      root.bypassRules;

  static AndroidProxySettings _setBypassRules(
    AndroidProxySettings root,
    List<String> value,
  ) => root.copyWith(bypassRules: value);

  ZorphyLens<AndroidProxySettings, List<String>> get directs =>
      const ZorphyLens<AndroidProxySettings, List<String>>(
        path: AndroidProxySettings.directsPointer,
        get: _getDirects,
        set: _setDirects,
      );

  static List<String> _getDirects(AndroidProxySettings root) => root.directs;

  static AndroidProxySettings _setDirects(
    AndroidProxySettings root,
    List<String> value,
  ) => root.copyWith(directs: value);

  ZorphyLens<AndroidProxySettings, List<ProxyRule>> get proxyRules =>
      const ZorphyLens<AndroidProxySettings, List<ProxyRule>>(
        path: AndroidProxySettings.proxyRulesPointer,
        get: _getProxyRules,
        set: _setProxyRules,
      );

  static List<ProxyRule> _getProxyRules(AndroidProxySettings root) =>
      root.proxyRules;

  static AndroidProxySettings _setProxyRules(
    AndroidProxySettings root,
    List<ProxyRule> value,
  ) => root.copyWith(proxyRules: value);

  ZorphyLens<AndroidProxySettings, bool?> get bypassSimpleHostnames =>
      const ZorphyLens<AndroidProxySettings, bool?>(
        path: AndroidProxySettings.bypassSimpleHostnamesPointer,
        get: _getBypassSimpleHostnames,
        set: _setBypassSimpleHostnames,
      );

  static bool? _getBypassSimpleHostnames(AndroidProxySettings root) =>
      root.bypassSimpleHostnames;

  static AndroidProxySettings _setBypassSimpleHostnames(
    AndroidProxySettings root,
    bool? value,
  ) => root.copyWith(bypassSimpleHostnames: value);

  ZorphyLens<AndroidProxySettings, bool?> get removeImplicitRules =>
      const ZorphyLens<AndroidProxySettings, bool?>(
        path: AndroidProxySettings.removeImplicitRulesPointer,
        get: _getRemoveImplicitRules,
        set: _setRemoveImplicitRules,
      );

  static bool? _getRemoveImplicitRules(AndroidProxySettings root) =>
      root.removeImplicitRules;

  static AndroidProxySettings _setRemoveImplicitRules(
    AndroidProxySettings root,
    bool? value,
  ) => root.copyWith(removeImplicitRules: value);

  ZorphyLens<AndroidProxySettings, bool> get reverseBypassEnabled =>
      const ZorphyLens<AndroidProxySettings, bool>(
        path: AndroidProxySettings.reverseBypassEnabledPointer,
        get: _getReverseBypassEnabled,
        set: _setReverseBypassEnabled,
      );

  static bool _getReverseBypassEnabled(AndroidProxySettings root) =>
      root.reverseBypassEnabled;

  static AndroidProxySettings _setReverseBypassEnabled(
    AndroidProxySettings root,
    bool value,
  ) => root.copyWith(reverseBypassEnabled: value);
}

/// Typed field descriptors over [IOSProxySettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `IOSProxySettingsFields.all`.
abstract final class IOSProxySettingsFields {
  static const ZorphyField<IOSProxySettings, String> proxyUrl =
      ZorphyField<IOSProxySettings, String>(
        name: 'proxyUrl',
        jsonKey: 'proxyUrl',
        pointer: IOSProxySettings.proxyUrlPointer,
        get: _getProxyUrl,
        set: _setProxyUrl,
      );

  static const ZorphyField<IOSProxySettings, bool> allowFailover =
      ZorphyField<IOSProxySettings, bool>(
        name: 'allowFailover',
        jsonKey: 'allowFailover',
        pointer: IOSProxySettings.allowFailoverPointer,
        get: _getAllowFailover,
        set: _setAllowFailover,
      );

  static const ZorphyField<IOSProxySettings, List<String>> excludedDomains =
      ZorphyField<IOSProxySettings, List<String>>(
        name: 'excludedDomains',
        jsonKey: 'excludedDomains',
        pointer: IOSProxySettings.excludedDomainsPointer,
        get: _getExcludedDomains,
        set: _setExcludedDomains,
      );

  static const ZorphyField<IOSProxySettings, List<String>> matchDomains =
      ZorphyField<IOSProxySettings, List<String>>(
        name: 'matchDomains',
        jsonKey: 'matchDomains',
        pointer: IOSProxySettings.matchDomainsPointer,
        get: _getMatchDomains,
        set: _setMatchDomains,
      );

  static final List<ZorphyField<IOSProxySettings, Object?>> all =
      List.unmodifiable([
        proxyUrl.asObject,
        allowFailover.asObject,
        excludedDomains.asObject,
        matchDomains.asObject,
      ]);

  static String _getProxyUrl(IOSProxySettings root) => root.proxyUrl;

  static IOSProxySettings _setProxyUrl(IOSProxySettings root, String value) =>
      root.copyWith(proxyUrl: value);

  static bool _getAllowFailover(IOSProxySettings root) => root.allowFailover;

  static IOSProxySettings _setAllowFailover(
    IOSProxySettings root,
    bool value,
  ) => root.copyWith(allowFailover: value);

  static List<String> _getExcludedDomains(IOSProxySettings root) =>
      root.excludedDomains;

  static IOSProxySettings _setExcludedDomains(
    IOSProxySettings root,
    List<String> value,
  ) => root.copyWith(excludedDomains: value);

  static List<String> _getMatchDomains(IOSProxySettings root) =>
      root.matchDomains;

  static IOSProxySettings _setMatchDomains(
    IOSProxySettings root,
    List<String> value,
  ) => root.copyWith(matchDomains: value);
}

/// Typed field descriptors over [AndroidProxySettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `AndroidProxySettingsFields.all`.
abstract final class AndroidProxySettingsFields {
  static const ZorphyField<AndroidProxySettings, List<String>> bypassRules =
      ZorphyField<AndroidProxySettings, List<String>>(
        name: 'bypassRules',
        jsonKey: 'bypassRules',
        pointer: AndroidProxySettings.bypassRulesPointer,
        get: _getBypassRules,
        set: _setBypassRules,
      );

  static const ZorphyField<AndroidProxySettings, List<String>> directs =
      ZorphyField<AndroidProxySettings, List<String>>(
        name: 'directs',
        jsonKey: 'directs',
        pointer: AndroidProxySettings.directsPointer,
        get: _getDirects,
        set: _setDirects,
      );

  static const ZorphyField<AndroidProxySettings, List<ProxyRule>> proxyRules =
      ZorphyField<AndroidProxySettings, List<ProxyRule>>(
        name: 'proxyRules',
        jsonKey: 'proxyRules',
        pointer: AndroidProxySettings.proxyRulesPointer,
        get: _getProxyRules,
        set: _setProxyRules,
      );

  static const ZorphyField<AndroidProxySettings, bool?> bypassSimpleHostnames =
      ZorphyField<AndroidProxySettings, bool?>(
        name: 'bypassSimpleHostnames',
        jsonKey: 'bypassSimpleHostnames',
        pointer: AndroidProxySettings.bypassSimpleHostnamesPointer,
        get: _getBypassSimpleHostnames,
        set: _setBypassSimpleHostnames,
      );

  static const ZorphyField<AndroidProxySettings, bool?> removeImplicitRules =
      ZorphyField<AndroidProxySettings, bool?>(
        name: 'removeImplicitRules',
        jsonKey: 'removeImplicitRules',
        pointer: AndroidProxySettings.removeImplicitRulesPointer,
        get: _getRemoveImplicitRules,
        set: _setRemoveImplicitRules,
      );

  static const ZorphyField<AndroidProxySettings, bool> reverseBypassEnabled =
      ZorphyField<AndroidProxySettings, bool>(
        name: 'reverseBypassEnabled',
        jsonKey: 'reverseBypassEnabled',
        pointer: AndroidProxySettings.reverseBypassEnabledPointer,
        get: _getReverseBypassEnabled,
        set: _setReverseBypassEnabled,
      );

  static final List<ZorphyField<AndroidProxySettings, Object?>> all =
      List.unmodifiable([
        bypassRules.asObject,
        directs.asObject,
        proxyRules.asObject,
        bypassSimpleHostnames.asObject,
        removeImplicitRules.asObject,
        reverseBypassEnabled.asObject,
      ]);

  static List<String> _getBypassRules(AndroidProxySettings root) =>
      root.bypassRules;

  static AndroidProxySettings _setBypassRules(
    AndroidProxySettings root,
    List<String> value,
  ) => root.copyWith(bypassRules: value);

  static List<String> _getDirects(AndroidProxySettings root) => root.directs;

  static AndroidProxySettings _setDirects(
    AndroidProxySettings root,
    List<String> value,
  ) => root.copyWith(directs: value);

  static List<ProxyRule> _getProxyRules(AndroidProxySettings root) =>
      root.proxyRules;

  static AndroidProxySettings _setProxyRules(
    AndroidProxySettings root,
    List<ProxyRule> value,
  ) => root.copyWith(proxyRules: value);

  static bool? _getBypassSimpleHostnames(AndroidProxySettings root) =>
      root.bypassSimpleHostnames;

  static AndroidProxySettings _setBypassSimpleHostnames(
    AndroidProxySettings root,
    bool? value,
  ) => root.copyWith(bypassSimpleHostnames: value);

  static bool? _getRemoveImplicitRules(AndroidProxySettings root) =>
      root.removeImplicitRules;

  static AndroidProxySettings _setRemoveImplicitRules(
    AndroidProxySettings root,
    bool? value,
  ) => root.copyWith(removeImplicitRules: value);

  static bool _getReverseBypassEnabled(AndroidProxySettings root) =>
      root.reverseBypassEnabled;

  static AndroidProxySettings _setReverseBypassEnabled(
    AndroidProxySettings root,
    bool value,
  ) => root.copyWith(reverseBypassEnabled: value);
}
