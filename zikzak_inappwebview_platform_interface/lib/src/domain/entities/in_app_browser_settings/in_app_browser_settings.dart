import 'package:zorphy_annotation/zorphy_annotation.dart';

import 'dart:ui';

import '../in_app_webview_rect/in_app_webview_rect.dart';
import '../enums/modal_presentation_style.dart';
import '../enums/modal_transition_style.dart';
import '../enums/window_style_mask.dart';
import '../enums/window_titlebar_separator_style.dart';
import '../enums/window_type.dart';
import '../../../util.dart';

import '../in_app_webview_settings/in_app_webview_settings.dart';

part 'in_app_browser_settings.zorphy.dart';

///Class that represents the settings that can be used for an [InAppBrowser] instance.
class InAppBrowserClassSettings {
  ///Browser settings.
  late InAppBrowserSettings browserSettings;

  ///WebView settings.
  late InAppWebViewSettings webViewSettings;

  InAppBrowserClassSettings({
    InAppBrowserSettings? browserSettings,
    InAppWebViewSettings? webViewSettings,
  }) {
    this.browserSettings = browserSettings ?? InAppBrowserSettings.fromTrusted();
    this.webViewSettings = webViewSettings ?? InAppWebViewSettings.fromTrusted();
  }

  Map<String, dynamic> toMap() {
    Map<String, dynamic> settings = {};

    settings.addAll(browserSettings.toWire());
    settings.addAll(webViewSettings.toWire());

    return settings;
  }

  Map<String, dynamic> toJson() {
    return toMap();
  }

  @override
  String toString() {
    return toMap().toString();
  }

  factory InAppBrowserClassSettings.fromMap(
    Map<String, dynamic> settings, {
    InAppBrowserClassSettings? instance,
  }) {
    instance ??= InAppBrowserClassSettings();
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    instance.browserSettings = InAppBrowserSettings.fromWire(settings).getOrThrow();
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    instance.webViewSettings = InAppWebViewSettings.fromWire(settings).getOrThrow();
    return instance;
  }

  InAppBrowserClassSettings copy() {
    return InAppBrowserClassSettings.fromMap(toMap());
  }
}

///This class represents all [InAppBrowser] settings available.
abstract interface class _$InAppBrowserSettingsRich {
  Color? get toolbarTopBackgroundColor;
  Color? get toolbarTopBarTintColor;
  Color? get toolbarTopTintColor;
  Color? get toolbarBottomBackgroundColor;
  Color? get toolbarBottomTintColor;
  Color? get closeButtonColor;
  Color? get menuButtonColor;
  WindowType? get windowType;
  WindowStyleMask? get windowStyleMask;
  InAppWebViewRect? get windowFrame;
  ModalPresentationStyle? get presentationStyle;
  ModalTransitionStyle? get transitionStyle;
  WindowTitlebarSeparatorStyle? get windowTitlebarSeparatorStyle;
}


@ZorphyValue()
abstract class $InAppBrowserSettings implements _$InAppBrowserSettingsRich {
  const $InAppBrowserSettings({this.hidden = false, this.hideToolbarTop = false, this.hideUrlBar = false, this.hideProgressBar = false, this.hideDefaultMenuItems = false, this.toolbarTopTranslucent = true, this.hideToolbarBottom = false, this.toolbarBottomTranslucent = true, this.hideCloseButton = false, this.hideTitleBar = false, this.closeOnCannotGoBack = true, this.allowGoBackWithBackButton = true, this.shouldCloseOnBackButtonPressed = false, this.windowAlphaValue = 1.0});

  ///Set to `true` to create the browser and load the page, but not show it. Omit or set to `false` to have the browser open and load normally.
  ///The default value is `false`.
  final bool? hidden;

  ///Set to `true` to hide the toolbar at the top of the WebView. The default value is `false`.
  final bool? hideToolbarTop;

  ///Set the custom background color of the toolbar at the top.
  @ZorphyField(wireName: 'toolbarTopBackgroundColor')
  Object? get toolbarTopBackgroundColorWire;

  @override
  Color? get toolbarTopBackgroundColor => _colorFromJson(toolbarTopBackgroundColorWire);

  ///Set to `true` to hide the url bar on the toolbar at the top. The default value is `false`.
  final bool? hideUrlBar;

  ///Set to `true` to hide the progress bar when the WebView is loading a page. The default value is `false`.
  final bool? hideProgressBar;

  ///Set to `true` to hide the default menu items. The default value is `false`.
  final bool? hideDefaultMenuItems;

  ///Set to `true` to set the toolbar at the top translucent. The default value is `true`.
  final bool? toolbarTopTranslucent;

  ///Set the tint color to apply to the navigation bar background.
  @ZorphyField(wireName: 'toolbarTopBarTintColor')
  Object? get toolbarTopBarTintColorWire;

  @override
  Color? get toolbarTopBarTintColor => _colorFromJson(toolbarTopBarTintColorWire);

  ///Set the tint color to apply to the navigation items and bar button items.
  @ZorphyField(wireName: 'toolbarTopTintColor')
  Object? get toolbarTopTintColorWire;

  @override
  Color? get toolbarTopTintColor => _colorFromJson(toolbarTopTintColorWire);

  ///Set to `true` to hide the toolbar at the bottom of the WebView. The default value is `false`.
  final bool? hideToolbarBottom;

  ///Set the custom background color of the toolbar at the bottom.
  @ZorphyField(wireName: 'toolbarBottomBackgroundColor')
  Object? get toolbarBottomBackgroundColorWire;

  @override
  Color? get toolbarBottomBackgroundColor => _colorFromJson(toolbarBottomBackgroundColorWire);

  ///Set the tint color to apply to the bar button items.
  @ZorphyField(wireName: 'toolbarBottomTintColor')
  Object? get toolbarBottomTintColorWire;

  @override
  Color? get toolbarBottomTintColor => _colorFromJson(toolbarBottomTintColorWire);

  ///Set to `true` to set the toolbar at the bottom translucent. The default value is `true`.
  final bool? toolbarBottomTranslucent;

  ///Set the custom text for the close button.
  String? get closeButtonCaption;

  ///Set the custom color for the close button.
  @ZorphyField(wireName: 'closeButtonColor')
  Object? get closeButtonColorWire;

  @override
  Color? get closeButtonColor => _colorFromJson(closeButtonColorWire);

  ///Set to `true` to hide the close button. The default value is `false`.
  final bool? hideCloseButton;

  ///Set the custom color for the menu button.
  @ZorphyField(wireName: 'menuButtonColor')
  Object? get menuButtonColorWire;

  @override
  Color? get menuButtonColor => _colorFromJson(menuButtonColorWire);

  ///Set the custom modal presentation style when presenting the WebView. The default value is [ModalPresentationStyle.FULL_SCREEN].
  @ZorphyField(wireName: 'presentationStyle')
  Object? get presentationStyleWire;

  @override
  ModalPresentationStyle? get presentationStyle => presentationStyleWire == null ? ModalPresentationStyle.FULL_SCREEN : _presentationStyleFromJson(presentationStyleWire);

  ///Set to the custom transition style when presenting the WebView. The default value is [ModalTransitionStyle.COVER_VERTICAL].
  @ZorphyField(wireName: 'transitionStyle')
  Object? get transitionStyleWire;

  @override
  ModalTransitionStyle? get transitionStyle => transitionStyleWire == null ? ModalTransitionStyle.COVER_VERTICAL : _transitionStyleFromJson(transitionStyleWire);

  ///Set to `true` if you want the title should be displayed. The default value is `false`.
  final bool? hideTitleBar;

  ///Set the action bar's title.
  String? get toolbarTopFixedTitle;

  ///Set to `false` to not close the InAppBrowser when the user click on the Android back button and the WebView cannot go back to the history. The default value is `true`.
  final bool? closeOnCannotGoBack;

  ///Set to `false` to block the InAppBrowser WebView going back when the user click on the Android back button. The default value is `true`.
  final bool? allowGoBackWithBackButton;

  ///Set to `true` to close the InAppBrowser when the user click on the Android back button. The default value is `false`.
  final bool? shouldCloseOnBackButtonPressed;

  ///How the browser window should be added to the main window.
  ///The default value is [WindowType.WINDOW].
  @ZorphyField(wireName: 'windowType')
  Object? get windowTypeWire;

  @override
  WindowType? get windowType => _windowTypeFromJson(windowTypeWire);

  ///The window’s alpha value.
  ///The default value is `1.0`.
  final double? windowAlphaValue;

  ///Flags that describe the window’s current style, such as if it’s resizable or in full-screen mode.
  @ZorphyField(wireName: 'windowStyleMask')
  Object? get windowStyleMaskWire;

  @override
  WindowStyleMask? get windowStyleMask => _windowStyleMaskFromJson(windowStyleMaskWire);

  ///The type of separator that the app displays between the title bar and content of a window.
  @ZorphyField(wireName: 'windowTitlebarSeparatorStyle')
  Object? get windowTitlebarSeparatorStyleWire;

  @override
  WindowTitlebarSeparatorStyle? get windowTitlebarSeparatorStyle => _windowTitlebarSeparatorStyleFromJson(windowTitlebarSeparatorStyleWire);

  ///Sets the origin and size of the window’s frame rectangle according to a given frame rectangle,
  ///thereby setting its position and size onscreen.
  @ZorphyField(wireName: 'windowFrame')
  Object? get windowFrameWire;

  @override
  InAppWebViewRect? get windowFrame => _windowFrameFromJson(windowFrameWire);
}

Color? _colorFromJson(Object? value) {
  if (value == null) return null;
  final color = UtilColor.fromStringRepresentation(value as String);
  return color == null ? null : Color_(color.value);
}

ModalPresentationStyle? _presentationStyleFromJson(Object? value) =>
    modalPresentationStyleFromWire(value);

ModalTransitionStyle? _transitionStyleFromJson(Object? value) =>
    modalTransitionStyleFromWire(value);

WindowType? _windowTypeFromJson(Object? value) => windowTypeFromWire(value);

WindowStyleMask? _windowStyleMaskFromJson(Object? value) =>
    windowStyleMaskFromWire(value);

WindowTitlebarSeparatorStyle? _windowTitlebarSeparatorStyleFromJson(
  Object? value,
) => windowTitlebarSeparatorStyleFromWire(value);

InAppWebViewRect? _windowFrameFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : InAppWebViewRect.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

