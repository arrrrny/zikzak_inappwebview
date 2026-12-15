// dart format width=80
part of 'webview_package_info.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WebViewPackageInfo
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const WebViewPackageInfo.fromTrusted({this.versionName, this.packageName});

  final String? versionName;

  final String? packageName;

  static const WebViewPackageInfoLenses lenses = WebViewPackageInfoLenses();

  static const String versionNamePointer = '/versionName';

  static const String packageNamePointer = '/packageName';

  WebViewPackageInfoCopyWith get copyWith => _WebViewPackageInfoCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WebViewPackageInfo &&
        this.versionName == other.versionName &&
        this.packageName == other.packageName;
  }

  @override
  int get hashCode => Object.hashAll([versionName, packageName]);

  @override
  String toString() =>
      'WebViewPackageInfo(versionName: ${versionName}, packageName: ${packageName})';

  static ZorphyBoundaryResult<WebViewPackageInfo> fromWire(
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
      return BoundaryErr<WebViewPackageInfo>(
        targetType: 'WebViewPackageInfo',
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
        if (!<String>{'versionName', 'packageName'}.contains(key)) {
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
    final Object? raw_versionName = rawMap['versionName'];
    String? _versionName;
    if (raw_versionName != null) {
      _versionName = _boundaryAs<String>(
        raw_versionName,
        versionNamePointer,
        violations,
      );
    }
    final Object? raw_packageName = rawMap['packageName'];
    String? _packageName;
    if (raw_packageName != null) {
      _packageName = _boundaryAs<String>(
        raw_packageName,
        packageNamePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WebViewPackageInfo>(
        targetType: 'WebViewPackageInfo',
        violations: violations,
      );
    }
    return BoundaryOk<WebViewPackageInfo>(
      WebViewPackageInfo.fromTrusted(
        versionName: _versionName,
        packageName: _packageName,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WebViewPackageInfo',
      );
    }
    final map = <String, Object?>{};
    final _versionName = this.versionName;
    if (_versionName != null) {
      map['versionName'] = _versionName;
    }
    final _packageName = this.packageName;
    if (_packageName != null) {
      map['packageName'] = _packageName;
    }
    return map;
  }

  static ZorphyBoundaryResult<WebViewPackageInfo> fromJson(
    Map<String, dynamic> json,
  ) {
    return WebViewPackageInfo.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WebViewPackageInfo].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WebViewPackageInfo, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      versionNamePointer => ZorphyLens<WebViewPackageInfo, Object?>(
        path: versionNamePointer,
        get: (root) => root.versionName,
        set: (root, value) => root.copyWith(versionName: value as String?),
      ),
      packageNamePointer => ZorphyLens<WebViewPackageInfo, Object?>(
        path: packageNamePointer,
        get: (root) => root.packageName,
        set: (root, value) => root.copyWith(packageName: value as String?),
      ),
      _ => null,
    };
  }
}

abstract interface class WebViewPackageInfoCopyWith {
  WebViewPackageInfo call({String? versionName, String? packageName});
}

final class _WebViewPackageInfoCopyWith implements WebViewPackageInfoCopyWith {
  const _WebViewPackageInfoCopyWith(this._value);

  final WebViewPackageInfo _value;

  @override
  WebViewPackageInfo call({
    Object? versionName = _sentinel,
    Object? packageName = _sentinel,
  }) {
    _value;
    return WebViewPackageInfo.fromTrusted(
      versionName: _zorphyCopyWithIdentical(versionName, _sentinel)
          ? _value.versionName
          : versionName as String?,
      packageName: _zorphyCopyWithIdentical(packageName, _sentinel)
          ? _value.packageName
          : packageName as String?,
    );
  }
}

class WebViewPackageInfoMockData {
  WebViewPackageInfoMockData._();

  static WebViewPackageInfo single({int seed = 0, int depth = 0}) {
    return WebViewPackageInfo.fromTrusted(
      versionName: 'versionname-${seed}',
      packageName: 'packagename-${seed}',
    );
  }

  static WebViewPackageInfo? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WebViewPackageInfo> list({int count = 10}) {
    return List<WebViewPackageInfo>.generate(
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

/// Typed lenses over [WebViewPackageInfo] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WebViewPackageInfo.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WebViewPackageInfoLenses {
  const WebViewPackageInfoLenses();

  ZorphyLens<WebViewPackageInfo, String?> get versionName =>
      const ZorphyLens<WebViewPackageInfo, String?>(
        path: WebViewPackageInfo.versionNamePointer,
        get: _getVersionName,
        set: _setVersionName,
      );

  static String? _getVersionName(WebViewPackageInfo root) => root.versionName;

  static WebViewPackageInfo _setVersionName(
    WebViewPackageInfo root,
    String? value,
  ) => root.copyWith(versionName: value);

  ZorphyLens<WebViewPackageInfo, String?> get packageName =>
      const ZorphyLens<WebViewPackageInfo, String?>(
        path: WebViewPackageInfo.packageNamePointer,
        get: _getPackageName,
        set: _setPackageName,
      );

  static String? _getPackageName(WebViewPackageInfo root) => root.packageName;

  static WebViewPackageInfo _setPackageName(
    WebViewPackageInfo root,
    String? value,
  ) => root.copyWith(packageName: value);
}

/// Typed field descriptors over [WebViewPackageInfo] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WebViewPackageInfoFields.all`.
abstract final class WebViewPackageInfoFields {
  static const ZorphyField<WebViewPackageInfo, String?> versionName =
      ZorphyField<WebViewPackageInfo, String?>(
        name: 'versionName',
        jsonKey: 'versionName',
        pointer: WebViewPackageInfo.versionNamePointer,
        get: _getVersionName,
        set: _setVersionName,
      );

  static const ZorphyField<WebViewPackageInfo, String?> packageName =
      ZorphyField<WebViewPackageInfo, String?>(
        name: 'packageName',
        jsonKey: 'packageName',
        pointer: WebViewPackageInfo.packageNamePointer,
        get: _getPackageName,
        set: _setPackageName,
      );

  static final List<ZorphyField<WebViewPackageInfo, Object?>> all =
      List.unmodifiable([versionName.asObject, packageName.asObject]);

  static String? _getVersionName(WebViewPackageInfo root) => root.versionName;

  static WebViewPackageInfo _setVersionName(
    WebViewPackageInfo root,
    String? value,
  ) => root.copyWith(versionName: value);

  static String? _getPackageName(WebViewPackageInfo root) => root.packageName;

  static WebViewPackageInfo _setPackageName(
    WebViewPackageInfo root,
    String? value,
  ) => root.copyWith(packageName: value);
}
