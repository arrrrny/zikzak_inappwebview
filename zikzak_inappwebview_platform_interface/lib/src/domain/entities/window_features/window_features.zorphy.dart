// dart format width=80
part of 'window_features.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class WindowFeatures
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const WindowFeatures.fromTrusted({
    this.allowsResizing,
    this.height,
    this.menuBarVisibility,
    this.statusBarVisibility,
    this.toolbarsVisibility,
    this.width,
    this.x,
    this.y,
  });

  final bool? allowsResizing;

  final double? height;

  final bool? menuBarVisibility;

  final bool? statusBarVisibility;

  final bool? toolbarsVisibility;

  final double? width;

  final double? x;

  final double? y;

  static const WindowFeaturesLenses lenses = WindowFeaturesLenses();

  static const String allowsResizingPointer = '/allowsResizing';

  static const String heightPointer = '/height';

  static const String menuBarVisibilityPointer = '/menuBarVisibility';

  static const String statusBarVisibilityPointer = '/statusBarVisibility';

  static const String toolbarsVisibilityPointer = '/toolbarsVisibility';

  static const String widthPointer = '/width';

  static const String xPointer = '/x';

  static const String yPointer = '/y';

  WindowFeaturesCopyWith get copyWith => _WindowFeaturesCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WindowFeatures &&
        this.allowsResizing == other.allowsResizing &&
        this.height == other.height &&
        this.menuBarVisibility == other.menuBarVisibility &&
        this.statusBarVisibility == other.statusBarVisibility &&
        this.toolbarsVisibility == other.toolbarsVisibility &&
        this.width == other.width &&
        this.x == other.x &&
        this.y == other.y;
  }

  @override
  int get hashCode => Object.hashAll([
    allowsResizing,
    height,
    menuBarVisibility,
    statusBarVisibility,
    toolbarsVisibility,
    width,
    x,
    y,
  ]);

  @override
  String toString() =>
      'WindowFeatures(allowsResizing: ${allowsResizing}, height: ${height}, menuBarVisibility: ${menuBarVisibility}, statusBarVisibility: ${statusBarVisibility}, toolbarsVisibility: ${toolbarsVisibility}, width: ${width}, x: ${x}, y: ${y})';

  static ZorphyBoundaryResult<WindowFeatures> fromWire(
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
      return BoundaryErr<WindowFeatures>(
        targetType: 'WindowFeatures',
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
          'allowsResizing',
          'height',
          'menuBarVisibility',
          'statusBarVisibility',
          'toolbarsVisibility',
          'width',
          'x',
          'y',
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
    final Object? raw_allowsResizing = rawMap['allowsResizing'];
    bool? _allowsResizing;
    if (raw_allowsResizing != null) {
      _allowsResizing = _boundaryAs<bool>(
        raw_allowsResizing,
        allowsResizingPointer,
        violations,
      );
    }
    final Object? raw_height = rawMap['height'];
    double? _height;
    if (raw_height != null) {
      _height = _boundaryDouble(raw_height, heightPointer, violations);
    }
    final Object? raw_menuBarVisibility = rawMap['menuBarVisibility'];
    bool? _menuBarVisibility;
    if (raw_menuBarVisibility != null) {
      _menuBarVisibility = _boundaryAs<bool>(
        raw_menuBarVisibility,
        menuBarVisibilityPointer,
        violations,
      );
    }
    final Object? raw_statusBarVisibility = rawMap['statusBarVisibility'];
    bool? _statusBarVisibility;
    if (raw_statusBarVisibility != null) {
      _statusBarVisibility = _boundaryAs<bool>(
        raw_statusBarVisibility,
        statusBarVisibilityPointer,
        violations,
      );
    }
    final Object? raw_toolbarsVisibility = rawMap['toolbarsVisibility'];
    bool? _toolbarsVisibility;
    if (raw_toolbarsVisibility != null) {
      _toolbarsVisibility = _boundaryAs<bool>(
        raw_toolbarsVisibility,
        toolbarsVisibilityPointer,
        violations,
      );
    }
    final Object? raw_width = rawMap['width'];
    double? _width;
    if (raw_width != null) {
      _width = _boundaryDouble(raw_width, widthPointer, violations);
    }
    final Object? raw_x = rawMap['x'];
    double? _x;
    if (raw_x != null) {
      _x = _boundaryDouble(raw_x, xPointer, violations);
    }
    final Object? raw_y = rawMap['y'];
    double? _y;
    if (raw_y != null) {
      _y = _boundaryDouble(raw_y, yPointer, violations);
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<WindowFeatures>(
        targetType: 'WindowFeatures',
        violations: violations,
      );
    }
    return BoundaryOk<WindowFeatures>(
      WindowFeatures.fromTrusted(
        allowsResizing: _allowsResizing,
        height: _height,
        menuBarVisibility: _menuBarVisibility,
        statusBarVisibility: _statusBarVisibility,
        toolbarsVisibility: _toolbarsVisibility,
        width: _width,
        x: _x,
        y: _y,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding WindowFeatures',
      );
    }
    final map = <String, Object?>{};
    final _allowsResizing = this.allowsResizing;
    if (_allowsResizing != null) {
      map['allowsResizing'] = _allowsResizing;
    }
    final _height = this.height;
    if (_height != null) {
      map['height'] = _height;
    }
    final _menuBarVisibility = this.menuBarVisibility;
    if (_menuBarVisibility != null) {
      map['menuBarVisibility'] = _menuBarVisibility;
    }
    final _statusBarVisibility = this.statusBarVisibility;
    if (_statusBarVisibility != null) {
      map['statusBarVisibility'] = _statusBarVisibility;
    }
    final _toolbarsVisibility = this.toolbarsVisibility;
    if (_toolbarsVisibility != null) {
      map['toolbarsVisibility'] = _toolbarsVisibility;
    }
    final _width = this.width;
    if (_width != null) {
      map['width'] = _width;
    }
    final _x = this.x;
    if (_x != null) {
      map['x'] = _x;
    }
    final _y = this.y;
    if (_y != null) {
      map['y'] = _y;
    }
    return map;
  }

  static ZorphyBoundaryResult<WindowFeatures> fromJson(
    Map<String, dynamic> json,
  ) {
    return WindowFeatures.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [WindowFeatures].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<WindowFeatures, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      allowsResizingPointer => ZorphyLens<WindowFeatures, Object?>(
        path: allowsResizingPointer,
        get: (root) => root.allowsResizing,
        set: (root, value) => root.copyWith(allowsResizing: value as bool?),
      ),
      heightPointer => ZorphyLens<WindowFeatures, Object?>(
        path: heightPointer,
        get: (root) => root.height,
        set: (root, value) => root.copyWith(height: value as double?),
      ),
      menuBarVisibilityPointer => ZorphyLens<WindowFeatures, Object?>(
        path: menuBarVisibilityPointer,
        get: (root) => root.menuBarVisibility,
        set: (root, value) => root.copyWith(menuBarVisibility: value as bool?),
      ),
      statusBarVisibilityPointer => ZorphyLens<WindowFeatures, Object?>(
        path: statusBarVisibilityPointer,
        get: (root) => root.statusBarVisibility,
        set: (root, value) =>
            root.copyWith(statusBarVisibility: value as bool?),
      ),
      toolbarsVisibilityPointer => ZorphyLens<WindowFeatures, Object?>(
        path: toolbarsVisibilityPointer,
        get: (root) => root.toolbarsVisibility,
        set: (root, value) => root.copyWith(toolbarsVisibility: value as bool?),
      ),
      widthPointer => ZorphyLens<WindowFeatures, Object?>(
        path: widthPointer,
        get: (root) => root.width,
        set: (root, value) => root.copyWith(width: value as double?),
      ),
      xPointer => ZorphyLens<WindowFeatures, Object?>(
        path: xPointer,
        get: (root) => root.x,
        set: (root, value) => root.copyWith(x: value as double?),
      ),
      yPointer => ZorphyLens<WindowFeatures, Object?>(
        path: yPointer,
        get: (root) => root.y,
        set: (root, value) => root.copyWith(y: value as double?),
      ),
      _ => null,
    };
  }
}

abstract interface class WindowFeaturesCopyWith {
  WindowFeatures call({
    bool? allowsResizing,
    double? height,
    bool? menuBarVisibility,
    bool? statusBarVisibility,
    bool? toolbarsVisibility,
    double? width,
    double? x,
    double? y,
  });
}

final class _WindowFeaturesCopyWith implements WindowFeaturesCopyWith {
  const _WindowFeaturesCopyWith(this._value);

  final WindowFeatures _value;

  @override
  WindowFeatures call({
    Object? allowsResizing = _sentinel,
    Object? height = _sentinel,
    Object? menuBarVisibility = _sentinel,
    Object? statusBarVisibility = _sentinel,
    Object? toolbarsVisibility = _sentinel,
    Object? width = _sentinel,
    Object? x = _sentinel,
    Object? y = _sentinel,
  }) {
    _value;
    return WindowFeatures.fromTrusted(
      allowsResizing: _zorphyCopyWithIdentical(allowsResizing, _sentinel)
          ? _value.allowsResizing
          : allowsResizing as bool?,
      height: _zorphyCopyWithIdentical(height, _sentinel)
          ? _value.height
          : height as double?,
      menuBarVisibility: _zorphyCopyWithIdentical(menuBarVisibility, _sentinel)
          ? _value.menuBarVisibility
          : menuBarVisibility as bool?,
      statusBarVisibility:
          _zorphyCopyWithIdentical(statusBarVisibility, _sentinel)
          ? _value.statusBarVisibility
          : statusBarVisibility as bool?,
      toolbarsVisibility:
          _zorphyCopyWithIdentical(toolbarsVisibility, _sentinel)
          ? _value.toolbarsVisibility
          : toolbarsVisibility as bool?,
      width: _zorphyCopyWithIdentical(width, _sentinel)
          ? _value.width
          : width as double?,
      x: _zorphyCopyWithIdentical(x, _sentinel) ? _value.x : x as double?,
      y: _zorphyCopyWithIdentical(y, _sentinel) ? _value.y : y as double?,
    );
  }
}

class WindowFeaturesMockData {
  WindowFeaturesMockData._();

  static WindowFeatures single({int seed = 0, int depth = 0}) {
    return WindowFeatures.fromTrusted(
      allowsResizing: (seed + 611) % 2 == 0,
      height: (seed % 97 + 703).toDouble() + 0.5,
      menuBarVisibility: seed.isEven,
      statusBarVisibility: (seed + 867) % 2 == 0,
      toolbarsVisibility: seed.isEven,
      width: (seed % 97 + 854).toDouble() + 0.5,
      x: (seed % 97 + 120).toDouble() + 0.5,
      y: (seed % 97 + 121).toDouble() + 0.5,
    );
  }

  static WindowFeatures? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<WindowFeatures> list({int count = 10}) {
    return List<WindowFeatures>.generate(count, (index) => single(seed: index));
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

double? _boundaryDouble(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is double) return value;
  if (value is num) return value.toDouble();
  violations.add(
    FieldViolation(
      path: path,
      expected: 'double',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [WindowFeatures] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `WindowFeatures.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class WindowFeaturesLenses {
  const WindowFeaturesLenses();

  ZorphyLens<WindowFeatures, bool?> get allowsResizing =>
      const ZorphyLens<WindowFeatures, bool?>(
        path: WindowFeatures.allowsResizingPointer,
        get: _getAllowsResizing,
        set: _setAllowsResizing,
      );

  static bool? _getAllowsResizing(WindowFeatures root) => root.allowsResizing;

  static WindowFeatures _setAllowsResizing(WindowFeatures root, bool? value) =>
      root.copyWith(allowsResizing: value);

  ZorphyLens<WindowFeatures, double?> get height =>
      const ZorphyLens<WindowFeatures, double?>(
        path: WindowFeatures.heightPointer,
        get: _getHeight,
        set: _setHeight,
      );

  static double? _getHeight(WindowFeatures root) => root.height;

  static WindowFeatures _setHeight(WindowFeatures root, double? value) =>
      root.copyWith(height: value);

  ZorphyLens<WindowFeatures, bool?> get menuBarVisibility =>
      const ZorphyLens<WindowFeatures, bool?>(
        path: WindowFeatures.menuBarVisibilityPointer,
        get: _getMenuBarVisibility,
        set: _setMenuBarVisibility,
      );

  static bool? _getMenuBarVisibility(WindowFeatures root) =>
      root.menuBarVisibility;

  static WindowFeatures _setMenuBarVisibility(
    WindowFeatures root,
    bool? value,
  ) => root.copyWith(menuBarVisibility: value);

  ZorphyLens<WindowFeatures, bool?> get statusBarVisibility =>
      const ZorphyLens<WindowFeatures, bool?>(
        path: WindowFeatures.statusBarVisibilityPointer,
        get: _getStatusBarVisibility,
        set: _setStatusBarVisibility,
      );

  static bool? _getStatusBarVisibility(WindowFeatures root) =>
      root.statusBarVisibility;

  static WindowFeatures _setStatusBarVisibility(
    WindowFeatures root,
    bool? value,
  ) => root.copyWith(statusBarVisibility: value);

  ZorphyLens<WindowFeatures, bool?> get toolbarsVisibility =>
      const ZorphyLens<WindowFeatures, bool?>(
        path: WindowFeatures.toolbarsVisibilityPointer,
        get: _getToolbarsVisibility,
        set: _setToolbarsVisibility,
      );

  static bool? _getToolbarsVisibility(WindowFeatures root) =>
      root.toolbarsVisibility;

  static WindowFeatures _setToolbarsVisibility(
    WindowFeatures root,
    bool? value,
  ) => root.copyWith(toolbarsVisibility: value);

  ZorphyLens<WindowFeatures, double?> get width =>
      const ZorphyLens<WindowFeatures, double?>(
        path: WindowFeatures.widthPointer,
        get: _getWidth,
        set: _setWidth,
      );

  static double? _getWidth(WindowFeatures root) => root.width;

  static WindowFeatures _setWidth(WindowFeatures root, double? value) =>
      root.copyWith(width: value);

  ZorphyLens<WindowFeatures, double?> get x =>
      const ZorphyLens<WindowFeatures, double?>(
        path: WindowFeatures.xPointer,
        get: _getX,
        set: _setX,
      );

  static double? _getX(WindowFeatures root) => root.x;

  static WindowFeatures _setX(WindowFeatures root, double? value) =>
      root.copyWith(x: value);

  ZorphyLens<WindowFeatures, double?> get y =>
      const ZorphyLens<WindowFeatures, double?>(
        path: WindowFeatures.yPointer,
        get: _getY,
        set: _setY,
      );

  static double? _getY(WindowFeatures root) => root.y;

  static WindowFeatures _setY(WindowFeatures root, double? value) =>
      root.copyWith(y: value);
}

/// Typed field descriptors over [WindowFeatures] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `WindowFeaturesFields.all`.
abstract final class WindowFeaturesFields {
  static const ZorphyField<WindowFeatures, bool?> allowsResizing =
      ZorphyField<WindowFeatures, bool?>(
        name: 'allowsResizing',
        jsonKey: 'allowsResizing',
        pointer: WindowFeatures.allowsResizingPointer,
        get: _getAllowsResizing,
        set: _setAllowsResizing,
      );

  static const ZorphyField<WindowFeatures, double?> height =
      ZorphyField<WindowFeatures, double?>(
        name: 'height',
        jsonKey: 'height',
        pointer: WindowFeatures.heightPointer,
        get: _getHeight,
        set: _setHeight,
      );

  static const ZorphyField<WindowFeatures, bool?> menuBarVisibility =
      ZorphyField<WindowFeatures, bool?>(
        name: 'menuBarVisibility',
        jsonKey: 'menuBarVisibility',
        pointer: WindowFeatures.menuBarVisibilityPointer,
        get: _getMenuBarVisibility,
        set: _setMenuBarVisibility,
      );

  static const ZorphyField<WindowFeatures, bool?> statusBarVisibility =
      ZorphyField<WindowFeatures, bool?>(
        name: 'statusBarVisibility',
        jsonKey: 'statusBarVisibility',
        pointer: WindowFeatures.statusBarVisibilityPointer,
        get: _getStatusBarVisibility,
        set: _setStatusBarVisibility,
      );

  static const ZorphyField<WindowFeatures, bool?> toolbarsVisibility =
      ZorphyField<WindowFeatures, bool?>(
        name: 'toolbarsVisibility',
        jsonKey: 'toolbarsVisibility',
        pointer: WindowFeatures.toolbarsVisibilityPointer,
        get: _getToolbarsVisibility,
        set: _setToolbarsVisibility,
      );

  static const ZorphyField<WindowFeatures, double?> width =
      ZorphyField<WindowFeatures, double?>(
        name: 'width',
        jsonKey: 'width',
        pointer: WindowFeatures.widthPointer,
        get: _getWidth,
        set: _setWidth,
      );

  static const ZorphyField<WindowFeatures, double?> x =
      ZorphyField<WindowFeatures, double?>(
        name: 'x',
        jsonKey: 'x',
        pointer: WindowFeatures.xPointer,
        get: _getX,
        set: _setX,
      );

  static const ZorphyField<WindowFeatures, double?> y =
      ZorphyField<WindowFeatures, double?>(
        name: 'y',
        jsonKey: 'y',
        pointer: WindowFeatures.yPointer,
        get: _getY,
        set: _setY,
      );

  static final List<ZorphyField<WindowFeatures, Object?>> all =
      List.unmodifiable([
        allowsResizing.asObject,
        height.asObject,
        menuBarVisibility.asObject,
        statusBarVisibility.asObject,
        toolbarsVisibility.asObject,
        width.asObject,
        x.asObject,
        y.asObject,
      ]);

  static bool? _getAllowsResizing(WindowFeatures root) => root.allowsResizing;

  static WindowFeatures _setAllowsResizing(WindowFeatures root, bool? value) =>
      root.copyWith(allowsResizing: value);

  static double? _getHeight(WindowFeatures root) => root.height;

  static WindowFeatures _setHeight(WindowFeatures root, double? value) =>
      root.copyWith(height: value);

  static bool? _getMenuBarVisibility(WindowFeatures root) =>
      root.menuBarVisibility;

  static WindowFeatures _setMenuBarVisibility(
    WindowFeatures root,
    bool? value,
  ) => root.copyWith(menuBarVisibility: value);

  static bool? _getStatusBarVisibility(WindowFeatures root) =>
      root.statusBarVisibility;

  static WindowFeatures _setStatusBarVisibility(
    WindowFeatures root,
    bool? value,
  ) => root.copyWith(statusBarVisibility: value);

  static bool? _getToolbarsVisibility(WindowFeatures root) =>
      root.toolbarsVisibility;

  static WindowFeatures _setToolbarsVisibility(
    WindowFeatures root,
    bool? value,
  ) => root.copyWith(toolbarsVisibility: value);

  static double? _getWidth(WindowFeatures root) => root.width;

  static WindowFeatures _setWidth(WindowFeatures root, double? value) =>
      root.copyWith(width: value);

  static double? _getX(WindowFeatures root) => root.x;

  static WindowFeatures _setX(WindowFeatures root, double? value) =>
      root.copyWith(x: value);

  static double? _getY(WindowFeatures root) => root.y;

  static WindowFeatures _setY(WindowFeatures root, double? value) =>
      root.copyWith(y: value);
}
