// dart format width=80
part of 'webview_environment_settings.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class VirtualHostMapping
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$VirtualHostMappingRich {
  const VirtualHostMapping.fromTrusted({
    this.hostNameWire,
    this.folderPathWire,
    this.accessKindWire,
  });

  final Object? hostNameWire;

  final Object? folderPathWire;

  final Object? accessKindWire;

  static const VirtualHostMappingLenses lenses = VirtualHostMappingLenses();

  static const String hostNameWirePointer = '/hostName';

  static const String folderPathWirePointer = '/folderPath';

  static const String accessKindWirePointer = '/accessKind';

  VirtualHostMappingCopyWith get copyWith => _VirtualHostMappingCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is VirtualHostMapping &&
        this.hostNameWire == other.hostNameWire &&
        this.folderPathWire == other.folderPathWire &&
        this.accessKindWire == other.accessKindWire;
  }

  @override
  int get hashCode =>
      Object.hashAll([hostNameWire, folderPathWire, accessKindWire]);

  @override
  String toString() =>
      'VirtualHostMapping(hostNameWire: ${hostNameWire}, folderPathWire: ${folderPathWire}, accessKindWire: ${accessKindWire})';

  String get hostName => _hostNameFromJson(hostNameWire);

  String get folderPath => _folderPathFromJson(folderPathWire);

  HostResourceAccessKind get accessKind => accessKindWire == null
      ? HostResourceAccessKind.allow
      : _accessKindFromJson(accessKindWire);

  static ZorphyBoundaryResult<VirtualHostMapping> fromWire(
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
      return BoundaryErr<VirtualHostMapping>(
        targetType: 'VirtualHostMapping',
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
        if (!<String>{'hostName', 'folderPath', 'accessKind'}.contains(key)) {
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
    final Object? raw_hostNameWire = rawMap['hostName'];
    Object? _hostNameWire;
    if (raw_hostNameWire != null) {
      _hostNameWire = _boundaryAs<Object>(
        raw_hostNameWire,
        hostNameWirePointer,
        violations,
      );
    }
    final Object? raw_folderPathWire = rawMap['folderPath'];
    Object? _folderPathWire;
    if (raw_folderPathWire != null) {
      _folderPathWire = _boundaryAs<Object>(
        raw_folderPathWire,
        folderPathWirePointer,
        violations,
      );
    }
    final Object? raw_accessKindWire = rawMap['accessKind'];
    Object? _accessKindWire;
    if (raw_accessKindWire != null) {
      _accessKindWire = _boundaryAs<Object>(
        raw_accessKindWire,
        accessKindWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<VirtualHostMapping>(
        targetType: 'VirtualHostMapping',
        violations: violations,
      );
    }
    return BoundaryOk<VirtualHostMapping>(
      VirtualHostMapping.fromTrusted(
        hostNameWire: _hostNameWire,
        folderPathWire: _folderPathWire,
        accessKindWire: _accessKindWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding VirtualHostMapping',
      );
    }
    final map = <String, Object?>{};
    final _hostNameWire = this.hostNameWire;
    if (_hostNameWire != null) {
      map['hostName'] = _hostNameWire;
    }
    final _folderPathWire = this.folderPathWire;
    if (_folderPathWire != null) {
      map['folderPath'] = _folderPathWire;
    }
    final _accessKindWire = this.accessKindWire;
    if (_accessKindWire != null) {
      map['accessKind'] = _accessKindWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<VirtualHostMapping> fromJson(
    Map<String, dynamic> json,
  ) {
    return VirtualHostMapping.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [VirtualHostMapping].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<VirtualHostMapping, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      hostNameWirePointer => ZorphyLens<VirtualHostMapping, Object?>(
        path: hostNameWirePointer,
        get: (root) => root.hostNameWire,
        set: (root, value) => root.copyWith(hostNameWire: value as Object?),
      ),
      folderPathWirePointer => ZorphyLens<VirtualHostMapping, Object?>(
        path: folderPathWirePointer,
        get: (root) => root.folderPathWire,
        set: (root, value) => root.copyWith(folderPathWire: value as Object?),
      ),
      accessKindWirePointer => ZorphyLens<VirtualHostMapping, Object?>(
        path: accessKindWirePointer,
        get: (root) => root.accessKindWire,
        set: (root, value) => root.copyWith(accessKindWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class VirtualHostMappingCopyWith {
  VirtualHostMapping call({
    Object? hostNameWire,
    Object? folderPathWire,
    Object? accessKindWire,
  });
}

final class _VirtualHostMappingCopyWith implements VirtualHostMappingCopyWith {
  const _VirtualHostMappingCopyWith(this._value);

  final VirtualHostMapping _value;

  @override
  VirtualHostMapping call({
    Object? hostNameWire = _sentinel,
    Object? folderPathWire = _sentinel,
    Object? accessKindWire = _sentinel,
  }) {
    _value;
    return VirtualHostMapping.fromTrusted(
      hostNameWire: _zorphyCopyWithIdentical(hostNameWire, _sentinel)
          ? _value.hostNameWire
          : hostNameWire as Object?,
      folderPathWire: _zorphyCopyWithIdentical(folderPathWire, _sentinel)
          ? _value.folderPathWire
          : folderPathWire as Object?,
      accessKindWire: _zorphyCopyWithIdentical(accessKindWire, _sentinel)
          ? _value.accessKindWire
          : accessKindWire as Object?,
    );
  }
}

class VirtualHostMappingMockData {
  VirtualHostMappingMockData._();

  static VirtualHostMapping single({int seed = 0, int depth = 0}) {
    return VirtualHostMapping.fromTrusted();
  }

  static VirtualHostMapping? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<VirtualHostMapping> list({int count = 10}) {
    return List<VirtualHostMapping>.generate(
      count,
      (index) => single(seed: index),
    );
  }
}

final class WebViewEnvironmentSettings
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$WebViewEnvironmentSettingsRich {
  const WebViewEnvironmentSettings.fromTrusted({
    this.browserExecutableFolder,
    this.userDataFolder,
    this.additionalBrowserArguments,
    this.allowSingleSignOnUsingOSPrimaryAccount,
    this.language,
    this.targetCompatibleBrowserVersion,
    this.virtualHostMappingsWire,
  });

  final String? browserExecutableFolder;

  final String? userDataFolder;

  final String? additionalBrowserArguments;

  final bool? allowSingleSignOnUsingOSPrimaryAccount;

  final String? language;

  final String? targetCompatibleBrowserVersion;

  final Object? virtualHostMappingsWire;

  static const WebViewEnvironmentSettingsLenses lenses =
      WebViewEnvironmentSettingsLenses();

  static const String browserExecutableFolderPointer =
      '/browserExecutableFolder';

  static const String userDataFolderPointer = '/userDataFolder';

  static const String additionalBrowserArgumentsPointer =
      '/additionalBrowserArguments';

  static const String allowSingleSignOnUsingOSPrimaryAccountPointer =
      '/allowSingleSignOnUsingOSPrimaryAccount';

  static const String languagePointer = '/language';

  static const String targetCompatibleBrowserVersionPointer =
      '/targetCompatibleBrowserVersion';

  static const String virtualHostMappingsWirePointer = '/virtualHostMappings';

  WebViewEnvironmentSettingsCopyWith get copyWith =>
      _WebViewEnvironmentSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebViewEnvironmentSettings &&
        this.browserExecutableFolder == other.browserExecutableFolder &&
        this.userDataFolder == other.userDataFolder &&
        this.additionalBrowserArguments == other.additionalBrowserArguments &&
        this.allowSingleSignOnUsingOSPrimaryAccount ==
            other.allowSingleSignOnUsingOSPrimaryAccount &&
        this.language == other.language &&
        this.targetCompatibleBrowserVersion ==
            other.targetCompatibleBrowserVersion &&
        this.virtualHostMappingsWire == other.virtualHostMappingsWire;
  }

  @override
  int get hashCode => Object.hashAll([
    browserExecutableFolder,
    userDataFolder,
    additionalBrowserArguments,
    allowSingleSignOnUsingOSPrimaryAccount,
    language,
    targetCompatibleBrowserVersion,
    virtualHostMappingsWire,
  ]);

  @override
  String toString() =>
      'WebViewEnvironmentSettings(browserExecutableFolder: ${browserExecutableFolder}, userDataFolder: ${userDataFolder}, additionalBrowserArguments: ${additionalBrowserArguments}, allowSingleSignOnUsingOSPrimaryAccount: ${allowSingleSignOnUsingOSPrimaryAccount}, language: ${language}, targetCompatibleBrowserVersion: ${targetCompatibleBrowserVersion}, virtualHostMappingsWire: ${virtualHostMappingsWire})';

  List<VirtualHostMapping>? get virtualHostMappings =>
      _virtualHostMappingsFromJson(virtualHostMappingsWire);

  static ZorphyBoundaryResult<WebViewEnvironmentSettings> fromWire(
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
      return BoundaryErr<WebViewEnvironmentSettings>(
        targetType: 'WebViewEnvironmentSettings',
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
          'browserExecutableFolder',
          'userDataFolder',
          'additionalBrowserArguments',
          'allowSingleSignOnUsingOSPrimaryAccount',
          'language',
          'targetCompatibleBrowserVersion',
          'virtualHostMappings',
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
    final Object? raw_browserExecutableFolder =
        rawMap['browserExecutableFolder'];
    String? _browserExecutableFolder;
    if (raw_browserExecutableFolder != null) {
      _browserExecutableFolder = _boundaryAs<String>(
        raw_browserExecutableFolder,
        browserExecutableFolderPointer,
        violations,
      );
    }
    final Object? raw_userDataFolder = rawMap['userDataFolder'];
    String? _userDataFolder;
    if (raw_userDataFolder != null) {
      _userDataFolder = _boundaryAs<String>(
        raw_userDataFolder,
        userDataFolderPointer,
        violations,
      );
    }
    final Object? raw_additionalBrowserArguments =
        rawMap['additionalBrowserArguments'];
    String? _additionalBrowserArguments;
    if (raw_additionalBrowserArguments != null) {
      _additionalBrowserArguments = _boundaryAs<String>(
        raw_additionalBrowserArguments,
        additionalBrowserArgumentsPointer,
        violations,
      );
    }
    final Object? raw_allowSingleSignOnUsingOSPrimaryAccount =
        rawMap['allowSingleSignOnUsingOSPrimaryAccount'];
    bool? _allowSingleSignOnUsingOSPrimaryAccount;
    if (raw_allowSingleSignOnUsingOSPrimaryAccount != null) {
      _allowSingleSignOnUsingOSPrimaryAccount = _boundaryAs<bool>(
        raw_allowSingleSignOnUsingOSPrimaryAccount,
        allowSingleSignOnUsingOSPrimaryAccountPointer,
        violations,
      );
    }
    final Object? raw_language = rawMap['language'];
    String? _language;
    if (raw_language != null) {
      _language = _boundaryAs<String>(
        raw_language,
        languagePointer,
        violations,
      );
    }
    final Object? raw_targetCompatibleBrowserVersion =
        rawMap['targetCompatibleBrowserVersion'];
    String? _targetCompatibleBrowserVersion;
    if (raw_targetCompatibleBrowserVersion != null) {
      _targetCompatibleBrowserVersion = _boundaryAs<String>(
        raw_targetCompatibleBrowserVersion,
        targetCompatibleBrowserVersionPointer,
        violations,
      );
    }
    final Object? raw_virtualHostMappingsWire = rawMap['virtualHostMappings'];
    Object? _virtualHostMappingsWire;
    if (raw_virtualHostMappingsWire != null) {
      _virtualHostMappingsWire = _boundaryAs<Object>(
        raw_virtualHostMappingsWire,
        virtualHostMappingsWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebViewEnvironmentSettings>(
        targetType: 'WebViewEnvironmentSettings',
        violations: violations,
      );
    }
    return BoundaryOk<WebViewEnvironmentSettings>(
      WebViewEnvironmentSettings.fromTrusted(
        browserExecutableFolder: _browserExecutableFolder,
        userDataFolder: _userDataFolder,
        additionalBrowserArguments: _additionalBrowserArguments,
        allowSingleSignOnUsingOSPrimaryAccount:
            _allowSingleSignOnUsingOSPrimaryAccount,
        language: _language,
        targetCompatibleBrowserVersion: _targetCompatibleBrowserVersion,
        virtualHostMappingsWire: _virtualHostMappingsWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebViewEnvironmentSettings',
      );
    }
    final map = <String, Object?>{};
    final _browserExecutableFolder = this.browserExecutableFolder;
    if (_browserExecutableFolder != null) {
      map['browserExecutableFolder'] = _browserExecutableFolder;
    }
    final _userDataFolder = this.userDataFolder;
    if (_userDataFolder != null) {
      map['userDataFolder'] = _userDataFolder;
    }
    final _additionalBrowserArguments = this.additionalBrowserArguments;
    if (_additionalBrowserArguments != null) {
      map['additionalBrowserArguments'] = _additionalBrowserArguments;
    }
    final _allowSingleSignOnUsingOSPrimaryAccount =
        this.allowSingleSignOnUsingOSPrimaryAccount;
    if (_allowSingleSignOnUsingOSPrimaryAccount != null) {
      map['allowSingleSignOnUsingOSPrimaryAccount'] =
          _allowSingleSignOnUsingOSPrimaryAccount;
    }
    final _language = this.language;
    if (_language != null) {
      map['language'] = _language;
    }
    final _targetCompatibleBrowserVersion = this.targetCompatibleBrowserVersion;
    if (_targetCompatibleBrowserVersion != null) {
      map['targetCompatibleBrowserVersion'] = _targetCompatibleBrowserVersion;
    }
    final _virtualHostMappingsWire = this.virtualHostMappingsWire;
    if (_virtualHostMappingsWire != null) {
      map['virtualHostMappings'] = _virtualHostMappingsWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebViewEnvironmentSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebViewEnvironmentSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebViewEnvironmentSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebViewEnvironmentSettings, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      browserExecutableFolderPointer =>
        ZorphyLens<WebViewEnvironmentSettings, Object?>(
          path: browserExecutableFolderPointer,
          get: (root) => root.browserExecutableFolder,
          set: (root, value) =>
              root.copyWith(browserExecutableFolder: value as String?),
        ),
      userDataFolderPointer => ZorphyLens<WebViewEnvironmentSettings, Object?>(
        path: userDataFolderPointer,
        get: (root) => root.userDataFolder,
        set: (root, value) => root.copyWith(userDataFolder: value as String?),
      ),
      additionalBrowserArgumentsPointer =>
        ZorphyLens<WebViewEnvironmentSettings, Object?>(
          path: additionalBrowserArgumentsPointer,
          get: (root) => root.additionalBrowserArguments,
          set: (root, value) =>
              root.copyWith(additionalBrowserArguments: value as String?),
        ),
      allowSingleSignOnUsingOSPrimaryAccountPointer =>
        ZorphyLens<WebViewEnvironmentSettings, Object?>(
          path: allowSingleSignOnUsingOSPrimaryAccountPointer,
          get: (root) => root.allowSingleSignOnUsingOSPrimaryAccount,
          set: (root, value) => root.copyWith(
            allowSingleSignOnUsingOSPrimaryAccount: value as bool?,
          ),
        ),
      languagePointer => ZorphyLens<WebViewEnvironmentSettings, Object?>(
        path: languagePointer,
        get: (root) => root.language,
        set: (root, value) => root.copyWith(language: value as String?),
      ),
      targetCompatibleBrowserVersionPointer =>
        ZorphyLens<WebViewEnvironmentSettings, Object?>(
          path: targetCompatibleBrowserVersionPointer,
          get: (root) => root.targetCompatibleBrowserVersion,
          set: (root, value) =>
              root.copyWith(targetCompatibleBrowserVersion: value as String?),
        ),
      virtualHostMappingsWirePointer =>
        ZorphyLens<WebViewEnvironmentSettings, Object?>(
          path: virtualHostMappingsWirePointer,
          get: (root) => root.virtualHostMappingsWire,
          set: (root, value) =>
              root.copyWith(virtualHostMappingsWire: value as Object?),
        ),
      _ => null,
    };
  }
}

abstract interface class WebViewEnvironmentSettingsCopyWith {
  WebViewEnvironmentSettings call({
    String? browserExecutableFolder,
    String? userDataFolder,
    String? additionalBrowserArguments,
    bool? allowSingleSignOnUsingOSPrimaryAccount,
    String? language,
    String? targetCompatibleBrowserVersion,
    Object? virtualHostMappingsWire,
  });
}

final class _WebViewEnvironmentSettingsCopyWith
    implements WebViewEnvironmentSettingsCopyWith {
  const _WebViewEnvironmentSettingsCopyWith(this._value);

  final WebViewEnvironmentSettings _value;

  @override
  WebViewEnvironmentSettings call({
    Object? browserExecutableFolder = _sentinel,
    Object? userDataFolder = _sentinel,
    Object? additionalBrowserArguments = _sentinel,
    Object? allowSingleSignOnUsingOSPrimaryAccount = _sentinel,
    Object? language = _sentinel,
    Object? targetCompatibleBrowserVersion = _sentinel,
    Object? virtualHostMappingsWire = _sentinel,
  }) {
    _value;
    return WebViewEnvironmentSettings.fromTrusted(
      browserExecutableFolder:
          _zorphyCopyWithIdentical(browserExecutableFolder, _sentinel)
          ? _value.browserExecutableFolder
          : browserExecutableFolder as String?,
      userDataFolder: _zorphyCopyWithIdentical(userDataFolder, _sentinel)
          ? _value.userDataFolder
          : userDataFolder as String?,
      additionalBrowserArguments:
          _zorphyCopyWithIdentical(additionalBrowserArguments, _sentinel)
          ? _value.additionalBrowserArguments
          : additionalBrowserArguments as String?,
      allowSingleSignOnUsingOSPrimaryAccount:
          _zorphyCopyWithIdentical(
            allowSingleSignOnUsingOSPrimaryAccount,
            _sentinel,
          )
          ? _value.allowSingleSignOnUsingOSPrimaryAccount
          : allowSingleSignOnUsingOSPrimaryAccount as bool?,
      language: _zorphyCopyWithIdentical(language, _sentinel)
          ? _value.language
          : language as String?,
      targetCompatibleBrowserVersion:
          _zorphyCopyWithIdentical(targetCompatibleBrowserVersion, _sentinel)
          ? _value.targetCompatibleBrowserVersion
          : targetCompatibleBrowserVersion as String?,
      virtualHostMappingsWire:
          _zorphyCopyWithIdentical(virtualHostMappingsWire, _sentinel)
          ? _value.virtualHostMappingsWire
          : virtualHostMappingsWire as Object?,
    );
  }
}

class WebViewEnvironmentSettingsMockData {
  WebViewEnvironmentSettingsMockData._();

  static WebViewEnvironmentSettings single({int seed = 0, int depth = 0}) {
    return WebViewEnvironmentSettings.fromTrusted(
      browserExecutableFolder: 'browserexecutablefolder-${seed}',
      userDataFolder: 'userdatafolder-${seed}',
      additionalBrowserArguments: 'additionalbrowserarguments-${seed}',
      allowSingleSignOnUsingOSPrimaryAccount: seed.isEven,
      language: 'language-${seed}',
      targetCompatibleBrowserVersion: 'targetcompatiblebrowserversion-${seed}',
    );
  }

  static WebViewEnvironmentSettings? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebViewEnvironmentSettings> list({int count = 10}) {
    return List<WebViewEnvironmentSettings>.generate(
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

/// Typed lenses over [VirtualHostMapping] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `VirtualHostMapping.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class VirtualHostMappingLenses {
  const VirtualHostMappingLenses();

  ZorphyLens<VirtualHostMapping, Object?> get hostNameWire =>
      const ZorphyLens<VirtualHostMapping, Object?>(
        path: VirtualHostMapping.hostNameWirePointer,
        get: _getHostNameWire,
        set: _setHostNameWire,
      );

  static Object? _getHostNameWire(VirtualHostMapping root) => root.hostNameWire;

  static VirtualHostMapping _setHostNameWire(
    VirtualHostMapping root,
    Object? value,
  ) => root.copyWith(hostNameWire: value);

  ZorphyLens<VirtualHostMapping, Object?> get folderPathWire =>
      const ZorphyLens<VirtualHostMapping, Object?>(
        path: VirtualHostMapping.folderPathWirePointer,
        get: _getFolderPathWire,
        set: _setFolderPathWire,
      );

  static Object? _getFolderPathWire(VirtualHostMapping root) =>
      root.folderPathWire;

  static VirtualHostMapping _setFolderPathWire(
    VirtualHostMapping root,
    Object? value,
  ) => root.copyWith(folderPathWire: value);

  ZorphyLens<VirtualHostMapping, Object?> get accessKindWire =>
      const ZorphyLens<VirtualHostMapping, Object?>(
        path: VirtualHostMapping.accessKindWirePointer,
        get: _getAccessKindWire,
        set: _setAccessKindWire,
      );

  static Object? _getAccessKindWire(VirtualHostMapping root) =>
      root.accessKindWire;

  static VirtualHostMapping _setAccessKindWire(
    VirtualHostMapping root,
    Object? value,
  ) => root.copyWith(accessKindWire: value);
}

/// Typed lenses over [WebViewEnvironmentSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebViewEnvironmentSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebViewEnvironmentSettingsLenses {
  const WebViewEnvironmentSettingsLenses();

  ZorphyLens<WebViewEnvironmentSettings, String?> get browserExecutableFolder =>
      const ZorphyLens<WebViewEnvironmentSettings, String?>(
        path: WebViewEnvironmentSettings.browserExecutableFolderPointer,
        get: _getBrowserExecutableFolder,
        set: _setBrowserExecutableFolder,
      );

  static String? _getBrowserExecutableFolder(WebViewEnvironmentSettings root) =>
      root.browserExecutableFolder;

  static WebViewEnvironmentSettings _setBrowserExecutableFolder(
    WebViewEnvironmentSettings root,
    String? value,
  ) => root.copyWith(browserExecutableFolder: value);

  ZorphyLens<WebViewEnvironmentSettings, String?> get userDataFolder =>
      const ZorphyLens<WebViewEnvironmentSettings, String?>(
        path: WebViewEnvironmentSettings.userDataFolderPointer,
        get: _getUserDataFolder,
        set: _setUserDataFolder,
      );

  static String? _getUserDataFolder(WebViewEnvironmentSettings root) =>
      root.userDataFolder;

  static WebViewEnvironmentSettings _setUserDataFolder(
    WebViewEnvironmentSettings root,
    String? value,
  ) => root.copyWith(userDataFolder: value);

  ZorphyLens<WebViewEnvironmentSettings, String?>
  get additionalBrowserArguments =>
      const ZorphyLens<WebViewEnvironmentSettings, String?>(
        path: WebViewEnvironmentSettings.additionalBrowserArgumentsPointer,
        get: _getAdditionalBrowserArguments,
        set: _setAdditionalBrowserArguments,
      );

  static String? _getAdditionalBrowserArguments(
    WebViewEnvironmentSettings root,
  ) => root.additionalBrowserArguments;

  static WebViewEnvironmentSettings _setAdditionalBrowserArguments(
    WebViewEnvironmentSettings root,
    String? value,
  ) => root.copyWith(additionalBrowserArguments: value);

  ZorphyLens<WebViewEnvironmentSettings, bool?>
  get allowSingleSignOnUsingOSPrimaryAccount =>
      const ZorphyLens<WebViewEnvironmentSettings, bool?>(
        path: WebViewEnvironmentSettings
            .allowSingleSignOnUsingOSPrimaryAccountPointer,
        get: _getAllowSingleSignOnUsingOSPrimaryAccount,
        set: _setAllowSingleSignOnUsingOSPrimaryAccount,
      );

  static bool? _getAllowSingleSignOnUsingOSPrimaryAccount(
    WebViewEnvironmentSettings root,
  ) => root.allowSingleSignOnUsingOSPrimaryAccount;

  static WebViewEnvironmentSettings _setAllowSingleSignOnUsingOSPrimaryAccount(
    WebViewEnvironmentSettings root,
    bool? value,
  ) => root.copyWith(allowSingleSignOnUsingOSPrimaryAccount: value);

  ZorphyLens<WebViewEnvironmentSettings, String?> get language =>
      const ZorphyLens<WebViewEnvironmentSettings, String?>(
        path: WebViewEnvironmentSettings.languagePointer,
        get: _getLanguage,
        set: _setLanguage,
      );

  static String? _getLanguage(WebViewEnvironmentSettings root) => root.language;

  static WebViewEnvironmentSettings _setLanguage(
    WebViewEnvironmentSettings root,
    String? value,
  ) => root.copyWith(language: value);

  ZorphyLens<WebViewEnvironmentSettings, String?>
  get targetCompatibleBrowserVersion =>
      const ZorphyLens<WebViewEnvironmentSettings, String?>(
        path: WebViewEnvironmentSettings.targetCompatibleBrowserVersionPointer,
        get: _getTargetCompatibleBrowserVersion,
        set: _setTargetCompatibleBrowserVersion,
      );

  static String? _getTargetCompatibleBrowserVersion(
    WebViewEnvironmentSettings root,
  ) => root.targetCompatibleBrowserVersion;

  static WebViewEnvironmentSettings _setTargetCompatibleBrowserVersion(
    WebViewEnvironmentSettings root,
    String? value,
  ) => root.copyWith(targetCompatibleBrowserVersion: value);

  ZorphyLens<WebViewEnvironmentSettings, Object?> get virtualHostMappingsWire =>
      const ZorphyLens<WebViewEnvironmentSettings, Object?>(
        path: WebViewEnvironmentSettings.virtualHostMappingsWirePointer,
        get: _getVirtualHostMappingsWire,
        set: _setVirtualHostMappingsWire,
      );

  static Object? _getVirtualHostMappingsWire(WebViewEnvironmentSettings root) =>
      root.virtualHostMappingsWire;

  static WebViewEnvironmentSettings _setVirtualHostMappingsWire(
    WebViewEnvironmentSettings root,
    Object? value,
  ) => root.copyWith(virtualHostMappingsWire: value);
}

/// Typed field descriptors over [VirtualHostMapping] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `VirtualHostMappingFields.all`.
abstract final class VirtualHostMappingFields {
  static const ZorphyField<VirtualHostMapping, Object?> hostNameWire =
      ZorphyField<VirtualHostMapping, Object?>(
        name: 'hostNameWire',
        jsonKey: 'hostName',
        pointer: VirtualHostMapping.hostNameWirePointer,
        wireName: 'hostName',
        get: _getHostNameWire,
        set: _setHostNameWire,
      );

  static const ZorphyField<VirtualHostMapping, Object?> folderPathWire =
      ZorphyField<VirtualHostMapping, Object?>(
        name: 'folderPathWire',
        jsonKey: 'folderPath',
        pointer: VirtualHostMapping.folderPathWirePointer,
        wireName: 'folderPath',
        get: _getFolderPathWire,
        set: _setFolderPathWire,
      );

  static const ZorphyField<VirtualHostMapping, Object?> accessKindWire =
      ZorphyField<VirtualHostMapping, Object?>(
        name: 'accessKindWire',
        jsonKey: 'accessKind',
        pointer: VirtualHostMapping.accessKindWirePointer,
        wireName: 'accessKind',
        get: _getAccessKindWire,
        set: _setAccessKindWire,
      );

  static final List<ZorphyField<VirtualHostMapping, Object?>> all =
      List.unmodifiable([
        hostNameWire.asObject,
        folderPathWire.asObject,
        accessKindWire.asObject,
      ]);

  static Object? _getHostNameWire(VirtualHostMapping root) => root.hostNameWire;

  static VirtualHostMapping _setHostNameWire(
    VirtualHostMapping root,
    Object? value,
  ) => root.copyWith(hostNameWire: value);

  static Object? _getFolderPathWire(VirtualHostMapping root) =>
      root.folderPathWire;

  static VirtualHostMapping _setFolderPathWire(
    VirtualHostMapping root,
    Object? value,
  ) => root.copyWith(folderPathWire: value);

  static Object? _getAccessKindWire(VirtualHostMapping root) =>
      root.accessKindWire;

  static VirtualHostMapping _setAccessKindWire(
    VirtualHostMapping root,
    Object? value,
  ) => root.copyWith(accessKindWire: value);
}

/// Typed field descriptors over [WebViewEnvironmentSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebViewEnvironmentSettingsFields.all`.
abstract final class WebViewEnvironmentSettingsFields {
  static const ZorphyField<WebViewEnvironmentSettings, String?>
  browserExecutableFolder = ZorphyField<WebViewEnvironmentSettings, String?>(
    name: 'browserExecutableFolder',
    jsonKey: 'browserExecutableFolder',
    pointer: WebViewEnvironmentSettings.browserExecutableFolderPointer,
    get: _getBrowserExecutableFolder,
    set: _setBrowserExecutableFolder,
  );

  static const ZorphyField<WebViewEnvironmentSettings, String?> userDataFolder =
      ZorphyField<WebViewEnvironmentSettings, String?>(
        name: 'userDataFolder',
        jsonKey: 'userDataFolder',
        pointer: WebViewEnvironmentSettings.userDataFolderPointer,
        get: _getUserDataFolder,
        set: _setUserDataFolder,
      );

  static const ZorphyField<WebViewEnvironmentSettings, String?>
  additionalBrowserArguments = ZorphyField<WebViewEnvironmentSettings, String?>(
    name: 'additionalBrowserArguments',
    jsonKey: 'additionalBrowserArguments',
    pointer: WebViewEnvironmentSettings.additionalBrowserArgumentsPointer,
    get: _getAdditionalBrowserArguments,
    set: _setAdditionalBrowserArguments,
  );

  static const ZorphyField<WebViewEnvironmentSettings, bool?>
  allowSingleSignOnUsingOSPrimaryAccount =
      ZorphyField<WebViewEnvironmentSettings, bool?>(
        name: 'allowSingleSignOnUsingOSPrimaryAccount',
        jsonKey: 'allowSingleSignOnUsingOSPrimaryAccount',
        pointer: WebViewEnvironmentSettings
            .allowSingleSignOnUsingOSPrimaryAccountPointer,
        get: _getAllowSingleSignOnUsingOSPrimaryAccount,
        set: _setAllowSingleSignOnUsingOSPrimaryAccount,
      );

  static const ZorphyField<WebViewEnvironmentSettings, String?> language =
      ZorphyField<WebViewEnvironmentSettings, String?>(
        name: 'language',
        jsonKey: 'language',
        pointer: WebViewEnvironmentSettings.languagePointer,
        get: _getLanguage,
        set: _setLanguage,
      );

  static const ZorphyField<WebViewEnvironmentSettings, String?>
  targetCompatibleBrowserVersion =
      ZorphyField<WebViewEnvironmentSettings, String?>(
        name: 'targetCompatibleBrowserVersion',
        jsonKey: 'targetCompatibleBrowserVersion',
        pointer:
            WebViewEnvironmentSettings.targetCompatibleBrowserVersionPointer,
        get: _getTargetCompatibleBrowserVersion,
        set: _setTargetCompatibleBrowserVersion,
      );

  static const ZorphyField<WebViewEnvironmentSettings, Object?>
  virtualHostMappingsWire = ZorphyField<WebViewEnvironmentSettings, Object?>(
    name: 'virtualHostMappingsWire',
    jsonKey: 'virtualHostMappings',
    pointer: WebViewEnvironmentSettings.virtualHostMappingsWirePointer,
    wireName: 'virtualHostMappings',
    get: _getVirtualHostMappingsWire,
    set: _setVirtualHostMappingsWire,
  );

  static final List<ZorphyField<WebViewEnvironmentSettings, Object?>> all =
      List.unmodifiable([
        browserExecutableFolder.asObject,
        userDataFolder.asObject,
        additionalBrowserArguments.asObject,
        allowSingleSignOnUsingOSPrimaryAccount.asObject,
        language.asObject,
        targetCompatibleBrowserVersion.asObject,
        virtualHostMappingsWire.asObject,
      ]);

  static String? _getBrowserExecutableFolder(WebViewEnvironmentSettings root) =>
      root.browserExecutableFolder;

  static WebViewEnvironmentSettings _setBrowserExecutableFolder(
    WebViewEnvironmentSettings root,
    String? value,
  ) => root.copyWith(browserExecutableFolder: value);

  static String? _getUserDataFolder(WebViewEnvironmentSettings root) =>
      root.userDataFolder;

  static WebViewEnvironmentSettings _setUserDataFolder(
    WebViewEnvironmentSettings root,
    String? value,
  ) => root.copyWith(userDataFolder: value);

  static String? _getAdditionalBrowserArguments(
    WebViewEnvironmentSettings root,
  ) => root.additionalBrowserArguments;

  static WebViewEnvironmentSettings _setAdditionalBrowserArguments(
    WebViewEnvironmentSettings root,
    String? value,
  ) => root.copyWith(additionalBrowserArguments: value);

  static bool? _getAllowSingleSignOnUsingOSPrimaryAccount(
    WebViewEnvironmentSettings root,
  ) => root.allowSingleSignOnUsingOSPrimaryAccount;

  static WebViewEnvironmentSettings _setAllowSingleSignOnUsingOSPrimaryAccount(
    WebViewEnvironmentSettings root,
    bool? value,
  ) => root.copyWith(allowSingleSignOnUsingOSPrimaryAccount: value);

  static String? _getLanguage(WebViewEnvironmentSettings root) => root.language;

  static WebViewEnvironmentSettings _setLanguage(
    WebViewEnvironmentSettings root,
    String? value,
  ) => root.copyWith(language: value);

  static String? _getTargetCompatibleBrowserVersion(
    WebViewEnvironmentSettings root,
  ) => root.targetCompatibleBrowserVersion;

  static WebViewEnvironmentSettings _setTargetCompatibleBrowserVersion(
    WebViewEnvironmentSettings root,
    String? value,
  ) => root.copyWith(targetCompatibleBrowserVersion: value);

  static Object? _getVirtualHostMappingsWire(WebViewEnvironmentSettings root) =>
      root.virtualHostMappingsWire;

  static WebViewEnvironmentSettings _setVirtualHostMappingsWire(
    WebViewEnvironmentSettings root,
    Object? value,
  ) => root.copyWith(virtualHostMappingsWire: value);
}
