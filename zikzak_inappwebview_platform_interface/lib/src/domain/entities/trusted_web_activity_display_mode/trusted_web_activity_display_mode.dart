import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../types/trusted_web_activity_default_display_mode.dart';
import '../../../types/trusted_web_activity_immersive_display_mode.dart';

/// Class that represents display mode of a Trusted Web Activity.
///
/// Hand-written across the zorphy v3 migration (migration skip/fork): the
/// concrete display-mode classes are polymorphic subtypes of this base, which
/// a v3 value archetype cannot express (its generated root is `final`). It
/// keeps the family's legacy wire contract instead: `type` names the variant,
/// and [fromWire] dispatches to it.
abstract interface class TrustedWebActivityDisplayMode {
  /// Converts instance to a map.
  Map<String, dynamic> toMap();

  /// Converts instance to a map.
  Map<String, dynamic> toJson();

  /// Converts instance to a map, omitting null fields.
  Map<String, dynamic> toJsonLean();

  /// The wire form zorphy's generated codecs read and write.
  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64});

  /// Returns a copy of this display mode.
  TrustedWebActivityDisplayMode copyWith();

  /// Returns a copy of this display mode through the base contract.
  TrustedWebActivityDisplayMode copyWithTrustedWebActivityDisplayMode();

  /// Returns a copy of this entity with [field] set to [value].
  TrustedWebActivityDisplayMode copyWithField<T>(
    Field<TrustedWebActivityDisplayMode, T> field,
    T value,
  );

  /// Decodes the legacy `{"type": ..., ...}` wire form, dispatching on the
  /// variant tag.
  static ZorphyBoundaryResult<TrustedWebActivityDisplayMode> fromWire(
    Map<String, Object?> raw, {
    ZorphyWireMode mode = ZorphyWireMode.tolerant,
    int depth = 0,
    int maxDepth = 64,
  }) {
    final type = raw['type'];
    switch (type) {
      case 'DEFAULT_MODE':
        return BoundaryOk<TrustedWebActivityDisplayMode>(
          TrustedWebActivityDefaultDisplayMode(),
        );
      case 'IMMERSIVE_MODE':
        final isSticky = raw['isSticky'];
        final cutout = raw['displayCutoutMode'];
        if (isSticky is! bool) {
          return BoundaryErr<TrustedWebActivityDisplayMode>(
            targetType: 'TrustedWebActivityDisplayMode',
            violations: <FieldViolation>[
              FieldViolation(
                path: '/isSticky',
                expected: 'bool',
                actual: isSticky == null ? 'absent' : isSticky.runtimeType.toString(),
              ),
            ],
          );
        }
        if (cutout != null && cutout is! int) {
          return BoundaryErr<TrustedWebActivityDisplayMode>(
            targetType: 'TrustedWebActivityDisplayMode',
            violations: <FieldViolation>[
              FieldViolation(
                path: '/displayCutoutMode',
                expected: 'int',
                actual: cutout.runtimeType.toString(),
              ),
            ],
          );
        }
        final immersive = TrustedWebActivityImmersiveDisplayMode.fromMap(raw);
        if (immersive == null) {
          return BoundaryErr<TrustedWebActivityDisplayMode>(
            targetType: 'TrustedWebActivityDisplayMode',
            violations: <FieldViolation>[
              FieldViolation(
                path: '/displayCutoutMode',
                expected: 'an int index into LayoutInDisplayCutoutMode',
                actual: cutout.toString(),
              ),
            ],
          );
        }
        return BoundaryOk<TrustedWebActivityDisplayMode>(immersive);
      default:
        return BoundaryErr<TrustedWebActivityDisplayMode>(
          targetType: 'TrustedWebActivityDisplayMode',
          violations: <FieldViolation>[
            FieldViolation(
              path: '/type',
              expected: "'DEFAULT_MODE' or 'IMMERSIVE_MODE'",
              actual: type == null ? 'absent' : type.toString(),
            ),
          ],
        );
    }
  }
}
