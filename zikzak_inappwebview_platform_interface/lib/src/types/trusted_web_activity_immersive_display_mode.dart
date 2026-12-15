import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../domain/entities/trusted_web_activity_display_mode/trusted_web_activity_display_mode.dart';
import '../domain/entities/enums/layout_in_display_cutout_mode.dart';

///Class that represents the default display mode of a Trusted Web Activity.
///The system UI (status bar, navigation bar) is shown, and the browser toolbar is hidden while the user is on a verified origin.
///
///Hand-written (migration skip/fork — the concrete display-mode classes are
///polymorphic subtypes of the Zorphy [TrustedWebActivityDisplayMode] base;
///Zorphy value objects cannot implement each other).
class TrustedWebActivityImmersiveDisplayMode
    implements TrustedWebActivityDisplayMode {
  static final _type = "IMMERSIVE_MODE";

  ///The constant defining how to deal with display cutouts.
  LayoutInDisplayCutoutMode displayCutoutMode;

  ///Whether the Trusted Web Activity should be in sticky immersive mode.
  bool isSticky;

  TrustedWebActivityImmersiveDisplayMode({
    required this.isSticky,
    this.displayCutoutMode = LayoutInDisplayCutoutMode.DEFAULT,
  });

  ///Gets a possible [TrustedWebActivityImmersiveDisplayMode] instance from a [Map] value.
  static TrustedWebActivityImmersiveDisplayMode? fromMap(
    Map<String, dynamic>? map,
  ) {
    if (map == null) {
      return null;
    }
    final cutout = map['displayCutoutMode'];
    final cutoutIndex = cutout is int &&
            cutout >= 0 &&
            cutout < LayoutInDisplayCutoutMode.values.length
        ? cutout
        : LayoutInDisplayCutoutMode.DEFAULT.index;
    return TrustedWebActivityImmersiveDisplayMode(
      isSticky: map['isSticky'] is bool ? map['isSticky'] as bool : false,
      displayCutoutMode: LayoutInDisplayCutoutMode.values[cutoutIndex],
    );
  }

  Map<String, dynamic> _toMapMergeWith() {
    return {"type": _type};
  }

  ///Converts instance to a map.
  Map<String, dynamic> toMap() {
    return {
      "displayCutoutMode": displayCutoutMode.index,
      "isSticky": isSticky,
      ..._toMapMergeWith(),
    };
  }

  ///Converts instance to a map.
  Map<String, dynamic> toJson() {
    return toMap();
  }

  @override
  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    return toMap();
  }

  @override
  TrustedWebActivityImmersiveDisplayMode copyWith() {
    return TrustedWebActivityImmersiveDisplayMode(
      isSticky: isSticky,
      displayCutoutMode: displayCutoutMode,
    );
  }

  @override
  copyWithTrustedWebActivityDisplayMode() {
    return copyWith();
  }

  /// Returns a copy of this entity with [field] set to [value].
  ///
  /// Delegates to [copyWith]: the receiver is never mutated and a
  /// null [value] keeps the current field value. This hand-written class's
  /// [copyWith] takes no parameters, so each branch builds the copy directly.
  @override
  TrustedWebActivityImmersiveDisplayMode copyWithField<T>(
    Field<TrustedWebActivityDisplayMode, T> field,
    T value,
  ) {
    switch (field.name) {
      case 'displayCutoutMode':
        return TrustedWebActivityImmersiveDisplayMode(
          isSticky: isSticky,
          displayCutoutMode: value as LayoutInDisplayCutoutMode,
        );
      case 'isSticky':
        return TrustedWebActivityImmersiveDisplayMode(
          isSticky: value as bool,
          displayCutoutMode: displayCutoutMode,
        );
      default:
        throw ArgumentError.value(
          field.name,
          'field',
          'TrustedWebActivityImmersiveDisplayMode has no settable field with this name',
        );
    }
  }

  @override
  Map<String, dynamic> toJsonLean() {
    return toMap();
  }

  @override
  String toString() {
    return 'TrustedWebActivityImmersiveDisplayMode{displayCutoutMode: $displayCutoutMode, isSticky: $isSticky}';
  }
}
