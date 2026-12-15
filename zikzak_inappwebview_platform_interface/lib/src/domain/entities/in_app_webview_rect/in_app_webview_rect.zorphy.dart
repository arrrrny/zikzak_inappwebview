// dart format width=80
part of 'in_app_webview_rect.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class InAppWebViewRect
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  const InAppWebViewRect.fromTrusted({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });

  final double x;

  final double y;

  final double width;

  final double height;

  static const InAppWebViewRectLenses lenses = InAppWebViewRectLenses();

  static const String xPointer = '/x';

  static const String yPointer = '/y';

  static const String widthPointer = '/width';

  static const String heightPointer = '/height';

  InAppWebViewRectCopyWith get copyWith => _InAppWebViewRectCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InAppWebViewRect &&
        this.x == other.x &&
        this.y == other.y &&
        this.width == other.width &&
        this.height == other.height;
  }

  @override
  int get hashCode => Object.hashAll([x, y, width, height]);

  @override
  String toString() =>
      'InAppWebViewRect(x: ${x}, y: ${y}, width: ${width}, height: ${height})';

  static ZorphyBoundaryResult<InAppWebViewRect> fromWire(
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
      return BoundaryErr<InAppWebViewRect>(
        targetType: 'InAppWebViewRect',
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
        if (!<String>{'x', 'y', 'width', 'height'}.contains(key)) {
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
    final Object? raw_x = rawMap['x'];
    final double? _x = _boundaryDouble(raw_x, xPointer, violations);
    final Object? raw_y = rawMap['y'];
    final double? _y = _boundaryDouble(raw_y, yPointer, violations);
    final Object? raw_width = rawMap['width'];
    final double? _width = _boundaryDouble(raw_width, widthPointer, violations);
    final Object? raw_height = rawMap['height'];
    final double? _height = _boundaryDouble(
      raw_height,
      heightPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<InAppWebViewRect>(
        targetType: 'InAppWebViewRect',
        violations: violations,
      );
    }
    return BoundaryOk<InAppWebViewRect>(
      InAppWebViewRect.fromTrusted(
        x: _x!,
        y: _y!,
        width: _width!,
        height: _height!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding InAppWebViewRect',
      );
    }
    final map = <String, Object?>{};
    map['x'] = this.x;
    map['y'] = this.y;
    map['width'] = this.width;
    map['height'] = this.height;
    return map;
  }

  static ZorphyBoundaryResult<InAppWebViewRect> fromJson(
    Map<String, dynamic> json,
  ) {
    return InAppWebViewRect.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [InAppWebViewRect].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<InAppWebViewRect, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      xPointer => ZorphyLens<InAppWebViewRect, Object?>(
        path: xPointer,
        get: (root) => root.x,
        set: (root, value) => root.copyWith(x: value as double),
      ),
      yPointer => ZorphyLens<InAppWebViewRect, Object?>(
        path: yPointer,
        get: (root) => root.y,
        set: (root, value) => root.copyWith(y: value as double),
      ),
      widthPointer => ZorphyLens<InAppWebViewRect, Object?>(
        path: widthPointer,
        get: (root) => root.width,
        set: (root, value) => root.copyWith(width: value as double),
      ),
      heightPointer => ZorphyLens<InAppWebViewRect, Object?>(
        path: heightPointer,
        get: (root) => root.height,
        set: (root, value) => root.copyWith(height: value as double),
      ),
      _ => null,
    };
  }
}

abstract interface class InAppWebViewRectCopyWith {
  InAppWebViewRect call({double? x, double? y, double? width, double? height});
}

final class _InAppWebViewRectCopyWith implements InAppWebViewRectCopyWith {
  const _InAppWebViewRectCopyWith(this._value);

  final InAppWebViewRect _value;

  @override
  InAppWebViewRect call({Object? x, Object? y, Object? width, Object? height}) {
    _value;
    return InAppWebViewRect.fromTrusted(
      x: x == null ? _value.x : x as double,
      y: y == null ? _value.y : y as double,
      width: width == null ? _value.width : width as double,
      height: height == null ? _value.height : height as double,
    );
  }
}

class InAppWebViewRectMockData {
  InAppWebViewRectMockData._();

  static InAppWebViewRect single({int seed = 0, int depth = 0}) {
    return InAppWebViewRect.fromTrusted(
      x: (seed % 97 + 120).toDouble() + 0.5,
      y: (seed % 97 + 121).toDouble() + 0.5,
      width: (seed % 97 + 854).toDouble() + 0.5,
      height: (seed % 97 + 703).toDouble() + 0.5,
    );
  }

  static InAppWebViewRect? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<InAppWebViewRect> list({int count = 10}) {
    return List<InAppWebViewRect>.generate(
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

/// Typed lenses over [InAppWebViewRect] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `InAppWebViewRect.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class InAppWebViewRectLenses {
  const InAppWebViewRectLenses();

  ZorphyLens<InAppWebViewRect, double> get x =>
      const ZorphyLens<InAppWebViewRect, double>(
        path: InAppWebViewRect.xPointer,
        get: _getX,
        set: _setX,
      );

  static double _getX(InAppWebViewRect root) => root.x;

  static InAppWebViewRect _setX(InAppWebViewRect root, double value) =>
      root.copyWith(x: value);

  ZorphyLens<InAppWebViewRect, double> get y =>
      const ZorphyLens<InAppWebViewRect, double>(
        path: InAppWebViewRect.yPointer,
        get: _getY,
        set: _setY,
      );

  static double _getY(InAppWebViewRect root) => root.y;

  static InAppWebViewRect _setY(InAppWebViewRect root, double value) =>
      root.copyWith(y: value);

  ZorphyLens<InAppWebViewRect, double> get width =>
      const ZorphyLens<InAppWebViewRect, double>(
        path: InAppWebViewRect.widthPointer,
        get: _getWidth,
        set: _setWidth,
      );

  static double _getWidth(InAppWebViewRect root) => root.width;

  static InAppWebViewRect _setWidth(InAppWebViewRect root, double value) =>
      root.copyWith(width: value);

  ZorphyLens<InAppWebViewRect, double> get height =>
      const ZorphyLens<InAppWebViewRect, double>(
        path: InAppWebViewRect.heightPointer,
        get: _getHeight,
        set: _setHeight,
      );

  static double _getHeight(InAppWebViewRect root) => root.height;

  static InAppWebViewRect _setHeight(InAppWebViewRect root, double value) =>
      root.copyWith(height: value);
}

/// Typed field descriptors over [InAppWebViewRect] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `InAppWebViewRectFields.all`.
abstract final class InAppWebViewRectFields {
  static const ZorphyField<InAppWebViewRect, double> x =
      ZorphyField<InAppWebViewRect, double>(
        name: 'x',
        jsonKey: 'x',
        pointer: InAppWebViewRect.xPointer,
        get: _getX,
        set: _setX,
      );

  static const ZorphyField<InAppWebViewRect, double> y =
      ZorphyField<InAppWebViewRect, double>(
        name: 'y',
        jsonKey: 'y',
        pointer: InAppWebViewRect.yPointer,
        get: _getY,
        set: _setY,
      );

  static const ZorphyField<InAppWebViewRect, double> width =
      ZorphyField<InAppWebViewRect, double>(
        name: 'width',
        jsonKey: 'width',
        pointer: InAppWebViewRect.widthPointer,
        get: _getWidth,
        set: _setWidth,
      );

  static const ZorphyField<InAppWebViewRect, double> height =
      ZorphyField<InAppWebViewRect, double>(
        name: 'height',
        jsonKey: 'height',
        pointer: InAppWebViewRect.heightPointer,
        get: _getHeight,
        set: _setHeight,
      );

  static final List<ZorphyField<InAppWebViewRect, Object?>> all =
      List.unmodifiable([
        x.asObject,
        y.asObject,
        width.asObject,
        height.asObject,
      ]);

  static double _getX(InAppWebViewRect root) => root.x;

  static InAppWebViewRect _setX(InAppWebViewRect root, double value) =>
      root.copyWith(x: value);

  static double _getY(InAppWebViewRect root) => root.y;

  static InAppWebViewRect _setY(InAppWebViewRect root, double value) =>
      root.copyWith(y: value);

  static double _getWidth(InAppWebViewRect root) => root.width;

  static InAppWebViewRect _setWidth(InAppWebViewRect root, double value) =>
      root.copyWith(width: value);

  static double _getHeight(InAppWebViewRect root) => root.height;

  static InAppWebViewRect _setHeight(InAppWebViewRect root, double value) =>
      root.copyWith(height: value);
}
