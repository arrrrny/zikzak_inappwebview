// dart format width=80
part of 'pdf_configuration.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class PDFConfiguration
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$PDFConfigurationRich {
  const PDFConfiguration.fromTrusted({
    this.rectWire,
    this.pageSizeWire,
    this.marginsWire,
    this.orientationWire,
  });

  final Object? rectWire;

  final Object? pageSizeWire;

  final Object? marginsWire;

  final Object? orientationWire;

  static const PDFConfigurationLenses lenses = PDFConfigurationLenses();

  static const String rectWirePointer = '/rect';

  static const String pageSizeWirePointer = '/pageSize';

  static const String marginsWirePointer = '/margins';

  static const String orientationWirePointer = '/orientation';

  PDFConfigurationCopyWith get copyWith => _PDFConfigurationCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PDFConfiguration &&
        this.rectWire == other.rectWire &&
        this.pageSizeWire == other.pageSizeWire &&
        this.marginsWire == other.marginsWire &&
        this.orientationWire == other.orientationWire;
  }

  @override
  int get hashCode =>
      Object.hashAll([rectWire, pageSizeWire, marginsWire, orientationWire]);

  @override
  String toString() =>
      'PDFConfiguration(rectWire: ${rectWire}, pageSizeWire: ${pageSizeWire}, marginsWire: ${marginsWire}, orientationWire: ${orientationWire})';

  InAppWebViewRect? get rect => _rectFromJson(rectWire);

  Size? get pageSize => _pageSizeFromJson(pageSizeWire);

  EdgeInsets? get margins => _marginsFromJson(marginsWire);

  PrintJobOrientation? get orientation => _orientationFromJson(orientationWire);

  static ZorphyBoundaryResult<PDFConfiguration> fromWire(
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
      return BoundaryErr<PDFConfiguration>(
        targetType: 'PDFConfiguration',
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
          'rect',
          'pageSize',
          'margins',
          'orientation',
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
    final Object? raw_rectWire = rawMap['rect'];
    Object? _rectWire;
    if (raw_rectWire != null) {
      _rectWire = _boundaryAs<Object>(
        raw_rectWire,
        rectWirePointer,
        violations,
      );
    }
    final Object? raw_pageSizeWire = rawMap['pageSize'];
    Object? _pageSizeWire;
    if (raw_pageSizeWire != null) {
      _pageSizeWire = _boundaryAs<Object>(
        raw_pageSizeWire,
        pageSizeWirePointer,
        violations,
      );
    }
    final Object? raw_marginsWire = rawMap['margins'];
    Object? _marginsWire;
    if (raw_marginsWire != null) {
      _marginsWire = _boundaryAs<Object>(
        raw_marginsWire,
        marginsWirePointer,
        violations,
      );
    }
    final Object? raw_orientationWire = rawMap['orientation'];
    Object? _orientationWire;
    if (raw_orientationWire != null) {
      _orientationWire = _boundaryAs<Object>(
        raw_orientationWire,
        orientationWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<PDFConfiguration>(
        targetType: 'PDFConfiguration',
        violations: violations,
      );
    }
    return BoundaryOk<PDFConfiguration>(
      PDFConfiguration.fromTrusted(
        rectWire: _rectWire,
        pageSizeWire: _pageSizeWire,
        marginsWire: _marginsWire,
        orientationWire: _orientationWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding PDFConfiguration',
      );
    }
    final map = <String, Object?>{};
    final _rectWire = this.rectWire;
    if (_rectWire != null) {
      map['rect'] = _rectWire;
    }
    final _pageSizeWire = this.pageSizeWire;
    if (_pageSizeWire != null) {
      map['pageSize'] = _pageSizeWire;
    }
    final _marginsWire = this.marginsWire;
    if (_marginsWire != null) {
      map['margins'] = _marginsWire;
    }
    final _orientationWire = this.orientationWire;
    if (_orientationWire != null) {
      map['orientation'] = _orientationWire;
    }
    return map;
  }

  static ZorphyBoundaryResult<PDFConfiguration> fromJson(
    Map<String, dynamic> json,
  ) {
    return PDFConfiguration.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [PDFConfiguration].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<PDFConfiguration, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      rectWirePointer => ZorphyLens<PDFConfiguration, Object?>(
        path: rectWirePointer,
        get: (root) => root.rectWire,
        set: (root, value) => root.copyWith(rectWire: value as Object?),
      ),
      pageSizeWirePointer => ZorphyLens<PDFConfiguration, Object?>(
        path: pageSizeWirePointer,
        get: (root) => root.pageSizeWire,
        set: (root, value) => root.copyWith(pageSizeWire: value as Object?),
      ),
      marginsWirePointer => ZorphyLens<PDFConfiguration, Object?>(
        path: marginsWirePointer,
        get: (root) => root.marginsWire,
        set: (root, value) => root.copyWith(marginsWire: value as Object?),
      ),
      orientationWirePointer => ZorphyLens<PDFConfiguration, Object?>(
        path: orientationWirePointer,
        get: (root) => root.orientationWire,
        set: (root, value) => root.copyWith(orientationWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class PDFConfigurationCopyWith {
  PDFConfiguration call({
    Object? rectWire,
    Object? pageSizeWire,
    Object? marginsWire,
    Object? orientationWire,
  });
}

final class _PDFConfigurationCopyWith implements PDFConfigurationCopyWith {
  const _PDFConfigurationCopyWith(this._value);

  final PDFConfiguration _value;

  @override
  PDFConfiguration call({
    Object? rectWire = _sentinel,
    Object? pageSizeWire = _sentinel,
    Object? marginsWire = _sentinel,
    Object? orientationWire = _sentinel,
  }) {
    _value;
    return PDFConfiguration.fromTrusted(
      rectWire: _zorphyCopyWithIdentical(rectWire, _sentinel)
          ? _value.rectWire
          : rectWire as Object?,
      pageSizeWire: _zorphyCopyWithIdentical(pageSizeWire, _sentinel)
          ? _value.pageSizeWire
          : pageSizeWire as Object?,
      marginsWire: _zorphyCopyWithIdentical(marginsWire, _sentinel)
          ? _value.marginsWire
          : marginsWire as Object?,
      orientationWire: _zorphyCopyWithIdentical(orientationWire, _sentinel)
          ? _value.orientationWire
          : orientationWire as Object?,
    );
  }
}

class PDFConfigurationMockData {
  PDFConfigurationMockData._();

  static PDFConfiguration single({int seed = 0, int depth = 0}) {
    return PDFConfiguration.fromTrusted();
  }

  static PDFConfiguration? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<PDFConfiguration> list({int count = 10}) {
    return List<PDFConfiguration>.generate(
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

/// Typed lenses over [PDFConfiguration] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `PDFConfiguration.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class PDFConfigurationLenses {
  const PDFConfigurationLenses();

  ZorphyLens<PDFConfiguration, Object?> get rectWire =>
      const ZorphyLens<PDFConfiguration, Object?>(
        path: PDFConfiguration.rectWirePointer,
        get: _getRectWire,
        set: _setRectWire,
      );

  static Object? _getRectWire(PDFConfiguration root) => root.rectWire;

  static PDFConfiguration _setRectWire(PDFConfiguration root, Object? value) =>
      root.copyWith(rectWire: value);

  ZorphyLens<PDFConfiguration, Object?> get pageSizeWire =>
      const ZorphyLens<PDFConfiguration, Object?>(
        path: PDFConfiguration.pageSizeWirePointer,
        get: _getPageSizeWire,
        set: _setPageSizeWire,
      );

  static Object? _getPageSizeWire(PDFConfiguration root) => root.pageSizeWire;

  static PDFConfiguration _setPageSizeWire(
    PDFConfiguration root,
    Object? value,
  ) => root.copyWith(pageSizeWire: value);

  ZorphyLens<PDFConfiguration, Object?> get marginsWire =>
      const ZorphyLens<PDFConfiguration, Object?>(
        path: PDFConfiguration.marginsWirePointer,
        get: _getMarginsWire,
        set: _setMarginsWire,
      );

  static Object? _getMarginsWire(PDFConfiguration root) => root.marginsWire;

  static PDFConfiguration _setMarginsWire(
    PDFConfiguration root,
    Object? value,
  ) => root.copyWith(marginsWire: value);

  ZorphyLens<PDFConfiguration, Object?> get orientationWire =>
      const ZorphyLens<PDFConfiguration, Object?>(
        path: PDFConfiguration.orientationWirePointer,
        get: _getOrientationWire,
        set: _setOrientationWire,
      );

  static Object? _getOrientationWire(PDFConfiguration root) =>
      root.orientationWire;

  static PDFConfiguration _setOrientationWire(
    PDFConfiguration root,
    Object? value,
  ) => root.copyWith(orientationWire: value);
}

/// Typed field descriptors over [PDFConfiguration] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `PDFConfigurationFields.all`.
abstract final class PDFConfigurationFields {
  static const ZorphyField<PDFConfiguration, Object?> rectWire =
      ZorphyField<PDFConfiguration, Object?>(
        name: 'rectWire',
        jsonKey: 'rect',
        pointer: PDFConfiguration.rectWirePointer,
        wireName: 'rect',
        get: _getRectWire,
        set: _setRectWire,
      );

  static const ZorphyField<PDFConfiguration, Object?> pageSizeWire =
      ZorphyField<PDFConfiguration, Object?>(
        name: 'pageSizeWire',
        jsonKey: 'pageSize',
        pointer: PDFConfiguration.pageSizeWirePointer,
        wireName: 'pageSize',
        get: _getPageSizeWire,
        set: _setPageSizeWire,
      );

  static const ZorphyField<PDFConfiguration, Object?> marginsWire =
      ZorphyField<PDFConfiguration, Object?>(
        name: 'marginsWire',
        jsonKey: 'margins',
        pointer: PDFConfiguration.marginsWirePointer,
        wireName: 'margins',
        get: _getMarginsWire,
        set: _setMarginsWire,
      );

  static const ZorphyField<PDFConfiguration, Object?> orientationWire =
      ZorphyField<PDFConfiguration, Object?>(
        name: 'orientationWire',
        jsonKey: 'orientation',
        pointer: PDFConfiguration.orientationWirePointer,
        wireName: 'orientation',
        get: _getOrientationWire,
        set: _setOrientationWire,
      );

  static final List<ZorphyField<PDFConfiguration, Object?>> all =
      List.unmodifiable([
        rectWire.asObject,
        pageSizeWire.asObject,
        marginsWire.asObject,
        orientationWire.asObject,
      ]);

  static Object? _getRectWire(PDFConfiguration root) => root.rectWire;

  static PDFConfiguration _setRectWire(PDFConfiguration root, Object? value) =>
      root.copyWith(rectWire: value);

  static Object? _getPageSizeWire(PDFConfiguration root) => root.pageSizeWire;

  static PDFConfiguration _setPageSizeWire(
    PDFConfiguration root,
    Object? value,
  ) => root.copyWith(pageSizeWire: value);

  static Object? _getMarginsWire(PDFConfiguration root) => root.marginsWire;

  static PDFConfiguration _setMarginsWire(
    PDFConfiguration root,
    Object? value,
  ) => root.copyWith(marginsWire: value);

  static Object? _getOrientationWire(PDFConfiguration root) =>
      root.orientationWire;

  static PDFConfiguration _setOrientationWire(
    PDFConfiguration root,
    Object? value,
  ) => root.copyWith(orientationWire: value);
}
