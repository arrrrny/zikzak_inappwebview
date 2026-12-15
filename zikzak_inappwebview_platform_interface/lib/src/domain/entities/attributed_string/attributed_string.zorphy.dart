// dart format width=80
part of 'attributed_string.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class AttributedString
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$AttributedStringRich {
  const AttributedString.fromTrusted({
    required this.string,
    this.backgroundColorWire,
    this.baselineOffset,
    this.expansion,
    this.foregroundColorWire,
    this.kern,
    this.ligature,
    this.obliqueness,
    this.strikethroughColorWire,
    this.strikethroughStyleWire,
    this.strokeColorWire,
    this.strokeWidth,
    this.textEffect,
    this.underlineColorWire,
    this.underlineStyle,
  });

  final String string;

  final Object? backgroundColorWire;

  final double? baselineOffset;

  final double? expansion;

  final Object? foregroundColorWire;

  final double? kern;

  final int? ligature;

  final double? obliqueness;

  final Object? strikethroughColorWire;

  final Object? strikethroughStyleWire;

  final Object? strokeColorWire;

  final double? strokeWidth;

  final AttributedStringTextEffectStyle? textEffect;

  final Object? underlineColorWire;

  final UnderlineStyle? underlineStyle;

  static const AttributedStringLenses lenses = AttributedStringLenses();

  static const String stringPointer = '/string';

  static const String backgroundColorWirePointer = '/backgroundColor';

  static const String baselineOffsetPointer = '/baselineOffset';

  static const String expansionPointer = '/expansion';

  static const String foregroundColorWirePointer = '/foregroundColor';

  static const String kernPointer = '/kern';

  static const String ligaturePointer = '/ligature';

  static const String obliquenessPointer = '/obliqueness';

  static const String strikethroughColorWirePointer = '/strikethroughColor';

  static const String strikethroughStyleWirePointer = '/strikethroughStyle';

  static const String strokeColorWirePointer = '/strokeColor';

  static const String strokeWidthPointer = '/strokeWidth';

  static const String textEffectPointer = '/textEffect';

  static const String underlineColorWirePointer = '/underlineColor';

  static const String underlineStylePointer = '/underlineStyle';

  AttributedStringCopyWith get copyWith => _AttributedStringCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AttributedString &&
        this.string == other.string &&
        this.backgroundColorWire == other.backgroundColorWire &&
        this.baselineOffset == other.baselineOffset &&
        this.expansion == other.expansion &&
        this.foregroundColorWire == other.foregroundColorWire &&
        this.kern == other.kern &&
        this.ligature == other.ligature &&
        this.obliqueness == other.obliqueness &&
        this.strikethroughColorWire == other.strikethroughColorWire &&
        this.strikethroughStyleWire == other.strikethroughStyleWire &&
        this.strokeColorWire == other.strokeColorWire &&
        this.strokeWidth == other.strokeWidth &&
        this.textEffect == other.textEffect &&
        this.underlineColorWire == other.underlineColorWire &&
        this.underlineStyle == other.underlineStyle;
  }

  @override
  int get hashCode => Object.hashAll([
    string,
    backgroundColorWire,
    baselineOffset,
    expansion,
    foregroundColorWire,
    kern,
    ligature,
    obliqueness,
    strikethroughColorWire,
    strikethroughStyleWire,
    strokeColorWire,
    strokeWidth,
    textEffect,
    underlineColorWire,
    underlineStyle,
  ]);

  @override
  String toString() =>
      'AttributedString(string: ${string}, backgroundColorWire: ${backgroundColorWire}, baselineOffset: ${baselineOffset}, expansion: ${expansion}, foregroundColorWire: ${foregroundColorWire}, kern: ${kern}, ligature: ${ligature}, obliqueness: ${obliqueness}, strikethroughColorWire: ${strikethroughColorWire}, strikethroughStyleWire: ${strikethroughStyleWire}, strokeColorWire: ${strokeColorWire}, strokeWidth: ${strokeWidth}, textEffect: ${textEffect}, underlineColorWire: ${underlineColorWire}, underlineStyle: ${underlineStyle})';

  Color? get backgroundColor => _backgroundColorFromJson(backgroundColorWire);

  Color? get foregroundColor => _foregroundColorFromJson(foregroundColorWire);

  Color? get strikethroughColor =>
      _strikethroughColorFromJson(strikethroughColorWire);

  UnderlineStyle? get strikethroughStyle =>
      _strikethroughStyleFromJson(strikethroughStyleWire);

  Color? get strokeColor => _strokeColorFromJson(strokeColorWire);

  Color? get underlineColor => _underlineColorFromJson(underlineColorWire);

  static ZorphyBoundaryResult<AttributedString> fromWire(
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
      return BoundaryErr<AttributedString>(
        targetType: 'AttributedString',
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
          'string',
          'backgroundColor',
          'baselineOffset',
          'expansion',
          'foregroundColor',
          'kern',
          'ligature',
          'obliqueness',
          'strikethroughColor',
          'strikethroughStyle',
          'strokeColor',
          'strokeWidth',
          'textEffect',
          'underlineColor',
          'underlineStyle',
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
    final Object? raw_string = rawMap['string'];
    final String? _string = _boundaryAs<String>(
      raw_string,
      stringPointer,
      violations,
    );
    final Object? raw_backgroundColorWire = rawMap['backgroundColor'];
    Object? _backgroundColorWire;
    if (raw_backgroundColorWire != null) {
      _backgroundColorWire = _boundaryAs<Object>(
        raw_backgroundColorWire,
        backgroundColorWirePointer,
        violations,
      );
    }
    final Object? raw_baselineOffset = rawMap['baselineOffset'];
    double? _baselineOffset;
    if (raw_baselineOffset != null) {
      _baselineOffset = _boundaryDouble(
        raw_baselineOffset,
        baselineOffsetPointer,
        violations,
      );
    }
    final Object? raw_expansion = rawMap['expansion'];
    double? _expansion;
    if (raw_expansion != null) {
      _expansion = _boundaryDouble(raw_expansion, expansionPointer, violations);
    }
    final Object? raw_foregroundColorWire = rawMap['foregroundColor'];
    Object? _foregroundColorWire;
    if (raw_foregroundColorWire != null) {
      _foregroundColorWire = _boundaryAs<Object>(
        raw_foregroundColorWire,
        foregroundColorWirePointer,
        violations,
      );
    }
    final Object? raw_kern = rawMap['kern'];
    double? _kern;
    if (raw_kern != null) {
      _kern = _boundaryDouble(raw_kern, kernPointer, violations);
    }
    final Object? raw_ligature = rawMap['ligature'];
    int? _ligature;
    if (raw_ligature != null) {
      _ligature = _boundaryAs<int>(raw_ligature, ligaturePointer, violations);
    }
    final Object? raw_obliqueness = rawMap['obliqueness'];
    double? _obliqueness;
    if (raw_obliqueness != null) {
      _obliqueness = _boundaryDouble(
        raw_obliqueness,
        obliquenessPointer,
        violations,
      );
    }
    final Object? raw_strikethroughColorWire = rawMap['strikethroughColor'];
    Object? _strikethroughColorWire;
    if (raw_strikethroughColorWire != null) {
      _strikethroughColorWire = _boundaryAs<Object>(
        raw_strikethroughColorWire,
        strikethroughColorWirePointer,
        violations,
      );
    }
    final Object? raw_strikethroughStyleWire = rawMap['strikethroughStyle'];
    Object? _strikethroughStyleWire;
    if (raw_strikethroughStyleWire != null) {
      _strikethroughStyleWire = _boundaryAs<Object>(
        raw_strikethroughStyleWire,
        strikethroughStyleWirePointer,
        violations,
      );
    }
    final Object? raw_strokeColorWire = rawMap['strokeColor'];
    Object? _strokeColorWire;
    if (raw_strokeColorWire != null) {
      _strokeColorWire = _boundaryAs<Object>(
        raw_strokeColorWire,
        strokeColorWirePointer,
        violations,
      );
    }
    final Object? raw_strokeWidth = rawMap['strokeWidth'];
    double? _strokeWidth;
    if (raw_strokeWidth != null) {
      _strokeWidth = _boundaryDouble(
        raw_strokeWidth,
        strokeWidthPointer,
        violations,
      );
    }
    final Object? raw_textEffect = rawMap['textEffect'];
    AttributedStringTextEffectStyle? _textEffect;
    if (raw_textEffect != null) {
      _textEffect = ZorphyPatchWire.enumByName<AttributedStringTextEffectStyle>(
        AttributedStringTextEffectStyle.values,
        raw_textEffect,
        textEffectPointer,
        violations,
      );
    }
    final Object? raw_underlineColorWire = rawMap['underlineColor'];
    Object? _underlineColorWire;
    if (raw_underlineColorWire != null) {
      _underlineColorWire = _boundaryAs<Object>(
        raw_underlineColorWire,
        underlineColorWirePointer,
        violations,
      );
    }
    final Object? raw_underlineStyle = rawMap['underlineStyle'];
    UnderlineStyle? _underlineStyle;
    if (raw_underlineStyle != null) {
      _underlineStyle = ZorphyPatchWire.enumByName<UnderlineStyle>(
        UnderlineStyle.values,
        raw_underlineStyle,
        underlineStylePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<AttributedString>(
        targetType: 'AttributedString',
        violations: violations,
      );
    }
    return BoundaryOk<AttributedString>(
      AttributedString.fromTrusted(
        string: _string!,
        backgroundColorWire: _backgroundColorWire,
        baselineOffset: _baselineOffset,
        expansion: _expansion,
        foregroundColorWire: _foregroundColorWire,
        kern: _kern,
        ligature: _ligature,
        obliqueness: _obliqueness,
        strikethroughColorWire: _strikethroughColorWire,
        strikethroughStyleWire: _strikethroughStyleWire,
        strokeColorWire: _strokeColorWire,
        strokeWidth: _strokeWidth,
        textEffect: _textEffect,
        underlineColorWire: _underlineColorWire,
        underlineStyle: _underlineStyle,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding AttributedString',
      );
    }
    final map = <String, Object?>{};
    map['string'] = this.string;
    final _backgroundColorWire = this.backgroundColorWire;
    if (_backgroundColorWire != null) {
      map['backgroundColor'] = _backgroundColorWire;
    }
    final _baselineOffset = this.baselineOffset;
    if (_baselineOffset != null) {
      map['baselineOffset'] = _baselineOffset;
    }
    final _expansion = this.expansion;
    if (_expansion != null) {
      map['expansion'] = _expansion;
    }
    final _foregroundColorWire = this.foregroundColorWire;
    if (_foregroundColorWire != null) {
      map['foregroundColor'] = _foregroundColorWire;
    }
    final _kern = this.kern;
    if (_kern != null) {
      map['kern'] = _kern;
    }
    final _ligature = this.ligature;
    if (_ligature != null) {
      map['ligature'] = _ligature;
    }
    final _obliqueness = this.obliqueness;
    if (_obliqueness != null) {
      map['obliqueness'] = _obliqueness;
    }
    final _strikethroughColorWire = this.strikethroughColorWire;
    if (_strikethroughColorWire != null) {
      map['strikethroughColor'] = _strikethroughColorWire;
    }
    final _strikethroughStyleWire = this.strikethroughStyleWire;
    if (_strikethroughStyleWire != null) {
      map['strikethroughStyle'] = _strikethroughStyleWire;
    }
    final _strokeColorWire = this.strokeColorWire;
    if (_strokeColorWire != null) {
      map['strokeColor'] = _strokeColorWire;
    }
    final _strokeWidth = this.strokeWidth;
    if (_strokeWidth != null) {
      map['strokeWidth'] = _strokeWidth;
    }
    final _textEffect = this.textEffect;
    if (_textEffect != null) {
      map['textEffect'] = _textEffect.name;
    }
    final _underlineColorWire = this.underlineColorWire;
    if (_underlineColorWire != null) {
      map['underlineColor'] = _underlineColorWire;
    }
    final _underlineStyle = this.underlineStyle;
    if (_underlineStyle != null) {
      map['underlineStyle'] = _underlineStyle.name;
    }
    return map;
  }

  static ZorphyBoundaryResult<AttributedString> fromJson(
    Map<String, dynamic> json,
  ) {
    return AttributedString.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [AttributedString].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<AttributedString, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      stringPointer => ZorphyLens<AttributedString, Object?>(
        path: stringPointer,
        get: (root) => root.string,
        set: (root, value) => root.copyWith(string: value as String),
      ),
      backgroundColorWirePointer => ZorphyLens<AttributedString, Object?>(
        path: backgroundColorWirePointer,
        get: (root) => root.backgroundColorWire,
        set: (root, value) =>
            root.copyWith(backgroundColorWire: value as Object?),
      ),
      baselineOffsetPointer => ZorphyLens<AttributedString, Object?>(
        path: baselineOffsetPointer,
        get: (root) => root.baselineOffset,
        set: (root, value) => root.copyWith(baselineOffset: value as double?),
      ),
      expansionPointer => ZorphyLens<AttributedString, Object?>(
        path: expansionPointer,
        get: (root) => root.expansion,
        set: (root, value) => root.copyWith(expansion: value as double?),
      ),
      foregroundColorWirePointer => ZorphyLens<AttributedString, Object?>(
        path: foregroundColorWirePointer,
        get: (root) => root.foregroundColorWire,
        set: (root, value) =>
            root.copyWith(foregroundColorWire: value as Object?),
      ),
      kernPointer => ZorphyLens<AttributedString, Object?>(
        path: kernPointer,
        get: (root) => root.kern,
        set: (root, value) => root.copyWith(kern: value as double?),
      ),
      ligaturePointer => ZorphyLens<AttributedString, Object?>(
        path: ligaturePointer,
        get: (root) => root.ligature,
        set: (root, value) => root.copyWith(ligature: value as int?),
      ),
      obliquenessPointer => ZorphyLens<AttributedString, Object?>(
        path: obliquenessPointer,
        get: (root) => root.obliqueness,
        set: (root, value) => root.copyWith(obliqueness: value as double?),
      ),
      strikethroughColorWirePointer => ZorphyLens<AttributedString, Object?>(
        path: strikethroughColorWirePointer,
        get: (root) => root.strikethroughColorWire,
        set: (root, value) =>
            root.copyWith(strikethroughColorWire: value as Object?),
      ),
      strikethroughStyleWirePointer => ZorphyLens<AttributedString, Object?>(
        path: strikethroughStyleWirePointer,
        get: (root) => root.strikethroughStyleWire,
        set: (root, value) =>
            root.copyWith(strikethroughStyleWire: value as Object?),
      ),
      strokeColorWirePointer => ZorphyLens<AttributedString, Object?>(
        path: strokeColorWirePointer,
        get: (root) => root.strokeColorWire,
        set: (root, value) => root.copyWith(strokeColorWire: value as Object?),
      ),
      strokeWidthPointer => ZorphyLens<AttributedString, Object?>(
        path: strokeWidthPointer,
        get: (root) => root.strokeWidth,
        set: (root, value) => root.copyWith(strokeWidth: value as double?),
      ),
      textEffectPointer => ZorphyLens<AttributedString, Object?>(
        path: textEffectPointer,
        get: (root) => root.textEffect,
        set: (root, value) => root.copyWith(
          textEffect: value as AttributedStringTextEffectStyle?,
        ),
      ),
      underlineColorWirePointer => ZorphyLens<AttributedString, Object?>(
        path: underlineColorWirePointer,
        get: (root) => root.underlineColorWire,
        set: (root, value) =>
            root.copyWith(underlineColorWire: value as Object?),
      ),
      underlineStylePointer => ZorphyLens<AttributedString, Object?>(
        path: underlineStylePointer,
        get: (root) => root.underlineStyle,
        set: (root, value) =>
            root.copyWith(underlineStyle: value as UnderlineStyle?),
      ),
      _ => null,
    };
  }
}

abstract interface class AttributedStringCopyWith {
  AttributedString call({
    String? string,
    Object? backgroundColorWire,
    double? baselineOffset,
    double? expansion,
    Object? foregroundColorWire,
    double? kern,
    int? ligature,
    double? obliqueness,
    Object? strikethroughColorWire,
    Object? strikethroughStyleWire,
    Object? strokeColorWire,
    double? strokeWidth,
    AttributedStringTextEffectStyle? textEffect,
    Object? underlineColorWire,
    UnderlineStyle? underlineStyle,
  });
}

final class _AttributedStringCopyWith implements AttributedStringCopyWith {
  const _AttributedStringCopyWith(this._value);

  final AttributedString _value;

  @override
  AttributedString call({
    Object? string,
    Object? backgroundColorWire = _sentinel,
    Object? baselineOffset = _sentinel,
    Object? expansion = _sentinel,
    Object? foregroundColorWire = _sentinel,
    Object? kern = _sentinel,
    Object? ligature = _sentinel,
    Object? obliqueness = _sentinel,
    Object? strikethroughColorWire = _sentinel,
    Object? strikethroughStyleWire = _sentinel,
    Object? strokeColorWire = _sentinel,
    Object? strokeWidth = _sentinel,
    Object? textEffect = _sentinel,
    Object? underlineColorWire = _sentinel,
    Object? underlineStyle = _sentinel,
  }) {
    _value;
    return AttributedString.fromTrusted(
      string: string == null ? _value.string : string as String,
      backgroundColorWire:
          _zorphyCopyWithIdentical(backgroundColorWire, _sentinel)
          ? _value.backgroundColorWire
          : backgroundColorWire as Object?,
      baselineOffset: _zorphyCopyWithIdentical(baselineOffset, _sentinel)
          ? _value.baselineOffset
          : baselineOffset as double?,
      expansion: _zorphyCopyWithIdentical(expansion, _sentinel)
          ? _value.expansion
          : expansion as double?,
      foregroundColorWire:
          _zorphyCopyWithIdentical(foregroundColorWire, _sentinel)
          ? _value.foregroundColorWire
          : foregroundColorWire as Object?,
      kern: _zorphyCopyWithIdentical(kern, _sentinel)
          ? _value.kern
          : kern as double?,
      ligature: _zorphyCopyWithIdentical(ligature, _sentinel)
          ? _value.ligature
          : ligature as int?,
      obliqueness: _zorphyCopyWithIdentical(obliqueness, _sentinel)
          ? _value.obliqueness
          : obliqueness as double?,
      strikethroughColorWire:
          _zorphyCopyWithIdentical(strikethroughColorWire, _sentinel)
          ? _value.strikethroughColorWire
          : strikethroughColorWire as Object?,
      strikethroughStyleWire:
          _zorphyCopyWithIdentical(strikethroughStyleWire, _sentinel)
          ? _value.strikethroughStyleWire
          : strikethroughStyleWire as Object?,
      strokeColorWire: _zorphyCopyWithIdentical(strokeColorWire, _sentinel)
          ? _value.strokeColorWire
          : strokeColorWire as Object?,
      strokeWidth: _zorphyCopyWithIdentical(strokeWidth, _sentinel)
          ? _value.strokeWidth
          : strokeWidth as double?,
      textEffect: _zorphyCopyWithIdentical(textEffect, _sentinel)
          ? _value.textEffect
          : textEffect as AttributedStringTextEffectStyle?,
      underlineColorWire:
          _zorphyCopyWithIdentical(underlineColorWire, _sentinel)
          ? _value.underlineColorWire
          : underlineColorWire as Object?,
      underlineStyle: _zorphyCopyWithIdentical(underlineStyle, _sentinel)
          ? _value.underlineStyle
          : underlineStyle as UnderlineStyle?,
    );
  }
}

class AttributedStringMockData {
  AttributedStringMockData._();

  static AttributedString single({int seed = 0, int depth = 0}) {
    return AttributedString.fromTrusted(
      string: 'string-${seed}',
      baselineOffset: (seed % 97 + 480).toDouble() + 0.5,
      expansion: (seed % 97 + 511).toDouble() + 0.5,
      kern: (seed % 97 + 342).toDouble() + 0.5,
      ligature: seed % 97 + 411,
      obliqueness: (seed % 97 + 944).toDouble() + 0.5,
      strokeWidth: (seed % 97 + 846).toDouble() + 0.5,
      textEffect: AttributedStringTextEffectStyle
          .values[seed % AttributedStringTextEffectStyle.values.length],
      underlineStyle:
          UnderlineStyle.values[seed % UnderlineStyle.values.length],
    );
  }

  static AttributedString? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<AttributedString> list({int count = 10}) {
    return List<AttributedString>.generate(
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

/// Typed lenses over [AttributedString] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `AttributedString.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class AttributedStringLenses {
  const AttributedStringLenses();

  ZorphyLens<AttributedString, String> get string =>
      const ZorphyLens<AttributedString, String>(
        path: AttributedString.stringPointer,
        get: _getString,
        set: _setString,
      );

  static String _getString(AttributedString root) => root.string;

  static AttributedString _setString(AttributedString root, String value) =>
      root.copyWith(string: value);

  ZorphyLens<AttributedString, Object?> get backgroundColorWire =>
      const ZorphyLens<AttributedString, Object?>(
        path: AttributedString.backgroundColorWirePointer,
        get: _getBackgroundColorWire,
        set: _setBackgroundColorWire,
      );

  static Object? _getBackgroundColorWire(AttributedString root) =>
      root.backgroundColorWire;

  static AttributedString _setBackgroundColorWire(
    AttributedString root,
    Object? value,
  ) => root.copyWith(backgroundColorWire: value);

  ZorphyLens<AttributedString, double?> get baselineOffset =>
      const ZorphyLens<AttributedString, double?>(
        path: AttributedString.baselineOffsetPointer,
        get: _getBaselineOffset,
        set: _setBaselineOffset,
      );

  static double? _getBaselineOffset(AttributedString root) =>
      root.baselineOffset;

  static AttributedString _setBaselineOffset(
    AttributedString root,
    double? value,
  ) => root.copyWith(baselineOffset: value);

  ZorphyLens<AttributedString, double?> get expansion =>
      const ZorphyLens<AttributedString, double?>(
        path: AttributedString.expansionPointer,
        get: _getExpansion,
        set: _setExpansion,
      );

  static double? _getExpansion(AttributedString root) => root.expansion;

  static AttributedString _setExpansion(AttributedString root, double? value) =>
      root.copyWith(expansion: value);

  ZorphyLens<AttributedString, Object?> get foregroundColorWire =>
      const ZorphyLens<AttributedString, Object?>(
        path: AttributedString.foregroundColorWirePointer,
        get: _getForegroundColorWire,
        set: _setForegroundColorWire,
      );

  static Object? _getForegroundColorWire(AttributedString root) =>
      root.foregroundColorWire;

  static AttributedString _setForegroundColorWire(
    AttributedString root,
    Object? value,
  ) => root.copyWith(foregroundColorWire: value);

  ZorphyLens<AttributedString, double?> get kern =>
      const ZorphyLens<AttributedString, double?>(
        path: AttributedString.kernPointer,
        get: _getKern,
        set: _setKern,
      );

  static double? _getKern(AttributedString root) => root.kern;

  static AttributedString _setKern(AttributedString root, double? value) =>
      root.copyWith(kern: value);

  ZorphyLens<AttributedString, int?> get ligature =>
      const ZorphyLens<AttributedString, int?>(
        path: AttributedString.ligaturePointer,
        get: _getLigature,
        set: _setLigature,
      );

  static int? _getLigature(AttributedString root) => root.ligature;

  static AttributedString _setLigature(AttributedString root, int? value) =>
      root.copyWith(ligature: value);

  ZorphyLens<AttributedString, double?> get obliqueness =>
      const ZorphyLens<AttributedString, double?>(
        path: AttributedString.obliquenessPointer,
        get: _getObliqueness,
        set: _setObliqueness,
      );

  static double? _getObliqueness(AttributedString root) => root.obliqueness;

  static AttributedString _setObliqueness(
    AttributedString root,
    double? value,
  ) => root.copyWith(obliqueness: value);

  ZorphyLens<AttributedString, Object?> get strikethroughColorWire =>
      const ZorphyLens<AttributedString, Object?>(
        path: AttributedString.strikethroughColorWirePointer,
        get: _getStrikethroughColorWire,
        set: _setStrikethroughColorWire,
      );

  static Object? _getStrikethroughColorWire(AttributedString root) =>
      root.strikethroughColorWire;

  static AttributedString _setStrikethroughColorWire(
    AttributedString root,
    Object? value,
  ) => root.copyWith(strikethroughColorWire: value);

  ZorphyLens<AttributedString, Object?> get strikethroughStyleWire =>
      const ZorphyLens<AttributedString, Object?>(
        path: AttributedString.strikethroughStyleWirePointer,
        get: _getStrikethroughStyleWire,
        set: _setStrikethroughStyleWire,
      );

  static Object? _getStrikethroughStyleWire(AttributedString root) =>
      root.strikethroughStyleWire;

  static AttributedString _setStrikethroughStyleWire(
    AttributedString root,
    Object? value,
  ) => root.copyWith(strikethroughStyleWire: value);

  ZorphyLens<AttributedString, Object?> get strokeColorWire =>
      const ZorphyLens<AttributedString, Object?>(
        path: AttributedString.strokeColorWirePointer,
        get: _getStrokeColorWire,
        set: _setStrokeColorWire,
      );

  static Object? _getStrokeColorWire(AttributedString root) =>
      root.strokeColorWire;

  static AttributedString _setStrokeColorWire(
    AttributedString root,
    Object? value,
  ) => root.copyWith(strokeColorWire: value);

  ZorphyLens<AttributedString, double?> get strokeWidth =>
      const ZorphyLens<AttributedString, double?>(
        path: AttributedString.strokeWidthPointer,
        get: _getStrokeWidth,
        set: _setStrokeWidth,
      );

  static double? _getStrokeWidth(AttributedString root) => root.strokeWidth;

  static AttributedString _setStrokeWidth(
    AttributedString root,
    double? value,
  ) => root.copyWith(strokeWidth: value);

  ZorphyLens<AttributedString, AttributedStringTextEffectStyle?>
  get textEffect =>
      const ZorphyLens<AttributedString, AttributedStringTextEffectStyle?>(
        path: AttributedString.textEffectPointer,
        get: _getTextEffect,
        set: _setTextEffect,
      );

  static AttributedStringTextEffectStyle? _getTextEffect(
    AttributedString root,
  ) => root.textEffect;

  static AttributedString _setTextEffect(
    AttributedString root,
    AttributedStringTextEffectStyle? value,
  ) => root.copyWith(textEffect: value);

  ZorphyLens<AttributedString, Object?> get underlineColorWire =>
      const ZorphyLens<AttributedString, Object?>(
        path: AttributedString.underlineColorWirePointer,
        get: _getUnderlineColorWire,
        set: _setUnderlineColorWire,
      );

  static Object? _getUnderlineColorWire(AttributedString root) =>
      root.underlineColorWire;

  static AttributedString _setUnderlineColorWire(
    AttributedString root,
    Object? value,
  ) => root.copyWith(underlineColorWire: value);

  ZorphyLens<AttributedString, UnderlineStyle?> get underlineStyle =>
      const ZorphyLens<AttributedString, UnderlineStyle?>(
        path: AttributedString.underlineStylePointer,
        get: _getUnderlineStyle,
        set: _setUnderlineStyle,
      );

  static UnderlineStyle? _getUnderlineStyle(AttributedString root) =>
      root.underlineStyle;

  static AttributedString _setUnderlineStyle(
    AttributedString root,
    UnderlineStyle? value,
  ) => root.copyWith(underlineStyle: value);
}

/// Typed field descriptors over [AttributedString] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `AttributedStringFields.all`.
abstract final class AttributedStringFields {
  static const ZorphyField<AttributedString, String> string =
      ZorphyField<AttributedString, String>(
        name: 'string',
        jsonKey: 'string',
        pointer: AttributedString.stringPointer,
        get: _getString,
        set: _setString,
      );

  static const ZorphyField<AttributedString, Object?> backgroundColorWire =
      ZorphyField<AttributedString, Object?>(
        name: 'backgroundColorWire',
        jsonKey: 'backgroundColor',
        pointer: AttributedString.backgroundColorWirePointer,
        wireName: 'backgroundColor',
        get: _getBackgroundColorWire,
        set: _setBackgroundColorWire,
      );

  static const ZorphyField<AttributedString, double?> baselineOffset =
      ZorphyField<AttributedString, double?>(
        name: 'baselineOffset',
        jsonKey: 'baselineOffset',
        pointer: AttributedString.baselineOffsetPointer,
        get: _getBaselineOffset,
        set: _setBaselineOffset,
      );

  static const ZorphyField<AttributedString, double?> expansion =
      ZorphyField<AttributedString, double?>(
        name: 'expansion',
        jsonKey: 'expansion',
        pointer: AttributedString.expansionPointer,
        get: _getExpansion,
        set: _setExpansion,
      );

  static const ZorphyField<AttributedString, Object?> foregroundColorWire =
      ZorphyField<AttributedString, Object?>(
        name: 'foregroundColorWire',
        jsonKey: 'foregroundColor',
        pointer: AttributedString.foregroundColorWirePointer,
        wireName: 'foregroundColor',
        get: _getForegroundColorWire,
        set: _setForegroundColorWire,
      );

  static const ZorphyField<AttributedString, double?> kern =
      ZorphyField<AttributedString, double?>(
        name: 'kern',
        jsonKey: 'kern',
        pointer: AttributedString.kernPointer,
        get: _getKern,
        set: _setKern,
      );

  static const ZorphyField<AttributedString, int?> ligature =
      ZorphyField<AttributedString, int?>(
        name: 'ligature',
        jsonKey: 'ligature',
        pointer: AttributedString.ligaturePointer,
        get: _getLigature,
        set: _setLigature,
      );

  static const ZorphyField<AttributedString, double?> obliqueness =
      ZorphyField<AttributedString, double?>(
        name: 'obliqueness',
        jsonKey: 'obliqueness',
        pointer: AttributedString.obliquenessPointer,
        get: _getObliqueness,
        set: _setObliqueness,
      );

  static const ZorphyField<AttributedString, Object?> strikethroughColorWire =
      ZorphyField<AttributedString, Object?>(
        name: 'strikethroughColorWire',
        jsonKey: 'strikethroughColor',
        pointer: AttributedString.strikethroughColorWirePointer,
        wireName: 'strikethroughColor',
        get: _getStrikethroughColorWire,
        set: _setStrikethroughColorWire,
      );

  static const ZorphyField<AttributedString, Object?> strikethroughStyleWire =
      ZorphyField<AttributedString, Object?>(
        name: 'strikethroughStyleWire',
        jsonKey: 'strikethroughStyle',
        pointer: AttributedString.strikethroughStyleWirePointer,
        wireName: 'strikethroughStyle',
        get: _getStrikethroughStyleWire,
        set: _setStrikethroughStyleWire,
      );

  static const ZorphyField<AttributedString, Object?> strokeColorWire =
      ZorphyField<AttributedString, Object?>(
        name: 'strokeColorWire',
        jsonKey: 'strokeColor',
        pointer: AttributedString.strokeColorWirePointer,
        wireName: 'strokeColor',
        get: _getStrokeColorWire,
        set: _setStrokeColorWire,
      );

  static const ZorphyField<AttributedString, double?> strokeWidth =
      ZorphyField<AttributedString, double?>(
        name: 'strokeWidth',
        jsonKey: 'strokeWidth',
        pointer: AttributedString.strokeWidthPointer,
        get: _getStrokeWidth,
        set: _setStrokeWidth,
      );

  static const ZorphyField<AttributedString, AttributedStringTextEffectStyle?>
  textEffect = ZorphyField<AttributedString, AttributedStringTextEffectStyle?>(
    name: 'textEffect',
    jsonKey: 'textEffect',
    pointer: AttributedString.textEffectPointer,
    get: _getTextEffect,
    set: _setTextEffect,
  );

  static const ZorphyField<AttributedString, Object?> underlineColorWire =
      ZorphyField<AttributedString, Object?>(
        name: 'underlineColorWire',
        jsonKey: 'underlineColor',
        pointer: AttributedString.underlineColorWirePointer,
        wireName: 'underlineColor',
        get: _getUnderlineColorWire,
        set: _setUnderlineColorWire,
      );

  static const ZorphyField<AttributedString, UnderlineStyle?> underlineStyle =
      ZorphyField<AttributedString, UnderlineStyle?>(
        name: 'underlineStyle',
        jsonKey: 'underlineStyle',
        pointer: AttributedString.underlineStylePointer,
        get: _getUnderlineStyle,
        set: _setUnderlineStyle,
      );

  static final List<ZorphyField<AttributedString, Object?>> all =
      List.unmodifiable([
        string.asObject,
        backgroundColorWire.asObject,
        baselineOffset.asObject,
        expansion.asObject,
        foregroundColorWire.asObject,
        kern.asObject,
        ligature.asObject,
        obliqueness.asObject,
        strikethroughColorWire.asObject,
        strikethroughStyleWire.asObject,
        strokeColorWire.asObject,
        strokeWidth.asObject,
        textEffect.asObject,
        underlineColorWire.asObject,
        underlineStyle.asObject,
      ]);

  static String _getString(AttributedString root) => root.string;

  static AttributedString _setString(AttributedString root, String value) =>
      root.copyWith(string: value);

  static Object? _getBackgroundColorWire(AttributedString root) =>
      root.backgroundColorWire;

  static AttributedString _setBackgroundColorWire(
    AttributedString root,
    Object? value,
  ) => root.copyWith(backgroundColorWire: value);

  static double? _getBaselineOffset(AttributedString root) =>
      root.baselineOffset;

  static AttributedString _setBaselineOffset(
    AttributedString root,
    double? value,
  ) => root.copyWith(baselineOffset: value);

  static double? _getExpansion(AttributedString root) => root.expansion;

  static AttributedString _setExpansion(AttributedString root, double? value) =>
      root.copyWith(expansion: value);

  static Object? _getForegroundColorWire(AttributedString root) =>
      root.foregroundColorWire;

  static AttributedString _setForegroundColorWire(
    AttributedString root,
    Object? value,
  ) => root.copyWith(foregroundColorWire: value);

  static double? _getKern(AttributedString root) => root.kern;

  static AttributedString _setKern(AttributedString root, double? value) =>
      root.copyWith(kern: value);

  static int? _getLigature(AttributedString root) => root.ligature;

  static AttributedString _setLigature(AttributedString root, int? value) =>
      root.copyWith(ligature: value);

  static double? _getObliqueness(AttributedString root) => root.obliqueness;

  static AttributedString _setObliqueness(
    AttributedString root,
    double? value,
  ) => root.copyWith(obliqueness: value);

  static Object? _getStrikethroughColorWire(AttributedString root) =>
      root.strikethroughColorWire;

  static AttributedString _setStrikethroughColorWire(
    AttributedString root,
    Object? value,
  ) => root.copyWith(strikethroughColorWire: value);

  static Object? _getStrikethroughStyleWire(AttributedString root) =>
      root.strikethroughStyleWire;

  static AttributedString _setStrikethroughStyleWire(
    AttributedString root,
    Object? value,
  ) => root.copyWith(strikethroughStyleWire: value);

  static Object? _getStrokeColorWire(AttributedString root) =>
      root.strokeColorWire;

  static AttributedString _setStrokeColorWire(
    AttributedString root,
    Object? value,
  ) => root.copyWith(strokeColorWire: value);

  static double? _getStrokeWidth(AttributedString root) => root.strokeWidth;

  static AttributedString _setStrokeWidth(
    AttributedString root,
    double? value,
  ) => root.copyWith(strokeWidth: value);

  static AttributedStringTextEffectStyle? _getTextEffect(
    AttributedString root,
  ) => root.textEffect;

  static AttributedString _setTextEffect(
    AttributedString root,
    AttributedStringTextEffectStyle? value,
  ) => root.copyWith(textEffect: value);

  static Object? _getUnderlineColorWire(AttributedString root) =>
      root.underlineColorWire;

  static AttributedString _setUnderlineColorWire(
    AttributedString root,
    Object? value,
  ) => root.copyWith(underlineColorWire: value);

  static UnderlineStyle? _getUnderlineStyle(AttributedString root) =>
      root.underlineStyle;

  static AttributedString _setUnderlineStyle(
    AttributedString root,
    UnderlineStyle? value,
  ) => root.copyWith(underlineStyle: value);
}
