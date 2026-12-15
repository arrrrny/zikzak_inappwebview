// dart format width=80
part of 'chrome_safari_browser_settings.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class ChromeSafariBrowserSettings
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$ChromeSafariBrowserSettingsRich {
  ChromeSafariBrowserSettings.fromTrusted({
    this.shareStateWire,
    this.showTitle = true,
    this.toolbarBackgroundColorWire,
    this.navigationBarColorWire,
    this.navigationBarDividerColorWire,
    this.secondaryToolbarColorWire,
    this.enableUrlBarHiding = false,
    this.instantAppsEnabled = false,
    this.packageName,
    this.keepAliveEnabled = false,
    this.isSingleInstance = false,
    this.noHistory = false,
    this.isTrustedWebActivity = false,
    List<String>? additionalTrustedOrigins = const [],
    this.displayModeWire,
    this.screenOrientationWire,
    this.startAnimationsWire,
    this.exitAnimationsWire,
    this.alwaysUseBrowserUI = false,
    this.entersReaderIfAvailable = false,
    this.barCollapsingEnabled = false,
    this.dismissButtonStyleWire,
    this.preferredBarTintColorWire,
    this.preferredControlTintColorWire,
    this.presentationStyleWire,
    this.transitionStyleWire,
    this.activityButtonWire,
    this.eventAttributionWire,
  }) : additionalTrustedOrigins = additionalTrustedOrigins == null
           ? null
           : List<String>.unmodifiable(additionalTrustedOrigins);

  final Object? shareStateWire;

  final bool? showTitle;

  final Object? toolbarBackgroundColorWire;

  final Object? navigationBarColorWire;

  final Object? navigationBarDividerColorWire;

  final Object? secondaryToolbarColorWire;

  final bool? enableUrlBarHiding;

  final bool? instantAppsEnabled;

  final String? packageName;

  final bool? keepAliveEnabled;

  final bool? isSingleInstance;

  final bool? noHistory;

  final bool? isTrustedWebActivity;

  final List<String>? additionalTrustedOrigins;

  final Object? displayModeWire;

  final Object? screenOrientationWire;

  final Object? startAnimationsWire;

  final Object? exitAnimationsWire;

  final bool? alwaysUseBrowserUI;

  final bool? entersReaderIfAvailable;

  final bool? barCollapsingEnabled;

  final Object? dismissButtonStyleWire;

  final Object? preferredBarTintColorWire;

  final Object? preferredControlTintColorWire;

  final Object? presentationStyleWire;

  final Object? transitionStyleWire;

  final Object? activityButtonWire;

  final Object? eventAttributionWire;

  static const ChromeSafariBrowserSettingsLenses lenses =
      ChromeSafariBrowserSettingsLenses();

  static const String shareStateWirePointer = '/shareState';

  static const String showTitlePointer = '/showTitle';

  static const String toolbarBackgroundColorWirePointer =
      '/toolbarBackgroundColor';

  static const String navigationBarColorWirePointer = '/navigationBarColor';

  static const String navigationBarDividerColorWirePointer =
      '/navigationBarDividerColor';

  static const String secondaryToolbarColorWirePointer =
      '/secondaryToolbarColor';

  static const String enableUrlBarHidingPointer = '/enableUrlBarHiding';

  static const String instantAppsEnabledPointer = '/instantAppsEnabled';

  static const String packageNamePointer = '/packageName';

  static const String keepAliveEnabledPointer = '/keepAliveEnabled';

  static const String isSingleInstancePointer = '/isSingleInstance';

  static const String noHistoryPointer = '/noHistory';

  static const String isTrustedWebActivityPointer = '/isTrustedWebActivity';

  static const String additionalTrustedOriginsPointer =
      '/additionalTrustedOrigins';

  static const String displayModeWirePointer = '/displayMode';

  static const String screenOrientationWirePointer = '/screenOrientation';

  static const String startAnimationsWirePointer = '/startAnimations';

  static const String exitAnimationsWirePointer = '/exitAnimations';

  static const String alwaysUseBrowserUIPointer = '/alwaysUseBrowserUI';

  static const String entersReaderIfAvailablePointer =
      '/entersReaderIfAvailable';

  static const String barCollapsingEnabledPointer = '/barCollapsingEnabled';

  static const String dismissButtonStyleWirePointer = '/dismissButtonStyle';

  static const String preferredBarTintColorWirePointer =
      '/preferredBarTintColor';

  static const String preferredControlTintColorWirePointer =
      '/preferredControlTintColor';

  static const String presentationStyleWirePointer = '/presentationStyle';

  static const String transitionStyleWirePointer = '/transitionStyle';

  static const String activityButtonWirePointer = '/activityButton';

  static const String eventAttributionWirePointer = '/eventAttribution';

  ChromeSafariBrowserSettingsCopyWith get copyWith =>
      _ChromeSafariBrowserSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChromeSafariBrowserSettings &&
        this.shareStateWire == other.shareStateWire &&
        this.showTitle == other.showTitle &&
        this.toolbarBackgroundColorWire == other.toolbarBackgroundColorWire &&
        this.navigationBarColorWire == other.navigationBarColorWire &&
        this.navigationBarDividerColorWire ==
            other.navigationBarDividerColorWire &&
        this.secondaryToolbarColorWire == other.secondaryToolbarColorWire &&
        this.enableUrlBarHiding == other.enableUrlBarHiding &&
        this.instantAppsEnabled == other.instantAppsEnabled &&
        this.packageName == other.packageName &&
        this.keepAliveEnabled == other.keepAliveEnabled &&
        this.isSingleInstance == other.isSingleInstance &&
        this.noHistory == other.noHistory &&
        this.isTrustedWebActivity == other.isTrustedWebActivity &&
        ZorphyCollections.equals(
          this.additionalTrustedOrigins,
          other.additionalTrustedOrigins,
        ) &&
        this.displayModeWire == other.displayModeWire &&
        this.screenOrientationWire == other.screenOrientationWire &&
        this.startAnimationsWire == other.startAnimationsWire &&
        this.exitAnimationsWire == other.exitAnimationsWire &&
        this.alwaysUseBrowserUI == other.alwaysUseBrowserUI &&
        this.entersReaderIfAvailable == other.entersReaderIfAvailable &&
        this.barCollapsingEnabled == other.barCollapsingEnabled &&
        this.dismissButtonStyleWire == other.dismissButtonStyleWire &&
        this.preferredBarTintColorWire == other.preferredBarTintColorWire &&
        this.preferredControlTintColorWire ==
            other.preferredControlTintColorWire &&
        this.presentationStyleWire == other.presentationStyleWire &&
        this.transitionStyleWire == other.transitionStyleWire &&
        this.activityButtonWire == other.activityButtonWire &&
        this.eventAttributionWire == other.eventAttributionWire;
  }

  @override
  int get hashCode => Object.hashAll([
    shareStateWire,
    showTitle,
    toolbarBackgroundColorWire,
    navigationBarColorWire,
    navigationBarDividerColorWire,
    secondaryToolbarColorWire,
    enableUrlBarHiding,
    instantAppsEnabled,
    packageName,
    keepAliveEnabled,
    isSingleInstance,
    noHistory,
    isTrustedWebActivity,
    ZorphyCollections.hash(additionalTrustedOrigins),
    displayModeWire,
    screenOrientationWire,
    startAnimationsWire,
    exitAnimationsWire,
    alwaysUseBrowserUI,
    entersReaderIfAvailable,
    barCollapsingEnabled,
    dismissButtonStyleWire,
    preferredBarTintColorWire,
    preferredControlTintColorWire,
    presentationStyleWire,
    transitionStyleWire,
    activityButtonWire,
    eventAttributionWire,
  ]);

  @override
  String toString() =>
      'ChromeSafariBrowserSettings(shareStateWire: ${shareStateWire}, showTitle: ${showTitle}, toolbarBackgroundColorWire: ${toolbarBackgroundColorWire}, navigationBarColorWire: ${navigationBarColorWire}, navigationBarDividerColorWire: ${navigationBarDividerColorWire}, secondaryToolbarColorWire: ${secondaryToolbarColorWire}, enableUrlBarHiding: ${enableUrlBarHiding}, instantAppsEnabled: ${instantAppsEnabled}, packageName: ${packageName}, keepAliveEnabled: ${keepAliveEnabled}, isSingleInstance: ${isSingleInstance}, noHistory: ${noHistory}, isTrustedWebActivity: ${isTrustedWebActivity}, additionalTrustedOrigins: ${additionalTrustedOrigins}, displayModeWire: ${displayModeWire}, screenOrientationWire: ${screenOrientationWire}, startAnimationsWire: ${startAnimationsWire}, exitAnimationsWire: ${exitAnimationsWire}, alwaysUseBrowserUI: ${alwaysUseBrowserUI}, entersReaderIfAvailable: ${entersReaderIfAvailable}, barCollapsingEnabled: ${barCollapsingEnabled}, dismissButtonStyleWire: ${dismissButtonStyleWire}, preferredBarTintColorWire: ${preferredBarTintColorWire}, preferredControlTintColorWire: ${preferredControlTintColorWire}, presentationStyleWire: ${presentationStyleWire}, transitionStyleWire: ${transitionStyleWire}, activityButtonWire: ${activityButtonWire}, eventAttributionWire: ${eventAttributionWire})';

  CustomTabsShareState? get shareState => shareStateWire == null
      ? CustomTabsShareState.SHARE_STATE_DEFAULT
      : _shareStateFromJson(shareStateWire);

  Color? get toolbarBackgroundColor =>
      _colorFromJson(toolbarBackgroundColorWire);

  Color? get navigationBarColor => _colorFromJson(navigationBarColorWire);

  Color? get navigationBarDividerColor =>
      _colorFromJson(navigationBarDividerColorWire);

  Color? get secondaryToolbarColor => _colorFromJson(secondaryToolbarColorWire);

  TrustedWebActivityDisplayMode? get displayMode =>
      _displayModeFromJson(displayModeWire);

  TrustedWebActivityScreenOrientation? get screenOrientation =>
      screenOrientationWire == null
      ? TrustedWebActivityScreenOrientation.DEFAULT
      : _screenOrientationFromJson(screenOrientationWire);

  List<AndroidResource>? get startAnimations =>
      _startAnimationsFromJson(startAnimationsWire);

  List<AndroidResource>? get exitAnimations =>
      _exitAnimationsFromJson(exitAnimationsWire);

  DismissButtonStyle? get dismissButtonStyle => dismissButtonStyleWire == null
      ? DismissButtonStyle.DONE
      : _dismissButtonStyleFromJson(dismissButtonStyleWire);

  Color? get preferredBarTintColor => _colorFromJson(preferredBarTintColorWire);

  Color? get preferredControlTintColor =>
      _colorFromJson(preferredControlTintColorWire);

  ModalPresentationStyle? get presentationStyle => presentationStyleWire == null
      ? ModalPresentationStyle.FULL_SCREEN
      : _presentationStyleFromJson(presentationStyleWire);

  ModalTransitionStyle? get transitionStyle => transitionStyleWire == null
      ? ModalTransitionStyle.COVER_VERTICAL
      : _transitionStyleFromJson(transitionStyleWire);

  ActivityButton? get activityButton =>
      _activityButtonFromJson(activityButtonWire);

  UIEventAttribution? get eventAttribution =>
      _eventAttributionFromJson(eventAttributionWire);

  static ZorphyBoundaryResult<ChromeSafariBrowserSettings> fromWire(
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
      return BoundaryErr<ChromeSafariBrowserSettings>(
        targetType: 'ChromeSafariBrowserSettings',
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
          'shareState',
          'showTitle',
          'toolbarBackgroundColor',
          'navigationBarColor',
          'navigationBarDividerColor',
          'secondaryToolbarColor',
          'enableUrlBarHiding',
          'instantAppsEnabled',
          'packageName',
          'keepAliveEnabled',
          'isSingleInstance',
          'noHistory',
          'isTrustedWebActivity',
          'additionalTrustedOrigins',
          'displayMode',
          'screenOrientation',
          'startAnimations',
          'exitAnimations',
          'alwaysUseBrowserUI',
          'entersReaderIfAvailable',
          'barCollapsingEnabled',
          'dismissButtonStyle',
          'preferredBarTintColor',
          'preferredControlTintColor',
          'presentationStyle',
          'transitionStyle',
          'activityButton',
          'eventAttribution',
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
    final Object? raw_shareStateWire = rawMap['shareState'];
    Object? _shareStateWire;
    if (raw_shareStateWire != null) {
      _shareStateWire = _boundaryAs<Object>(
        raw_shareStateWire,
        shareStateWirePointer,
        violations,
      );
    }
    final Object? raw_showTitle = rawMap['showTitle'];
    bool? _showTitle;
    if (raw_showTitle != null) {
      _showTitle = _boundaryAs<bool>(
        raw_showTitle,
        showTitlePointer,
        violations,
      );
    }
    final Object? raw_toolbarBackgroundColorWire =
        rawMap['toolbarBackgroundColor'];
    Object? _toolbarBackgroundColorWire;
    if (raw_toolbarBackgroundColorWire != null) {
      _toolbarBackgroundColorWire = _boundaryAs<Object>(
        raw_toolbarBackgroundColorWire,
        toolbarBackgroundColorWirePointer,
        violations,
      );
    }
    final Object? raw_navigationBarColorWire = rawMap['navigationBarColor'];
    Object? _navigationBarColorWire;
    if (raw_navigationBarColorWire != null) {
      _navigationBarColorWire = _boundaryAs<Object>(
        raw_navigationBarColorWire,
        navigationBarColorWirePointer,
        violations,
      );
    }
    final Object? raw_navigationBarDividerColorWire =
        rawMap['navigationBarDividerColor'];
    Object? _navigationBarDividerColorWire;
    if (raw_navigationBarDividerColorWire != null) {
      _navigationBarDividerColorWire = _boundaryAs<Object>(
        raw_navigationBarDividerColorWire,
        navigationBarDividerColorWirePointer,
        violations,
      );
    }
    final Object? raw_secondaryToolbarColorWire =
        rawMap['secondaryToolbarColor'];
    Object? _secondaryToolbarColorWire;
    if (raw_secondaryToolbarColorWire != null) {
      _secondaryToolbarColorWire = _boundaryAs<Object>(
        raw_secondaryToolbarColorWire,
        secondaryToolbarColorWirePointer,
        violations,
      );
    }
    final Object? raw_enableUrlBarHiding = rawMap['enableUrlBarHiding'];
    bool? _enableUrlBarHiding;
    if (raw_enableUrlBarHiding != null) {
      _enableUrlBarHiding = _boundaryAs<bool>(
        raw_enableUrlBarHiding,
        enableUrlBarHidingPointer,
        violations,
      );
    }
    final Object? raw_instantAppsEnabled = rawMap['instantAppsEnabled'];
    bool? _instantAppsEnabled;
    if (raw_instantAppsEnabled != null) {
      _instantAppsEnabled = _boundaryAs<bool>(
        raw_instantAppsEnabled,
        instantAppsEnabledPointer,
        violations,
      );
    }
    final Object? raw_packageName = rawMap['packageName'];
    String? _packageName;
    if (raw_packageName != null) {
      _packageName = _boundaryAs<String>(
        raw_packageName,
        packageNamePointer,
        violations,
      );
    }
    final Object? raw_keepAliveEnabled = rawMap['keepAliveEnabled'];
    bool? _keepAliveEnabled;
    if (raw_keepAliveEnabled != null) {
      _keepAliveEnabled = _boundaryAs<bool>(
        raw_keepAliveEnabled,
        keepAliveEnabledPointer,
        violations,
      );
    }
    final Object? raw_isSingleInstance = rawMap['isSingleInstance'];
    bool? _isSingleInstance;
    if (raw_isSingleInstance != null) {
      _isSingleInstance = _boundaryAs<bool>(
        raw_isSingleInstance,
        isSingleInstancePointer,
        violations,
      );
    }
    final Object? raw_noHistory = rawMap['noHistory'];
    bool? _noHistory;
    if (raw_noHistory != null) {
      _noHistory = _boundaryAs<bool>(
        raw_noHistory,
        noHistoryPointer,
        violations,
      );
    }
    final Object? raw_isTrustedWebActivity = rawMap['isTrustedWebActivity'];
    bool? _isTrustedWebActivity;
    if (raw_isTrustedWebActivity != null) {
      _isTrustedWebActivity = _boundaryAs<bool>(
        raw_isTrustedWebActivity,
        isTrustedWebActivityPointer,
        violations,
      );
    }
    final Object? raw_additionalTrustedOrigins =
        rawMap['additionalTrustedOrigins'];
    List<String>? _additionalTrustedOrigins;
    if (raw_additionalTrustedOrigins != null) {
      final list_additionalTrustedOrigins = _boundaryList(
        raw_additionalTrustedOrigins,
        additionalTrustedOriginsPointer,
        violations,
      );
      if (list_additionalTrustedOrigins != null) {
        final decoded_additionalTrustedOrigins = <String>[];
        for (var i = 0; i < list_additionalTrustedOrigins.length; i++) {
          final path_additionalTrustedOrigins =
              additionalTrustedOriginsPointer + '[$i]';
          final element_additionalTrustedOrigins = _boundaryAs<String>(
            list_additionalTrustedOrigins[i],
            path_additionalTrustedOrigins,
            violations,
          );
          if (element_additionalTrustedOrigins != null) {
            decoded_additionalTrustedOrigins.add(
              element_additionalTrustedOrigins,
            );
          }
        }
        _additionalTrustedOrigins = decoded_additionalTrustedOrigins;
      }
    }
    final Object? raw_displayModeWire = rawMap['displayMode'];
    Object? _displayModeWire;
    if (raw_displayModeWire != null) {
      _displayModeWire = _boundaryAs<Object>(
        raw_displayModeWire,
        displayModeWirePointer,
        violations,
      );
    }
    final Object? raw_screenOrientationWire = rawMap['screenOrientation'];
    Object? _screenOrientationWire;
    if (raw_screenOrientationWire != null) {
      _screenOrientationWire = _boundaryAs<Object>(
        raw_screenOrientationWire,
        screenOrientationWirePointer,
        violations,
      );
    }
    final Object? raw_startAnimationsWire = rawMap['startAnimations'];
    Object? _startAnimationsWire;
    if (raw_startAnimationsWire != null) {
      _startAnimationsWire = _boundaryAs<Object>(
        raw_startAnimationsWire,
        startAnimationsWirePointer,
        violations,
      );
    }
    final Object? raw_exitAnimationsWire = rawMap['exitAnimations'];
    Object? _exitAnimationsWire;
    if (raw_exitAnimationsWire != null) {
      _exitAnimationsWire = _boundaryAs<Object>(
        raw_exitAnimationsWire,
        exitAnimationsWirePointer,
        violations,
      );
    }
    final Object? raw_alwaysUseBrowserUI = rawMap['alwaysUseBrowserUI'];
    bool? _alwaysUseBrowserUI;
    if (raw_alwaysUseBrowserUI != null) {
      _alwaysUseBrowserUI = _boundaryAs<bool>(
        raw_alwaysUseBrowserUI,
        alwaysUseBrowserUIPointer,
        violations,
      );
    }
    final Object? raw_entersReaderIfAvailable =
        rawMap['entersReaderIfAvailable'];
    bool? _entersReaderIfAvailable;
    if (raw_entersReaderIfAvailable != null) {
      _entersReaderIfAvailable = _boundaryAs<bool>(
        raw_entersReaderIfAvailable,
        entersReaderIfAvailablePointer,
        violations,
      );
    }
    final Object? raw_barCollapsingEnabled = rawMap['barCollapsingEnabled'];
    bool? _barCollapsingEnabled;
    if (raw_barCollapsingEnabled != null) {
      _barCollapsingEnabled = _boundaryAs<bool>(
        raw_barCollapsingEnabled,
        barCollapsingEnabledPointer,
        violations,
      );
    }
    final Object? raw_dismissButtonStyleWire = rawMap['dismissButtonStyle'];
    Object? _dismissButtonStyleWire;
    if (raw_dismissButtonStyleWire != null) {
      _dismissButtonStyleWire = _boundaryAs<Object>(
        raw_dismissButtonStyleWire,
        dismissButtonStyleWirePointer,
        violations,
      );
    }
    final Object? raw_preferredBarTintColorWire =
        rawMap['preferredBarTintColor'];
    Object? _preferredBarTintColorWire;
    if (raw_preferredBarTintColorWire != null) {
      _preferredBarTintColorWire = _boundaryAs<Object>(
        raw_preferredBarTintColorWire,
        preferredBarTintColorWirePointer,
        violations,
      );
    }
    final Object? raw_preferredControlTintColorWire =
        rawMap['preferredControlTintColor'];
    Object? _preferredControlTintColorWire;
    if (raw_preferredControlTintColorWire != null) {
      _preferredControlTintColorWire = _boundaryAs<Object>(
        raw_preferredControlTintColorWire,
        preferredControlTintColorWirePointer,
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
    final Object? raw_activityButtonWire = rawMap['activityButton'];
    Object? _activityButtonWire;
    if (raw_activityButtonWire != null) {
      _activityButtonWire = _boundaryAs<Object>(
        raw_activityButtonWire,
        activityButtonWirePointer,
        violations,
      );
    }
    final Object? raw_eventAttributionWire = rawMap['eventAttribution'];
    Object? _eventAttributionWire;
    if (raw_eventAttributionWire != null) {
      _eventAttributionWire = _boundaryAs<Object>(
        raw_eventAttributionWire,
        eventAttributionWirePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<ChromeSafariBrowserSettings>(
        targetType: 'ChromeSafariBrowserSettings',
        violations: violations,
      );
    }
    return BoundaryOk<ChromeSafariBrowserSettings>(
      ChromeSafariBrowserSettings.fromTrusted(
        shareStateWire: _shareStateWire,
        showTitle: rawMap.containsKey('showTitle')
            ? _showTitle
            : _zorphyDefault_showTitle(),
        toolbarBackgroundColorWire: _toolbarBackgroundColorWire,
        navigationBarColorWire: _navigationBarColorWire,
        navigationBarDividerColorWire: _navigationBarDividerColorWire,
        secondaryToolbarColorWire: _secondaryToolbarColorWire,
        enableUrlBarHiding: rawMap.containsKey('enableUrlBarHiding')
            ? _enableUrlBarHiding
            : _zorphyDefault_enableUrlBarHiding(),
        instantAppsEnabled: rawMap.containsKey('instantAppsEnabled')
            ? _instantAppsEnabled
            : _zorphyDefault_instantAppsEnabled(),
        packageName: _packageName,
        keepAliveEnabled: rawMap.containsKey('keepAliveEnabled')
            ? _keepAliveEnabled
            : _zorphyDefault_keepAliveEnabled(),
        isSingleInstance: rawMap.containsKey('isSingleInstance')
            ? _isSingleInstance
            : _zorphyDefault_isSingleInstance(),
        noHistory: rawMap.containsKey('noHistory')
            ? _noHistory
            : _zorphyDefault_noHistory(),
        isTrustedWebActivity: rawMap.containsKey('isTrustedWebActivity')
            ? _isTrustedWebActivity
            : _zorphyDefault_isTrustedWebActivity(),
        additionalTrustedOrigins: rawMap.containsKey('additionalTrustedOrigins')
            ? _additionalTrustedOrigins
            : _zorphyDefault_additionalTrustedOrigins(),
        displayModeWire: _displayModeWire,
        screenOrientationWire: _screenOrientationWire,
        startAnimationsWire: _startAnimationsWire,
        exitAnimationsWire: _exitAnimationsWire,
        alwaysUseBrowserUI: rawMap.containsKey('alwaysUseBrowserUI')
            ? _alwaysUseBrowserUI
            : _zorphyDefault_alwaysUseBrowserUI(),
        entersReaderIfAvailable: rawMap.containsKey('entersReaderIfAvailable')
            ? _entersReaderIfAvailable
            : _zorphyDefault_entersReaderIfAvailable(),
        barCollapsingEnabled: rawMap.containsKey('barCollapsingEnabled')
            ? _barCollapsingEnabled
            : _zorphyDefault_barCollapsingEnabled(),
        dismissButtonStyleWire: _dismissButtonStyleWire,
        preferredBarTintColorWire: _preferredBarTintColorWire,
        preferredControlTintColorWire: _preferredControlTintColorWire,
        presentationStyleWire: _presentationStyleWire,
        transitionStyleWire: _transitionStyleWire,
        activityButtonWire: _activityButtonWire,
        eventAttributionWire: _eventAttributionWire,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding ChromeSafariBrowserSettings',
      );
    }
    final map = <String, Object?>{};
    final _shareStateWire = this.shareStateWire;
    if (_shareStateWire != null) {
      map['shareState'] = _shareStateWire;
    }
    final _showTitle = this.showTitle;
    map['showTitle'] = _showTitle == null ? null : _showTitle;
    final _toolbarBackgroundColorWire = this.toolbarBackgroundColorWire;
    if (_toolbarBackgroundColorWire != null) {
      map['toolbarBackgroundColor'] = _toolbarBackgroundColorWire;
    }
    final _navigationBarColorWire = this.navigationBarColorWire;
    if (_navigationBarColorWire != null) {
      map['navigationBarColor'] = _navigationBarColorWire;
    }
    final _navigationBarDividerColorWire = this.navigationBarDividerColorWire;
    if (_navigationBarDividerColorWire != null) {
      map['navigationBarDividerColor'] = _navigationBarDividerColorWire;
    }
    final _secondaryToolbarColorWire = this.secondaryToolbarColorWire;
    if (_secondaryToolbarColorWire != null) {
      map['secondaryToolbarColor'] = _secondaryToolbarColorWire;
    }
    final _enableUrlBarHiding = this.enableUrlBarHiding;
    map['enableUrlBarHiding'] = _enableUrlBarHiding == null
        ? null
        : _enableUrlBarHiding;
    final _instantAppsEnabled = this.instantAppsEnabled;
    map['instantAppsEnabled'] = _instantAppsEnabled == null
        ? null
        : _instantAppsEnabled;
    final _packageName = this.packageName;
    if (_packageName != null) {
      map['packageName'] = _packageName;
    }
    final _keepAliveEnabled = this.keepAliveEnabled;
    map['keepAliveEnabled'] = _keepAliveEnabled == null
        ? null
        : _keepAliveEnabled;
    final _isSingleInstance = this.isSingleInstance;
    map['isSingleInstance'] = _isSingleInstance == null
        ? null
        : _isSingleInstance;
    final _noHistory = this.noHistory;
    map['noHistory'] = _noHistory == null ? null : _noHistory;
    final _isTrustedWebActivity = this.isTrustedWebActivity;
    map['isTrustedWebActivity'] = _isTrustedWebActivity == null
        ? null
        : _isTrustedWebActivity;
    final _additionalTrustedOrigins = this.additionalTrustedOrigins;
    map['additionalTrustedOrigins'] = _additionalTrustedOrigins == null
        ? null
        : _additionalTrustedOrigins;
    final _displayModeWire = this.displayModeWire;
    if (_displayModeWire != null) {
      map['displayMode'] = _displayModeWire;
    }
    final _screenOrientationWire = this.screenOrientationWire;
    if (_screenOrientationWire != null) {
      map['screenOrientation'] = _screenOrientationWire;
    }
    final _startAnimationsWire = this.startAnimationsWire;
    if (_startAnimationsWire != null) {
      map['startAnimations'] = _startAnimationsWire;
    }
    final _exitAnimationsWire = this.exitAnimationsWire;
    if (_exitAnimationsWire != null) {
      map['exitAnimations'] = _exitAnimationsWire;
    }
    final _alwaysUseBrowserUI = this.alwaysUseBrowserUI;
    map['alwaysUseBrowserUI'] = _alwaysUseBrowserUI == null
        ? null
        : _alwaysUseBrowserUI;
    final _entersReaderIfAvailable = this.entersReaderIfAvailable;
    map['entersReaderIfAvailable'] = _entersReaderIfAvailable == null
        ? null
        : _entersReaderIfAvailable;
    final _barCollapsingEnabled = this.barCollapsingEnabled;
    map['barCollapsingEnabled'] = _barCollapsingEnabled == null
        ? null
        : _barCollapsingEnabled;
    final _dismissButtonStyleWire = this.dismissButtonStyleWire;
    if (_dismissButtonStyleWire != null) {
      map['dismissButtonStyle'] = _dismissButtonStyleWire;
    }
    final _preferredBarTintColorWire = this.preferredBarTintColorWire;
    if (_preferredBarTintColorWire != null) {
      map['preferredBarTintColor'] = _preferredBarTintColorWire;
    }
    final _preferredControlTintColorWire = this.preferredControlTintColorWire;
    if (_preferredControlTintColorWire != null) {
      map['preferredControlTintColor'] = _preferredControlTintColorWire;
    }
    final _presentationStyleWire = this.presentationStyleWire;
    if (_presentationStyleWire != null) {
      map['presentationStyle'] = _presentationStyleWire;
    }
    final _transitionStyleWire = this.transitionStyleWire;
    if (_transitionStyleWire != null) {
      map['transitionStyle'] = _transitionStyleWire;
    }
    final _activityButtonWire = this.activityButtonWire;
    if (_activityButtonWire != null) {
      map['activityButton'] = _activityButtonWire;
    }
    final _eventAttributionWire = this.eventAttributionWire;
    if (_eventAttributionWire != null) {
      map['eventAttribution'] = _eventAttributionWire;
    }
    return map;
  }

  static bool? _zorphyDefault_showTitle() {
    return true;
  }

  static bool? _zorphyDefault_enableUrlBarHiding() {
    return false;
  }

  static bool? _zorphyDefault_instantAppsEnabled() {
    return false;
  }

  static bool? _zorphyDefault_keepAliveEnabled() {
    return false;
  }

  static bool? _zorphyDefault_isSingleInstance() {
    return false;
  }

  static bool? _zorphyDefault_noHistory() {
    return false;
  }

  static bool? _zorphyDefault_isTrustedWebActivity() {
    return false;
  }

  static List<String>? _zorphyDefault_additionalTrustedOrigins() {
    return const [];
  }

  static bool? _zorphyDefault_alwaysUseBrowserUI() {
    return false;
  }

  static bool? _zorphyDefault_entersReaderIfAvailable() {
    return false;
  }

  static bool? _zorphyDefault_barCollapsingEnabled() {
    return false;
  }

  static ZorphyBoundaryResult<ChromeSafariBrowserSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return ChromeSafariBrowserSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [ChromeSafariBrowserSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<ChromeSafariBrowserSettings, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      shareStateWirePointer => ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: shareStateWirePointer,
        get: (root) => root.shareStateWire,
        set: (root, value) => root.copyWith(shareStateWire: value as Object?),
      ),
      showTitlePointer => ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: showTitlePointer,
        get: (root) => root.showTitle,
        set: (root, value) => root.copyWith(showTitle: value as bool?),
      ),
      toolbarBackgroundColorWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: toolbarBackgroundColorWirePointer,
          get: (root) => root.toolbarBackgroundColorWire,
          set: (root, value) =>
              root.copyWith(toolbarBackgroundColorWire: value as Object?),
        ),
      navigationBarColorWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: navigationBarColorWirePointer,
          get: (root) => root.navigationBarColorWire,
          set: (root, value) =>
              root.copyWith(navigationBarColorWire: value as Object?),
        ),
      navigationBarDividerColorWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: navigationBarDividerColorWirePointer,
          get: (root) => root.navigationBarDividerColorWire,
          set: (root, value) =>
              root.copyWith(navigationBarDividerColorWire: value as Object?),
        ),
      secondaryToolbarColorWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: secondaryToolbarColorWirePointer,
          get: (root) => root.secondaryToolbarColorWire,
          set: (root, value) =>
              root.copyWith(secondaryToolbarColorWire: value as Object?),
        ),
      enableUrlBarHidingPointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: enableUrlBarHidingPointer,
          get: (root) => root.enableUrlBarHiding,
          set: (root, value) =>
              root.copyWith(enableUrlBarHiding: value as bool?),
        ),
      instantAppsEnabledPointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: instantAppsEnabledPointer,
          get: (root) => root.instantAppsEnabled,
          set: (root, value) =>
              root.copyWith(instantAppsEnabled: value as bool?),
        ),
      packageNamePointer => ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: packageNamePointer,
        get: (root) => root.packageName,
        set: (root, value) => root.copyWith(packageName: value as String?),
      ),
      keepAliveEnabledPointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: keepAliveEnabledPointer,
          get: (root) => root.keepAliveEnabled,
          set: (root, value) => root.copyWith(keepAliveEnabled: value as bool?),
        ),
      isSingleInstancePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: isSingleInstancePointer,
          get: (root) => root.isSingleInstance,
          set: (root, value) => root.copyWith(isSingleInstance: value as bool?),
        ),
      noHistoryPointer => ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: noHistoryPointer,
        get: (root) => root.noHistory,
        set: (root, value) => root.copyWith(noHistory: value as bool?),
      ),
      isTrustedWebActivityPointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: isTrustedWebActivityPointer,
          get: (root) => root.isTrustedWebActivity,
          set: (root, value) =>
              root.copyWith(isTrustedWebActivity: value as bool?),
        ),
      additionalTrustedOriginsPointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: additionalTrustedOriginsPointer,
          get: (root) => root.additionalTrustedOrigins,
          set: (root, value) =>
              root.copyWith(additionalTrustedOrigins: value as List<String>?),
        ),
      displayModeWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: displayModeWirePointer,
          get: (root) => root.displayModeWire,
          set: (root, value) =>
              root.copyWith(displayModeWire: value as Object?),
        ),
      screenOrientationWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: screenOrientationWirePointer,
          get: (root) => root.screenOrientationWire,
          set: (root, value) =>
              root.copyWith(screenOrientationWire: value as Object?),
        ),
      startAnimationsWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: startAnimationsWirePointer,
          get: (root) => root.startAnimationsWire,
          set: (root, value) =>
              root.copyWith(startAnimationsWire: value as Object?),
        ),
      exitAnimationsWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: exitAnimationsWirePointer,
          get: (root) => root.exitAnimationsWire,
          set: (root, value) =>
              root.copyWith(exitAnimationsWire: value as Object?),
        ),
      alwaysUseBrowserUIPointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: alwaysUseBrowserUIPointer,
          get: (root) => root.alwaysUseBrowserUI,
          set: (root, value) =>
              root.copyWith(alwaysUseBrowserUI: value as bool?),
        ),
      entersReaderIfAvailablePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: entersReaderIfAvailablePointer,
          get: (root) => root.entersReaderIfAvailable,
          set: (root, value) =>
              root.copyWith(entersReaderIfAvailable: value as bool?),
        ),
      barCollapsingEnabledPointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: barCollapsingEnabledPointer,
          get: (root) => root.barCollapsingEnabled,
          set: (root, value) =>
              root.copyWith(barCollapsingEnabled: value as bool?),
        ),
      dismissButtonStyleWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: dismissButtonStyleWirePointer,
          get: (root) => root.dismissButtonStyleWire,
          set: (root, value) =>
              root.copyWith(dismissButtonStyleWire: value as Object?),
        ),
      preferredBarTintColorWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: preferredBarTintColorWirePointer,
          get: (root) => root.preferredBarTintColorWire,
          set: (root, value) =>
              root.copyWith(preferredBarTintColorWire: value as Object?),
        ),
      preferredControlTintColorWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: preferredControlTintColorWirePointer,
          get: (root) => root.preferredControlTintColorWire,
          set: (root, value) =>
              root.copyWith(preferredControlTintColorWire: value as Object?),
        ),
      presentationStyleWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: presentationStyleWirePointer,
          get: (root) => root.presentationStyleWire,
          set: (root, value) =>
              root.copyWith(presentationStyleWire: value as Object?),
        ),
      transitionStyleWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: transitionStyleWirePointer,
          get: (root) => root.transitionStyleWire,
          set: (root, value) =>
              root.copyWith(transitionStyleWire: value as Object?),
        ),
      activityButtonWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: activityButtonWirePointer,
          get: (root) => root.activityButtonWire,
          set: (root, value) =>
              root.copyWith(activityButtonWire: value as Object?),
        ),
      eventAttributionWirePointer =>
        ZorphyLens<ChromeSafariBrowserSettings, Object?>(
          path: eventAttributionWirePointer,
          get: (root) => root.eventAttributionWire,
          set: (root, value) =>
              root.copyWith(eventAttributionWire: value as Object?),
        ),
      _ => null,
    };
  }
}

abstract interface class ChromeSafariBrowserSettingsCopyWith {
  ChromeSafariBrowserSettings call({
    Object? shareStateWire,
    bool? showTitle,
    Object? toolbarBackgroundColorWire,
    Object? navigationBarColorWire,
    Object? navigationBarDividerColorWire,
    Object? secondaryToolbarColorWire,
    bool? enableUrlBarHiding,
    bool? instantAppsEnabled,
    String? packageName,
    bool? keepAliveEnabled,
    bool? isSingleInstance,
    bool? noHistory,
    bool? isTrustedWebActivity,
    List<String>? additionalTrustedOrigins,
    Object? displayModeWire,
    Object? screenOrientationWire,
    Object? startAnimationsWire,
    Object? exitAnimationsWire,
    bool? alwaysUseBrowserUI,
    bool? entersReaderIfAvailable,
    bool? barCollapsingEnabled,
    Object? dismissButtonStyleWire,
    Object? preferredBarTintColorWire,
    Object? preferredControlTintColorWire,
    Object? presentationStyleWire,
    Object? transitionStyleWire,
    Object? activityButtonWire,
    Object? eventAttributionWire,
  });
}

final class _ChromeSafariBrowserSettingsCopyWith
    implements ChromeSafariBrowserSettingsCopyWith {
  const _ChromeSafariBrowserSettingsCopyWith(this._value);

  final ChromeSafariBrowserSettings _value;

  @override
  ChromeSafariBrowserSettings call({
    Object? shareStateWire = _sentinel,
    Object? showTitle = _sentinel,
    Object? toolbarBackgroundColorWire = _sentinel,
    Object? navigationBarColorWire = _sentinel,
    Object? navigationBarDividerColorWire = _sentinel,
    Object? secondaryToolbarColorWire = _sentinel,
    Object? enableUrlBarHiding = _sentinel,
    Object? instantAppsEnabled = _sentinel,
    Object? packageName = _sentinel,
    Object? keepAliveEnabled = _sentinel,
    Object? isSingleInstance = _sentinel,
    Object? noHistory = _sentinel,
    Object? isTrustedWebActivity = _sentinel,
    Object? additionalTrustedOrigins = _sentinel,
    Object? displayModeWire = _sentinel,
    Object? screenOrientationWire = _sentinel,
    Object? startAnimationsWire = _sentinel,
    Object? exitAnimationsWire = _sentinel,
    Object? alwaysUseBrowserUI = _sentinel,
    Object? entersReaderIfAvailable = _sentinel,
    Object? barCollapsingEnabled = _sentinel,
    Object? dismissButtonStyleWire = _sentinel,
    Object? preferredBarTintColorWire = _sentinel,
    Object? preferredControlTintColorWire = _sentinel,
    Object? presentationStyleWire = _sentinel,
    Object? transitionStyleWire = _sentinel,
    Object? activityButtonWire = _sentinel,
    Object? eventAttributionWire = _sentinel,
  }) {
    _value;
    return ChromeSafariBrowserSettings.fromTrusted(
      shareStateWire: _zorphyCopyWithIdentical(shareStateWire, _sentinel)
          ? _value.shareStateWire
          : shareStateWire as Object?,
      showTitle: _zorphyCopyWithIdentical(showTitle, _sentinel)
          ? _value.showTitle
          : showTitle as bool?,
      toolbarBackgroundColorWire:
          _zorphyCopyWithIdentical(toolbarBackgroundColorWire, _sentinel)
          ? _value.toolbarBackgroundColorWire
          : toolbarBackgroundColorWire as Object?,
      navigationBarColorWire:
          _zorphyCopyWithIdentical(navigationBarColorWire, _sentinel)
          ? _value.navigationBarColorWire
          : navigationBarColorWire as Object?,
      navigationBarDividerColorWire:
          _zorphyCopyWithIdentical(navigationBarDividerColorWire, _sentinel)
          ? _value.navigationBarDividerColorWire
          : navigationBarDividerColorWire as Object?,
      secondaryToolbarColorWire:
          _zorphyCopyWithIdentical(secondaryToolbarColorWire, _sentinel)
          ? _value.secondaryToolbarColorWire
          : secondaryToolbarColorWire as Object?,
      enableUrlBarHiding:
          _zorphyCopyWithIdentical(enableUrlBarHiding, _sentinel)
          ? _value.enableUrlBarHiding
          : enableUrlBarHiding as bool?,
      instantAppsEnabled:
          _zorphyCopyWithIdentical(instantAppsEnabled, _sentinel)
          ? _value.instantAppsEnabled
          : instantAppsEnabled as bool?,
      packageName: _zorphyCopyWithIdentical(packageName, _sentinel)
          ? _value.packageName
          : packageName as String?,
      keepAliveEnabled: _zorphyCopyWithIdentical(keepAliveEnabled, _sentinel)
          ? _value.keepAliveEnabled
          : keepAliveEnabled as bool?,
      isSingleInstance: _zorphyCopyWithIdentical(isSingleInstance, _sentinel)
          ? _value.isSingleInstance
          : isSingleInstance as bool?,
      noHistory: _zorphyCopyWithIdentical(noHistory, _sentinel)
          ? _value.noHistory
          : noHistory as bool?,
      isTrustedWebActivity:
          _zorphyCopyWithIdentical(isTrustedWebActivity, _sentinel)
          ? _value.isTrustedWebActivity
          : isTrustedWebActivity as bool?,
      additionalTrustedOrigins:
          _zorphyCopyWithIdentical(additionalTrustedOrigins, _sentinel)
          ? _value.additionalTrustedOrigins
          : additionalTrustedOrigins as List<String>?,
      displayModeWire: _zorphyCopyWithIdentical(displayModeWire, _sentinel)
          ? _value.displayModeWire
          : displayModeWire as Object?,
      screenOrientationWire:
          _zorphyCopyWithIdentical(screenOrientationWire, _sentinel)
          ? _value.screenOrientationWire
          : screenOrientationWire as Object?,
      startAnimationsWire:
          _zorphyCopyWithIdentical(startAnimationsWire, _sentinel)
          ? _value.startAnimationsWire
          : startAnimationsWire as Object?,
      exitAnimationsWire:
          _zorphyCopyWithIdentical(exitAnimationsWire, _sentinel)
          ? _value.exitAnimationsWire
          : exitAnimationsWire as Object?,
      alwaysUseBrowserUI:
          _zorphyCopyWithIdentical(alwaysUseBrowserUI, _sentinel)
          ? _value.alwaysUseBrowserUI
          : alwaysUseBrowserUI as bool?,
      entersReaderIfAvailable:
          _zorphyCopyWithIdentical(entersReaderIfAvailable, _sentinel)
          ? _value.entersReaderIfAvailable
          : entersReaderIfAvailable as bool?,
      barCollapsingEnabled:
          _zorphyCopyWithIdentical(barCollapsingEnabled, _sentinel)
          ? _value.barCollapsingEnabled
          : barCollapsingEnabled as bool?,
      dismissButtonStyleWire:
          _zorphyCopyWithIdentical(dismissButtonStyleWire, _sentinel)
          ? _value.dismissButtonStyleWire
          : dismissButtonStyleWire as Object?,
      preferredBarTintColorWire:
          _zorphyCopyWithIdentical(preferredBarTintColorWire, _sentinel)
          ? _value.preferredBarTintColorWire
          : preferredBarTintColorWire as Object?,
      preferredControlTintColorWire:
          _zorphyCopyWithIdentical(preferredControlTintColorWire, _sentinel)
          ? _value.preferredControlTintColorWire
          : preferredControlTintColorWire as Object?,
      presentationStyleWire:
          _zorphyCopyWithIdentical(presentationStyleWire, _sentinel)
          ? _value.presentationStyleWire
          : presentationStyleWire as Object?,
      transitionStyleWire:
          _zorphyCopyWithIdentical(transitionStyleWire, _sentinel)
          ? _value.transitionStyleWire
          : transitionStyleWire as Object?,
      activityButtonWire:
          _zorphyCopyWithIdentical(activityButtonWire, _sentinel)
          ? _value.activityButtonWire
          : activityButtonWire as Object?,
      eventAttributionWire:
          _zorphyCopyWithIdentical(eventAttributionWire, _sentinel)
          ? _value.eventAttributionWire
          : eventAttributionWire as Object?,
    );
  }
}

class ChromeSafariBrowserSettingsMockData {
  ChromeSafariBrowserSettingsMockData._();

  static ChromeSafariBrowserSettings single({int seed = 0, int depth = 0}) {
    return ChromeSafariBrowserSettings.fromTrusted(
      showTitle: (seed + 563) % 2 == 0,
      enableUrlBarHiding: seed.isEven,
      instantAppsEnabled: seed.isEven,
      packageName: 'packagename-${seed}',
      keepAliveEnabled: (seed + 1) % 2 == 0,
      isSingleInstance: (seed + 71) % 2 == 0,
      noHistory: (seed + 715) % 2 == 0,
      isTrustedWebActivity: seed.isEven,
      additionalTrustedOrigins: ['additionaltrustedorigins-${seed}'],
      alwaysUseBrowserUI: seed.isEven,
      entersReaderIfAvailable: seed.isEven,
      barCollapsingEnabled: seed.isEven,
    );
  }

  static ChromeSafariBrowserSettings? maybeSingle({
    int seed = 0,
    int depth = 0,
  }) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<ChromeSafariBrowserSettings> list({int count = 10}) {
    return List<ChromeSafariBrowserSettings>.generate(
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

List<Object?>? _boundaryList(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is List<Object?>) return value;
  if (value is List) return List<Object?>.of(value);
  violations.add(
    FieldViolation(
      path: path,
      expected: 'List<Object?>',
      actual: _boundaryDescribe(value),
    ),
  );
  return null;
}

/// Typed lenses over [ChromeSafariBrowserSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `ChromeSafariBrowserSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class ChromeSafariBrowserSettingsLenses {
  const ChromeSafariBrowserSettingsLenses();

  ZorphyLens<ChromeSafariBrowserSettings, Object?> get shareStateWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.shareStateWirePointer,
        get: _getShareStateWire,
        set: _setShareStateWire,
      );

  static Object? _getShareStateWire(ChromeSafariBrowserSettings root) =>
      root.shareStateWire;

  static ChromeSafariBrowserSettings _setShareStateWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(shareStateWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, bool?> get showTitle =>
      const ZorphyLens<ChromeSafariBrowserSettings, bool?>(
        path: ChromeSafariBrowserSettings.showTitlePointer,
        get: _getShowTitle,
        set: _setShowTitle,
      );

  static bool? _getShowTitle(ChromeSafariBrowserSettings root) =>
      root.showTitle;

  static ChromeSafariBrowserSettings _setShowTitle(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(showTitle: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?>
  get toolbarBackgroundColorWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.toolbarBackgroundColorWirePointer,
        get: _getToolbarBackgroundColorWire,
        set: _setToolbarBackgroundColorWire,
      );

  static Object? _getToolbarBackgroundColorWire(
    ChromeSafariBrowserSettings root,
  ) => root.toolbarBackgroundColorWire;

  static ChromeSafariBrowserSettings _setToolbarBackgroundColorWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(toolbarBackgroundColorWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?> get navigationBarColorWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.navigationBarColorWirePointer,
        get: _getNavigationBarColorWire,
        set: _setNavigationBarColorWire,
      );

  static Object? _getNavigationBarColorWire(ChromeSafariBrowserSettings root) =>
      root.navigationBarColorWire;

  static ChromeSafariBrowserSettings _setNavigationBarColorWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(navigationBarColorWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?>
  get navigationBarDividerColorWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.navigationBarDividerColorWirePointer,
        get: _getNavigationBarDividerColorWire,
        set: _setNavigationBarDividerColorWire,
      );

  static Object? _getNavigationBarDividerColorWire(
    ChromeSafariBrowserSettings root,
  ) => root.navigationBarDividerColorWire;

  static ChromeSafariBrowserSettings _setNavigationBarDividerColorWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(navigationBarDividerColorWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?>
  get secondaryToolbarColorWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.secondaryToolbarColorWirePointer,
        get: _getSecondaryToolbarColorWire,
        set: _setSecondaryToolbarColorWire,
      );

  static Object? _getSecondaryToolbarColorWire(
    ChromeSafariBrowserSettings root,
  ) => root.secondaryToolbarColorWire;

  static ChromeSafariBrowserSettings _setSecondaryToolbarColorWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(secondaryToolbarColorWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, bool?> get enableUrlBarHiding =>
      const ZorphyLens<ChromeSafariBrowserSettings, bool?>(
        path: ChromeSafariBrowserSettings.enableUrlBarHidingPointer,
        get: _getEnableUrlBarHiding,
        set: _setEnableUrlBarHiding,
      );

  static bool? _getEnableUrlBarHiding(ChromeSafariBrowserSettings root) =>
      root.enableUrlBarHiding;

  static ChromeSafariBrowserSettings _setEnableUrlBarHiding(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(enableUrlBarHiding: value);

  ZorphyLens<ChromeSafariBrowserSettings, bool?> get instantAppsEnabled =>
      const ZorphyLens<ChromeSafariBrowserSettings, bool?>(
        path: ChromeSafariBrowserSettings.instantAppsEnabledPointer,
        get: _getInstantAppsEnabled,
        set: _setInstantAppsEnabled,
      );

  static bool? _getInstantAppsEnabled(ChromeSafariBrowserSettings root) =>
      root.instantAppsEnabled;

  static ChromeSafariBrowserSettings _setInstantAppsEnabled(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(instantAppsEnabled: value);

  ZorphyLens<ChromeSafariBrowserSettings, String?> get packageName =>
      const ZorphyLens<ChromeSafariBrowserSettings, String?>(
        path: ChromeSafariBrowserSettings.packageNamePointer,
        get: _getPackageName,
        set: _setPackageName,
      );

  static String? _getPackageName(ChromeSafariBrowserSettings root) =>
      root.packageName;

  static ChromeSafariBrowserSettings _setPackageName(
    ChromeSafariBrowserSettings root,
    String? value,
  ) => root.copyWith(packageName: value);

  ZorphyLens<ChromeSafariBrowserSettings, bool?> get keepAliveEnabled =>
      const ZorphyLens<ChromeSafariBrowserSettings, bool?>(
        path: ChromeSafariBrowserSettings.keepAliveEnabledPointer,
        get: _getKeepAliveEnabled,
        set: _setKeepAliveEnabled,
      );

  static bool? _getKeepAliveEnabled(ChromeSafariBrowserSettings root) =>
      root.keepAliveEnabled;

  static ChromeSafariBrowserSettings _setKeepAliveEnabled(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(keepAliveEnabled: value);

  ZorphyLens<ChromeSafariBrowserSettings, bool?> get isSingleInstance =>
      const ZorphyLens<ChromeSafariBrowserSettings, bool?>(
        path: ChromeSafariBrowserSettings.isSingleInstancePointer,
        get: _getIsSingleInstance,
        set: _setIsSingleInstance,
      );

  static bool? _getIsSingleInstance(ChromeSafariBrowserSettings root) =>
      root.isSingleInstance;

  static ChromeSafariBrowserSettings _setIsSingleInstance(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(isSingleInstance: value);

  ZorphyLens<ChromeSafariBrowserSettings, bool?> get noHistory =>
      const ZorphyLens<ChromeSafariBrowserSettings, bool?>(
        path: ChromeSafariBrowserSettings.noHistoryPointer,
        get: _getNoHistory,
        set: _setNoHistory,
      );

  static bool? _getNoHistory(ChromeSafariBrowserSettings root) =>
      root.noHistory;

  static ChromeSafariBrowserSettings _setNoHistory(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(noHistory: value);

  ZorphyLens<ChromeSafariBrowserSettings, bool?> get isTrustedWebActivity =>
      const ZorphyLens<ChromeSafariBrowserSettings, bool?>(
        path: ChromeSafariBrowserSettings.isTrustedWebActivityPointer,
        get: _getIsTrustedWebActivity,
        set: _setIsTrustedWebActivity,
      );

  static bool? _getIsTrustedWebActivity(ChromeSafariBrowserSettings root) =>
      root.isTrustedWebActivity;

  static ChromeSafariBrowserSettings _setIsTrustedWebActivity(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(isTrustedWebActivity: value);

  ZorphyLens<ChromeSafariBrowserSettings, List<String>?>
  get additionalTrustedOrigins =>
      const ZorphyLens<ChromeSafariBrowserSettings, List<String>?>(
        path: ChromeSafariBrowserSettings.additionalTrustedOriginsPointer,
        get: _getAdditionalTrustedOrigins,
        set: _setAdditionalTrustedOrigins,
      );

  static List<String>? _getAdditionalTrustedOrigins(
    ChromeSafariBrowserSettings root,
  ) => root.additionalTrustedOrigins;

  static ChromeSafariBrowserSettings _setAdditionalTrustedOrigins(
    ChromeSafariBrowserSettings root,
    List<String>? value,
  ) => root.copyWith(additionalTrustedOrigins: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?> get displayModeWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.displayModeWirePointer,
        get: _getDisplayModeWire,
        set: _setDisplayModeWire,
      );

  static Object? _getDisplayModeWire(ChromeSafariBrowserSettings root) =>
      root.displayModeWire;

  static ChromeSafariBrowserSettings _setDisplayModeWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(displayModeWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?> get screenOrientationWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.screenOrientationWirePointer,
        get: _getScreenOrientationWire,
        set: _setScreenOrientationWire,
      );

  static Object? _getScreenOrientationWire(ChromeSafariBrowserSettings root) =>
      root.screenOrientationWire;

  static ChromeSafariBrowserSettings _setScreenOrientationWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(screenOrientationWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?> get startAnimationsWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.startAnimationsWirePointer,
        get: _getStartAnimationsWire,
        set: _setStartAnimationsWire,
      );

  static Object? _getStartAnimationsWire(ChromeSafariBrowserSettings root) =>
      root.startAnimationsWire;

  static ChromeSafariBrowserSettings _setStartAnimationsWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(startAnimationsWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?> get exitAnimationsWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.exitAnimationsWirePointer,
        get: _getExitAnimationsWire,
        set: _setExitAnimationsWire,
      );

  static Object? _getExitAnimationsWire(ChromeSafariBrowserSettings root) =>
      root.exitAnimationsWire;

  static ChromeSafariBrowserSettings _setExitAnimationsWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(exitAnimationsWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, bool?> get alwaysUseBrowserUI =>
      const ZorphyLens<ChromeSafariBrowserSettings, bool?>(
        path: ChromeSafariBrowserSettings.alwaysUseBrowserUIPointer,
        get: _getAlwaysUseBrowserUI,
        set: _setAlwaysUseBrowserUI,
      );

  static bool? _getAlwaysUseBrowserUI(ChromeSafariBrowserSettings root) =>
      root.alwaysUseBrowserUI;

  static ChromeSafariBrowserSettings _setAlwaysUseBrowserUI(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(alwaysUseBrowserUI: value);

  ZorphyLens<ChromeSafariBrowserSettings, bool?> get entersReaderIfAvailable =>
      const ZorphyLens<ChromeSafariBrowserSettings, bool?>(
        path: ChromeSafariBrowserSettings.entersReaderIfAvailablePointer,
        get: _getEntersReaderIfAvailable,
        set: _setEntersReaderIfAvailable,
      );

  static bool? _getEntersReaderIfAvailable(ChromeSafariBrowserSettings root) =>
      root.entersReaderIfAvailable;

  static ChromeSafariBrowserSettings _setEntersReaderIfAvailable(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(entersReaderIfAvailable: value);

  ZorphyLens<ChromeSafariBrowserSettings, bool?> get barCollapsingEnabled =>
      const ZorphyLens<ChromeSafariBrowserSettings, bool?>(
        path: ChromeSafariBrowserSettings.barCollapsingEnabledPointer,
        get: _getBarCollapsingEnabled,
        set: _setBarCollapsingEnabled,
      );

  static bool? _getBarCollapsingEnabled(ChromeSafariBrowserSettings root) =>
      root.barCollapsingEnabled;

  static ChromeSafariBrowserSettings _setBarCollapsingEnabled(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(barCollapsingEnabled: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?> get dismissButtonStyleWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.dismissButtonStyleWirePointer,
        get: _getDismissButtonStyleWire,
        set: _setDismissButtonStyleWire,
      );

  static Object? _getDismissButtonStyleWire(ChromeSafariBrowserSettings root) =>
      root.dismissButtonStyleWire;

  static ChromeSafariBrowserSettings _setDismissButtonStyleWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(dismissButtonStyleWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?>
  get preferredBarTintColorWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.preferredBarTintColorWirePointer,
        get: _getPreferredBarTintColorWire,
        set: _setPreferredBarTintColorWire,
      );

  static Object? _getPreferredBarTintColorWire(
    ChromeSafariBrowserSettings root,
  ) => root.preferredBarTintColorWire;

  static ChromeSafariBrowserSettings _setPreferredBarTintColorWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(preferredBarTintColorWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?>
  get preferredControlTintColorWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.preferredControlTintColorWirePointer,
        get: _getPreferredControlTintColorWire,
        set: _setPreferredControlTintColorWire,
      );

  static Object? _getPreferredControlTintColorWire(
    ChromeSafariBrowserSettings root,
  ) => root.preferredControlTintColorWire;

  static ChromeSafariBrowserSettings _setPreferredControlTintColorWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(preferredControlTintColorWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?> get presentationStyleWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.presentationStyleWirePointer,
        get: _getPresentationStyleWire,
        set: _setPresentationStyleWire,
      );

  static Object? _getPresentationStyleWire(ChromeSafariBrowserSettings root) =>
      root.presentationStyleWire;

  static ChromeSafariBrowserSettings _setPresentationStyleWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(presentationStyleWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?> get transitionStyleWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.transitionStyleWirePointer,
        get: _getTransitionStyleWire,
        set: _setTransitionStyleWire,
      );

  static Object? _getTransitionStyleWire(ChromeSafariBrowserSettings root) =>
      root.transitionStyleWire;

  static ChromeSafariBrowserSettings _setTransitionStyleWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(transitionStyleWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?> get activityButtonWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.activityButtonWirePointer,
        get: _getActivityButtonWire,
        set: _setActivityButtonWire,
      );

  static Object? _getActivityButtonWire(ChromeSafariBrowserSettings root) =>
      root.activityButtonWire;

  static ChromeSafariBrowserSettings _setActivityButtonWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(activityButtonWire: value);

  ZorphyLens<ChromeSafariBrowserSettings, Object?> get eventAttributionWire =>
      const ZorphyLens<ChromeSafariBrowserSettings, Object?>(
        path: ChromeSafariBrowserSettings.eventAttributionWirePointer,
        get: _getEventAttributionWire,
        set: _setEventAttributionWire,
      );

  static Object? _getEventAttributionWire(ChromeSafariBrowserSettings root) =>
      root.eventAttributionWire;

  static ChromeSafariBrowserSettings _setEventAttributionWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(eventAttributionWire: value);
}

/// Typed field descriptors over [ChromeSafariBrowserSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `ChromeSafariBrowserSettingsFields.all`.
abstract final class ChromeSafariBrowserSettingsFields {
  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  shareStateWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'shareStateWire',
    jsonKey: 'shareState',
    pointer: ChromeSafariBrowserSettings.shareStateWirePointer,
    wireName: 'shareState',
    get: _getShareStateWire,
    set: _setShareStateWire,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, bool?> showTitle =
      ZorphyField<ChromeSafariBrowserSettings, bool?>(
        name: 'showTitle',
        jsonKey: 'showTitle',
        pointer: ChromeSafariBrowserSettings.showTitlePointer,
        get: _getShowTitle,
        set: _setShowTitle,
      );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  toolbarBackgroundColorWire =
      ZorphyField<ChromeSafariBrowserSettings, Object?>(
        name: 'toolbarBackgroundColorWire',
        jsonKey: 'toolbarBackgroundColor',
        pointer: ChromeSafariBrowserSettings.toolbarBackgroundColorWirePointer,
        wireName: 'toolbarBackgroundColor',
        get: _getToolbarBackgroundColorWire,
        set: _setToolbarBackgroundColorWire,
      );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  navigationBarColorWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'navigationBarColorWire',
    jsonKey: 'navigationBarColor',
    pointer: ChromeSafariBrowserSettings.navigationBarColorWirePointer,
    wireName: 'navigationBarColor',
    get: _getNavigationBarColorWire,
    set: _setNavigationBarColorWire,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  navigationBarDividerColorWire =
      ZorphyField<ChromeSafariBrowserSettings, Object?>(
        name: 'navigationBarDividerColorWire',
        jsonKey: 'navigationBarDividerColor',
        pointer:
            ChromeSafariBrowserSettings.navigationBarDividerColorWirePointer,
        wireName: 'navigationBarDividerColor',
        get: _getNavigationBarDividerColorWire,
        set: _setNavigationBarDividerColorWire,
      );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  secondaryToolbarColorWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'secondaryToolbarColorWire',
    jsonKey: 'secondaryToolbarColor',
    pointer: ChromeSafariBrowserSettings.secondaryToolbarColorWirePointer,
    wireName: 'secondaryToolbarColor',
    get: _getSecondaryToolbarColorWire,
    set: _setSecondaryToolbarColorWire,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, bool?>
  enableUrlBarHiding = ZorphyField<ChromeSafariBrowserSettings, bool?>(
    name: 'enableUrlBarHiding',
    jsonKey: 'enableUrlBarHiding',
    pointer: ChromeSafariBrowserSettings.enableUrlBarHidingPointer,
    get: _getEnableUrlBarHiding,
    set: _setEnableUrlBarHiding,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, bool?>
  instantAppsEnabled = ZorphyField<ChromeSafariBrowserSettings, bool?>(
    name: 'instantAppsEnabled',
    jsonKey: 'instantAppsEnabled',
    pointer: ChromeSafariBrowserSettings.instantAppsEnabledPointer,
    get: _getInstantAppsEnabled,
    set: _setInstantAppsEnabled,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, String?> packageName =
      ZorphyField<ChromeSafariBrowserSettings, String?>(
        name: 'packageName',
        jsonKey: 'packageName',
        pointer: ChromeSafariBrowserSettings.packageNamePointer,
        get: _getPackageName,
        set: _setPackageName,
      );

  static const ZorphyField<ChromeSafariBrowserSettings, bool?>
  keepAliveEnabled = ZorphyField<ChromeSafariBrowserSettings, bool?>(
    name: 'keepAliveEnabled',
    jsonKey: 'keepAliveEnabled',
    pointer: ChromeSafariBrowserSettings.keepAliveEnabledPointer,
    get: _getKeepAliveEnabled,
    set: _setKeepAliveEnabled,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, bool?>
  isSingleInstance = ZorphyField<ChromeSafariBrowserSettings, bool?>(
    name: 'isSingleInstance',
    jsonKey: 'isSingleInstance',
    pointer: ChromeSafariBrowserSettings.isSingleInstancePointer,
    get: _getIsSingleInstance,
    set: _setIsSingleInstance,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, bool?> noHistory =
      ZorphyField<ChromeSafariBrowserSettings, bool?>(
        name: 'noHistory',
        jsonKey: 'noHistory',
        pointer: ChromeSafariBrowserSettings.noHistoryPointer,
        get: _getNoHistory,
        set: _setNoHistory,
      );

  static const ZorphyField<ChromeSafariBrowserSettings, bool?>
  isTrustedWebActivity = ZorphyField<ChromeSafariBrowserSettings, bool?>(
    name: 'isTrustedWebActivity',
    jsonKey: 'isTrustedWebActivity',
    pointer: ChromeSafariBrowserSettings.isTrustedWebActivityPointer,
    get: _getIsTrustedWebActivity,
    set: _setIsTrustedWebActivity,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, List<String>?>
  additionalTrustedOrigins =
      ZorphyField<ChromeSafariBrowserSettings, List<String>?>(
        name: 'additionalTrustedOrigins',
        jsonKey: 'additionalTrustedOrigins',
        pointer: ChromeSafariBrowserSettings.additionalTrustedOriginsPointer,
        get: _getAdditionalTrustedOrigins,
        set: _setAdditionalTrustedOrigins,
      );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  displayModeWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'displayModeWire',
    jsonKey: 'displayMode',
    pointer: ChromeSafariBrowserSettings.displayModeWirePointer,
    wireName: 'displayMode',
    get: _getDisplayModeWire,
    set: _setDisplayModeWire,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  screenOrientationWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'screenOrientationWire',
    jsonKey: 'screenOrientation',
    pointer: ChromeSafariBrowserSettings.screenOrientationWirePointer,
    wireName: 'screenOrientation',
    get: _getScreenOrientationWire,
    set: _setScreenOrientationWire,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  startAnimationsWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'startAnimationsWire',
    jsonKey: 'startAnimations',
    pointer: ChromeSafariBrowserSettings.startAnimationsWirePointer,
    wireName: 'startAnimations',
    get: _getStartAnimationsWire,
    set: _setStartAnimationsWire,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  exitAnimationsWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'exitAnimationsWire',
    jsonKey: 'exitAnimations',
    pointer: ChromeSafariBrowserSettings.exitAnimationsWirePointer,
    wireName: 'exitAnimations',
    get: _getExitAnimationsWire,
    set: _setExitAnimationsWire,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, bool?>
  alwaysUseBrowserUI = ZorphyField<ChromeSafariBrowserSettings, bool?>(
    name: 'alwaysUseBrowserUI',
    jsonKey: 'alwaysUseBrowserUI',
    pointer: ChromeSafariBrowserSettings.alwaysUseBrowserUIPointer,
    get: _getAlwaysUseBrowserUI,
    set: _setAlwaysUseBrowserUI,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, bool?>
  entersReaderIfAvailable = ZorphyField<ChromeSafariBrowserSettings, bool?>(
    name: 'entersReaderIfAvailable',
    jsonKey: 'entersReaderIfAvailable',
    pointer: ChromeSafariBrowserSettings.entersReaderIfAvailablePointer,
    get: _getEntersReaderIfAvailable,
    set: _setEntersReaderIfAvailable,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, bool?>
  barCollapsingEnabled = ZorphyField<ChromeSafariBrowserSettings, bool?>(
    name: 'barCollapsingEnabled',
    jsonKey: 'barCollapsingEnabled',
    pointer: ChromeSafariBrowserSettings.barCollapsingEnabledPointer,
    get: _getBarCollapsingEnabled,
    set: _setBarCollapsingEnabled,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  dismissButtonStyleWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'dismissButtonStyleWire',
    jsonKey: 'dismissButtonStyle',
    pointer: ChromeSafariBrowserSettings.dismissButtonStyleWirePointer,
    wireName: 'dismissButtonStyle',
    get: _getDismissButtonStyleWire,
    set: _setDismissButtonStyleWire,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  preferredBarTintColorWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'preferredBarTintColorWire',
    jsonKey: 'preferredBarTintColor',
    pointer: ChromeSafariBrowserSettings.preferredBarTintColorWirePointer,
    wireName: 'preferredBarTintColor',
    get: _getPreferredBarTintColorWire,
    set: _setPreferredBarTintColorWire,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  preferredControlTintColorWire =
      ZorphyField<ChromeSafariBrowserSettings, Object?>(
        name: 'preferredControlTintColorWire',
        jsonKey: 'preferredControlTintColor',
        pointer:
            ChromeSafariBrowserSettings.preferredControlTintColorWirePointer,
        wireName: 'preferredControlTintColor',
        get: _getPreferredControlTintColorWire,
        set: _setPreferredControlTintColorWire,
      );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  presentationStyleWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'presentationStyleWire',
    jsonKey: 'presentationStyle',
    pointer: ChromeSafariBrowserSettings.presentationStyleWirePointer,
    wireName: 'presentationStyle',
    get: _getPresentationStyleWire,
    set: _setPresentationStyleWire,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  transitionStyleWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'transitionStyleWire',
    jsonKey: 'transitionStyle',
    pointer: ChromeSafariBrowserSettings.transitionStyleWirePointer,
    wireName: 'transitionStyle',
    get: _getTransitionStyleWire,
    set: _setTransitionStyleWire,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  activityButtonWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'activityButtonWire',
    jsonKey: 'activityButton',
    pointer: ChromeSafariBrowserSettings.activityButtonWirePointer,
    wireName: 'activityButton',
    get: _getActivityButtonWire,
    set: _setActivityButtonWire,
  );

  static const ZorphyField<ChromeSafariBrowserSettings, Object?>
  eventAttributionWire = ZorphyField<ChromeSafariBrowserSettings, Object?>(
    name: 'eventAttributionWire',
    jsonKey: 'eventAttribution',
    pointer: ChromeSafariBrowserSettings.eventAttributionWirePointer,
    wireName: 'eventAttribution',
    get: _getEventAttributionWire,
    set: _setEventAttributionWire,
  );

  static final List<ZorphyField<ChromeSafariBrowserSettings, Object?>> all =
      List.unmodifiable([
        shareStateWire.asObject,
        showTitle.asObject,
        toolbarBackgroundColorWire.asObject,
        navigationBarColorWire.asObject,
        navigationBarDividerColorWire.asObject,
        secondaryToolbarColorWire.asObject,
        enableUrlBarHiding.asObject,
        instantAppsEnabled.asObject,
        packageName.asObject,
        keepAliveEnabled.asObject,
        isSingleInstance.asObject,
        noHistory.asObject,
        isTrustedWebActivity.asObject,
        additionalTrustedOrigins.asObject,
        displayModeWire.asObject,
        screenOrientationWire.asObject,
        startAnimationsWire.asObject,
        exitAnimationsWire.asObject,
        alwaysUseBrowserUI.asObject,
        entersReaderIfAvailable.asObject,
        barCollapsingEnabled.asObject,
        dismissButtonStyleWire.asObject,
        preferredBarTintColorWire.asObject,
        preferredControlTintColorWire.asObject,
        presentationStyleWire.asObject,
        transitionStyleWire.asObject,
        activityButtonWire.asObject,
        eventAttributionWire.asObject,
      ]);

  static Object? _getShareStateWire(ChromeSafariBrowserSettings root) =>
      root.shareStateWire;

  static ChromeSafariBrowserSettings _setShareStateWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(shareStateWire: value);

  static bool? _getShowTitle(ChromeSafariBrowserSettings root) =>
      root.showTitle;

  static ChromeSafariBrowserSettings _setShowTitle(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(showTitle: value);

  static Object? _getToolbarBackgroundColorWire(
    ChromeSafariBrowserSettings root,
  ) => root.toolbarBackgroundColorWire;

  static ChromeSafariBrowserSettings _setToolbarBackgroundColorWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(toolbarBackgroundColorWire: value);

  static Object? _getNavigationBarColorWire(ChromeSafariBrowserSettings root) =>
      root.navigationBarColorWire;

  static ChromeSafariBrowserSettings _setNavigationBarColorWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(navigationBarColorWire: value);

  static Object? _getNavigationBarDividerColorWire(
    ChromeSafariBrowserSettings root,
  ) => root.navigationBarDividerColorWire;

  static ChromeSafariBrowserSettings _setNavigationBarDividerColorWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(navigationBarDividerColorWire: value);

  static Object? _getSecondaryToolbarColorWire(
    ChromeSafariBrowserSettings root,
  ) => root.secondaryToolbarColorWire;

  static ChromeSafariBrowserSettings _setSecondaryToolbarColorWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(secondaryToolbarColorWire: value);

  static bool? _getEnableUrlBarHiding(ChromeSafariBrowserSettings root) =>
      root.enableUrlBarHiding;

  static ChromeSafariBrowserSettings _setEnableUrlBarHiding(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(enableUrlBarHiding: value);

  static bool? _getInstantAppsEnabled(ChromeSafariBrowserSettings root) =>
      root.instantAppsEnabled;

  static ChromeSafariBrowserSettings _setInstantAppsEnabled(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(instantAppsEnabled: value);

  static String? _getPackageName(ChromeSafariBrowserSettings root) =>
      root.packageName;

  static ChromeSafariBrowserSettings _setPackageName(
    ChromeSafariBrowserSettings root,
    String? value,
  ) => root.copyWith(packageName: value);

  static bool? _getKeepAliveEnabled(ChromeSafariBrowserSettings root) =>
      root.keepAliveEnabled;

  static ChromeSafariBrowserSettings _setKeepAliveEnabled(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(keepAliveEnabled: value);

  static bool? _getIsSingleInstance(ChromeSafariBrowserSettings root) =>
      root.isSingleInstance;

  static ChromeSafariBrowserSettings _setIsSingleInstance(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(isSingleInstance: value);

  static bool? _getNoHistory(ChromeSafariBrowserSettings root) =>
      root.noHistory;

  static ChromeSafariBrowserSettings _setNoHistory(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(noHistory: value);

  static bool? _getIsTrustedWebActivity(ChromeSafariBrowserSettings root) =>
      root.isTrustedWebActivity;

  static ChromeSafariBrowserSettings _setIsTrustedWebActivity(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(isTrustedWebActivity: value);

  static List<String>? _getAdditionalTrustedOrigins(
    ChromeSafariBrowserSettings root,
  ) => root.additionalTrustedOrigins;

  static ChromeSafariBrowserSettings _setAdditionalTrustedOrigins(
    ChromeSafariBrowserSettings root,
    List<String>? value,
  ) => root.copyWith(additionalTrustedOrigins: value);

  static Object? _getDisplayModeWire(ChromeSafariBrowserSettings root) =>
      root.displayModeWire;

  static ChromeSafariBrowserSettings _setDisplayModeWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(displayModeWire: value);

  static Object? _getScreenOrientationWire(ChromeSafariBrowserSettings root) =>
      root.screenOrientationWire;

  static ChromeSafariBrowserSettings _setScreenOrientationWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(screenOrientationWire: value);

  static Object? _getStartAnimationsWire(ChromeSafariBrowserSettings root) =>
      root.startAnimationsWire;

  static ChromeSafariBrowserSettings _setStartAnimationsWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(startAnimationsWire: value);

  static Object? _getExitAnimationsWire(ChromeSafariBrowserSettings root) =>
      root.exitAnimationsWire;

  static ChromeSafariBrowserSettings _setExitAnimationsWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(exitAnimationsWire: value);

  static bool? _getAlwaysUseBrowserUI(ChromeSafariBrowserSettings root) =>
      root.alwaysUseBrowserUI;

  static ChromeSafariBrowserSettings _setAlwaysUseBrowserUI(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(alwaysUseBrowserUI: value);

  static bool? _getEntersReaderIfAvailable(ChromeSafariBrowserSettings root) =>
      root.entersReaderIfAvailable;

  static ChromeSafariBrowserSettings _setEntersReaderIfAvailable(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(entersReaderIfAvailable: value);

  static bool? _getBarCollapsingEnabled(ChromeSafariBrowserSettings root) =>
      root.barCollapsingEnabled;

  static ChromeSafariBrowserSettings _setBarCollapsingEnabled(
    ChromeSafariBrowserSettings root,
    bool? value,
  ) => root.copyWith(barCollapsingEnabled: value);

  static Object? _getDismissButtonStyleWire(ChromeSafariBrowserSettings root) =>
      root.dismissButtonStyleWire;

  static ChromeSafariBrowserSettings _setDismissButtonStyleWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(dismissButtonStyleWire: value);

  static Object? _getPreferredBarTintColorWire(
    ChromeSafariBrowserSettings root,
  ) => root.preferredBarTintColorWire;

  static ChromeSafariBrowserSettings _setPreferredBarTintColorWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(preferredBarTintColorWire: value);

  static Object? _getPreferredControlTintColorWire(
    ChromeSafariBrowserSettings root,
  ) => root.preferredControlTintColorWire;

  static ChromeSafariBrowserSettings _setPreferredControlTintColorWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(preferredControlTintColorWire: value);

  static Object? _getPresentationStyleWire(ChromeSafariBrowserSettings root) =>
      root.presentationStyleWire;

  static ChromeSafariBrowserSettings _setPresentationStyleWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(presentationStyleWire: value);

  static Object? _getTransitionStyleWire(ChromeSafariBrowserSettings root) =>
      root.transitionStyleWire;

  static ChromeSafariBrowserSettings _setTransitionStyleWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(transitionStyleWire: value);

  static Object? _getActivityButtonWire(ChromeSafariBrowserSettings root) =>
      root.activityButtonWire;

  static ChromeSafariBrowserSettings _setActivityButtonWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(activityButtonWire: value);

  static Object? _getEventAttributionWire(ChromeSafariBrowserSettings root) =>
      root.eventAttributionWire;

  static ChromeSafariBrowserSettings _setEventAttributionWire(
    ChromeSafariBrowserSettings root,
    Object? value,
  ) => root.copyWith(eventAttributionWire: value);
}
