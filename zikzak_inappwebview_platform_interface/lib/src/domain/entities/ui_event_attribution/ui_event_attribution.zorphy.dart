// dart format width=80
part of 'ui_event_attribution.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class UIEventAttribution
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$UIEventAttributionRich {
  const UIEventAttribution.fromTrusted({
    required this.sourceIdentifier,
    this.destinationURLWire,
    required this.sourceDescription,
    required this.purchaser,
  });

  final int sourceIdentifier;

  final Object? destinationURLWire;

  final String sourceDescription;

  final String purchaser;

  static const UIEventAttributionLenses lenses = UIEventAttributionLenses();

  static const String sourceIdentifierPointer = '/sourceIdentifier';

  static const String destinationURLWirePointer = '/destinationURL';

  static const String sourceDescriptionPointer = '/sourceDescription';

  static const String purchaserPointer = '/purchaser';

  UIEventAttributionCopyWith get copyWith => _UIEventAttributionCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UIEventAttribution &&
        this.sourceIdentifier == other.sourceIdentifier &&
        this.destinationURLWire == other.destinationURLWire &&
        this.sourceDescription == other.sourceDescription &&
        this.purchaser == other.purchaser;
  }

  @override
  int get hashCode => Object.hashAll([
    sourceIdentifier,
    destinationURLWire,
    sourceDescription,
    purchaser,
  ]);

  @override
  String toString() =>
      'UIEventAttribution(sourceIdentifier: ${sourceIdentifier}, destinationURLWire: ${destinationURLWire}, sourceDescription: ${sourceDescription}, purchaser: ${purchaser})';

  WebUri get destinationURL => _destinationURLFromJson(destinationURLWire);

  static ZorphyBoundaryResult<UIEventAttribution> fromWire(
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
      return BoundaryErr<UIEventAttribution>(
        targetType: 'UIEventAttribution',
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
          'sourceIdentifier',
          'destinationURL',
          'sourceDescription',
          'purchaser',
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
    final Object? raw_sourceIdentifier = rawMap['sourceIdentifier'];
    final int? _sourceIdentifier = _boundaryAs<int>(
      raw_sourceIdentifier,
      sourceIdentifierPointer,
      violations,
    );
    final Object? raw_destinationURLWire = rawMap['destinationURL'];
    Object? _destinationURLWire;
    if (raw_destinationURLWire != null) {
      _destinationURLWire = _boundaryAs<Object>(
        raw_destinationURLWire,
        destinationURLWirePointer,
        violations,
      );
    }
    final Object? raw_sourceDescription = rawMap['sourceDescription'];
    final String? _sourceDescription = _boundaryAs<String>(
      raw_sourceDescription,
      sourceDescriptionPointer,
      violations,
    );
    final Object? raw_purchaser = rawMap['purchaser'];
    final String? _purchaser = _boundaryAs<String>(
      raw_purchaser,
      purchaserPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<UIEventAttribution>(
        targetType: 'UIEventAttribution',
        violations: violations,
      );
    }
    return BoundaryOk<UIEventAttribution>(
      UIEventAttribution.fromTrusted(
        sourceIdentifier: _sourceIdentifier!,
        destinationURLWire: _destinationURLWire,
        sourceDescription: _sourceDescription!,
        purchaser: _purchaser!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding UIEventAttribution',
      );
    }
    final map = <String, Object?>{};
    map['sourceIdentifier'] = this.sourceIdentifier;
    final _destinationURLWire = this.destinationURLWire;
    if (_destinationURLWire != null) {
      map['destinationURL'] = _destinationURLWire;
    }
    map['sourceDescription'] = this.sourceDescription;
    map['purchaser'] = this.purchaser;
    return map;
  }

  static ZorphyBoundaryResult<UIEventAttribution> fromJson(
    Map<String, dynamic> json,
  ) {
    return UIEventAttribution.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [UIEventAttribution].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<UIEventAttribution, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      sourceIdentifierPointer => ZorphyLens<UIEventAttribution, Object?>(
        path: sourceIdentifierPointer,
        get: (root) => root.sourceIdentifier,
        set: (root, value) => root.copyWith(sourceIdentifier: value as int),
      ),
      destinationURLWirePointer => ZorphyLens<UIEventAttribution, Object?>(
        path: destinationURLWirePointer,
        get: (root) => root.destinationURLWire,
        set: (root, value) =>
            root.copyWith(destinationURLWire: value as Object?),
      ),
      sourceDescriptionPointer => ZorphyLens<UIEventAttribution, Object?>(
        path: sourceDescriptionPointer,
        get: (root) => root.sourceDescription,
        set: (root, value) => root.copyWith(sourceDescription: value as String),
      ),
      purchaserPointer => ZorphyLens<UIEventAttribution, Object?>(
        path: purchaserPointer,
        get: (root) => root.purchaser,
        set: (root, value) => root.copyWith(purchaser: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class UIEventAttributionCopyWith {
  UIEventAttribution call({
    int? sourceIdentifier,
    Object? destinationURLWire,
    String? sourceDescription,
    String? purchaser,
  });
}

final class _UIEventAttributionCopyWith implements UIEventAttributionCopyWith {
  const _UIEventAttributionCopyWith(this._value);

  final UIEventAttribution _value;

  @override
  UIEventAttribution call({
    Object? sourceIdentifier,
    Object? destinationURLWire = _sentinel,
    Object? sourceDescription,
    Object? purchaser,
  }) {
    _value;
    return UIEventAttribution.fromTrusted(
      sourceIdentifier: sourceIdentifier == null
          ? _value.sourceIdentifier
          : sourceIdentifier as int,
      destinationURLWire:
          _zorphyCopyWithIdentical(destinationURLWire, _sentinel)
          ? _value.destinationURLWire
          : destinationURLWire as Object?,
      sourceDescription: sourceDescription == null
          ? _value.sourceDescription
          : sourceDescription as String,
      purchaser: purchaser == null ? _value.purchaser : purchaser as String,
    );
  }
}

class UIEventAttributionMockData {
  UIEventAttributionMockData._();

  static UIEventAttribution single({int seed = 0, int depth = 0}) {
    return UIEventAttribution.fromTrusted(
      sourceIdentifier: seed % 97 + 324,
      sourceDescription: 'sourcedescription-${seed}',
      purchaser: 'purchaser-${seed}',
    );
  }

  static UIEventAttribution? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<UIEventAttribution> list({int count = 10}) {
    return List<UIEventAttribution>.generate(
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

/// Typed lenses over [UIEventAttribution] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `UIEventAttribution.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class UIEventAttributionLenses {
  const UIEventAttributionLenses();

  ZorphyLens<UIEventAttribution, int> get sourceIdentifier =>
      const ZorphyLens<UIEventAttribution, int>(
        path: UIEventAttribution.sourceIdentifierPointer,
        get: _getSourceIdentifier,
        set: _setSourceIdentifier,
      );

  static int _getSourceIdentifier(UIEventAttribution root) =>
      root.sourceIdentifier;

  static UIEventAttribution _setSourceIdentifier(
    UIEventAttribution root,
    int value,
  ) => root.copyWith(sourceIdentifier: value);

  ZorphyLens<UIEventAttribution, Object?> get destinationURLWire =>
      const ZorphyLens<UIEventAttribution, Object?>(
        path: UIEventAttribution.destinationURLWirePointer,
        get: _getDestinationURLWire,
        set: _setDestinationURLWire,
      );

  static Object? _getDestinationURLWire(UIEventAttribution root) =>
      root.destinationURLWire;

  static UIEventAttribution _setDestinationURLWire(
    UIEventAttribution root,
    Object? value,
  ) => root.copyWith(destinationURLWire: value);

  ZorphyLens<UIEventAttribution, String> get sourceDescription =>
      const ZorphyLens<UIEventAttribution, String>(
        path: UIEventAttribution.sourceDescriptionPointer,
        get: _getSourceDescription,
        set: _setSourceDescription,
      );

  static String _getSourceDescription(UIEventAttribution root) =>
      root.sourceDescription;

  static UIEventAttribution _setSourceDescription(
    UIEventAttribution root,
    String value,
  ) => root.copyWith(sourceDescription: value);

  ZorphyLens<UIEventAttribution, String> get purchaser =>
      const ZorphyLens<UIEventAttribution, String>(
        path: UIEventAttribution.purchaserPointer,
        get: _getPurchaser,
        set: _setPurchaser,
      );

  static String _getPurchaser(UIEventAttribution root) => root.purchaser;

  static UIEventAttribution _setPurchaser(
    UIEventAttribution root,
    String value,
  ) => root.copyWith(purchaser: value);
}

/// Typed field descriptors over [UIEventAttribution] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `UIEventAttributionFields.all`.
abstract final class UIEventAttributionFields {
  static const ZorphyField<UIEventAttribution, int> sourceIdentifier =
      ZorphyField<UIEventAttribution, int>(
        name: 'sourceIdentifier',
        jsonKey: 'sourceIdentifier',
        pointer: UIEventAttribution.sourceIdentifierPointer,
        get: _getSourceIdentifier,
        set: _setSourceIdentifier,
      );

  static const ZorphyField<UIEventAttribution, Object?> destinationURLWire =
      ZorphyField<UIEventAttribution, Object?>(
        name: 'destinationURLWire',
        jsonKey: 'destinationURL',
        pointer: UIEventAttribution.destinationURLWirePointer,
        wireName: 'destinationURL',
        get: _getDestinationURLWire,
        set: _setDestinationURLWire,
      );

  static const ZorphyField<UIEventAttribution, String> sourceDescription =
      ZorphyField<UIEventAttribution, String>(
        name: 'sourceDescription',
        jsonKey: 'sourceDescription',
        pointer: UIEventAttribution.sourceDescriptionPointer,
        get: _getSourceDescription,
        set: _setSourceDescription,
      );

  static const ZorphyField<UIEventAttribution, String> purchaser =
      ZorphyField<UIEventAttribution, String>(
        name: 'purchaser',
        jsonKey: 'purchaser',
        pointer: UIEventAttribution.purchaserPointer,
        get: _getPurchaser,
        set: _setPurchaser,
      );

  static final List<ZorphyField<UIEventAttribution, Object?>> all =
      List.unmodifiable([
        sourceIdentifier.asObject,
        destinationURLWire.asObject,
        sourceDescription.asObject,
        purchaser.asObject,
      ]);

  static int _getSourceIdentifier(UIEventAttribution root) =>
      root.sourceIdentifier;

  static UIEventAttribution _setSourceIdentifier(
    UIEventAttribution root,
    int value,
  ) => root.copyWith(sourceIdentifier: value);

  static Object? _getDestinationURLWire(UIEventAttribution root) =>
      root.destinationURLWire;

  static UIEventAttribution _setDestinationURLWire(
    UIEventAttribution root,
    Object? value,
  ) => root.copyWith(destinationURLWire: value);

  static String _getSourceDescription(UIEventAttribution root) =>
      root.sourceDescription;

  static UIEventAttribution _setSourceDescription(
    UIEventAttribution root,
    String value,
  ) => root.copyWith(sourceDescription: value);

  static String _getPurchaser(UIEventAttribution root) => root.purchaser;

  static UIEventAttribution _setPurchaser(
    UIEventAttribution root,
    String value,
  ) => root.copyWith(purchaser: value);
}
