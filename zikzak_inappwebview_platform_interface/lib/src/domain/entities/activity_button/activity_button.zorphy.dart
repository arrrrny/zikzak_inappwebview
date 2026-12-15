// dart format width=80
part of 'activity_button.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class ActivityButton
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$ActivityButtonRich {
  const ActivityButton.fromTrusted({
    this.templateImageWire,
    required this.extensionIdentifier,
  });

  final Object? templateImageWire;

  final String extensionIdentifier;

  static const ActivityButtonLenses lenses = ActivityButtonLenses();

  static const String templateImageWirePointer = '/templateImage';

  static const String extensionIdentifierPointer = '/extensionIdentifier';

  ActivityButtonCopyWith get copyWith => _ActivityButtonCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ActivityButton &&
        this.templateImageWire == other.templateImageWire &&
        this.extensionIdentifier == other.extensionIdentifier;
  }

  @override
  int get hashCode => Object.hashAll([templateImageWire, extensionIdentifier]);

  @override
  String toString() =>
      'ActivityButton(templateImageWire: ${templateImageWire}, extensionIdentifier: ${extensionIdentifier})';

  UIImage get templateImage => _templateImageFromJson(templateImageWire);

  static ZorphyBoundaryResult<ActivityButton> fromWire(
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
      return BoundaryErr<ActivityButton>(
        targetType: 'ActivityButton',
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
        if (!<String>{'templateImage', 'extensionIdentifier'}.contains(key)) {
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
    final Object? raw_templateImageWire = rawMap['templateImage'];
    Object? _templateImageWire;
    if (raw_templateImageWire != null) {
      _templateImageWire = _boundaryAs<Object>(
        raw_templateImageWire,
        templateImageWirePointer,
        violations,
      );
    }
    final Object? raw_extensionIdentifier = rawMap['extensionIdentifier'];
    final String? _extensionIdentifier = _boundaryAs<String>(
      raw_extensionIdentifier,
      extensionIdentifierPointer,
      violations,
    );
    if (violations.isNotEmpty) {
      return BoundaryErr<ActivityButton>(
        targetType: 'ActivityButton',
        violations: violations,
      );
    }
    return BoundaryOk<ActivityButton>(
      ActivityButton.fromTrusted(
        templateImageWire: _templateImageWire,
        extensionIdentifier: _extensionIdentifier!,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ActivityButton',
      );
    }
    final map = <String, Object?>{};
    final _templateImageWire = this.templateImageWire;
    if (_templateImageWire != null) {
      map['templateImage'] = _templateImageWire;
    }
    map['extensionIdentifier'] = this.extensionIdentifier;
    return map;
  }

  static ZorphyBoundaryResult<ActivityButton> fromJson(
    Map<String, dynamic> json,
  ) {
    return ActivityButton.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ActivityButton].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ActivityButton, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      templateImageWirePointer => ZorphyLens<ActivityButton, Object?>(
        path: templateImageWirePointer,
        get: (root) => root.templateImageWire,
        set: (root, value) =>
            root.copyWith(templateImageWire: value as Object?),
      ),
      extensionIdentifierPointer => ZorphyLens<ActivityButton, Object?>(
        path: extensionIdentifierPointer,
        get: (root) => root.extensionIdentifier,
        set: (root, value) =>
            root.copyWith(extensionIdentifier: value as String),
      ),
      _ => null,
    };
  }
}

abstract interface class ActivityButtonCopyWith {
  ActivityButton call({Object? templateImageWire, String? extensionIdentifier});
}

final class _ActivityButtonCopyWith implements ActivityButtonCopyWith {
  const _ActivityButtonCopyWith(this._value);

  final ActivityButton _value;

  @override
  ActivityButton call({
    Object? templateImageWire = _sentinel,
    Object? extensionIdentifier,
  }) {
    _value;
    return ActivityButton.fromTrusted(
      templateImageWire: _zorphyCopyWithIdentical(templateImageWire, _sentinel)
          ? _value.templateImageWire
          : templateImageWire as Object?,
      extensionIdentifier: extensionIdentifier == null
          ? _value.extensionIdentifier
          : extensionIdentifier as String,
    );
  }
}

class ActivityButtonMockData {
  ActivityButtonMockData._();

  static ActivityButton single({int seed = 0, int depth = 0}) {
    return ActivityButton.fromTrusted(
      extensionIdentifier: 'extensionidentifier-${seed}',
    );
  }

  static ActivityButton? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ActivityButton> list({int count = 10}) {
    return List<ActivityButton>.generate(count, (index) => single(seed: index));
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

/// Typed lenses over [ActivityButton] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ActivityButton.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ActivityButtonLenses {
  const ActivityButtonLenses();

  ZorphyLens<ActivityButton, Object?> get templateImageWire =>
      const ZorphyLens<ActivityButton, Object?>(
        path: ActivityButton.templateImageWirePointer,
        get: _getTemplateImageWire,
        set: _setTemplateImageWire,
      );

  static Object? _getTemplateImageWire(ActivityButton root) =>
      root.templateImageWire;

  static ActivityButton _setTemplateImageWire(
    ActivityButton root,
    Object? value,
  ) => root.copyWith(templateImageWire: value);

  ZorphyLens<ActivityButton, String> get extensionIdentifier =>
      const ZorphyLens<ActivityButton, String>(
        path: ActivityButton.extensionIdentifierPointer,
        get: _getExtensionIdentifier,
        set: _setExtensionIdentifier,
      );

  static String _getExtensionIdentifier(ActivityButton root) =>
      root.extensionIdentifier;

  static ActivityButton _setExtensionIdentifier(
    ActivityButton root,
    String value,
  ) => root.copyWith(extensionIdentifier: value);
}

/// Typed field descriptors over [ActivityButton] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ActivityButtonFields.all`.
abstract final class ActivityButtonFields {
  static const ZorphyField<ActivityButton, Object?> templateImageWire =
      ZorphyField<ActivityButton, Object?>(
        name: 'templateImageWire',
        jsonKey: 'templateImage',
        pointer: ActivityButton.templateImageWirePointer,
        wireName: 'templateImage',
        get: _getTemplateImageWire,
        set: _setTemplateImageWire,
      );

  static const ZorphyField<ActivityButton, String> extensionIdentifier =
      ZorphyField<ActivityButton, String>(
        name: 'extensionIdentifier',
        jsonKey: 'extensionIdentifier',
        pointer: ActivityButton.extensionIdentifierPointer,
        get: _getExtensionIdentifier,
        set: _setExtensionIdentifier,
      );

  static final List<ZorphyField<ActivityButton, Object?>> all =
      List.unmodifiable([
        templateImageWire.asObject,
        extensionIdentifier.asObject,
      ]);

  static Object? _getTemplateImageWire(ActivityButton root) =>
      root.templateImageWire;

  static ActivityButton _setTemplateImageWire(
    ActivityButton root,
    Object? value,
  ) => root.copyWith(templateImageWire: value);

  static String _getExtensionIdentifier(ActivityButton root) =>
      root.extensionIdentifier;

  static ActivityButton _setExtensionIdentifier(
    ActivityButton root,
    String value,
  ) => root.copyWith(extensionIdentifier: value);
}
