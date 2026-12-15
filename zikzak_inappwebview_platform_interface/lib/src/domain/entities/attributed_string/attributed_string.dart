import 'package:zorphy_annotation/zorphy_annotation.dart';

import 'dart:ui';

import '../enums/underline_style.dart';
import '../enums/attributed_string_text_effect_style.dart';
import '../../../util.dart';

part 'attributed_string.zorphy.dart';

///Class that represents a string with associated attributes
///used by the [PlatformPullToRefreshController] and [PullToRefreshSettings] classes.
abstract interface class _$AttributedStringRich {
  Color? get backgroundColor;
  Color? get foregroundColor;
  Color? get strokeColor;
  Color? get underlineColor;
  Color? get strikethroughColor;
  UnderlineStyle? get strikethroughStyle;
}


@ZorphyValue()
abstract class $AttributedString implements _$AttributedStringRich {
  ///The characters for the new object.
  String get string;

  ///The color of the background behind the text.
  ///
  ///The value of this attribute is a [Color] object.
  ///Use this attribute to specify the color of the background area behind the text.
  ///If you do not specify this attribute, no background color is drawn.
  @ZorphyField(wireName: 'backgroundColor')
  Object? get backgroundColorWire;

  @override
  Color? get backgroundColor => _backgroundColorFromJson(backgroundColorWire);

  ///The vertical offset for the position of the text.
  ///
  ///The value of this attribute is a number containing a floating point value indicating the character’s offset from the baseline, in points.
  ///The default value is `0`.
  double? get baselineOffset;

  ///The expansion factor of the text.
  ///
  ///The value of this attribute is a number containing a floating point value indicating the log of the expansion factor to be applied to glyphs.
  ///The default value is `0`, indicating no expansion.
  double? get expansion;

  ///The color of the text.
  ///
  ///The value of this attribute is a [Color] object.
  ///Use this attribute to specify the color of the text during rendering.
  ///If you do not specify this attribute, the text is rendered in black.
  @ZorphyField(wireName: 'foregroundColor')
  Object? get foregroundColorWire;

  @override
  Color? get foregroundColor => _foregroundColorFromJson(foregroundColorWire);

  ///The kerning of the text.
  ///
  ///The value of this attribute is a number containing a floating-point value.
  ///This value specifies the number of points by which to adjust kern-pair characters.
  ///Kerning prevents unwanted space from occurring between specific characters and depends on the font.
  ///The value `0` means kerning is disabled. The default value for this attribute is `0`.
  double? get kern;

  ///The ligature of the text.
  ///
  ///The value of this attribute is a number containing an integer.
  ///Ligatures cause specific character combinations to be rendered using a single custom glyph that corresponds to those characters.
  ///The value `0` indicates no ligatures. The value `1` indicates the use of the default ligatures.
  ///The value `2` indicates the use of all ligatures.
  ///The default value for this attribute is `1`. (Value `2` is unsupported on iOS.)
  int? get ligature;

  ///The obliqueness of the text.
  ///
  ///The value of this attribute is a number containing a floating point value indicating skew to be applied to glyphs.
  ///The default value is `0`, indicating no skew.
  double? get obliqueness;

  ///The color of the strikethrough.
  ///
  ///The value of this attribute is a [Color] object. The default value is `null`, indicating same as foreground color.
  @ZorphyField(wireName: 'strikethroughColor')
  Object? get strikethroughColorWire;

  @override
  Color? get strikethroughColor => _strikethroughColorFromJson(strikethroughColorWire);

  ///The strikethrough style of the text.
  ///
  ///This value indicates whether the text has a line through it and corresponds to one of the constants described in [UnderlineStyle].
  ///The default value for this attribute is [UnderlineStyle.STYLE_NONE].
  @ZorphyField(wireName: 'strikethroughStyle')
  Object? get strikethroughStyleWire;

  @override
  UnderlineStyle? get strikethroughStyle => _strikethroughStyleFromJson(strikethroughStyleWire);

  ///The color of the stroke.
  ///
  ///The value of this parameter is a [Color] object.
  ///If it is not defined (which is the case by default), it is assumed to be the same as the value of foregroundColor;
  ///otherwise, it describes the outline color.
  @ZorphyField(wireName: 'strokeColor')
  Object? get strokeColorWire;

  @override
  Color? get strokeColor => _strokeColorFromJson(strokeColorWire);

  ///The width of the stroke.
  ///
  ///The value of this attribute is a number containing a floating-point value.
  ///This value represents the amount to change the stroke width and is specified as a percentage of the font point size.
  ///Specify `0` (the default) for no additional changes.
  ///Specify positive values to change the stroke width alone.
  ///Specify negative values to stroke and fill the text.
  ///For example, a typical value for outlined text would be `3.0`.
  double? get strokeWidth;

  ///The text effect.
  ///
  ///The value of this attribute is a [AttributedStringTextEffectStyle] object.
  ///The default value of this property is `null`, indicating no text effect.
  AttributedStringTextEffectStyle? get textEffect;

  ///The color of the underline.
  ///
  ///The value of this attribute is a [Color] object.
  ///The default value is `null`, indicating same as foreground color.
  @ZorphyField(wireName: 'underlineColor')
  Object? get underlineColorWire;

  @override
  Color? get underlineColor => _underlineColorFromJson(underlineColorWire);

  ///The underline style of the text.
  ///
  ///This value indicates whether the text is underlined and corresponds to one of the constants described in [UnderlineStyle].
  ///The default value for this attribute is [UnderlineStyle.STYLE_NONE].
  UnderlineStyle? get underlineStyle;
}

Color? _backgroundColorFromJson(Object? value) {
  if (value == null) return null;
  final color = UtilColor.fromStringRepresentation(value as String);
  return color == null ? null : Color_(color.value);
}

Color? _foregroundColorFromJson(Object? value) {
  if (value == null) return null;
  final color = UtilColor.fromStringRepresentation(value as String);
  return color == null ? null : Color_(color.value);
}

Color? _strikethroughColorFromJson(Object? value) {
  if (value == null) return null;
  final color = UtilColor.fromStringRepresentation(value as String);
  return color == null ? null : Color_(color.value);
}

Color? _strokeColorFromJson(Object? value) {
  if (value == null) return null;
  final color = UtilColor.fromStringRepresentation(value as String);
  return color == null ? null : Color_(color.value);
}

Color? _underlineColorFromJson(Object? value) {
  if (value == null) return null;
  final color = UtilColor.fromStringRepresentation(value as String);
  return color == null ? null : Color_(color.value);
}

UnderlineStyle? _strikethroughStyleFromJson(Object? value) =>
    underlineStyleFromWire(value);

