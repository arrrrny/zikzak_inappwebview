// Migrated from @ExchangeableObject codegen by zorphy_migrator — hand-written
// entity (the migrator flagged the custom @ExchangeableObjectConstructor +
// deserializer as manual): fork constructor defaults preserved via @JsonKey
// defaultValue; the ctor asserts (startAnimations/exitAnimations length 2 —
// dev-time validation only) are dropped. Wire matches the old codegen:
// still-codegen types keep their fromNativeValue/fromMap/toMap API, Color_
// as hex, displayMode via the polymorphic type-key deserializer.

import 'package:zorphy_annotation/zorphy_annotation.dart';

import 'dart:ui';

import '../../../types/main.dart';
import '../../../util.dart';

part 'chrome_safari_browser_settings.zorphy.dart';

///Class that represents the ChromeSafariBrowser settings.
abstract interface class _$ChromeSafariBrowserSettingsRich {
  Color? get toolbarBackgroundColor;
  Color? get navigationBarColor;
  Color? get navigationBarDividerColor;
  Color? get secondaryToolbarColor;
  TrustedWebActivityDisplayMode? get displayMode;
  List<AndroidResource>? get startAnimations;
  List<AndroidResource>? get exitAnimations;
  Color? get preferredBarTintColor;
  Color? get preferredControlTintColor;
  ActivityButton? get activityButton;
  UIEventAttribution? get eventAttribution;
  CustomTabsShareState? get shareState;
  TrustedWebActivityScreenOrientation? get screenOrientation;
  DismissButtonStyle? get dismissButtonStyle;
  ModalPresentationStyle? get presentationStyle;
  ModalTransitionStyle? get transitionStyle;
}


@ZorphyValue()
abstract class $ChromeSafariBrowserSettings implements _$ChromeSafariBrowserSettingsRich {
  const $ChromeSafariBrowserSettings({this.showTitle = true, this.enableUrlBarHiding = false, this.instantAppsEnabled = false, this.keepAliveEnabled = false, this.isSingleInstance = false, this.noHistory = false, this.isTrustedWebActivity = false, this.additionalTrustedOrigins = const [], this.alwaysUseBrowserUI = false, this.entersReaderIfAvailable = false, this.barCollapsingEnabled = false});

  @ZorphyField(wireName: 'shareState')
  Object? get shareStateWire;

  @override
  CustomTabsShareState? get shareState => shareStateWire == null ? CustomTabsShareState.SHARE_STATE_DEFAULT : _shareStateFromJson(shareStateWire);
  final bool? showTitle;
  @ZorphyField(wireName: 'toolbarBackgroundColor')
  Object? get toolbarBackgroundColorWire;

  @override
  Color? get toolbarBackgroundColor => _colorFromJson(toolbarBackgroundColorWire);
  @ZorphyField(wireName: 'navigationBarColor')
  Object? get navigationBarColorWire;

  @override
  Color? get navigationBarColor => _colorFromJson(navigationBarColorWire);
  @ZorphyField(wireName: 'navigationBarDividerColor')
  Object? get navigationBarDividerColorWire;

  @override
  Color? get navigationBarDividerColor => _colorFromJson(navigationBarDividerColorWire);
  @ZorphyField(wireName: 'secondaryToolbarColor')
  Object? get secondaryToolbarColorWire;

  @override
  Color? get secondaryToolbarColor => _colorFromJson(secondaryToolbarColorWire);
  final bool? enableUrlBarHiding;
  final bool? instantAppsEnabled;
  String? get packageName;
  final bool? keepAliveEnabled;
  final bool? isSingleInstance;
  final bool? noHistory;
  final bool? isTrustedWebActivity;
  final List<String>? additionalTrustedOrigins;
  @ZorphyField(wireName: 'displayMode')
  Object? get displayModeWire;

  @override
  TrustedWebActivityDisplayMode? get displayMode => _displayModeFromJson(displayModeWire);
  @ZorphyField(wireName: 'screenOrientation')
  Object? get screenOrientationWire;

  @override
  TrustedWebActivityScreenOrientation? get screenOrientation => screenOrientationWire == null ? TrustedWebActivityScreenOrientation.DEFAULT : _screenOrientationFromJson(screenOrientationWire);
  @ZorphyField(wireName: 'startAnimations')
  Object? get startAnimationsWire;

  @override
  List<AndroidResource>? get startAnimations => _startAnimationsFromJson(startAnimationsWire);
  @ZorphyField(wireName: 'exitAnimations')
  Object? get exitAnimationsWire;

  @override
  List<AndroidResource>? get exitAnimations => _exitAnimationsFromJson(exitAnimationsWire);
  final bool? alwaysUseBrowserUI;
  final bool? entersReaderIfAvailable;
  final bool? barCollapsingEnabled;
  @ZorphyField(wireName: 'dismissButtonStyle')
  Object? get dismissButtonStyleWire;

  @override
  DismissButtonStyle? get dismissButtonStyle => dismissButtonStyleWire == null ? DismissButtonStyle.DONE : _dismissButtonStyleFromJson(dismissButtonStyleWire);
  @ZorphyField(wireName: 'preferredBarTintColor')
  Object? get preferredBarTintColorWire;

  @override
  Color? get preferredBarTintColor => _colorFromJson(preferredBarTintColorWire);
  @ZorphyField(wireName: 'preferredControlTintColor')
  Object? get preferredControlTintColorWire;

  @override
  Color? get preferredControlTintColor => _colorFromJson(preferredControlTintColorWire);
  @ZorphyField(wireName: 'presentationStyle')
  Object? get presentationStyleWire;

  @override
  ModalPresentationStyle? get presentationStyle => presentationStyleWire == null ? ModalPresentationStyle.FULL_SCREEN : _presentationStyleFromJson(presentationStyleWire);
  @ZorphyField(wireName: 'transitionStyle')
  Object? get transitionStyleWire;

  @override
  ModalTransitionStyle? get transitionStyle => transitionStyleWire == null ? ModalTransitionStyle.COVER_VERTICAL : _transitionStyleFromJson(transitionStyleWire);
  @ZorphyField(wireName: 'activityButton')
  Object? get activityButtonWire;

  @override
  ActivityButton? get activityButton => _activityButtonFromJson(activityButtonWire);
  @ZorphyField(wireName: 'eventAttribution')
  Object? get eventAttributionWire;

  @override
  UIEventAttribution? get eventAttribution => _eventAttributionFromJson(eventAttributionWire);
}

Color? _colorFromJson(Object? value) {
  if (value == null) return null;
  final color = UtilColor.fromStringRepresentation(value as String);
  return color == null ? null : Color_(color.value);
}

CustomTabsShareState? _shareStateFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < CustomTabsShareState.values.length
      ? CustomTabsShareState.values[value]
      : null;
}

TrustedWebActivityScreenOrientation? _screenOrientationFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < TrustedWebActivityScreenOrientation.values.length
      ? TrustedWebActivityScreenOrientation.values[value]
      : null;
}

DismissButtonStyle? _dismissButtonStyleFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < DismissButtonStyle.values.length
      ? DismissButtonStyle.values[value]
      : null;
}

ModalPresentationStyle? _presentationStyleFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < ModalPresentationStyle.values.length
      ? ModalPresentationStyle.values[value]
      : null;
}

ModalTransitionStyle? _transitionStyleFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < ModalTransitionStyle.values.length
      ? ModalTransitionStyle.values[value]
      : null;
}

ActivityButton? _activityButtonFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : ActivityButton.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

UIEventAttribution? _eventAttributionFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : UIEventAttribution.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

///The old wire deserialized the polymorphic display mode by its `type` key.
TrustedWebActivityDisplayMode? _displayModeFromJson(Object? value) {
  final displayMode = value as Map<String, dynamic>?;
  if (displayMode == null) {
    return null;
  }
  // The concrete display-mode classes are still codegen; dispatch on the
  // type-key wire to restore the concrete subtype.
  switch (displayMode['type']) {
    case 'IMMERSIVE_MODE':
      return TrustedWebActivityImmersiveDisplayMode.fromMap(displayMode);
    case 'DEFAULT_MODE':
    default:
      return TrustedWebActivityDefaultDisplayMode();
  }
}

List<AndroidResource>? _startAnimationsFromJson(Object? value) {
  if (value is! List) return null;
  return value
      // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
      .map((e) => AndroidResource.fromWire((e as Map).cast<String, dynamic>()).getOrThrow())
      .toList();
}

List<AndroidResource>? _exitAnimationsFromJson(Object? value) {
  if (value is! List) return null;
  return value
      // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
      .map((e) => AndroidResource.fromWire((e as Map).cast<String, dynamic>()).getOrThrow())
      .toList();
}

