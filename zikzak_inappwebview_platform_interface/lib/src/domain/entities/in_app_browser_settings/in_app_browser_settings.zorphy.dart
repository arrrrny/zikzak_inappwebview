// dart format width=80
part of 'in_app_browser_settings.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class InAppBrowserSettings
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$InAppBrowserSettingsRich {
  const InAppBrowserSettings.fromTrusted({
    this.hidden = false,
    this.hideToolbarTop = false,
    this.toolbarTopBackgroundColorWire,
    this.hideUrlBar = false,
    this.hideProgressBar = false,
    this.hideDefaultMenuItems = false,
    this.toolbarTopTranslucent = true,
    this.toolbarTopBarTintColorWire,
    this.toolbarTopTintColorWire,
    this.hideToolbarBottom = false,
    this.toolbarBottomBackgroundColorWire,
    this.toolbarBottomTintColorWire,
    this.toolbarBottomTranslucent = true,
    this.closeButtonCaption,
    this.closeButtonColorWire,
    this.hideCloseButton = false,
    this.menuButtonColorWire,
    this.presentationStyleWire,
    this.transitionStyleWire,
    this.hideTitleBar = false,
    this.toolbarTopFixedTitle,
    this.closeOnCannotGoBack = true,
    this.allowGoBackWithBackButton = true,
    this.shouldCloseOnBackButtonPressed = false,
    this.windowTypeWire,
    this.windowAlphaValue = 1.0,
    this.windowStyleMaskWire,
    this.windowTitlebarSeparatorStyleWire,
    this.windowFrameWire,
  });

  final bool? hidden;

  final bool? hideToolbarTop;

  final Object? toolbarTopBackgroundColorWire;

  final bool? hideUrlBar;

  final bool? hideProgressBar;

  final bool? hideDefaultMenuItems;

  final bool? toolbarTopTranslucent;

  final Object? toolbarTopBarTintColorWire;

  final Object? toolbarTopTintColorWire;

  final bool? hideToolbarBottom;

  final Object? toolbarBottomBackgroundColorWire;

  final Object? toolbarBottomTintColorWire;

  final bool? toolbarBottomTranslucent;

  final String? closeButtonCaption;

  final Object? closeButtonColorWire;

  final bool? hideCloseButton;

  final Object? menuButtonColorWire;

  final Object? presentationStyleWire;

  final Object? transitionStyleWire;

  final bool? hideTitleBar;

  final String? toolbarTopFixedTitle;

  final bool? closeOnCannotGoBack;

  final bool? allowGoBackWithBackButton;

  final bool? shouldCloseOnBackButtonPressed;

  final Object? windowTypeWire;

  final double? windowAlphaValue;

  final Object? windowStyleMaskWire;

  final Object? windowTitlebarSeparatorStyleWire;

  final Object? windowFrameWire;

  static const InAppBrowserSettingsLenses lenses = InAppBrowserSettingsLenses();

  static const String hiddenPointer = '/hidden';

  static const String hideToolbarTopPointer = '/hideToolbarTop';

  static const String toolbarTopBackgroundColorWirePointer =
      '/toolbarTopBackgroundColor';

  static const String hideUrlBarPointer = '/hideUrlBar';

  static const String hideProgressBarPointer = '/hideProgressBar';

  static const String hideDefaultMenuItemsPointer = '/hideDefaultMenuItems';

  static const String toolbarTopTranslucentPointer = '/toolbarTopTranslucent';

  static const String toolbarTopBarTintColorWirePointer =
      '/toolbarTopBarTintColor';

  static const String toolbarTopTintColorWirePointer = '/toolbarTopTintColor';

  static const String hideToolbarBottomPointer = '/hideToolbarBottom';

  static const String toolbarBottomBackgroundColorWirePointer =
      '/toolbarBottomBackgroundColor';

  static const String toolbarBottomTintColorWirePointer =
      '/toolbarBottomTintColor';

  static const String toolbarBottomTranslucentPointer =
      '/toolbarBottomTranslucent';

  static const String closeButtonCaptionPointer = '/closeButtonCaption';

  static const String closeButtonColorWirePointer = '/closeButtonColor';

  static const String hideCloseButtonPointer = '/hideCloseButton';

  static const String menuButtonColorWirePointer = '/menuButtonColor';

  static const String presentationStyleWirePointer = '/presentationStyle';

  static const String transitionStyleWirePointer = '/transitionStyle';

  static const String hideTitleBarPointer = '/hideTitleBar';

  static const String toolbarTopFixedTitlePointer = '/toolbarTopFixedTitle';

  static const String closeOnCannotGoBackPointer = '/closeOnCannotGoBack';

  static const String allowGoBackWithBackButtonPointer =
      '/allowGoBackWithBackButton';

  static const String shouldCloseOnBackButtonPressedPointer =
      '/shouldCloseOnBackButtonPressed';

  static const String windowTypeWirePointer = '/windowType';

  static const String windowAlphaValuePointer = '/windowAlphaValue';

  static const String windowStyleMaskWirePointer = '/windowStyleMask';

  static const String windowTitlebarSeparatorStyleWirePointer =
      '/windowTitlebarSeparatorStyle';

  static const String windowFrameWirePointer = '/windowFrame';

  InAppBrowserSettingsCopyWith get copyWith =>
      _InAppBrowserSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InAppBrowserSettings &&
        this.hidden == other.hidden &&
        this.hideToolbarTop == other.hideToolbarTop &&
        this.toolbarTopBackgroundColorWire ==
            other.toolbarTopBackgroundColorWire &&
        this.hideUrlBar == other.hideUrlBar &&
        this.hideProgressBar == other.hideProgressBar &&
        this.hideDefaultMenuItems == other.hideDefaultMenuItems &&
        this.toolbarTopTranslucent == other.toolbarTopTranslucent &&
        this.toolbarTopBarTintColorWire == other.toolbarTopBarTintColorWire &&
        this.toolbarTopTintColorWire == other.toolbarTopTintColorWire &&
        this.hideToolbarBottom == other.hideToolbarBottom &&
        this.toolbarBottomBackgroundColorWire ==
            other.toolbarBottomBackgroundColorWire &&
        this.toolbarBottomTintColorWire == other.toolbarBottomTintColorWire &&
        this.toolbarBottomTranslucent == other.toolbarBottomTranslucent &&
        this.closeButtonCaption == other.closeButtonCaption &&
        this.closeButtonColorWire == other.closeButtonColorWire &&
        this.hideCloseButton == other.hideCloseButton &&
        this.menuButtonColorWire == other.menuButtonColorWire &&
        this.presentationStyleWire == other.presentationStyleWire &&
        this.transitionStyleWire == other.transitionStyleWire &&
        this.hideTitleBar == other.hideTitleBar &&
        this.toolbarTopFixedTitle == other.toolbarTopFixedTitle &&
        this.closeOnCannotGoBack == other.closeOnCannotGoBack &&
        this.allowGoBackWithBackButton == other.allowGoBackWithBackButton &&
        this.shouldCloseOnBackButtonPressed ==
            other.shouldCloseOnBackButtonPressed &&
        this.windowTypeWire == other.windowTypeWire &&
        this.windowAlphaValue == other.windowAlphaValue &&
        this.windowStyleMaskWire == other.windowStyleMaskWire &&
        this.windowTitlebarSeparatorStyleWire ==
            other.windowTitlebarSeparatorStyleWire &&
        this.windowFrameWire == other.windowFrameWire;
  }

  @override
  int get hashCode => Object.hashAll([
    hidden,
    hideToolbarTop,
    toolbarTopBackgroundColorWire,
    hideUrlBar,
    hideProgressBar,
    hideDefaultMenuItems,
    toolbarTopTranslucent,
    toolbarTopBarTintColorWire,
    toolbarTopTintColorWire,
    hideToolbarBottom,
    toolbarBottomBackgroundColorWire,
    toolbarBottomTintColorWire,
    toolbarBottomTranslucent,
    closeButtonCaption,
    closeButtonColorWire,
    hideCloseButton,
    menuButtonColorWire,
    presentationStyleWire,
    transitionStyleWire,
    hideTitleBar,
    toolbarTopFixedTitle,
    closeOnCannotGoBack,
    allowGoBackWithBackButton,
    shouldCloseOnBackButtonPressed,
    windowTypeWire,
    windowAlphaValue,
    windowStyleMaskWire,
    windowTitlebarSeparatorStyleWire,
    windowFrameWire,
  ]);

  @override
  String toString() =>
      'InAppBrowserSettings(hidden: ${hidden}, hideToolbarTop: ${hideToolbarTop}, toolbarTopBackgroundColorWire: ${toolbarTopBackgroundColorWire}, hideUrlBar: ${hideUrlBar}, hideProgressBar: ${hideProgressBar}, hideDefaultMenuItems: ${hideDefaultMenuItems}, toolbarTopTranslucent: ${toolbarTopTranslucent}, toolbarTopBarTintColorWire: ${toolbarTopBarTintColorWire}, toolbarTopTintColorWire: ${toolbarTopTintColorWire}, hideToolbarBottom: ${hideToolbarBottom}, toolbarBottomBackgroundColorWire: ${toolbarBottomBackgroundColorWire}, toolbarBottomTintColorWire: ${toolbarBottomTintColorWire}, toolbarBottomTranslucent: ${toolbarBottomTranslucent}, closeButtonCaption: ${closeButtonCaption}, closeButtonColorWire: ${closeButtonColorWire}, hideCloseButton: ${hideCloseButton}, menuButtonColorWire: ${menuButtonColorWire}, presentationStyleWire: ${presentationStyleWire}, transitionStyleWire: ${transitionStyleWire}, hideTitleBar: ${hideTitleBar}, toolbarTopFixedTitle: ${toolbarTopFixedTitle}, closeOnCannotGoBack: ${closeOnCannotGoBack}, allowGoBackWithBackButton: ${allowGoBackWithBackButton}, shouldCloseOnBackButtonPressed: ${shouldCloseOnBackButtonPressed}, windowTypeWire: ${windowTypeWire}, windowAlphaValue: ${windowAlphaValue}, windowStyleMaskWire: ${windowStyleMaskWire}, windowTitlebarSeparatorStyleWire: ${windowTitlebarSeparatorStyleWire}, windowFrameWire: ${windowFrameWire})';

  Color? get toolbarTopBackgroundColor =>
      _colorFromJson(toolbarTopBackgroundColorWire);

  Color? get toolbarTopBarTintColor =>
      _colorFromJson(toolbarTopBarTintColorWire);

  Color? get toolbarTopTintColor => _colorFromJson(toolbarTopTintColorWire);

  Color? get toolbarBottomBackgroundColor =>
      _colorFromJson(toolbarBottomBackgroundColorWire);

  Color? get toolbarBottomTintColor =>
      _colorFromJson(toolbarBottomTintColorWire);

  Color? get closeButtonColor => _colorFromJson(closeButtonColorWire);

  Color? get menuButtonColor => _colorFromJson(menuButtonColorWire);

  ModalPresentationStyle? get presentationStyle => presentationStyleWire == null
      ? ModalPresentationStyle.FULL_SCREEN
      : _presentationStyleFromJson(presentationStyleWire);

  ModalTransitionStyle? get transitionStyle => transitionStyleWire == null
      ? ModalTransitionStyle.COVER_VERTICAL
      : _transitionStyleFromJson(transitionStyleWire);

  WindowType? get windowType => _windowTypeFromJson(windowTypeWire);

  WindowStyleMask? get windowStyleMask =>
      _windowStyleMaskFromJson(windowStyleMaskWire);

  WindowTitlebarSeparatorStyle? get windowTitlebarSeparatorStyle =>
      _windowTitlebarSeparatorStyleFromJson(windowTitlebarSeparatorStyleWire);

  InAppWebViewRect? get windowFrame => _windowFrameFromJson(windowFrameWire);

  static ZorphyBoundaryResult<InAppBrowserSettings> fromWire(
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
      return BoundaryErr<InAppBrowserSettings>(
        targetType: 'InAppBrowserSettings',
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
          'hidden',
          'hideToolbarTop',
          'toolbarTopBackgroundColor',
          'hideUrlBar',
          'hideProgressBar',
          'hideDefaultMenuItems',
          'toolbarTopTranslucent',
          'toolbarTopBarTintColor',
          'toolbarTopTintColor',
          'hideToolbarBottom',
          'toolbarBottomBackgroundColor',
          'toolbarBottomTintColor',
          'toolbarBottomTranslucent',
          'closeButtonCaption',
          'closeButtonColor',
          'hideCloseButton',
          'menuButtonColor',
          'presentationStyle',
          'transitionStyle',
          'hideTitleBar',
          'toolbarTopFixedTitle',
          'closeOnCannotGoBack',
          'allowGoBackWithBackButton',
          'shouldCloseOnBackButtonPressed',
          'windowType',
          'windowAlphaValue',
          'windowStyleMask',
          'windowTitlebarSeparatorStyle',
          'windowFrame',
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
    final Object? raw_hidden = rawMap['hidden'];
    bool? _hidden;
    if (raw_hidden != null) {
      _hidden = _boundaryAs<bool>(raw_hidden, hiddenPointer, violations);
    }
    final Object? raw_hideToolbarTop = rawMap['hideToolbarTop'];
    bool? _hideToolbarTop;
    if (raw_hideToolbarTop != null) {
      _hideToolbarTop = _boundaryAs<bool>(
        raw_hideToolbarTop,
        hideToolbarTopPointer,
        violations,
      );
    }
    final Object? raw_toolbarTopBackgroundColorWire =
        rawMap['toolbarTopBackgroundColor'];
    Object? _toolbarTopBackgroundColorWire;
    if (raw_toolbarTopBackgroundColorWire != null) {
      _toolbarTopBackgroundColorWire = _boundaryAs<Object>(
        raw_toolbarTopBackgroundColorWire,
        toolbarTopBackgroundColorWirePointer,
        violations,
      );
    }
    final Object? raw_hideUrlBar = rawMap['hideUrlBar'];
    bool? _hideUrlBar;
    if (raw_hideUrlBar != null) {
      _hideUrlBar = _boundaryAs<bool>(
        raw_hideUrlBar,
        hideUrlBarPointer,
        violations,
      );
    }
    final Object? raw_hideProgressBar = rawMap['hideProgressBar'];
    bool? _hideProgressBar;
    if (raw_hideProgressBar != null) {
      _hideProgressBar = _boundaryAs<bool>(
        raw_hideProgressBar,
        hideProgressBarPointer,
        violations,
      );
    }
    final Object? raw_hideDefaultMenuItems = rawMap['hideDefaultMenuItems'];
    bool? _hideDefaultMenuItems;
    if (raw_hideDefaultMenuItems != null) {
      _hideDefaultMenuItems = _boundaryAs<bool>(
        raw_hideDefaultMenuItems,
        hideDefaultMenuItemsPointer,
        violations,
      );
    }
    final Object? raw_toolbarTopTranslucent = rawMap['toolbarTopTranslucent'];
    bool? _toolbarTopTranslucent;
    if (raw_toolbarTopTranslucent != null) {
      _toolbarTopTranslucent = _boundaryAs<bool>(
        raw_toolbarTopTranslucent,
        toolbarTopTranslucentPointer,
        violations,
      );
    }
    final Object? raw_toolbarTopBarTintColorWire =
        rawMap['toolbarTopBarTintColor'];
    Object? _toolbarTopBarTintColorWire;
    if (raw_toolbarTopBarTintColorWire != null) {
      _toolbarTopBarTintColorWire = _boundaryAs<Object>(
        raw_toolbarTopBarTintColorWire,
        toolbarTopBarTintColorWirePointer,
        violations,
      );
    }
    final Object? raw_toolbarTopTintColorWire = rawMap['toolbarTopTintColor'];
    Object? _toolbarTopTintColorWire;
    if (raw_toolbarTopTintColorWire != null) {
      _toolbarTopTintColorWire = _boundaryAs<Object>(
        raw_toolbarTopTintColorWire,
        toolbarTopTintColorWirePointer,
        violations,
      );
    }
    final Object? raw_hideToolbarBottom = rawMap['hideToolbarBottom'];
    bool? _hideToolbarBottom;
    if (raw_hideToolbarBottom != null) {
      _hideToolbarBottom = _boundaryAs<bool>(
        raw_hideToolbarBottom,
        hideToolbarBottomPointer,
        violations,
      );
    }
    final Object? raw_toolbarBottomBackgroundColorWire =
        rawMap['toolbarBottomBackgroundColor'];
    Object? _toolbarBottomBackgroundColorWire;
    if (raw_toolbarBottomBackgroundColorWire != null) {
      _toolbarBottomBackgroundColorWire = _boundaryAs<Object>(
        raw_toolbarBottomBackgroundColorWire,
        toolbarBottomBackgroundColorWirePointer,
        violations,
      );
    }
    final Object? raw_toolbarBottomTintColorWire =
        rawMap['toolbarBottomTintColor'];
    Object? _toolbarBottomTintColorWire;
    if (raw_toolbarBottomTintColorWire != null) {
      _toolbarBottomTintColorWire = _boundaryAs<Object>(
        raw_toolbarBottomTintColorWire,
        toolbarBottomTintColorWirePointer,
        violations,
      );
    }
    final Object? raw_toolbarBottomTranslucent =
        rawMap['toolbarBottomTranslucent'];
    bool? _toolbarBottomTranslucent;
    if (raw_toolbarBottomTranslucent != null) {
      _toolbarBottomTranslucent = _boundaryAs<bool>(
        raw_toolbarBottomTranslucent,
        toolbarBottomTranslucentPointer,
        violations,
      );
    }
    final Object? raw_closeButtonCaption = rawMap['closeButtonCaption'];
    String? _closeButtonCaption;
    if (raw_closeButtonCaption != null) {
      _closeButtonCaption = _boundaryAs<String>(
        raw_closeButtonCaption,
        closeButtonCaptionPointer,
        violations,
      );
    }
    final Object? raw_closeButtonColorWire = rawMap['closeButtonColor'];
    Object? _closeButtonColorWire;
    if (raw_closeButtonColorWire != null) {
      _closeButtonColorWire = _boundaryAs<Object>(
        raw_closeButtonColorWire,
        closeButtonColorWirePointer,
        violations,
      );
    }
    final Object? raw_hideCloseButton = rawMap['hideCloseButton'];
    bool? _hideCloseButton;
    if (raw_hideCloseButton != null) {
      _hideCloseButton = _boundaryAs<bool>(
        raw_hideCloseButton,
        hideCloseButtonPointer,
        violations,
      );
    }
    final Object? raw_menuButtonColorWire = rawMap['menuButtonColor'];
    Object? _menuButtonColorWire;
    if (raw_menuButtonColorWire != null) {
      _menuButtonColorWire = _boundaryAs<Object>(
        raw_menuButtonColorWire,
        menuButtonColorWirePointer,
        violations,
      );
    }
    final Object? raw_presentationStyleWire = rawMap['presentationStyle'];
    Object? _presentationStyleWire;
    if (raw_presentationStyleWire != null) {
      _presentationStyleWire = _boundaryAs<Object>(
        raw_presentationStyleWire,
        presentationStyleWirePointer,
        violations,
      );
    }
    final Object? raw_transitionStyleWire = rawMap['transitionStyle'];
    Object? _transitionStyleWire;
    if (raw_transitionStyleWire != null) {
      _transitionStyleWire = _boundaryAs<Object>(
        raw_transitionStyleWire,
        transitionStyleWirePointer,
        violations,
      );
    }
    final Object? raw_hideTitleBar = rawMap['hideTitleBar'];
    bool? _hideTitleBar;
    if (raw_hideTitleBar != null) {
      _hideTitleBar = _boundaryAs<bool>(
        raw_hideTitleBar,
        hideTitleBarPointer,
        violations,
      );
    }
    final Object? raw_toolbarTopFixedTitle = rawMap['toolbarTopFixedTitle'];
    String? _toolbarTopFixedTitle;
    if (raw_toolbarTopFixedTitle != null) {
      _toolbarTopFixedTitle = _boundaryAs<String>(
        raw_toolbarTopFixedTitle,
        toolbarTopFixedTitlePointer,
        violations,
      );
    }
    final Object? raw_closeOnCannotGoBack = rawMap['closeOnCannotGoBack'];
    bool? _closeOnCannotGoBack;
    if (raw_closeOnCannotGoBack != null) {
      _closeOnCannotGoBack = _boundaryAs<bool>(
        raw_closeOnCannotGoBack,
        closeOnCannotGoBackPointer,
        violations,
      );
    }
    final Object? raw_allowGoBackWithBackButton =
        rawMap['allowGoBackWithBackButton'];
    bool? _allowGoBackWithBackButton;
    if (raw_allowGoBackWithBackButton != null) {
      _allowGoBackWithBackButton = _boundaryAs<bool>(
        raw_allowGoBackWithBackButton,
        allowGoBackWithBackButtonPointer,
        violations,
      );
    }
    final Object? raw_shouldCloseOnBackButtonPressed =
        rawMap['shouldCloseOnBackButtonPressed'];
    bool? _shouldCloseOnBackButtonPressed;
    if (raw_shouldCloseOnBackButtonPressed != null) {
      _shouldCloseOnBackButtonPressed = _boundaryAs<bool>(
        raw_shouldCloseOnBackButtonPressed,
        shouldCloseOnBackButtonPressedPointer,
        violations,
      );
    }
    final Object? raw_windowTypeWire = rawMap['windowType'];
    Object? _windowTypeWire;
    if (raw_windowTypeWire != null) {
      _windowTypeWire = _boundaryAs<Object>(
        raw_windowTypeWire,
        windowTypeWirePointer,
        violations,
      );
    }
    final Object? raw_windowAlphaValue = rawMap['windowAlphaValue'];
    double? _windowAlphaValue;
    if (raw_windowAlphaValue != null) {
      _windowAlphaValue = _boundaryDouble(
        raw_windowAlphaValue,
        windowAlphaValuePointer,
        violations,
      );
    }
    final Object? raw_windowStyleMaskWire = rawMap['windowStyleMask'];
    Object? _windowStyleMaskWire;
    if (raw_windowStyleMaskWire != null) {
      _windowStyleMaskWire = _boundaryAs<Object>(
        raw_windowStyleMaskWire,
        windowStyleMaskWirePointer,
        violations,
      );
    }
    final Object? raw_windowTitlebarSeparatorStyleWire =
        rawMap['windowTitlebarSeparatorStyle'];
    Object? _windowTitlebarSeparatorStyleWire;
    if (raw_windowTitlebarSeparatorStyleWire != null) {
      _windowTitlebarSeparatorStyleWire = _boundaryAs<Object>(
        raw_windowTitlebarSeparatorStyleWire,
        windowTitlebarSeparatorStyleWirePointer,
        violations,
      );
    }
    final Object? raw_windowFrameWire = rawMap['windowFrame'];
    Object? _windowFrameWire;
    if (raw_windowFrameWire != null) {
      _windowFrameWire = _boundaryAs<Object>(
        raw_windowFrameWire,
        windowFrameWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<InAppBrowserSettings>(
        targetType: 'InAppBrowserSettings',
        violations: violations,
      );
    }
    return BoundaryOk<InAppBrowserSettings>(
      InAppBrowserSettings.fromTrusted(
        hidden: rawMap.containsKey('hidden')
            ? _hidden
            : _zorphyDefault_hidden(),
        hideToolbarTop: rawMap.containsKey('hideToolbarTop')
            ? _hideToolbarTop
            : _zorphyDefault_hideToolbarTop(),
        toolbarTopBackgroundColorWire: _toolbarTopBackgroundColorWire,
        hideUrlBar: rawMap.containsKey('hideUrlBar')
            ? _hideUrlBar
            : _zorphyDefault_hideUrlBar(),
        hideProgressBar: rawMap.containsKey('hideProgressBar')
            ? _hideProgressBar
            : _zorphyDefault_hideProgressBar(),
        hideDefaultMenuItems: rawMap.containsKey('hideDefaultMenuItems')
            ? _hideDefaultMenuItems
            : _zorphyDefault_hideDefaultMenuItems(),
        toolbarTopTranslucent: rawMap.containsKey('toolbarTopTranslucent')
            ? _toolbarTopTranslucent
            : _zorphyDefault_toolbarTopTranslucent(),
        toolbarTopBarTintColorWire: _toolbarTopBarTintColorWire,
        toolbarTopTintColorWire: _toolbarTopTintColorWire,
        hideToolbarBottom: rawMap.containsKey('hideToolbarBottom')
            ? _hideToolbarBottom
            : _zorphyDefault_hideToolbarBottom(),
        toolbarBottomBackgroundColorWire: _toolbarBottomBackgroundColorWire,
        toolbarBottomTintColorWire: _toolbarBottomTintColorWire,
        toolbarBottomTranslucent: rawMap.containsKey('toolbarBottomTranslucent')
            ? _toolbarBottomTranslucent
            : _zorphyDefault_toolbarBottomTranslucent(),
        closeButtonCaption: _closeButtonCaption,
        closeButtonColorWire: _closeButtonColorWire,
        hideCloseButton: rawMap.containsKey('hideCloseButton')
            ? _hideCloseButton
            : _zorphyDefault_hideCloseButton(),
        menuButtonColorWire: _menuButtonColorWire,
        presentationStyleWire: _presentationStyleWire,
        transitionStyleWire: _transitionStyleWire,
        hideTitleBar: rawMap.containsKey('hideTitleBar')
            ? _hideTitleBar
            : _zorphyDefault_hideTitleBar(),
        toolbarTopFixedTitle: _toolbarTopFixedTitle,
        closeOnCannotGoBack: rawMap.containsKey('closeOnCannotGoBack')
            ? _closeOnCannotGoBack
            : _zorphyDefault_closeOnCannotGoBack(),
        allowGoBackWithBackButton:
            rawMap.containsKey('allowGoBackWithBackButton')
            ? _allowGoBackWithBackButton
            : _zorphyDefault_allowGoBackWithBackButton(),
        shouldCloseOnBackButtonPressed:
            rawMap.containsKey('shouldCloseOnBackButtonPressed')
            ? _shouldCloseOnBackButtonPressed
            : _zorphyDefault_shouldCloseOnBackButtonPressed(),
        windowTypeWire: _windowTypeWire,
        windowAlphaValue: rawMap.containsKey('windowAlphaValue')
            ? _windowAlphaValue
            : _zorphyDefault_windowAlphaValue(),
        windowStyleMaskWire: _windowStyleMaskWire,
        windowTitlebarSeparatorStyleWire: _windowTitlebarSeparatorStyleWire,
        windowFrameWire: _windowFrameWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding InAppBrowserSettings',
      );
    }
    final map = <String, Object?>{};
    final _hidden = this.hidden;
    map['hidden'] = _hidden == null ? null : _hidden;
    final _hideToolbarTop = this.hideToolbarTop;
    map['hideToolbarTop'] = _hideToolbarTop == null ? null : _hideToolbarTop;
    final _toolbarTopBackgroundColorWire = this.toolbarTopBackgroundColorWire;
    if (_toolbarTopBackgroundColorWire != null) {
      map['toolbarTopBackgroundColor'] = _toolbarTopBackgroundColorWire;
    }
    final _hideUrlBar = this.hideUrlBar;
    map['hideUrlBar'] = _hideUrlBar == null ? null : _hideUrlBar;
    final _hideProgressBar = this.hideProgressBar;
    map['hideProgressBar'] = _hideProgressBar == null ? null : _hideProgressBar;
    final _hideDefaultMenuItems = this.hideDefaultMenuItems;
    map['hideDefaultMenuItems'] = _hideDefaultMenuItems == null
        ? null
        : _hideDefaultMenuItems;
    final _toolbarTopTranslucent = this.toolbarTopTranslucent;
    map['toolbarTopTranslucent'] = _toolbarTopTranslucent == null
        ? null
        : _toolbarTopTranslucent;
    final _toolbarTopBarTintColorWire = this.toolbarTopBarTintColorWire;
    if (_toolbarTopBarTintColorWire != null) {
      map['toolbarTopBarTintColor'] = _toolbarTopBarTintColorWire;
    }
    final _toolbarTopTintColorWire = this.toolbarTopTintColorWire;
    if (_toolbarTopTintColorWire != null) {
      map['toolbarTopTintColor'] = _toolbarTopTintColorWire;
    }
    final _hideToolbarBottom = this.hideToolbarBottom;
    map['hideToolbarBottom'] = _hideToolbarBottom == null
        ? null
        : _hideToolbarBottom;
    final _toolbarBottomBackgroundColorWire =
        this.toolbarBottomBackgroundColorWire;
    if (_toolbarBottomBackgroundColorWire != null) {
      map['toolbarBottomBackgroundColor'] = _toolbarBottomBackgroundColorWire;
    }
    final _toolbarBottomTintColorWire = this.toolbarBottomTintColorWire;
    if (_toolbarBottomTintColorWire != null) {
      map['toolbarBottomTintColor'] = _toolbarBottomTintColorWire;
    }
    final _toolbarBottomTranslucent = this.toolbarBottomTranslucent;
    map['toolbarBottomTranslucent'] = _toolbarBottomTranslucent == null
        ? null
        : _toolbarBottomTranslucent;
    final _closeButtonCaption = this.closeButtonCaption;
    if (_closeButtonCaption != null) {
      map['closeButtonCaption'] = _closeButtonCaption;
    }
    final _closeButtonColorWire = this.closeButtonColorWire;
    if (_closeButtonColorWire != null) {
      map['closeButtonColor'] = _closeButtonColorWire;
    }
    final _hideCloseButton = this.hideCloseButton;
    map['hideCloseButton'] = _hideCloseButton == null ? null : _hideCloseButton;
    final _menuButtonColorWire = this.menuButtonColorWire;
    if (_menuButtonColorWire != null) {
      map['menuButtonColor'] = _menuButtonColorWire;
    }
    final _presentationStyleWire = this.presentationStyleWire;
    if (_presentationStyleWire != null) {
      map['presentationStyle'] = _presentationStyleWire;
    }
    final _transitionStyleWire = this.transitionStyleWire;
    if (_transitionStyleWire != null) {
      map['transitionStyle'] = _transitionStyleWire;
    }
    final _hideTitleBar = this.hideTitleBar;
    map['hideTitleBar'] = _hideTitleBar == null ? null : _hideTitleBar;
    final _toolbarTopFixedTitle = this.toolbarTopFixedTitle;
    if (_toolbarTopFixedTitle != null) {
      map['toolbarTopFixedTitle'] = _toolbarTopFixedTitle;
    }
    final _closeOnCannotGoBack = this.closeOnCannotGoBack;
    map['closeOnCannotGoBack'] = _closeOnCannotGoBack == null
        ? null
        : _closeOnCannotGoBack;
    final _allowGoBackWithBackButton = this.allowGoBackWithBackButton;
    map['allowGoBackWithBackButton'] = _allowGoBackWithBackButton == null
        ? null
        : _allowGoBackWithBackButton;
    final _shouldCloseOnBackButtonPressed = this.shouldCloseOnBackButtonPressed;
    map['shouldCloseOnBackButtonPressed'] =
        _shouldCloseOnBackButtonPressed == null
        ? null
        : _shouldCloseOnBackButtonPressed;
    final _windowTypeWire = this.windowTypeWire;
    if (_windowTypeWire != null) {
      map['windowType'] = _windowTypeWire;
    }
    final _windowAlphaValue = this.windowAlphaValue;
    map['windowAlphaValue'] = _windowAlphaValue == null
        ? null
        : _windowAlphaValue;
    final _windowStyleMaskWire = this.windowStyleMaskWire;
    if (_windowStyleMaskWire != null) {
      map['windowStyleMask'] = _windowStyleMaskWire;
    }
    final _windowTitlebarSeparatorStyleWire =
        this.windowTitlebarSeparatorStyleWire;
    if (_windowTitlebarSeparatorStyleWire != null) {
      map['windowTitlebarSeparatorStyle'] = _windowTitlebarSeparatorStyleWire;
    }
    final _windowFrameWire = this.windowFrameWire;
    if (_windowFrameWire != null) {
      map['windowFrame'] = _windowFrameWire;
    }
    return map;
  }

  static bool? _zorphyDefault_hidden() {
    return false;
  }

  static bool? _zorphyDefault_hideToolbarTop() {
    return false;
  }

  static bool? _zorphyDefault_hideUrlBar() {
    return false;
  }

  static bool? _zorphyDefault_hideProgressBar() {
    return false;
  }

  static bool? _zorphyDefault_hideDefaultMenuItems() {
    return false;
  }

  static bool? _zorphyDefault_toolbarTopTranslucent() {
    return true;
  }

  static bool? _zorphyDefault_hideToolbarBottom() {
    return false;
  }

  static bool? _zorphyDefault_toolbarBottomTranslucent() {
    return true;
  }

  static bool? _zorphyDefault_hideCloseButton() {
    return false;
  }

  static bool? _zorphyDefault_hideTitleBar() {
    return false;
  }

  static bool? _zorphyDefault_closeOnCannotGoBack() {
    return true;
  }

  static bool? _zorphyDefault_allowGoBackWithBackButton() {
    return true;
  }

  static bool? _zorphyDefault_shouldCloseOnBackButtonPressed() {
    return false;
  }

  static double? _zorphyDefault_windowAlphaValue() {
    return 1.0;
  }

  static ZorphyBoundaryResult<InAppBrowserSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return InAppBrowserSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [InAppBrowserSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<InAppBrowserSettings, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      hiddenPointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: hiddenPointer,
        get: (root) => root.hidden,
        set: (root, value) => root.copyWith(hidden: value as bool?),
      ),
      hideToolbarTopPointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: hideToolbarTopPointer,
        get: (root) => root.hideToolbarTop,
        set: (root, value) => root.copyWith(hideToolbarTop: value as bool?),
      ),
      toolbarTopBackgroundColorWirePointer =>
        ZorphyLens<InAppBrowserSettings, Object?>(
          path: toolbarTopBackgroundColorWirePointer,
          get: (root) => root.toolbarTopBackgroundColorWire,
          set: (root, value) =>
              root.copyWith(toolbarTopBackgroundColorWire: value as Object?),
        ),
      hideUrlBarPointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: hideUrlBarPointer,
        get: (root) => root.hideUrlBar,
        set: (root, value) => root.copyWith(hideUrlBar: value as bool?),
      ),
      hideProgressBarPointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: hideProgressBarPointer,
        get: (root) => root.hideProgressBar,
        set: (root, value) => root.copyWith(hideProgressBar: value as bool?),
      ),
      hideDefaultMenuItemsPointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: hideDefaultMenuItemsPointer,
        get: (root) => root.hideDefaultMenuItems,
        set: (root, value) =>
            root.copyWith(hideDefaultMenuItems: value as bool?),
      ),
      toolbarTopTranslucentPointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: toolbarTopTranslucentPointer,
        get: (root) => root.toolbarTopTranslucent,
        set: (root, value) =>
            root.copyWith(toolbarTopTranslucent: value as bool?),
      ),
      toolbarTopBarTintColorWirePointer =>
        ZorphyLens<InAppBrowserSettings, Object?>(
          path: toolbarTopBarTintColorWirePointer,
          get: (root) => root.toolbarTopBarTintColorWire,
          set: (root, value) =>
              root.copyWith(toolbarTopBarTintColorWire: value as Object?),
        ),
      toolbarTopTintColorWirePointer =>
        ZorphyLens<InAppBrowserSettings, Object?>(
          path: toolbarTopTintColorWirePointer,
          get: (root) => root.toolbarTopTintColorWire,
          set: (root, value) =>
              root.copyWith(toolbarTopTintColorWire: value as Object?),
        ),
      hideToolbarBottomPointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: hideToolbarBottomPointer,
        get: (root) => root.hideToolbarBottom,
        set: (root, value) => root.copyWith(hideToolbarBottom: value as bool?),
      ),
      toolbarBottomBackgroundColorWirePointer =>
        ZorphyLens<InAppBrowserSettings, Object?>(
          path: toolbarBottomBackgroundColorWirePointer,
          get: (root) => root.toolbarBottomBackgroundColorWire,
          set: (root, value) =>
              root.copyWith(toolbarBottomBackgroundColorWire: value as Object?),
        ),
      toolbarBottomTintColorWirePointer =>
        ZorphyLens<InAppBrowserSettings, Object?>(
          path: toolbarBottomTintColorWirePointer,
          get: (root) => root.toolbarBottomTintColorWire,
          set: (root, value) =>
              root.copyWith(toolbarBottomTintColorWire: value as Object?),
        ),
      toolbarBottomTranslucentPointer =>
        ZorphyLens<InAppBrowserSettings, Object?>(
          path: toolbarBottomTranslucentPointer,
          get: (root) => root.toolbarBottomTranslucent,
          set: (root, value) =>
              root.copyWith(toolbarBottomTranslucent: value as bool?),
        ),
      closeButtonCaptionPointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: closeButtonCaptionPointer,
        get: (root) => root.closeButtonCaption,
        set: (root, value) =>
            root.copyWith(closeButtonCaption: value as String?),
      ),
      closeButtonColorWirePointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: closeButtonColorWirePointer,
        get: (root) => root.closeButtonColorWire,
        set: (root, value) =>
            root.copyWith(closeButtonColorWire: value as Object?),
      ),
      hideCloseButtonPointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: hideCloseButtonPointer,
        get: (root) => root.hideCloseButton,
        set: (root, value) => root.copyWith(hideCloseButton: value as bool?),
      ),
      menuButtonColorWirePointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: menuButtonColorWirePointer,
        get: (root) => root.menuButtonColorWire,
        set: (root, value) =>
            root.copyWith(menuButtonColorWire: value as Object?),
      ),
      presentationStyleWirePointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: presentationStyleWirePointer,
        get: (root) => root.presentationStyleWire,
        set: (root, value) =>
            root.copyWith(presentationStyleWire: value as Object?),
      ),
      transitionStyleWirePointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: transitionStyleWirePointer,
        get: (root) => root.transitionStyleWire,
        set: (root, value) =>
            root.copyWith(transitionStyleWire: value as Object?),
      ),
      hideTitleBarPointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: hideTitleBarPointer,
        get: (root) => root.hideTitleBar,
        set: (root, value) => root.copyWith(hideTitleBar: value as bool?),
      ),
      toolbarTopFixedTitlePointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: toolbarTopFixedTitlePointer,
        get: (root) => root.toolbarTopFixedTitle,
        set: (root, value) =>
            root.copyWith(toolbarTopFixedTitle: value as String?),
      ),
      closeOnCannotGoBackPointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: closeOnCannotGoBackPointer,
        get: (root) => root.closeOnCannotGoBack,
        set: (root, value) =>
            root.copyWith(closeOnCannotGoBack: value as bool?),
      ),
      allowGoBackWithBackButtonPointer =>
        ZorphyLens<InAppBrowserSettings, Object?>(
          path: allowGoBackWithBackButtonPointer,
          get: (root) => root.allowGoBackWithBackButton,
          set: (root, value) =>
              root.copyWith(allowGoBackWithBackButton: value as bool?),
        ),
      shouldCloseOnBackButtonPressedPointer =>
        ZorphyLens<InAppBrowserSettings, Object?>(
          path: shouldCloseOnBackButtonPressedPointer,
          get: (root) => root.shouldCloseOnBackButtonPressed,
          set: (root, value) =>
              root.copyWith(shouldCloseOnBackButtonPressed: value as bool?),
        ),
      windowTypeWirePointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: windowTypeWirePointer,
        get: (root) => root.windowTypeWire,
        set: (root, value) => root.copyWith(windowTypeWire: value as Object?),
      ),
      windowAlphaValuePointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: windowAlphaValuePointer,
        get: (root) => root.windowAlphaValue,
        set: (root, value) => root.copyWith(windowAlphaValue: value as double?),
      ),
      windowStyleMaskWirePointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: windowStyleMaskWirePointer,
        get: (root) => root.windowStyleMaskWire,
        set: (root, value) =>
            root.copyWith(windowStyleMaskWire: value as Object?),
      ),
      windowTitlebarSeparatorStyleWirePointer =>
        ZorphyLens<InAppBrowserSettings, Object?>(
          path: windowTitlebarSeparatorStyleWirePointer,
          get: (root) => root.windowTitlebarSeparatorStyleWire,
          set: (root, value) =>
              root.copyWith(windowTitlebarSeparatorStyleWire: value as Object?),
        ),
      windowFrameWirePointer => ZorphyLens<InAppBrowserSettings, Object?>(
        path: windowFrameWirePointer,
        get: (root) => root.windowFrameWire,
        set: (root, value) => root.copyWith(windowFrameWire: value as Object?),
      ),
      _ => null,
    };
  }
}

abstract interface class InAppBrowserSettingsCopyWith {
  InAppBrowserSettings call({
    bool? hidden,
    bool? hideToolbarTop,
    Object? toolbarTopBackgroundColorWire,
    bool? hideUrlBar,
    bool? hideProgressBar,
    bool? hideDefaultMenuItems,
    bool? toolbarTopTranslucent,
    Object? toolbarTopBarTintColorWire,
    Object? toolbarTopTintColorWire,
    bool? hideToolbarBottom,
    Object? toolbarBottomBackgroundColorWire,
    Object? toolbarBottomTintColorWire,
    bool? toolbarBottomTranslucent,
    String? closeButtonCaption,
    Object? closeButtonColorWire,
    bool? hideCloseButton,
    Object? menuButtonColorWire,
    Object? presentationStyleWire,
    Object? transitionStyleWire,
    bool? hideTitleBar,
    String? toolbarTopFixedTitle,
    bool? closeOnCannotGoBack,
    bool? allowGoBackWithBackButton,
    bool? shouldCloseOnBackButtonPressed,
    Object? windowTypeWire,
    double? windowAlphaValue,
    Object? windowStyleMaskWire,
    Object? windowTitlebarSeparatorStyleWire,
    Object? windowFrameWire,
  });
}

final class _InAppBrowserSettingsCopyWith
    implements InAppBrowserSettingsCopyWith {
  const _InAppBrowserSettingsCopyWith(this._value);

  final InAppBrowserSettings _value;

  @override
  InAppBrowserSettings call({
    Object? hidden = _sentinel,
    Object? hideToolbarTop = _sentinel,
    Object? toolbarTopBackgroundColorWire = _sentinel,
    Object? hideUrlBar = _sentinel,
    Object? hideProgressBar = _sentinel,
    Object? hideDefaultMenuItems = _sentinel,
    Object? toolbarTopTranslucent = _sentinel,
    Object? toolbarTopBarTintColorWire = _sentinel,
    Object? toolbarTopTintColorWire = _sentinel,
    Object? hideToolbarBottom = _sentinel,
    Object? toolbarBottomBackgroundColorWire = _sentinel,
    Object? toolbarBottomTintColorWire = _sentinel,
    Object? toolbarBottomTranslucent = _sentinel,
    Object? closeButtonCaption = _sentinel,
    Object? closeButtonColorWire = _sentinel,
    Object? hideCloseButton = _sentinel,
    Object? menuButtonColorWire = _sentinel,
    Object? presentationStyleWire = _sentinel,
    Object? transitionStyleWire = _sentinel,
    Object? hideTitleBar = _sentinel,
    Object? toolbarTopFixedTitle = _sentinel,
    Object? closeOnCannotGoBack = _sentinel,
    Object? allowGoBackWithBackButton = _sentinel,
    Object? shouldCloseOnBackButtonPressed = _sentinel,
    Object? windowTypeWire = _sentinel,
    Object? windowAlphaValue = _sentinel,
    Object? windowStyleMaskWire = _sentinel,
    Object? windowTitlebarSeparatorStyleWire = _sentinel,
    Object? windowFrameWire = _sentinel,
  }) {
    _value;
    return InAppBrowserSettings.fromTrusted(
      hidden: _zorphyCopyWithIdentical(hidden, _sentinel)
          ? _value.hidden
          : hidden as bool?,
      hideToolbarTop: _zorphyCopyWithIdentical(hideToolbarTop, _sentinel)
          ? _value.hideToolbarTop
          : hideToolbarTop as bool?,
      toolbarTopBackgroundColorWire:
          _zorphyCopyWithIdentical(toolbarTopBackgroundColorWire, _sentinel)
          ? _value.toolbarTopBackgroundColorWire
          : toolbarTopBackgroundColorWire as Object?,
      hideUrlBar: _zorphyCopyWithIdentical(hideUrlBar, _sentinel)
          ? _value.hideUrlBar
          : hideUrlBar as bool?,
      hideProgressBar: _zorphyCopyWithIdentical(hideProgressBar, _sentinel)
          ? _value.hideProgressBar
          : hideProgressBar as bool?,
      hideDefaultMenuItems:
          _zorphyCopyWithIdentical(hideDefaultMenuItems, _sentinel)
          ? _value.hideDefaultMenuItems
          : hideDefaultMenuItems as bool?,
      toolbarTopTranslucent:
          _zorphyCopyWithIdentical(toolbarTopTranslucent, _sentinel)
          ? _value.toolbarTopTranslucent
          : toolbarTopTranslucent as bool?,
      toolbarTopBarTintColorWire:
          _zorphyCopyWithIdentical(toolbarTopBarTintColorWire, _sentinel)
          ? _value.toolbarTopBarTintColorWire
          : toolbarTopBarTintColorWire as Object?,
      toolbarTopTintColorWire:
          _zorphyCopyWithIdentical(toolbarTopTintColorWire, _sentinel)
          ? _value.toolbarTopTintColorWire
          : toolbarTopTintColorWire as Object?,
      hideToolbarBottom: _zorphyCopyWithIdentical(hideToolbarBottom, _sentinel)
          ? _value.hideToolbarBottom
          : hideToolbarBottom as bool?,
      toolbarBottomBackgroundColorWire:
          _zorphyCopyWithIdentical(toolbarBottomBackgroundColorWire, _sentinel)
          ? _value.toolbarBottomBackgroundColorWire
          : toolbarBottomBackgroundColorWire as Object?,
      toolbarBottomTintColorWire:
          _zorphyCopyWithIdentical(toolbarBottomTintColorWire, _sentinel)
          ? _value.toolbarBottomTintColorWire
          : toolbarBottomTintColorWire as Object?,
      toolbarBottomTranslucent:
          _zorphyCopyWithIdentical(toolbarBottomTranslucent, _sentinel)
          ? _value.toolbarBottomTranslucent
          : toolbarBottomTranslucent as bool?,
      closeButtonCaption:
          _zorphyCopyWithIdentical(closeButtonCaption, _sentinel)
          ? _value.closeButtonCaption
          : closeButtonCaption as String?,
      closeButtonColorWire:
          _zorphyCopyWithIdentical(closeButtonColorWire, _sentinel)
          ? _value.closeButtonColorWire
          : closeButtonColorWire as Object?,
      hideCloseButton: _zorphyCopyWithIdentical(hideCloseButton, _sentinel)
          ? _value.hideCloseButton
          : hideCloseButton as bool?,
      menuButtonColorWire:
          _zorphyCopyWithIdentical(menuButtonColorWire, _sentinel)
          ? _value.menuButtonColorWire
          : menuButtonColorWire as Object?,
      presentationStyleWire:
          _zorphyCopyWithIdentical(presentationStyleWire, _sentinel)
          ? _value.presentationStyleWire
          : presentationStyleWire as Object?,
      transitionStyleWire:
          _zorphyCopyWithIdentical(transitionStyleWire, _sentinel)
          ? _value.transitionStyleWire
          : transitionStyleWire as Object?,
      hideTitleBar: _zorphyCopyWithIdentical(hideTitleBar, _sentinel)
          ? _value.hideTitleBar
          : hideTitleBar as bool?,
      toolbarTopFixedTitle:
          _zorphyCopyWithIdentical(toolbarTopFixedTitle, _sentinel)
          ? _value.toolbarTopFixedTitle
          : toolbarTopFixedTitle as String?,
      closeOnCannotGoBack:
          _zorphyCopyWithIdentical(closeOnCannotGoBack, _sentinel)
          ? _value.closeOnCannotGoBack
          : closeOnCannotGoBack as bool?,
      allowGoBackWithBackButton:
          _zorphyCopyWithIdentical(allowGoBackWithBackButton, _sentinel)
          ? _value.allowGoBackWithBackButton
          : allowGoBackWithBackButton as bool?,
      shouldCloseOnBackButtonPressed:
          _zorphyCopyWithIdentical(shouldCloseOnBackButtonPressed, _sentinel)
          ? _value.shouldCloseOnBackButtonPressed
          : shouldCloseOnBackButtonPressed as bool?,
      windowTypeWire: _zorphyCopyWithIdentical(windowTypeWire, _sentinel)
          ? _value.windowTypeWire
          : windowTypeWire as Object?,
      windowAlphaValue: _zorphyCopyWithIdentical(windowAlphaValue, _sentinel)
          ? _value.windowAlphaValue
          : windowAlphaValue as double?,
      windowStyleMaskWire:
          _zorphyCopyWithIdentical(windowStyleMaskWire, _sentinel)
          ? _value.windowStyleMaskWire
          : windowStyleMaskWire as Object?,
      windowTitlebarSeparatorStyleWire:
          _zorphyCopyWithIdentical(windowTitlebarSeparatorStyleWire, _sentinel)
          ? _value.windowTitlebarSeparatorStyleWire
          : windowTitlebarSeparatorStyleWire as Object?,
      windowFrameWire: _zorphyCopyWithIdentical(windowFrameWire, _sentinel)
          ? _value.windowFrameWire
          : windowFrameWire as Object?,
    );
  }
}

class InAppBrowserSettingsMockData {
  InAppBrowserSettingsMockData._();

  static InAppBrowserSettings single({int seed = 0, int depth = 0}) {
    return InAppBrowserSettings.fromTrusted(
      hidden: seed.isEven,
      hideToolbarTop: seed.isEven,
      hideUrlBar: seed.isEven,
      hideProgressBar: seed.isEven,
      hideDefaultMenuItems: seed.isEven,
      toolbarTopTranslucent: (seed + 543) % 2 == 0,
      hideToolbarBottom: seed.isEven,
      toolbarBottomTranslucent: (seed + 355) % 2 == 0,
      closeButtonCaption: 'closebuttoncaption-${seed}',
      hideCloseButton: seed.isEven,
      hideTitleBar: (seed + 221) % 2 == 0,
      toolbarTopFixedTitle: 'toolbartopfixedtitle-${seed}',
      closeOnCannotGoBack: (seed + 985) % 2 == 0,
      allowGoBackWithBackButton: (seed + 231) % 2 == 0,
      shouldCloseOnBackButtonPressed: (seed + 597) % 2 == 0,
      windowAlphaValue: (seed % 97 + 739).toDouble() + 0.5,
    );
  }

  static InAppBrowserSettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<InAppBrowserSettings> list({int count = 10}) {
    return List<InAppBrowserSettings>.generate(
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

/// Typed lenses over [InAppBrowserSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `InAppBrowserSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class InAppBrowserSettingsLenses {
  const InAppBrowserSettingsLenses();

  ZorphyLens<InAppBrowserSettings, bool?> get hidden =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.hiddenPointer,
        get: _getHidden,
        set: _setHidden,
      );

  static bool? _getHidden(InAppBrowserSettings root) => root.hidden;

  static InAppBrowserSettings _setHidden(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hidden: value);

  ZorphyLens<InAppBrowserSettings, bool?> get hideToolbarTop =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.hideToolbarTopPointer,
        get: _getHideToolbarTop,
        set: _setHideToolbarTop,
      );

  static bool? _getHideToolbarTop(InAppBrowserSettings root) =>
      root.hideToolbarTop;

  static InAppBrowserSettings _setHideToolbarTop(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideToolbarTop: value);

  ZorphyLens<InAppBrowserSettings, Object?> get toolbarTopBackgroundColorWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.toolbarTopBackgroundColorWirePointer,
        get: _getToolbarTopBackgroundColorWire,
        set: _setToolbarTopBackgroundColorWire,
      );

  static Object? _getToolbarTopBackgroundColorWire(InAppBrowserSettings root) =>
      root.toolbarTopBackgroundColorWire;

  static InAppBrowserSettings _setToolbarTopBackgroundColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(toolbarTopBackgroundColorWire: value);

  ZorphyLens<InAppBrowserSettings, bool?> get hideUrlBar =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.hideUrlBarPointer,
        get: _getHideUrlBar,
        set: _setHideUrlBar,
      );

  static bool? _getHideUrlBar(InAppBrowserSettings root) => root.hideUrlBar;

  static InAppBrowserSettings _setHideUrlBar(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideUrlBar: value);

  ZorphyLens<InAppBrowserSettings, bool?> get hideProgressBar =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.hideProgressBarPointer,
        get: _getHideProgressBar,
        set: _setHideProgressBar,
      );

  static bool? _getHideProgressBar(InAppBrowserSettings root) =>
      root.hideProgressBar;

  static InAppBrowserSettings _setHideProgressBar(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideProgressBar: value);

  ZorphyLens<InAppBrowserSettings, bool?> get hideDefaultMenuItems =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.hideDefaultMenuItemsPointer,
        get: _getHideDefaultMenuItems,
        set: _setHideDefaultMenuItems,
      );

  static bool? _getHideDefaultMenuItems(InAppBrowserSettings root) =>
      root.hideDefaultMenuItems;

  static InAppBrowserSettings _setHideDefaultMenuItems(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideDefaultMenuItems: value);

  ZorphyLens<InAppBrowserSettings, bool?> get toolbarTopTranslucent =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.toolbarTopTranslucentPointer,
        get: _getToolbarTopTranslucent,
        set: _setToolbarTopTranslucent,
      );

  static bool? _getToolbarTopTranslucent(InAppBrowserSettings root) =>
      root.toolbarTopTranslucent;

  static InAppBrowserSettings _setToolbarTopTranslucent(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(toolbarTopTranslucent: value);

  ZorphyLens<InAppBrowserSettings, Object?> get toolbarTopBarTintColorWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.toolbarTopBarTintColorWirePointer,
        get: _getToolbarTopBarTintColorWire,
        set: _setToolbarTopBarTintColorWire,
      );

  static Object? _getToolbarTopBarTintColorWire(InAppBrowserSettings root) =>
      root.toolbarTopBarTintColorWire;

  static InAppBrowserSettings _setToolbarTopBarTintColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(toolbarTopBarTintColorWire: value);

  ZorphyLens<InAppBrowserSettings, Object?> get toolbarTopTintColorWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.toolbarTopTintColorWirePointer,
        get: _getToolbarTopTintColorWire,
        set: _setToolbarTopTintColorWire,
      );

  static Object? _getToolbarTopTintColorWire(InAppBrowserSettings root) =>
      root.toolbarTopTintColorWire;

  static InAppBrowserSettings _setToolbarTopTintColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(toolbarTopTintColorWire: value);

  ZorphyLens<InAppBrowserSettings, bool?> get hideToolbarBottom =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.hideToolbarBottomPointer,
        get: _getHideToolbarBottom,
        set: _setHideToolbarBottom,
      );

  static bool? _getHideToolbarBottom(InAppBrowserSettings root) =>
      root.hideToolbarBottom;

  static InAppBrowserSettings _setHideToolbarBottom(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideToolbarBottom: value);

  ZorphyLens<InAppBrowserSettings, Object?>
  get toolbarBottomBackgroundColorWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.toolbarBottomBackgroundColorWirePointer,
        get: _getToolbarBottomBackgroundColorWire,
        set: _setToolbarBottomBackgroundColorWire,
      );

  static Object? _getToolbarBottomBackgroundColorWire(
    InAppBrowserSettings root,
  ) => root.toolbarBottomBackgroundColorWire;

  static InAppBrowserSettings _setToolbarBottomBackgroundColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(toolbarBottomBackgroundColorWire: value);

  ZorphyLens<InAppBrowserSettings, Object?> get toolbarBottomTintColorWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.toolbarBottomTintColorWirePointer,
        get: _getToolbarBottomTintColorWire,
        set: _setToolbarBottomTintColorWire,
      );

  static Object? _getToolbarBottomTintColorWire(InAppBrowserSettings root) =>
      root.toolbarBottomTintColorWire;

  static InAppBrowserSettings _setToolbarBottomTintColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(toolbarBottomTintColorWire: value);

  ZorphyLens<InAppBrowserSettings, bool?> get toolbarBottomTranslucent =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.toolbarBottomTranslucentPointer,
        get: _getToolbarBottomTranslucent,
        set: _setToolbarBottomTranslucent,
      );

  static bool? _getToolbarBottomTranslucent(InAppBrowserSettings root) =>
      root.toolbarBottomTranslucent;

  static InAppBrowserSettings _setToolbarBottomTranslucent(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(toolbarBottomTranslucent: value);

  ZorphyLens<InAppBrowserSettings, String?> get closeButtonCaption =>
      const ZorphyLens<InAppBrowserSettings, String?>(
        path: InAppBrowserSettings.closeButtonCaptionPointer,
        get: _getCloseButtonCaption,
        set: _setCloseButtonCaption,
      );

  static String? _getCloseButtonCaption(InAppBrowserSettings root) =>
      root.closeButtonCaption;

  static InAppBrowserSettings _setCloseButtonCaption(
    InAppBrowserSettings root,
    String? value,
  ) => root.copyWith(closeButtonCaption: value);

  ZorphyLens<InAppBrowserSettings, Object?> get closeButtonColorWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.closeButtonColorWirePointer,
        get: _getCloseButtonColorWire,
        set: _setCloseButtonColorWire,
      );

  static Object? _getCloseButtonColorWire(InAppBrowserSettings root) =>
      root.closeButtonColorWire;

  static InAppBrowserSettings _setCloseButtonColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(closeButtonColorWire: value);

  ZorphyLens<InAppBrowserSettings, bool?> get hideCloseButton =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.hideCloseButtonPointer,
        get: _getHideCloseButton,
        set: _setHideCloseButton,
      );

  static bool? _getHideCloseButton(InAppBrowserSettings root) =>
      root.hideCloseButton;

  static InAppBrowserSettings _setHideCloseButton(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideCloseButton: value);

  ZorphyLens<InAppBrowserSettings, Object?> get menuButtonColorWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.menuButtonColorWirePointer,
        get: _getMenuButtonColorWire,
        set: _setMenuButtonColorWire,
      );

  static Object? _getMenuButtonColorWire(InAppBrowserSettings root) =>
      root.menuButtonColorWire;

  static InAppBrowserSettings _setMenuButtonColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(menuButtonColorWire: value);

  ZorphyLens<InAppBrowserSettings, Object?> get presentationStyleWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.presentationStyleWirePointer,
        get: _getPresentationStyleWire,
        set: _setPresentationStyleWire,
      );

  static Object? _getPresentationStyleWire(InAppBrowserSettings root) =>
      root.presentationStyleWire;

  static InAppBrowserSettings _setPresentationStyleWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(presentationStyleWire: value);

  ZorphyLens<InAppBrowserSettings, Object?> get transitionStyleWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.transitionStyleWirePointer,
        get: _getTransitionStyleWire,
        set: _setTransitionStyleWire,
      );

  static Object? _getTransitionStyleWire(InAppBrowserSettings root) =>
      root.transitionStyleWire;

  static InAppBrowserSettings _setTransitionStyleWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(transitionStyleWire: value);

  ZorphyLens<InAppBrowserSettings, bool?> get hideTitleBar =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.hideTitleBarPointer,
        get: _getHideTitleBar,
        set: _setHideTitleBar,
      );

  static bool? _getHideTitleBar(InAppBrowserSettings root) => root.hideTitleBar;

  static InAppBrowserSettings _setHideTitleBar(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideTitleBar: value);

  ZorphyLens<InAppBrowserSettings, String?> get toolbarTopFixedTitle =>
      const ZorphyLens<InAppBrowserSettings, String?>(
        path: InAppBrowserSettings.toolbarTopFixedTitlePointer,
        get: _getToolbarTopFixedTitle,
        set: _setToolbarTopFixedTitle,
      );

  static String? _getToolbarTopFixedTitle(InAppBrowserSettings root) =>
      root.toolbarTopFixedTitle;

  static InAppBrowserSettings _setToolbarTopFixedTitle(
    InAppBrowserSettings root,
    String? value,
  ) => root.copyWith(toolbarTopFixedTitle: value);

  ZorphyLens<InAppBrowserSettings, bool?> get closeOnCannotGoBack =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.closeOnCannotGoBackPointer,
        get: _getCloseOnCannotGoBack,
        set: _setCloseOnCannotGoBack,
      );

  static bool? _getCloseOnCannotGoBack(InAppBrowserSettings root) =>
      root.closeOnCannotGoBack;

  static InAppBrowserSettings _setCloseOnCannotGoBack(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(closeOnCannotGoBack: value);

  ZorphyLens<InAppBrowserSettings, bool?> get allowGoBackWithBackButton =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.allowGoBackWithBackButtonPointer,
        get: _getAllowGoBackWithBackButton,
        set: _setAllowGoBackWithBackButton,
      );

  static bool? _getAllowGoBackWithBackButton(InAppBrowserSettings root) =>
      root.allowGoBackWithBackButton;

  static InAppBrowserSettings _setAllowGoBackWithBackButton(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(allowGoBackWithBackButton: value);

  ZorphyLens<InAppBrowserSettings, bool?> get shouldCloseOnBackButtonPressed =>
      const ZorphyLens<InAppBrowserSettings, bool?>(
        path: InAppBrowserSettings.shouldCloseOnBackButtonPressedPointer,
        get: _getShouldCloseOnBackButtonPressed,
        set: _setShouldCloseOnBackButtonPressed,
      );

  static bool? _getShouldCloseOnBackButtonPressed(InAppBrowserSettings root) =>
      root.shouldCloseOnBackButtonPressed;

  static InAppBrowserSettings _setShouldCloseOnBackButtonPressed(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(shouldCloseOnBackButtonPressed: value);

  ZorphyLens<InAppBrowserSettings, Object?> get windowTypeWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.windowTypeWirePointer,
        get: _getWindowTypeWire,
        set: _setWindowTypeWire,
      );

  static Object? _getWindowTypeWire(InAppBrowserSettings root) =>
      root.windowTypeWire;

  static InAppBrowserSettings _setWindowTypeWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(windowTypeWire: value);

  ZorphyLens<InAppBrowserSettings, double?> get windowAlphaValue =>
      const ZorphyLens<InAppBrowserSettings, double?>(
        path: InAppBrowserSettings.windowAlphaValuePointer,
        get: _getWindowAlphaValue,
        set: _setWindowAlphaValue,
      );

  static double? _getWindowAlphaValue(InAppBrowserSettings root) =>
      root.windowAlphaValue;

  static InAppBrowserSettings _setWindowAlphaValue(
    InAppBrowserSettings root,
    double? value,
  ) => root.copyWith(windowAlphaValue: value);

  ZorphyLens<InAppBrowserSettings, Object?> get windowStyleMaskWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.windowStyleMaskWirePointer,
        get: _getWindowStyleMaskWire,
        set: _setWindowStyleMaskWire,
      );

  static Object? _getWindowStyleMaskWire(InAppBrowserSettings root) =>
      root.windowStyleMaskWire;

  static InAppBrowserSettings _setWindowStyleMaskWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(windowStyleMaskWire: value);

  ZorphyLens<InAppBrowserSettings, Object?>
  get windowTitlebarSeparatorStyleWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.windowTitlebarSeparatorStyleWirePointer,
        get: _getWindowTitlebarSeparatorStyleWire,
        set: _setWindowTitlebarSeparatorStyleWire,
      );

  static Object? _getWindowTitlebarSeparatorStyleWire(
    InAppBrowserSettings root,
  ) => root.windowTitlebarSeparatorStyleWire;

  static InAppBrowserSettings _setWindowTitlebarSeparatorStyleWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(windowTitlebarSeparatorStyleWire: value);

  ZorphyLens<InAppBrowserSettings, Object?> get windowFrameWire =>
      const ZorphyLens<InAppBrowserSettings, Object?>(
        path: InAppBrowserSettings.windowFrameWirePointer,
        get: _getWindowFrameWire,
        set: _setWindowFrameWire,
      );

  static Object? _getWindowFrameWire(InAppBrowserSettings root) =>
      root.windowFrameWire;

  static InAppBrowserSettings _setWindowFrameWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(windowFrameWire: value);
}

/// Typed field descriptors over [InAppBrowserSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `InAppBrowserSettingsFields.all`.
abstract final class InAppBrowserSettingsFields {
  static const ZorphyField<InAppBrowserSettings, bool?> hidden =
      ZorphyField<InAppBrowserSettings, bool?>(
        name: 'hidden',
        jsonKey: 'hidden',
        pointer: InAppBrowserSettings.hiddenPointer,
        get: _getHidden,
        set: _setHidden,
      );

  static const ZorphyField<InAppBrowserSettings, bool?> hideToolbarTop =
      ZorphyField<InAppBrowserSettings, bool?>(
        name: 'hideToolbarTop',
        jsonKey: 'hideToolbarTop',
        pointer: InAppBrowserSettings.hideToolbarTopPointer,
        get: _getHideToolbarTop,
        set: _setHideToolbarTop,
      );

  static const ZorphyField<InAppBrowserSettings, Object?>
  toolbarTopBackgroundColorWire = ZorphyField<InAppBrowserSettings, Object?>(
    name: 'toolbarTopBackgroundColorWire',
    jsonKey: 'toolbarTopBackgroundColor',
    pointer: InAppBrowserSettings.toolbarTopBackgroundColorWirePointer,
    wireName: 'toolbarTopBackgroundColor',
    get: _getToolbarTopBackgroundColorWire,
    set: _setToolbarTopBackgroundColorWire,
  );

  static const ZorphyField<InAppBrowserSettings, bool?> hideUrlBar =
      ZorphyField<InAppBrowserSettings, bool?>(
        name: 'hideUrlBar',
        jsonKey: 'hideUrlBar',
        pointer: InAppBrowserSettings.hideUrlBarPointer,
        get: _getHideUrlBar,
        set: _setHideUrlBar,
      );

  static const ZorphyField<InAppBrowserSettings, bool?> hideProgressBar =
      ZorphyField<InAppBrowserSettings, bool?>(
        name: 'hideProgressBar',
        jsonKey: 'hideProgressBar',
        pointer: InAppBrowserSettings.hideProgressBarPointer,
        get: _getHideProgressBar,
        set: _setHideProgressBar,
      );

  static const ZorphyField<InAppBrowserSettings, bool?> hideDefaultMenuItems =
      ZorphyField<InAppBrowserSettings, bool?>(
        name: 'hideDefaultMenuItems',
        jsonKey: 'hideDefaultMenuItems',
        pointer: InAppBrowserSettings.hideDefaultMenuItemsPointer,
        get: _getHideDefaultMenuItems,
        set: _setHideDefaultMenuItems,
      );

  static const ZorphyField<InAppBrowserSettings, bool?> toolbarTopTranslucent =
      ZorphyField<InAppBrowserSettings, bool?>(
        name: 'toolbarTopTranslucent',
        jsonKey: 'toolbarTopTranslucent',
        pointer: InAppBrowserSettings.toolbarTopTranslucentPointer,
        get: _getToolbarTopTranslucent,
        set: _setToolbarTopTranslucent,
      );

  static const ZorphyField<InAppBrowserSettings, Object?>
  toolbarTopBarTintColorWire = ZorphyField<InAppBrowserSettings, Object?>(
    name: 'toolbarTopBarTintColorWire',
    jsonKey: 'toolbarTopBarTintColor',
    pointer: InAppBrowserSettings.toolbarTopBarTintColorWirePointer,
    wireName: 'toolbarTopBarTintColor',
    get: _getToolbarTopBarTintColorWire,
    set: _setToolbarTopBarTintColorWire,
  );

  static const ZorphyField<InAppBrowserSettings, Object?>
  toolbarTopTintColorWire = ZorphyField<InAppBrowserSettings, Object?>(
    name: 'toolbarTopTintColorWire',
    jsonKey: 'toolbarTopTintColor',
    pointer: InAppBrowserSettings.toolbarTopTintColorWirePointer,
    wireName: 'toolbarTopTintColor',
    get: _getToolbarTopTintColorWire,
    set: _setToolbarTopTintColorWire,
  );

  static const ZorphyField<InAppBrowserSettings, bool?> hideToolbarBottom =
      ZorphyField<InAppBrowserSettings, bool?>(
        name: 'hideToolbarBottom',
        jsonKey: 'hideToolbarBottom',
        pointer: InAppBrowserSettings.hideToolbarBottomPointer,
        get: _getHideToolbarBottom,
        set: _setHideToolbarBottom,
      );

  static const ZorphyField<InAppBrowserSettings, Object?>
  toolbarBottomBackgroundColorWire = ZorphyField<InAppBrowserSettings, Object?>(
    name: 'toolbarBottomBackgroundColorWire',
    jsonKey: 'toolbarBottomBackgroundColor',
    pointer: InAppBrowserSettings.toolbarBottomBackgroundColorWirePointer,
    wireName: 'toolbarBottomBackgroundColor',
    get: _getToolbarBottomBackgroundColorWire,
    set: _setToolbarBottomBackgroundColorWire,
  );

  static const ZorphyField<InAppBrowserSettings, Object?>
  toolbarBottomTintColorWire = ZorphyField<InAppBrowserSettings, Object?>(
    name: 'toolbarBottomTintColorWire',
    jsonKey: 'toolbarBottomTintColor',
    pointer: InAppBrowserSettings.toolbarBottomTintColorWirePointer,
    wireName: 'toolbarBottomTintColor',
    get: _getToolbarBottomTintColorWire,
    set: _setToolbarBottomTintColorWire,
  );

  static const ZorphyField<InAppBrowserSettings, bool?>
  toolbarBottomTranslucent = ZorphyField<InAppBrowserSettings, bool?>(
    name: 'toolbarBottomTranslucent',
    jsonKey: 'toolbarBottomTranslucent',
    pointer: InAppBrowserSettings.toolbarBottomTranslucentPointer,
    get: _getToolbarBottomTranslucent,
    set: _setToolbarBottomTranslucent,
  );

  static const ZorphyField<InAppBrowserSettings, String?> closeButtonCaption =
      ZorphyField<InAppBrowserSettings, String?>(
        name: 'closeButtonCaption',
        jsonKey: 'closeButtonCaption',
        pointer: InAppBrowserSettings.closeButtonCaptionPointer,
        get: _getCloseButtonCaption,
        set: _setCloseButtonCaption,
      );

  static const ZorphyField<InAppBrowserSettings, Object?> closeButtonColorWire =
      ZorphyField<InAppBrowserSettings, Object?>(
        name: 'closeButtonColorWire',
        jsonKey: 'closeButtonColor',
        pointer: InAppBrowserSettings.closeButtonColorWirePointer,
        wireName: 'closeButtonColor',
        get: _getCloseButtonColorWire,
        set: _setCloseButtonColorWire,
      );

  static const ZorphyField<InAppBrowserSettings, bool?> hideCloseButton =
      ZorphyField<InAppBrowserSettings, bool?>(
        name: 'hideCloseButton',
        jsonKey: 'hideCloseButton',
        pointer: InAppBrowserSettings.hideCloseButtonPointer,
        get: _getHideCloseButton,
        set: _setHideCloseButton,
      );

  static const ZorphyField<InAppBrowserSettings, Object?> menuButtonColorWire =
      ZorphyField<InAppBrowserSettings, Object?>(
        name: 'menuButtonColorWire',
        jsonKey: 'menuButtonColor',
        pointer: InAppBrowserSettings.menuButtonColorWirePointer,
        wireName: 'menuButtonColor',
        get: _getMenuButtonColorWire,
        set: _setMenuButtonColorWire,
      );

  static const ZorphyField<InAppBrowserSettings, Object?>
  presentationStyleWire = ZorphyField<InAppBrowserSettings, Object?>(
    name: 'presentationStyleWire',
    jsonKey: 'presentationStyle',
    pointer: InAppBrowserSettings.presentationStyleWirePointer,
    wireName: 'presentationStyle',
    get: _getPresentationStyleWire,
    set: _setPresentationStyleWire,
  );

  static const ZorphyField<InAppBrowserSettings, Object?> transitionStyleWire =
      ZorphyField<InAppBrowserSettings, Object?>(
        name: 'transitionStyleWire',
        jsonKey: 'transitionStyle',
        pointer: InAppBrowserSettings.transitionStyleWirePointer,
        wireName: 'transitionStyle',
        get: _getTransitionStyleWire,
        set: _setTransitionStyleWire,
      );

  static const ZorphyField<InAppBrowserSettings, bool?> hideTitleBar =
      ZorphyField<InAppBrowserSettings, bool?>(
        name: 'hideTitleBar',
        jsonKey: 'hideTitleBar',
        pointer: InAppBrowserSettings.hideTitleBarPointer,
        get: _getHideTitleBar,
        set: _setHideTitleBar,
      );

  static const ZorphyField<InAppBrowserSettings, String?> toolbarTopFixedTitle =
      ZorphyField<InAppBrowserSettings, String?>(
        name: 'toolbarTopFixedTitle',
        jsonKey: 'toolbarTopFixedTitle',
        pointer: InAppBrowserSettings.toolbarTopFixedTitlePointer,
        get: _getToolbarTopFixedTitle,
        set: _setToolbarTopFixedTitle,
      );

  static const ZorphyField<InAppBrowserSettings, bool?> closeOnCannotGoBack =
      ZorphyField<InAppBrowserSettings, bool?>(
        name: 'closeOnCannotGoBack',
        jsonKey: 'closeOnCannotGoBack',
        pointer: InAppBrowserSettings.closeOnCannotGoBackPointer,
        get: _getCloseOnCannotGoBack,
        set: _setCloseOnCannotGoBack,
      );

  static const ZorphyField<InAppBrowserSettings, bool?>
  allowGoBackWithBackButton = ZorphyField<InAppBrowserSettings, bool?>(
    name: 'allowGoBackWithBackButton',
    jsonKey: 'allowGoBackWithBackButton',
    pointer: InAppBrowserSettings.allowGoBackWithBackButtonPointer,
    get: _getAllowGoBackWithBackButton,
    set: _setAllowGoBackWithBackButton,
  );

  static const ZorphyField<InAppBrowserSettings, bool?>
  shouldCloseOnBackButtonPressed = ZorphyField<InAppBrowserSettings, bool?>(
    name: 'shouldCloseOnBackButtonPressed',
    jsonKey: 'shouldCloseOnBackButtonPressed',
    pointer: InAppBrowserSettings.shouldCloseOnBackButtonPressedPointer,
    get: _getShouldCloseOnBackButtonPressed,
    set: _setShouldCloseOnBackButtonPressed,
  );

  static const ZorphyField<InAppBrowserSettings, Object?> windowTypeWire =
      ZorphyField<InAppBrowserSettings, Object?>(
        name: 'windowTypeWire',
        jsonKey: 'windowType',
        pointer: InAppBrowserSettings.windowTypeWirePointer,
        wireName: 'windowType',
        get: _getWindowTypeWire,
        set: _setWindowTypeWire,
      );

  static const ZorphyField<InAppBrowserSettings, double?> windowAlphaValue =
      ZorphyField<InAppBrowserSettings, double?>(
        name: 'windowAlphaValue',
        jsonKey: 'windowAlphaValue',
        pointer: InAppBrowserSettings.windowAlphaValuePointer,
        get: _getWindowAlphaValue,
        set: _setWindowAlphaValue,
      );

  static const ZorphyField<InAppBrowserSettings, Object?> windowStyleMaskWire =
      ZorphyField<InAppBrowserSettings, Object?>(
        name: 'windowStyleMaskWire',
        jsonKey: 'windowStyleMask',
        pointer: InAppBrowserSettings.windowStyleMaskWirePointer,
        wireName: 'windowStyleMask',
        get: _getWindowStyleMaskWire,
        set: _setWindowStyleMaskWire,
      );

  static const ZorphyField<InAppBrowserSettings, Object?>
  windowTitlebarSeparatorStyleWire = ZorphyField<InAppBrowserSettings, Object?>(
    name: 'windowTitlebarSeparatorStyleWire',
    jsonKey: 'windowTitlebarSeparatorStyle',
    pointer: InAppBrowserSettings.windowTitlebarSeparatorStyleWirePointer,
    wireName: 'windowTitlebarSeparatorStyle',
    get: _getWindowTitlebarSeparatorStyleWire,
    set: _setWindowTitlebarSeparatorStyleWire,
  );

  static const ZorphyField<InAppBrowserSettings, Object?> windowFrameWire =
      ZorphyField<InAppBrowserSettings, Object?>(
        name: 'windowFrameWire',
        jsonKey: 'windowFrame',
        pointer: InAppBrowserSettings.windowFrameWirePointer,
        wireName: 'windowFrame',
        get: _getWindowFrameWire,
        set: _setWindowFrameWire,
      );

  static final List<ZorphyField<InAppBrowserSettings, Object?>> all =
      List.unmodifiable([
        hidden.asObject,
        hideToolbarTop.asObject,
        toolbarTopBackgroundColorWire.asObject,
        hideUrlBar.asObject,
        hideProgressBar.asObject,
        hideDefaultMenuItems.asObject,
        toolbarTopTranslucent.asObject,
        toolbarTopBarTintColorWire.asObject,
        toolbarTopTintColorWire.asObject,
        hideToolbarBottom.asObject,
        toolbarBottomBackgroundColorWire.asObject,
        toolbarBottomTintColorWire.asObject,
        toolbarBottomTranslucent.asObject,
        closeButtonCaption.asObject,
        closeButtonColorWire.asObject,
        hideCloseButton.asObject,
        menuButtonColorWire.asObject,
        presentationStyleWire.asObject,
        transitionStyleWire.asObject,
        hideTitleBar.asObject,
        toolbarTopFixedTitle.asObject,
        closeOnCannotGoBack.asObject,
        allowGoBackWithBackButton.asObject,
        shouldCloseOnBackButtonPressed.asObject,
        windowTypeWire.asObject,
        windowAlphaValue.asObject,
        windowStyleMaskWire.asObject,
        windowTitlebarSeparatorStyleWire.asObject,
        windowFrameWire.asObject,
      ]);

  static bool? _getHidden(InAppBrowserSettings root) => root.hidden;

  static InAppBrowserSettings _setHidden(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hidden: value);

  static bool? _getHideToolbarTop(InAppBrowserSettings root) =>
      root.hideToolbarTop;

  static InAppBrowserSettings _setHideToolbarTop(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideToolbarTop: value);

  static Object? _getToolbarTopBackgroundColorWire(InAppBrowserSettings root) =>
      root.toolbarTopBackgroundColorWire;

  static InAppBrowserSettings _setToolbarTopBackgroundColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(toolbarTopBackgroundColorWire: value);

  static bool? _getHideUrlBar(InAppBrowserSettings root) => root.hideUrlBar;

  static InAppBrowserSettings _setHideUrlBar(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideUrlBar: value);

  static bool? _getHideProgressBar(InAppBrowserSettings root) =>
      root.hideProgressBar;

  static InAppBrowserSettings _setHideProgressBar(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideProgressBar: value);

  static bool? _getHideDefaultMenuItems(InAppBrowserSettings root) =>
      root.hideDefaultMenuItems;

  static InAppBrowserSettings _setHideDefaultMenuItems(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideDefaultMenuItems: value);

  static bool? _getToolbarTopTranslucent(InAppBrowserSettings root) =>
      root.toolbarTopTranslucent;

  static InAppBrowserSettings _setToolbarTopTranslucent(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(toolbarTopTranslucent: value);

  static Object? _getToolbarTopBarTintColorWire(InAppBrowserSettings root) =>
      root.toolbarTopBarTintColorWire;

  static InAppBrowserSettings _setToolbarTopBarTintColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(toolbarTopBarTintColorWire: value);

  static Object? _getToolbarTopTintColorWire(InAppBrowserSettings root) =>
      root.toolbarTopTintColorWire;

  static InAppBrowserSettings _setToolbarTopTintColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(toolbarTopTintColorWire: value);

  static bool? _getHideToolbarBottom(InAppBrowserSettings root) =>
      root.hideToolbarBottom;

  static InAppBrowserSettings _setHideToolbarBottom(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideToolbarBottom: value);

  static Object? _getToolbarBottomBackgroundColorWire(
    InAppBrowserSettings root,
  ) => root.toolbarBottomBackgroundColorWire;

  static InAppBrowserSettings _setToolbarBottomBackgroundColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(toolbarBottomBackgroundColorWire: value);

  static Object? _getToolbarBottomTintColorWire(InAppBrowserSettings root) =>
      root.toolbarBottomTintColorWire;

  static InAppBrowserSettings _setToolbarBottomTintColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(toolbarBottomTintColorWire: value);

  static bool? _getToolbarBottomTranslucent(InAppBrowserSettings root) =>
      root.toolbarBottomTranslucent;

  static InAppBrowserSettings _setToolbarBottomTranslucent(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(toolbarBottomTranslucent: value);

  static String? _getCloseButtonCaption(InAppBrowserSettings root) =>
      root.closeButtonCaption;

  static InAppBrowserSettings _setCloseButtonCaption(
    InAppBrowserSettings root,
    String? value,
  ) => root.copyWith(closeButtonCaption: value);

  static Object? _getCloseButtonColorWire(InAppBrowserSettings root) =>
      root.closeButtonColorWire;

  static InAppBrowserSettings _setCloseButtonColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(closeButtonColorWire: value);

  static bool? _getHideCloseButton(InAppBrowserSettings root) =>
      root.hideCloseButton;

  static InAppBrowserSettings _setHideCloseButton(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideCloseButton: value);

  static Object? _getMenuButtonColorWire(InAppBrowserSettings root) =>
      root.menuButtonColorWire;

  static InAppBrowserSettings _setMenuButtonColorWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(menuButtonColorWire: value);

  static Object? _getPresentationStyleWire(InAppBrowserSettings root) =>
      root.presentationStyleWire;

  static InAppBrowserSettings _setPresentationStyleWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(presentationStyleWire: value);

  static Object? _getTransitionStyleWire(InAppBrowserSettings root) =>
      root.transitionStyleWire;

  static InAppBrowserSettings _setTransitionStyleWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(transitionStyleWire: value);

  static bool? _getHideTitleBar(InAppBrowserSettings root) => root.hideTitleBar;

  static InAppBrowserSettings _setHideTitleBar(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(hideTitleBar: value);

  static String? _getToolbarTopFixedTitle(InAppBrowserSettings root) =>
      root.toolbarTopFixedTitle;

  static InAppBrowserSettings _setToolbarTopFixedTitle(
    InAppBrowserSettings root,
    String? value,
  ) => root.copyWith(toolbarTopFixedTitle: value);

  static bool? _getCloseOnCannotGoBack(InAppBrowserSettings root) =>
      root.closeOnCannotGoBack;

  static InAppBrowserSettings _setCloseOnCannotGoBack(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(closeOnCannotGoBack: value);

  static bool? _getAllowGoBackWithBackButton(InAppBrowserSettings root) =>
      root.allowGoBackWithBackButton;

  static InAppBrowserSettings _setAllowGoBackWithBackButton(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(allowGoBackWithBackButton: value);

  static bool? _getShouldCloseOnBackButtonPressed(InAppBrowserSettings root) =>
      root.shouldCloseOnBackButtonPressed;

  static InAppBrowserSettings _setShouldCloseOnBackButtonPressed(
    InAppBrowserSettings root,
    bool? value,
  ) => root.copyWith(shouldCloseOnBackButtonPressed: value);

  static Object? _getWindowTypeWire(InAppBrowserSettings root) =>
      root.windowTypeWire;

  static InAppBrowserSettings _setWindowTypeWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(windowTypeWire: value);

  static double? _getWindowAlphaValue(InAppBrowserSettings root) =>
      root.windowAlphaValue;

  static InAppBrowserSettings _setWindowAlphaValue(
    InAppBrowserSettings root,
    double? value,
  ) => root.copyWith(windowAlphaValue: value);

  static Object? _getWindowStyleMaskWire(InAppBrowserSettings root) =>
      root.windowStyleMaskWire;

  static InAppBrowserSettings _setWindowStyleMaskWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(windowStyleMaskWire: value);

  static Object? _getWindowTitlebarSeparatorStyleWire(
    InAppBrowserSettings root,
  ) => root.windowTitlebarSeparatorStyleWire;

  static InAppBrowserSettings _setWindowTitlebarSeparatorStyleWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(windowTitlebarSeparatorStyleWire: value);

  static Object? _getWindowFrameWire(InAppBrowserSettings root) =>
      root.windowFrameWire;

  static InAppBrowserSettings _setWindowFrameWire(
    InAppBrowserSettings root,
    Object? value,
  ) => root.copyWith(windowFrameWire: value);
}
