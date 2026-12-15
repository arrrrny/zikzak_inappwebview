import 'package:zorphy_annotation/zorphy_annotation.dart';

import 'dart:ui';

import '../attributed_string/attributed_string.dart';
import '../enums/pull_to_refresh_size.dart';
import '../../../util.dart';

part 'pull_to_refresh_settings.zorphy.dart';

///Pull-To-Refresh Settings
abstract interface class _$PullToRefreshSettingsRich {
  Color? get color;
  Color? get backgroundColor;
  PullToRefreshSize? get size;
  AttributedString? get attributedTitle;
}

@ZorphyValue()
abstract class $PullToRefreshSettings implements _$PullToRefreshSettingsRich {
  const $PullToRefreshSettings({this.enabled = true});

  ///Sets whether the pull-to-refresh feature is enabled or not.
  ///The default value is `true`.
  ///
  ///**Officially Supported Platforms/Implementations**:
  final bool? enabled;

  ///The color of the refresh control.
  ///
  ///**Officially Supported Platforms/Implementations**:
  @ZorphyField(wireName: 'color')
  Object? get colorWire;

  @override
  Color? get color => _colorFromJson(colorWire);

  ///The background color of the refresh control.
  ///
  ///**Officially Supported Platforms/Implementations**:
  @ZorphyField(wireName: 'backgroundColor')
  Object? get backgroundColorWire;

  @override
  Color? get backgroundColor => _colorFromJson(backgroundColorWire);

  ///The distance to trigger a sync in dips.
  ///
  ///**Officially Supported Platforms/Implementations**:
  int? get distanceToTriggerSync;

  ///The distance in pixels that the refresh indicator can be pulled beyond its resting position.
  ///
  ///**Officially Supported Platforms/Implementations**:
  int? get slingshotDistance;

  ///The size of the refresh indicator.
  ///
  ///**Officially Supported Platforms/Implementations**:
  @ZorphyField(wireName: 'size')
  Object? get sizeWire;

  @override
  PullToRefreshSize? get size => _sizeFromJson(sizeWire);

  ///The title text to display in the refresh control.
  ///
  ///**Officially Supported Platforms/Implementations**:
  @ZorphyField(wireName: 'attributedTitle')
  Object? get attributedTitleWire;

  @override
  AttributedString? get attributedTitle => _attributedTitleFromJson(attributedTitleWire);
}

Color? _colorFromJson(Object? value) {
  if (value == null) return null;
  final color = UtilColor.fromStringRepresentation(value as String);
  return color == null ? null : Color_(color.value);
}

AttributedString? _attributedTitleFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : AttributedString.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

PullToRefreshSize? _sizeFromJson(Object? value) {
  if (value is! int) return null;
  return switch (value) {
    1 => PullToRefreshSize.DEFAULT,
    0 => PullToRefreshSize.LARGE,
    _ => null,
  };
}

