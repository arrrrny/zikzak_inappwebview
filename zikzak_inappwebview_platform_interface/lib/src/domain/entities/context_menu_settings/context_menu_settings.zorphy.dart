// dart format width=80
part of 'context_menu_settings.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class ContextMenuSettings
    implements ZorphyValueBase, ZorphyBoundedWireEncodable {
  /// Mirrors the spec constructor, so a caller can build this value
  /// where a constant is required — an annotation, a `const` default.
  ///
  /// The parameters are FIELD FORMALS: no collection field is copied, so
  /// a mutable collection handed here becomes this value's contents.
  /// Pass an immutable collection, or use [fromTrusted], which snapshots
  /// every collection it is handed.
  const ContextMenuSettings({this.hideDefaultSystemContextMenuItems = false});

  const ContextMenuSettings.fromTrusted({
    this.hideDefaultSystemContextMenuItems = false,
  });

  final bool hideDefaultSystemContextMenuItems;

  static const ContextMenuSettingsLenses lenses = ContextMenuSettingsLenses();

  static const String hideDefaultSystemContextMenuItemsPointer =
      '/hideDefaultSystemContextMenuItems';

  ContextMenuSettingsCopyWith get copyWith =>
      _ContextMenuSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ContextMenuSettings &&
        this.hideDefaultSystemContextMenuItems ==
            other.hideDefaultSystemContextMenuItems;
  }

  @override
  int get hashCode => Object.hashAll([hideDefaultSystemContextMenuItems]);

  @override
  String toString() =>
      'ContextMenuSettings(hideDefaultSystemContextMenuItems: ${hideDefaultSystemContextMenuItems})';

  static ZorphyBoundaryResult<ContextMenuSettings> fromWire(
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
      return BoundaryErr<ContextMenuSettings>(
        targetType: 'ContextMenuSettings',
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
        if (!<String>{'hideDefaultSystemContextMenuItems'}.contains(key)) {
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
    final Object? raw_hideDefaultSystemContextMenuItems =
        rawMap['hideDefaultSystemContextMenuItems'];
    bool? _hideDefaultSystemContextMenuItems;
    if (rawMap.containsKey('hideDefaultSystemContextMenuItems')) {
      _hideDefaultSystemContextMenuItems = _boundaryAs<bool>(
        raw_hideDefaultSystemContextMenuItems,
        hideDefaultSystemContextMenuItemsPointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ContextMenuSettings>(
        targetType: 'ContextMenuSettings',
        violations: violations,
      );
    }
    return BoundaryOk<ContextMenuSettings>(
      ContextMenuSettings.fromTrusted(
        hideDefaultSystemContextMenuItems:
            rawMap.containsKey('hideDefaultSystemContextMenuItems')
            ? _hideDefaultSystemContextMenuItems!
            : _zorphyDefault_hideDefaultSystemContextMenuItems(),
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ContextMenuSettings',
      );
    }
    final map = <String, Object?>{};
    map['hideDefaultSystemContextMenuItems'] =
        this.hideDefaultSystemContextMenuItems;
    return map;
  }

  static bool _zorphyDefault_hideDefaultSystemContextMenuItems() {
    return false;
  }

  static ZorphyBoundaryResult<ContextMenuSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return ContextMenuSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ContextMenuSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ContextMenuSettings, Object?>? resolvePath(String pointer) {
    return switch (pointer) {
      hideDefaultSystemContextMenuItemsPointer =>
        ZorphyLens<ContextMenuSettings, Object?>(
          path: hideDefaultSystemContextMenuItemsPointer,
          get: (root) => root.hideDefaultSystemContextMenuItems,
          set: (root, value) =>
              root.copyWith(hideDefaultSystemContextMenuItems: value as bool),
        ),
      _ => null,
    };
  }
}

abstract interface class ContextMenuSettingsCopyWith {
  ContextMenuSettings call({bool? hideDefaultSystemContextMenuItems});
}

final class _ContextMenuSettingsCopyWith
    implements ContextMenuSettingsCopyWith {
  const _ContextMenuSettingsCopyWith(this._value);

  final ContextMenuSettings _value;

  @override
  ContextMenuSettings call({Object? hideDefaultSystemContextMenuItems}) {
    _value;
    return ContextMenuSettings.fromTrusted(
      hideDefaultSystemContextMenuItems:
          hideDefaultSystemContextMenuItems == null
          ? _value.hideDefaultSystemContextMenuItems
          : hideDefaultSystemContextMenuItems as bool,
    );
  }
}

class ContextMenuSettingsMockData {
  ContextMenuSettingsMockData._();

  static ContextMenuSettings single({int seed = 0, int depth = 0}) {
    return ContextMenuSettings.fromTrusted(
      hideDefaultSystemContextMenuItems: seed.isEven,
    );
  }

  static ContextMenuSettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ContextMenuSettings> list({int count = 10}) {
    return List<ContextMenuSettings>.generate(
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

/// Typed lenses over [ContextMenuSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ContextMenuSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ContextMenuSettingsLenses {
  const ContextMenuSettingsLenses();

  ZorphyLens<ContextMenuSettings, bool> get hideDefaultSystemContextMenuItems =>
      const ZorphyLens<ContextMenuSettings, bool>(
        path: ContextMenuSettings.hideDefaultSystemContextMenuItemsPointer,
        get: _getHideDefaultSystemContextMenuItems,
        set: _setHideDefaultSystemContextMenuItems,
      );

  static bool _getHideDefaultSystemContextMenuItems(ContextMenuSettings root) =>
      root.hideDefaultSystemContextMenuItems;

  static ContextMenuSettings _setHideDefaultSystemContextMenuItems(
    ContextMenuSettings root,
    bool value,
  ) => root.copyWith(hideDefaultSystemContextMenuItems: value);
}

/// Typed field descriptors over [ContextMenuSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ContextMenuSettingsFields.all`.
abstract final class ContextMenuSettingsFields {
  static const ZorphyField<ContextMenuSettings, bool>
  hideDefaultSystemContextMenuItems = ZorphyField<ContextMenuSettings, bool>(
    name: 'hideDefaultSystemContextMenuItems',
    jsonKey: 'hideDefaultSystemContextMenuItems',
    pointer: ContextMenuSettings.hideDefaultSystemContextMenuItemsPointer,
    get: _getHideDefaultSystemContextMenuItems,
    set: _setHideDefaultSystemContextMenuItems,
  );

  static final List<ZorphyField<ContextMenuSettings, Object?>> all =
      List.unmodifiable([hideDefaultSystemContextMenuItems.asObject]);

  static bool _getHideDefaultSystemContextMenuItems(ContextMenuSettings root) =>
      root.hideDefaultSystemContextMenuItems;

  static ContextMenuSettings _setHideDefaultSystemContextMenuItems(
    ContextMenuSettings root,
    bool value,
  ) => root.copyWith(hideDefaultSystemContextMenuItems: value);
}
