// dart format width=80
part of 'in_app_webview_settings.dart';

// ignore_for_file: UNNECESSARY_CAST
// ignore_for_file: type=lint
final class _ZorphyCopyWithSentinel {
  const _ZorphyCopyWithSentinel();
}

const Object _sentinel = _ZorphyCopyWithSentinel();
bool _zorphyCopyWithIdentical(Object? a, Object? b) {
  return identical(a, b);
}

final class InAppWebViewSettings
    implements
        ZorphyValueBase,
        ZorphyBoundedWireEncodable,
        _$InAppWebViewSettingsRich {
  InAppWebViewSettings.fromTrusted({
    this.useShouldOverrideUrlLoading,
    this.useOnLoadResource,
    this.useOnDownloadStart,
    this.userAgent = "",
    this.applicationNameForUserAgent = "",
    this.javaScriptEnabled = true,
    this.javaScriptCanOpenWindowsAutomatically = false,
    this.mediaPlaybackRequiresUserGesture = true,
    this.minimumFontSize,
    this.verticalScrollBarEnabled = true,
    this.horizontalScrollBarEnabled = true,
    List<String>? resourceCustomSchemes = const [],
    List<ContentBlocker>? contentBlockers,
    this.preferredContentModeWire,
    this.useShouldInterceptAjaxRequest,
    this.interceptOnlyAsyncAjaxRequests = true,
    this.useShouldInterceptFetchRequest,
    this.incognito = false,
    this.persistentStoreIdentifier,
    this.cacheEnabled = true,
    this.transparentBackground = false,
    this.disableVerticalScroll = false,
    this.disableHorizontalScroll = false,
    this.disableContextMenu = false,
    this.stylusHandwritingEnabled,
    this.supportZoom = true,
    this.allowFileAccessFromFileURLs = false,
    this.allowUniversalAccessFromFileURLs = false,
    this.builtInZoomControls = true,
    this.displayZoomControls = false,
    this.databaseEnabled = true,
    this.domStorageEnabled = true,
    this.useWideViewPort = true,
    this.safeBrowsingEnabled = true,
    this.mixedContentModeWire,
    this.allowContentAccess = true,
    this.allowFileAccess = true,
    this.blockNetworkImage = false,
    this.blockNetworkLoads = false,
    this.cacheModeWire,
    this.cursiveFontFamily = "cursive",
    this.defaultFixedFontSize = 16,
    this.defaultFontSize = 16,
    this.defaultTextEncodingName = "UTF-8",
    this.disabledActionModeMenuItemsWire,
    this.fantasyFontFamily = "fantasy",
    this.fixedFontFamily = "monospace",
    this.forceDarkWire,
    this.forceDarkStrategyWire,
    this.geolocationEnabled = true,
    this.layoutAlgorithm,
    this.loadWithOverviewMode = true,
    this.loadsImagesAutomatically = true,
    this.minimumLogicalFontSize = 8,
    this.needInitialFocus = true,
    this.offscreenPreRaster = false,
    this.sansSerifFontFamily = "sans-serif",
    this.serifFontFamily = "sans-serif",
    this.standardFontFamily = "sans-serif",
    this.saveFormData = true,
    this.thirdPartyCookiesEnabled = true,
    this.hardwareAcceleration = true,
    this.initialScale = 0,
    this.supportMultipleWindows = false,
    this.regexToCancelSubFramesLoading,
    this.regexToCancelOverrideUrlLoading,
    this.useHybridComposition = true,
    this.useShouldInterceptRequest,
    this.useOnRenderProcessGone,
    this.overScrollModeWire,
    this.networkAvailable,
    this.scrollBarStyleWire,
    this.verticalScrollbarPositionWire,
    this.scrollBarDefaultDelayBeforeFade,
    this.scrollbarFadingEnabled = true,
    this.scrollBarFadeDuration,
    this.rendererPriorityPolicy,
    this.disableDefaultErrorPage = false,
    this.verticalScrollbarThumbColorWire,
    this.verticalScrollbarTrackColorWire,
    this.horizontalScrollbarThumbColorWire,
    this.horizontalScrollbarTrackColorWire,
    this.algorithmicDarkeningAllowed = false,
    this.paymentRequestEnabled,
    this.webAuthenticationSupportWire,
    this.enterpriseAuthenticationAppLinkPolicyEnabled = true,
    this.defaultVideoPosterWire,
    Set<String>? requestedWithHeaderOriginAllowList,
    this.disallowOverScroll = false,
    this.enableViewportScale = false,
    this.suppressesIncrementalRendering = false,
    this.allowsAirPlayForMediaPlayback = true,
    this.allowsBackForwardNavigationGestures = true,
    this.allowsLinkPreview = true,
    this.ignoresViewportScaleLimits = false,
    this.allowsInlineMediaPlayback = false,
    this.allowsPictureInPictureMediaPlayback = true,
    this.isFraudulentWebsiteWarningEnabled = true,
    this.selectionGranularity = SelectionGranularity.DYNAMIC,
    List<DataDetectorTypes>? dataDetectorTypes,
    this.sharedCookiesEnabled = false,
    this.automaticallyAdjustsScrollIndicatorInsets = false,
    this.accessibilityIgnoresInvertColors = false,
    this.decelerationRate = ScrollViewDecelerationRate.NORMAL,
    this.alwaysBounceVertical = false,
    this.alwaysBounceHorizontal = false,
    this.bouncesHorizontally,
    this.bouncesVertically,
    this.scrollsToTop = true,
    this.isPagingEnabled = false,
    this.maximumZoomScale = 1.0,
    this.minimumZoomScale = 1.0,
    this.contentInsetAdjustmentBehavior =
        ScrollViewContentInsetAdjustmentBehavior.NEVER,
    this.isDirectionalLockEnabled = false,
    this.mediaType,
    this.pageZoom = 1.0,
    this.limitsNavigationsToAppBoundDomains = false,
    this.useOnNavigationResponse,
    this.applePayAPIEnabled = false,
    this.allowingReadAccessToWire,
    this.disableLongPressContextMenuOnLinks = false,
    this.disableInputAccessoryView = false,
    this.underPageBackgroundColorWire,
    this.isTextInteractionEnabled = true,
    this.isSiteSpecificQuirksModeEnabled = true,
    this.upgradeKnownHostsToHTTPS = true,
    this.isElementFullscreenEnabled = true,
    this.isFindInteractionEnabled = false,
    this.minimumViewportInsetWire,
    this.maximumViewportInsetWire,
    this.isInspectable = false,
    this.shouldPrintBackgrounds = false,
    this.allowBackgroundAudioPlaying = false,
    this.webViewAssetLoader,
    this.iframeAllow,
    this.iframeAllowFullscreen,
    this.iframeSandboxWire,
    this.iframeReferrerPolicy,
    this.iframeName,
    this.iframeCsp,
    this.dismissDialogues = false,
    this.consoleLogEnabled = true,
    this.passkeyBridgeEnabled = true,
    this.insetsForWebContentToIgnoreWire,
    this.useNetworkCapture,
    this.networkCaptureMaxBodySize = 50000,
    this.networkCaptureBodies = true,
    this.networkCaptureBinaryBodies = false,
    List<String>? networkCaptureUrlPatterns = const [],
    this.networkCaptureUrlPatternTypeWire,
    this.networkCaptureResourceTypesWire,
    List<String>? networkCaptureMimeTypes = const [],
    this.networkCapture,
  }) : resourceCustomSchemes = resourceCustomSchemes == null
           ? null
           : List<String>.unmodifiable(resourceCustomSchemes),
       contentBlockers = contentBlockers == null
           ? null
           : List<ContentBlocker>.unmodifiable(contentBlockers),
       requestedWithHeaderOriginAllowList =
           requestedWithHeaderOriginAllowList == null
           ? null
           : Set<String>.unmodifiable(requestedWithHeaderOriginAllowList),
       dataDetectorTypes = dataDetectorTypes == null
           ? null
           : List<DataDetectorTypes>.unmodifiable(dataDetectorTypes),
       networkCaptureUrlPatterns = networkCaptureUrlPatterns == null
           ? null
           : List<String>.unmodifiable(networkCaptureUrlPatterns),
       networkCaptureMimeTypes = networkCaptureMimeTypes == null
           ? null
           : List<String>.unmodifiable(networkCaptureMimeTypes);

  final bool? useShouldOverrideUrlLoading;

  final bool? useOnLoadResource;

  final bool? useOnDownloadStart;

  final String? userAgent;

  final String? applicationNameForUserAgent;

  final bool? javaScriptEnabled;

  final bool? javaScriptCanOpenWindowsAutomatically;

  final bool? mediaPlaybackRequiresUserGesture;

  final int? minimumFontSize;

  final bool? verticalScrollBarEnabled;

  final bool? horizontalScrollBarEnabled;

  final List<String>? resourceCustomSchemes;

  final List<ContentBlocker>? contentBlockers;

  final Object? preferredContentModeWire;

  final bool? useShouldInterceptAjaxRequest;

  final bool? interceptOnlyAsyncAjaxRequests;

  final bool? useShouldInterceptFetchRequest;

  final bool? incognito;

  final String? persistentStoreIdentifier;

  final bool? cacheEnabled;

  final bool? transparentBackground;

  final bool? disableVerticalScroll;

  final bool? disableHorizontalScroll;

  final bool? disableContextMenu;

  final bool? stylusHandwritingEnabled;

  final bool? supportZoom;

  final bool? allowFileAccessFromFileURLs;

  final bool? allowUniversalAccessFromFileURLs;

  final bool? builtInZoomControls;

  final bool? displayZoomControls;

  final bool? databaseEnabled;

  final bool? domStorageEnabled;

  final bool? useWideViewPort;

  final bool? safeBrowsingEnabled;

  final Object? mixedContentModeWire;

  final bool? allowContentAccess;

  final bool? allowFileAccess;

  final bool? blockNetworkImage;

  final bool? blockNetworkLoads;

  final Object? cacheModeWire;

  final String? cursiveFontFamily;

  final int? defaultFixedFontSize;

  final int? defaultFontSize;

  final String? defaultTextEncodingName;

  final Object? disabledActionModeMenuItemsWire;

  final String? fantasyFontFamily;

  final String? fixedFontFamily;

  final Object? forceDarkWire;

  final Object? forceDarkStrategyWire;

  final bool? geolocationEnabled;

  final LayoutAlgorithm? layoutAlgorithm;

  final bool? loadWithOverviewMode;

  final bool? loadsImagesAutomatically;

  final int? minimumLogicalFontSize;

  final bool? needInitialFocus;

  final bool? offscreenPreRaster;

  final String? sansSerifFontFamily;

  final String? serifFontFamily;

  final String? standardFontFamily;

  final bool? saveFormData;

  final bool? thirdPartyCookiesEnabled;

  final bool? hardwareAcceleration;

  final int? initialScale;

  final bool? supportMultipleWindows;

  final String? regexToCancelSubFramesLoading;

  final String? regexToCancelOverrideUrlLoading;

  final bool? useHybridComposition;

  final bool? useShouldInterceptRequest;

  final bool? useOnRenderProcessGone;

  final Object? overScrollModeWire;

  final bool? networkAvailable;

  final Object? scrollBarStyleWire;

  final Object? verticalScrollbarPositionWire;

  final int? scrollBarDefaultDelayBeforeFade;

  final bool? scrollbarFadingEnabled;

  final int? scrollBarFadeDuration;

  final RendererPriorityPolicy? rendererPriorityPolicy;

  final bool? disableDefaultErrorPage;

  final Object? verticalScrollbarThumbColorWire;

  final Object? verticalScrollbarTrackColorWire;

  final Object? horizontalScrollbarThumbColorWire;

  final Object? horizontalScrollbarTrackColorWire;

  final bool? algorithmicDarkeningAllowed;

  final bool? paymentRequestEnabled;

  final Object? webAuthenticationSupportWire;

  final bool? enterpriseAuthenticationAppLinkPolicyEnabled;

  final Object? defaultVideoPosterWire;

  final Set<String>? requestedWithHeaderOriginAllowList;

  final bool? disallowOverScroll;

  final bool? enableViewportScale;

  final bool? suppressesIncrementalRendering;

  final bool? allowsAirPlayForMediaPlayback;

  final bool? allowsBackForwardNavigationGestures;

  final bool? allowsLinkPreview;

  final bool? ignoresViewportScaleLimits;

  final bool? allowsInlineMediaPlayback;

  final bool? allowsPictureInPictureMediaPlayback;

  final bool? isFraudulentWebsiteWarningEnabled;

  final SelectionGranularity? selectionGranularity;

  final List<DataDetectorTypes>? dataDetectorTypes;

  final bool? sharedCookiesEnabled;

  final bool? automaticallyAdjustsScrollIndicatorInsets;

  final bool? accessibilityIgnoresInvertColors;

  final ScrollViewDecelerationRate? decelerationRate;

  final bool? alwaysBounceVertical;

  final bool? alwaysBounceHorizontal;

  final bool? bouncesHorizontally;

  final bool? bouncesVertically;

  final bool? scrollsToTop;

  final bool? isPagingEnabled;

  final double? maximumZoomScale;

  final double? minimumZoomScale;

  final ScrollViewContentInsetAdjustmentBehavior?
  contentInsetAdjustmentBehavior;

  final bool? isDirectionalLockEnabled;

  final String? mediaType;

  final double? pageZoom;

  final bool? limitsNavigationsToAppBoundDomains;

  final bool? useOnNavigationResponse;

  final bool? applePayAPIEnabled;

  final Object? allowingReadAccessToWire;

  final bool? disableLongPressContextMenuOnLinks;

  final bool? disableInputAccessoryView;

  final Object? underPageBackgroundColorWire;

  final bool? isTextInteractionEnabled;

  final bool? isSiteSpecificQuirksModeEnabled;

  final bool? upgradeKnownHostsToHTTPS;

  final bool? isElementFullscreenEnabled;

  final bool? isFindInteractionEnabled;

  final Object? minimumViewportInsetWire;

  final Object? maximumViewportInsetWire;

  final bool? isInspectable;

  final bool? shouldPrintBackgrounds;

  final bool? allowBackgroundAudioPlaying;

  final WebViewAssetLoader? webViewAssetLoader;

  final String? iframeAllow;

  final bool? iframeAllowFullscreen;

  final Object? iframeSandboxWire;

  final ReferrerPolicy? iframeReferrerPolicy;

  final String? iframeName;

  final String? iframeCsp;

  final bool? dismissDialogues;

  final bool? consoleLogEnabled;

  final bool? passkeyBridgeEnabled;

  final Object? insetsForWebContentToIgnoreWire;

  final bool? useNetworkCapture;

  final int? networkCaptureMaxBodySize;

  final bool? networkCaptureBodies;

  final bool? networkCaptureBinaryBodies;

  final List<String>? networkCaptureUrlPatterns;

  final Object? networkCaptureUrlPatternTypeWire;

  final Object? networkCaptureResourceTypesWire;

  final List<String>? networkCaptureMimeTypes;

  final NetworkCaptureController? networkCapture;

  static const InAppWebViewSettingsLenses lenses = InAppWebViewSettingsLenses();

  static const String useShouldOverrideUrlLoadingPointer =
      '/useShouldOverrideUrlLoading';

  static const String useOnLoadResourcePointer = '/useOnLoadResource';

  static const String useOnDownloadStartPointer = '/useOnDownloadStart';

  static const String userAgentPointer = '/userAgent';

  static const String applicationNameForUserAgentPointer =
      '/applicationNameForUserAgent';

  static const String javaScriptEnabledPointer = '/javaScriptEnabled';

  static const String javaScriptCanOpenWindowsAutomaticallyPointer =
      '/javaScriptCanOpenWindowsAutomatically';

  static const String mediaPlaybackRequiresUserGesturePointer =
      '/mediaPlaybackRequiresUserGesture';

  static const String minimumFontSizePointer = '/minimumFontSize';

  static const String verticalScrollBarEnabledPointer =
      '/verticalScrollBarEnabled';

  static const String horizontalScrollBarEnabledPointer =
      '/horizontalScrollBarEnabled';

  static const String resourceCustomSchemesPointer = '/resourceCustomSchemes';

  static const String contentBlockersPointer = '/contentBlockers';

  static const String preferredContentModeWirePointer = '/preferredContentMode';

  static const String useShouldInterceptAjaxRequestPointer =
      '/useShouldInterceptAjaxRequest';

  static const String interceptOnlyAsyncAjaxRequestsPointer =
      '/interceptOnlyAsyncAjaxRequests';

  static const String useShouldInterceptFetchRequestPointer =
      '/useShouldInterceptFetchRequest';

  static const String incognitoPointer = '/incognito';

  static const String persistentStoreIdentifierPointer =
      '/persistentStoreIdentifier';

  static const String cacheEnabledPointer = '/cacheEnabled';

  static const String transparentBackgroundPointer = '/transparentBackground';

  static const String disableVerticalScrollPointer = '/disableVerticalScroll';

  static const String disableHorizontalScrollPointer =
      '/disableHorizontalScroll';

  static const String disableContextMenuPointer = '/disableContextMenu';

  static const String stylusHandwritingEnabledPointer =
      '/stylusHandwritingEnabled';

  static const String supportZoomPointer = '/supportZoom';

  static const String allowFileAccessFromFileURLsPointer =
      '/allowFileAccessFromFileURLs';

  static const String allowUniversalAccessFromFileURLsPointer =
      '/allowUniversalAccessFromFileURLs';

  static const String builtInZoomControlsPointer = '/builtInZoomControls';

  static const String displayZoomControlsPointer = '/displayZoomControls';

  static const String databaseEnabledPointer = '/databaseEnabled';

  static const String domStorageEnabledPointer = '/domStorageEnabled';

  static const String useWideViewPortPointer = '/useWideViewPort';

  static const String safeBrowsingEnabledPointer = '/safeBrowsingEnabled';

  static const String mixedContentModeWirePointer = '/mixedContentMode';

  static const String allowContentAccessPointer = '/allowContentAccess';

  static const String allowFileAccessPointer = '/allowFileAccess';

  static const String blockNetworkImagePointer = '/blockNetworkImage';

  static const String blockNetworkLoadsPointer = '/blockNetworkLoads';

  static const String cacheModeWirePointer = '/cacheMode';

  static const String cursiveFontFamilyPointer = '/cursiveFontFamily';

  static const String defaultFixedFontSizePointer = '/defaultFixedFontSize';

  static const String defaultFontSizePointer = '/defaultFontSize';

  static const String defaultTextEncodingNamePointer =
      '/defaultTextEncodingName';

  static const String disabledActionModeMenuItemsWirePointer =
      '/disabledActionModeMenuItems';

  static const String fantasyFontFamilyPointer = '/fantasyFontFamily';

  static const String fixedFontFamilyPointer = '/fixedFontFamily';

  static const String forceDarkWirePointer = '/forceDark';

  static const String forceDarkStrategyWirePointer = '/forceDarkStrategy';

  static const String geolocationEnabledPointer = '/geolocationEnabled';

  static const String layoutAlgorithmPointer = '/layoutAlgorithm';

  static const String loadWithOverviewModePointer = '/loadWithOverviewMode';

  static const String loadsImagesAutomaticallyPointer =
      '/loadsImagesAutomatically';

  static const String minimumLogicalFontSizePointer = '/minimumLogicalFontSize';

  static const String needInitialFocusPointer = '/needInitialFocus';

  static const String offscreenPreRasterPointer = '/offscreenPreRaster';

  static const String sansSerifFontFamilyPointer = '/sansSerifFontFamily';

  static const String serifFontFamilyPointer = '/serifFontFamily';

  static const String standardFontFamilyPointer = '/standardFontFamily';

  static const String saveFormDataPointer = '/saveFormData';

  static const String thirdPartyCookiesEnabledPointer =
      '/thirdPartyCookiesEnabled';

  static const String hardwareAccelerationPointer = '/hardwareAcceleration';

  static const String initialScalePointer = '/initialScale';

  static const String supportMultipleWindowsPointer = '/supportMultipleWindows';

  static const String regexToCancelSubFramesLoadingPointer =
      '/regexToCancelSubFramesLoading';

  static const String regexToCancelOverrideUrlLoadingPointer =
      '/regexToCancelOverrideUrlLoading';

  static const String useHybridCompositionPointer = '/useHybridComposition';

  static const String useShouldInterceptRequestPointer =
      '/useShouldInterceptRequest';

  static const String useOnRenderProcessGonePointer = '/useOnRenderProcessGone';

  static const String overScrollModeWirePointer = '/overScrollMode';

  static const String networkAvailablePointer = '/networkAvailable';

  static const String scrollBarStyleWirePointer = '/scrollBarStyle';

  static const String verticalScrollbarPositionWirePointer =
      '/verticalScrollbarPosition';

  static const String scrollBarDefaultDelayBeforeFadePointer =
      '/scrollBarDefaultDelayBeforeFade';

  static const String scrollbarFadingEnabledPointer = '/scrollbarFadingEnabled';

  static const String scrollBarFadeDurationPointer = '/scrollBarFadeDuration';

  static const String rendererPriorityPolicyPointer = '/rendererPriorityPolicy';

  static const String disableDefaultErrorPagePointer =
      '/disableDefaultErrorPage';

  static const String verticalScrollbarThumbColorWirePointer =
      '/verticalScrollbarThumbColor';

  static const String verticalScrollbarTrackColorWirePointer =
      '/verticalScrollbarTrackColor';

  static const String horizontalScrollbarThumbColorWirePointer =
      '/horizontalScrollbarThumbColor';

  static const String horizontalScrollbarTrackColorWirePointer =
      '/horizontalScrollbarTrackColor';

  static const String algorithmicDarkeningAllowedPointer =
      '/algorithmicDarkeningAllowed';

  static const String paymentRequestEnabledPointer = '/paymentRequestEnabled';

  static const String webAuthenticationSupportWirePointer =
      '/webAuthenticationSupport';

  static const String enterpriseAuthenticationAppLinkPolicyEnabledPointer =
      '/enterpriseAuthenticationAppLinkPolicyEnabled';

  static const String defaultVideoPosterWirePointer = '/defaultVideoPoster';

  static const String requestedWithHeaderOriginAllowListPointer =
      '/requestedWithHeaderOriginAllowList';

  static const String disallowOverScrollPointer = '/disallowOverScroll';

  static const String enableViewportScalePointer = '/enableViewportScale';

  static const String suppressesIncrementalRenderingPointer =
      '/suppressesIncrementalRendering';

  static const String allowsAirPlayForMediaPlaybackPointer =
      '/allowsAirPlayForMediaPlayback';

  static const String allowsBackForwardNavigationGesturesPointer =
      '/allowsBackForwardNavigationGestures';

  static const String allowsLinkPreviewPointer = '/allowsLinkPreview';

  static const String ignoresViewportScaleLimitsPointer =
      '/ignoresViewportScaleLimits';

  static const String allowsInlineMediaPlaybackPointer =
      '/allowsInlineMediaPlayback';

  static const String allowsPictureInPictureMediaPlaybackPointer =
      '/allowsPictureInPictureMediaPlayback';

  static const String isFraudulentWebsiteWarningEnabledPointer =
      '/isFraudulentWebsiteWarningEnabled';

  static const String selectionGranularityPointer = '/selectionGranularity';

  static const String dataDetectorTypesPointer = '/dataDetectorTypes';

  static const String sharedCookiesEnabledPointer = '/sharedCookiesEnabled';

  static const String automaticallyAdjustsScrollIndicatorInsetsPointer =
      '/automaticallyAdjustsScrollIndicatorInsets';

  static const String accessibilityIgnoresInvertColorsPointer =
      '/accessibilityIgnoresInvertColors';

  static const String decelerationRatePointer = '/decelerationRate';

  static const String alwaysBounceVerticalPointer = '/alwaysBounceVertical';

  static const String alwaysBounceHorizontalPointer = '/alwaysBounceHorizontal';

  static const String bouncesHorizontallyPointer = '/bouncesHorizontally';

  static const String bouncesVerticallyPointer = '/bouncesVertically';

  static const String scrollsToTopPointer = '/scrollsToTop';

  static const String isPagingEnabledPointer = '/isPagingEnabled';

  static const String maximumZoomScalePointer = '/maximumZoomScale';

  static const String minimumZoomScalePointer = '/minimumZoomScale';

  static const String contentInsetAdjustmentBehaviorPointer =
      '/contentInsetAdjustmentBehavior';

  static const String isDirectionalLockEnabledPointer =
      '/isDirectionalLockEnabled';

  static const String mediaTypePointer = '/mediaType';

  static const String pageZoomPointer = '/pageZoom';

  static const String limitsNavigationsToAppBoundDomainsPointer =
      '/limitsNavigationsToAppBoundDomains';

  static const String useOnNavigationResponsePointer =
      '/useOnNavigationResponse';

  static const String applePayAPIEnabledPointer = '/applePayAPIEnabled';

  static const String allowingReadAccessToWirePointer = '/allowingReadAccessTo';

  static const String disableLongPressContextMenuOnLinksPointer =
      '/disableLongPressContextMenuOnLinks';

  static const String disableInputAccessoryViewPointer =
      '/disableInputAccessoryView';

  static const String underPageBackgroundColorWirePointer =
      '/underPageBackgroundColor';

  static const String isTextInteractionEnabledPointer =
      '/isTextInteractionEnabled';

  static const String isSiteSpecificQuirksModeEnabledPointer =
      '/isSiteSpecificQuirksModeEnabled';

  static const String upgradeKnownHostsToHTTPSPointer =
      '/upgradeKnownHostsToHTTPS';

  static const String isElementFullscreenEnabledPointer =
      '/isElementFullscreenEnabled';

  static const String isFindInteractionEnabledPointer =
      '/isFindInteractionEnabled';

  static const String minimumViewportInsetWirePointer = '/minimumViewportInset';

  static const String maximumViewportInsetWirePointer = '/maximumViewportInset';

  static const String isInspectablePointer = '/isInspectable';

  static const String shouldPrintBackgroundsPointer = '/shouldPrintBackgrounds';

  static const String allowBackgroundAudioPlayingPointer =
      '/allowBackgroundAudioPlaying';

  static const String webViewAssetLoaderPointer = '/webViewAssetLoader';

  static const String iframeAllowPointer = '/iframeAllow';

  static const String iframeAllowFullscreenPointer = '/iframeAllowFullscreen';

  static const String iframeSandboxWirePointer = '/iframeSandbox';

  static const String iframeReferrerPolicyPointer = '/iframeReferrerPolicy';

  static const String iframeNamePointer = '/iframeName';

  static const String iframeCspPointer = '/iframeCsp';

  static const String dismissDialoguesPointer = '/dismissDialogues';

  static const String consoleLogEnabledPointer = '/consoleLogEnabled';

  static const String passkeyBridgeEnabledPointer = '/passkeyBridgeEnabled';

  static const String insetsForWebContentToIgnoreWirePointer =
      '/insetsForWebContentToIgnore';

  static const String useNetworkCapturePointer = '/useNetworkCapture';

  static const String networkCaptureMaxBodySizePointer =
      '/networkCaptureMaxBodySize';

  static const String networkCaptureBodiesPointer = '/networkCaptureBodies';

  static const String networkCaptureBinaryBodiesPointer =
      '/networkCaptureBinaryBodies';

  static const String networkCaptureUrlPatternsPointer =
      '/networkCaptureUrlPatterns';

  static const String networkCaptureUrlPatternTypeWirePointer =
      '/networkCaptureUrlPatternType';

  static const String networkCaptureResourceTypesWirePointer =
      '/networkCaptureResourceTypes';

  static const String networkCaptureMimeTypesPointer =
      '/networkCaptureMimeTypes';

  static const String networkCapturePointer = '/networkCapture';

  InAppWebViewSettingsCopyWith get copyWith =>
      _InAppWebViewSettingsCopyWith(this);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InAppWebViewSettings &&
        this.useShouldOverrideUrlLoading == other.useShouldOverrideUrlLoading &&
        this.useOnLoadResource == other.useOnLoadResource &&
        this.useOnDownloadStart == other.useOnDownloadStart &&
        this.userAgent == other.userAgent &&
        this.applicationNameForUserAgent == other.applicationNameForUserAgent &&
        this.javaScriptEnabled == other.javaScriptEnabled &&
        this.javaScriptCanOpenWindowsAutomatically ==
            other.javaScriptCanOpenWindowsAutomatically &&
        this.mediaPlaybackRequiresUserGesture ==
            other.mediaPlaybackRequiresUserGesture &&
        this.minimumFontSize == other.minimumFontSize &&
        this.verticalScrollBarEnabled == other.verticalScrollBarEnabled &&
        this.horizontalScrollBarEnabled == other.horizontalScrollBarEnabled &&
        ZorphyCollections.equals(
          this.resourceCustomSchemes,
          other.resourceCustomSchemes,
        ) &&
        ZorphyCollections.equals(this.contentBlockers, other.contentBlockers) &&
        this.preferredContentModeWire == other.preferredContentModeWire &&
        this.useShouldInterceptAjaxRequest ==
            other.useShouldInterceptAjaxRequest &&
        this.interceptOnlyAsyncAjaxRequests ==
            other.interceptOnlyAsyncAjaxRequests &&
        this.useShouldInterceptFetchRequest ==
            other.useShouldInterceptFetchRequest &&
        this.incognito == other.incognito &&
        this.persistentStoreIdentifier == other.persistentStoreIdentifier &&
        this.cacheEnabled == other.cacheEnabled &&
        this.transparentBackground == other.transparentBackground &&
        this.disableVerticalScroll == other.disableVerticalScroll &&
        this.disableHorizontalScroll == other.disableHorizontalScroll &&
        this.disableContextMenu == other.disableContextMenu &&
        this.stylusHandwritingEnabled == other.stylusHandwritingEnabled &&
        this.supportZoom == other.supportZoom &&
        this.allowFileAccessFromFileURLs == other.allowFileAccessFromFileURLs &&
        this.allowUniversalAccessFromFileURLs ==
            other.allowUniversalAccessFromFileURLs &&
        this.builtInZoomControls == other.builtInZoomControls &&
        this.displayZoomControls == other.displayZoomControls &&
        this.databaseEnabled == other.databaseEnabled &&
        this.domStorageEnabled == other.domStorageEnabled &&
        this.useWideViewPort == other.useWideViewPort &&
        this.safeBrowsingEnabled == other.safeBrowsingEnabled &&
        this.mixedContentModeWire == other.mixedContentModeWire &&
        this.allowContentAccess == other.allowContentAccess &&
        this.allowFileAccess == other.allowFileAccess &&
        this.blockNetworkImage == other.blockNetworkImage &&
        this.blockNetworkLoads == other.blockNetworkLoads &&
        this.cacheModeWire == other.cacheModeWire &&
        this.cursiveFontFamily == other.cursiveFontFamily &&
        this.defaultFixedFontSize == other.defaultFixedFontSize &&
        this.defaultFontSize == other.defaultFontSize &&
        this.defaultTextEncodingName == other.defaultTextEncodingName &&
        this.disabledActionModeMenuItemsWire ==
            other.disabledActionModeMenuItemsWire &&
        this.fantasyFontFamily == other.fantasyFontFamily &&
        this.fixedFontFamily == other.fixedFontFamily &&
        this.forceDarkWire == other.forceDarkWire &&
        this.forceDarkStrategyWire == other.forceDarkStrategyWire &&
        this.geolocationEnabled == other.geolocationEnabled &&
        this.layoutAlgorithm == other.layoutAlgorithm &&
        this.loadWithOverviewMode == other.loadWithOverviewMode &&
        this.loadsImagesAutomatically == other.loadsImagesAutomatically &&
        this.minimumLogicalFontSize == other.minimumLogicalFontSize &&
        this.needInitialFocus == other.needInitialFocus &&
        this.offscreenPreRaster == other.offscreenPreRaster &&
        this.sansSerifFontFamily == other.sansSerifFontFamily &&
        this.serifFontFamily == other.serifFontFamily &&
        this.standardFontFamily == other.standardFontFamily &&
        this.saveFormData == other.saveFormData &&
        this.thirdPartyCookiesEnabled == other.thirdPartyCookiesEnabled &&
        this.hardwareAcceleration == other.hardwareAcceleration &&
        this.initialScale == other.initialScale &&
        this.supportMultipleWindows == other.supportMultipleWindows &&
        this.regexToCancelSubFramesLoading ==
            other.regexToCancelSubFramesLoading &&
        this.regexToCancelOverrideUrlLoading ==
            other.regexToCancelOverrideUrlLoading &&
        this.useHybridComposition == other.useHybridComposition &&
        this.useShouldInterceptRequest == other.useShouldInterceptRequest &&
        this.useOnRenderProcessGone == other.useOnRenderProcessGone &&
        this.overScrollModeWire == other.overScrollModeWire &&
        this.networkAvailable == other.networkAvailable &&
        this.scrollBarStyleWire == other.scrollBarStyleWire &&
        this.verticalScrollbarPositionWire ==
            other.verticalScrollbarPositionWire &&
        this.scrollBarDefaultDelayBeforeFade ==
            other.scrollBarDefaultDelayBeforeFade &&
        this.scrollbarFadingEnabled == other.scrollbarFadingEnabled &&
        this.scrollBarFadeDuration == other.scrollBarFadeDuration &&
        this.rendererPriorityPolicy == other.rendererPriorityPolicy &&
        this.disableDefaultErrorPage == other.disableDefaultErrorPage &&
        this.verticalScrollbarThumbColorWire ==
            other.verticalScrollbarThumbColorWire &&
        this.verticalScrollbarTrackColorWire ==
            other.verticalScrollbarTrackColorWire &&
        this.horizontalScrollbarThumbColorWire ==
            other.horizontalScrollbarThumbColorWire &&
        this.horizontalScrollbarTrackColorWire ==
            other.horizontalScrollbarTrackColorWire &&
        this.algorithmicDarkeningAllowed == other.algorithmicDarkeningAllowed &&
        this.paymentRequestEnabled == other.paymentRequestEnabled &&
        this.webAuthenticationSupportWire ==
            other.webAuthenticationSupportWire &&
        this.enterpriseAuthenticationAppLinkPolicyEnabled ==
            other.enterpriseAuthenticationAppLinkPolicyEnabled &&
        this.defaultVideoPosterWire == other.defaultVideoPosterWire &&
        ZorphyCollections.equals(
          this.requestedWithHeaderOriginAllowList,
          other.requestedWithHeaderOriginAllowList,
        ) &&
        this.disallowOverScroll == other.disallowOverScroll &&
        this.enableViewportScale == other.enableViewportScale &&
        this.suppressesIncrementalRendering ==
            other.suppressesIncrementalRendering &&
        this.allowsAirPlayForMediaPlayback ==
            other.allowsAirPlayForMediaPlayback &&
        this.allowsBackForwardNavigationGestures ==
            other.allowsBackForwardNavigationGestures &&
        this.allowsLinkPreview == other.allowsLinkPreview &&
        this.ignoresViewportScaleLimits == other.ignoresViewportScaleLimits &&
        this.allowsInlineMediaPlayback == other.allowsInlineMediaPlayback &&
        this.allowsPictureInPictureMediaPlayback ==
            other.allowsPictureInPictureMediaPlayback &&
        this.isFraudulentWebsiteWarningEnabled ==
            other.isFraudulentWebsiteWarningEnabled &&
        this.selectionGranularity == other.selectionGranularity &&
        ZorphyCollections.equals(
          this.dataDetectorTypes,
          other.dataDetectorTypes,
        ) &&
        this.sharedCookiesEnabled == other.sharedCookiesEnabled &&
        this.automaticallyAdjustsScrollIndicatorInsets ==
            other.automaticallyAdjustsScrollIndicatorInsets &&
        this.accessibilityIgnoresInvertColors ==
            other.accessibilityIgnoresInvertColors &&
        this.decelerationRate == other.decelerationRate &&
        this.alwaysBounceVertical == other.alwaysBounceVertical &&
        this.alwaysBounceHorizontal == other.alwaysBounceHorizontal &&
        this.bouncesHorizontally == other.bouncesHorizontally &&
        this.bouncesVertically == other.bouncesVertically &&
        this.scrollsToTop == other.scrollsToTop &&
        this.isPagingEnabled == other.isPagingEnabled &&
        this.maximumZoomScale == other.maximumZoomScale &&
        this.minimumZoomScale == other.minimumZoomScale &&
        this.contentInsetAdjustmentBehavior ==
            other.contentInsetAdjustmentBehavior &&
        this.isDirectionalLockEnabled == other.isDirectionalLockEnabled &&
        this.mediaType == other.mediaType &&
        this.pageZoom == other.pageZoom &&
        this.limitsNavigationsToAppBoundDomains ==
            other.limitsNavigationsToAppBoundDomains &&
        this.useOnNavigationResponse == other.useOnNavigationResponse &&
        this.applePayAPIEnabled == other.applePayAPIEnabled &&
        this.allowingReadAccessToWire == other.allowingReadAccessToWire &&
        this.disableLongPressContextMenuOnLinks ==
            other.disableLongPressContextMenuOnLinks &&
        this.disableInputAccessoryView == other.disableInputAccessoryView &&
        this.underPageBackgroundColorWire ==
            other.underPageBackgroundColorWire &&
        this.isTextInteractionEnabled == other.isTextInteractionEnabled &&
        this.isSiteSpecificQuirksModeEnabled ==
            other.isSiteSpecificQuirksModeEnabled &&
        this.upgradeKnownHostsToHTTPS == other.upgradeKnownHostsToHTTPS &&
        this.isElementFullscreenEnabled == other.isElementFullscreenEnabled &&
        this.isFindInteractionEnabled == other.isFindInteractionEnabled &&
        this.minimumViewportInsetWire == other.minimumViewportInsetWire &&
        this.maximumViewportInsetWire == other.maximumViewportInsetWire &&
        this.isInspectable == other.isInspectable &&
        this.shouldPrintBackgrounds == other.shouldPrintBackgrounds &&
        this.allowBackgroundAudioPlaying == other.allowBackgroundAudioPlaying &&
        this.webViewAssetLoader == other.webViewAssetLoader &&
        this.iframeAllow == other.iframeAllow &&
        this.iframeAllowFullscreen == other.iframeAllowFullscreen &&
        this.iframeSandboxWire == other.iframeSandboxWire &&
        this.iframeReferrerPolicy == other.iframeReferrerPolicy &&
        this.iframeName == other.iframeName &&
        this.iframeCsp == other.iframeCsp &&
        this.dismissDialogues == other.dismissDialogues &&
        this.consoleLogEnabled == other.consoleLogEnabled &&
        this.passkeyBridgeEnabled == other.passkeyBridgeEnabled &&
        this.insetsForWebContentToIgnoreWire ==
            other.insetsForWebContentToIgnoreWire &&
        this.useNetworkCapture == other.useNetworkCapture &&
        this.networkCaptureMaxBodySize == other.networkCaptureMaxBodySize &&
        this.networkCaptureBodies == other.networkCaptureBodies &&
        this.networkCaptureBinaryBodies == other.networkCaptureBinaryBodies &&
        ZorphyCollections.equals(
          this.networkCaptureUrlPatterns,
          other.networkCaptureUrlPatterns,
        ) &&
        this.networkCaptureUrlPatternTypeWire ==
            other.networkCaptureUrlPatternTypeWire &&
        this.networkCaptureResourceTypesWire ==
            other.networkCaptureResourceTypesWire &&
        ZorphyCollections.equals(
          this.networkCaptureMimeTypes,
          other.networkCaptureMimeTypes,
        ) &&
        this.networkCapture == other.networkCapture;
  }

  @override
  int get hashCode => Object.hashAll([
    useShouldOverrideUrlLoading,
    useOnLoadResource,
    useOnDownloadStart,
    userAgent,
    applicationNameForUserAgent,
    javaScriptEnabled,
    javaScriptCanOpenWindowsAutomatically,
    mediaPlaybackRequiresUserGesture,
    minimumFontSize,
    verticalScrollBarEnabled,
    horizontalScrollBarEnabled,
    ZorphyCollections.hash(resourceCustomSchemes),
    ZorphyCollections.hash(contentBlockers),
    preferredContentModeWire,
    useShouldInterceptAjaxRequest,
    interceptOnlyAsyncAjaxRequests,
    useShouldInterceptFetchRequest,
    incognito,
    persistentStoreIdentifier,
    cacheEnabled,
    transparentBackground,
    disableVerticalScroll,
    disableHorizontalScroll,
    disableContextMenu,
    stylusHandwritingEnabled,
    supportZoom,
    allowFileAccessFromFileURLs,
    allowUniversalAccessFromFileURLs,
    builtInZoomControls,
    displayZoomControls,
    databaseEnabled,
    domStorageEnabled,
    useWideViewPort,
    safeBrowsingEnabled,
    mixedContentModeWire,
    allowContentAccess,
    allowFileAccess,
    blockNetworkImage,
    blockNetworkLoads,
    cacheModeWire,
    cursiveFontFamily,
    defaultFixedFontSize,
    defaultFontSize,
    defaultTextEncodingName,
    disabledActionModeMenuItemsWire,
    fantasyFontFamily,
    fixedFontFamily,
    forceDarkWire,
    forceDarkStrategyWire,
    geolocationEnabled,
    layoutAlgorithm,
    loadWithOverviewMode,
    loadsImagesAutomatically,
    minimumLogicalFontSize,
    needInitialFocus,
    offscreenPreRaster,
    sansSerifFontFamily,
    serifFontFamily,
    standardFontFamily,
    saveFormData,
    thirdPartyCookiesEnabled,
    hardwareAcceleration,
    initialScale,
    supportMultipleWindows,
    regexToCancelSubFramesLoading,
    regexToCancelOverrideUrlLoading,
    useHybridComposition,
    useShouldInterceptRequest,
    useOnRenderProcessGone,
    overScrollModeWire,
    networkAvailable,
    scrollBarStyleWire,
    verticalScrollbarPositionWire,
    scrollBarDefaultDelayBeforeFade,
    scrollbarFadingEnabled,
    scrollBarFadeDuration,
    rendererPriorityPolicy,
    disableDefaultErrorPage,
    verticalScrollbarThumbColorWire,
    verticalScrollbarTrackColorWire,
    horizontalScrollbarThumbColorWire,
    horizontalScrollbarTrackColorWire,
    algorithmicDarkeningAllowed,
    paymentRequestEnabled,
    webAuthenticationSupportWire,
    enterpriseAuthenticationAppLinkPolicyEnabled,
    defaultVideoPosterWire,
    ZorphyCollections.hash(requestedWithHeaderOriginAllowList),
    disallowOverScroll,
    enableViewportScale,
    suppressesIncrementalRendering,
    allowsAirPlayForMediaPlayback,
    allowsBackForwardNavigationGestures,
    allowsLinkPreview,
    ignoresViewportScaleLimits,
    allowsInlineMediaPlayback,
    allowsPictureInPictureMediaPlayback,
    isFraudulentWebsiteWarningEnabled,
    selectionGranularity,
    ZorphyCollections.hash(dataDetectorTypes),
    sharedCookiesEnabled,
    automaticallyAdjustsScrollIndicatorInsets,
    accessibilityIgnoresInvertColors,
    decelerationRate,
    alwaysBounceVertical,
    alwaysBounceHorizontal,
    bouncesHorizontally,
    bouncesVertically,
    scrollsToTop,
    isPagingEnabled,
    maximumZoomScale,
    minimumZoomScale,
    contentInsetAdjustmentBehavior,
    isDirectionalLockEnabled,
    mediaType,
    pageZoom,
    limitsNavigationsToAppBoundDomains,
    useOnNavigationResponse,
    applePayAPIEnabled,
    allowingReadAccessToWire,
    disableLongPressContextMenuOnLinks,
    disableInputAccessoryView,
    underPageBackgroundColorWire,
    isTextInteractionEnabled,
    isSiteSpecificQuirksModeEnabled,
    upgradeKnownHostsToHTTPS,
    isElementFullscreenEnabled,
    isFindInteractionEnabled,
    minimumViewportInsetWire,
    maximumViewportInsetWire,
    isInspectable,
    shouldPrintBackgrounds,
    allowBackgroundAudioPlaying,
    webViewAssetLoader,
    iframeAllow,
    iframeAllowFullscreen,
    iframeSandboxWire,
    iframeReferrerPolicy,
    iframeName,
    iframeCsp,
    dismissDialogues,
    consoleLogEnabled,
    passkeyBridgeEnabled,
    insetsForWebContentToIgnoreWire,
    useNetworkCapture,
    networkCaptureMaxBodySize,
    networkCaptureBodies,
    networkCaptureBinaryBodies,
    ZorphyCollections.hash(networkCaptureUrlPatterns),
    networkCaptureUrlPatternTypeWire,
    networkCaptureResourceTypesWire,
    ZorphyCollections.hash(networkCaptureMimeTypes),
    networkCapture,
  ]);

  @override
  String toString() =>
      'InAppWebViewSettings(useShouldOverrideUrlLoading: ${useShouldOverrideUrlLoading}, useOnLoadResource: ${useOnLoadResource}, useOnDownloadStart: ${useOnDownloadStart}, userAgent: ${userAgent}, applicationNameForUserAgent: ${applicationNameForUserAgent}, javaScriptEnabled: ${javaScriptEnabled}, javaScriptCanOpenWindowsAutomatically: ${javaScriptCanOpenWindowsAutomatically}, mediaPlaybackRequiresUserGesture: ${mediaPlaybackRequiresUserGesture}, minimumFontSize: ${minimumFontSize}, verticalScrollBarEnabled: ${verticalScrollBarEnabled}, horizontalScrollBarEnabled: ${horizontalScrollBarEnabled}, resourceCustomSchemes: ${resourceCustomSchemes}, contentBlockers: ${contentBlockers}, preferredContentModeWire: ${preferredContentModeWire}, useShouldInterceptAjaxRequest: ${useShouldInterceptAjaxRequest}, interceptOnlyAsyncAjaxRequests: ${interceptOnlyAsyncAjaxRequests}, useShouldInterceptFetchRequest: ${useShouldInterceptFetchRequest}, incognito: ${incognito}, persistentStoreIdentifier: ${persistentStoreIdentifier}, cacheEnabled: ${cacheEnabled}, transparentBackground: ${transparentBackground}, disableVerticalScroll: ${disableVerticalScroll}, disableHorizontalScroll: ${disableHorizontalScroll}, disableContextMenu: ${disableContextMenu}, stylusHandwritingEnabled: ${stylusHandwritingEnabled}, supportZoom: ${supportZoom}, allowFileAccessFromFileURLs: ${allowFileAccessFromFileURLs}, allowUniversalAccessFromFileURLs: ${allowUniversalAccessFromFileURLs}, builtInZoomControls: ${builtInZoomControls}, displayZoomControls: ${displayZoomControls}, databaseEnabled: ${databaseEnabled}, domStorageEnabled: ${domStorageEnabled}, useWideViewPort: ${useWideViewPort}, safeBrowsingEnabled: ${safeBrowsingEnabled}, mixedContentModeWire: ${mixedContentModeWire}, allowContentAccess: ${allowContentAccess}, allowFileAccess: ${allowFileAccess}, blockNetworkImage: ${blockNetworkImage}, blockNetworkLoads: ${blockNetworkLoads}, cacheModeWire: ${cacheModeWire}, cursiveFontFamily: ${cursiveFontFamily}, defaultFixedFontSize: ${defaultFixedFontSize}, defaultFontSize: ${defaultFontSize}, defaultTextEncodingName: ${defaultTextEncodingName}, disabledActionModeMenuItemsWire: ${disabledActionModeMenuItemsWire}, fantasyFontFamily: ${fantasyFontFamily}, fixedFontFamily: ${fixedFontFamily}, forceDarkWire: ${forceDarkWire}, forceDarkStrategyWire: ${forceDarkStrategyWire}, geolocationEnabled: ${geolocationEnabled}, layoutAlgorithm: ${layoutAlgorithm}, loadWithOverviewMode: ${loadWithOverviewMode}, loadsImagesAutomatically: ${loadsImagesAutomatically}, minimumLogicalFontSize: ${minimumLogicalFontSize}, needInitialFocus: ${needInitialFocus}, offscreenPreRaster: ${offscreenPreRaster}, sansSerifFontFamily: ${sansSerifFontFamily}, serifFontFamily: ${serifFontFamily}, standardFontFamily: ${standardFontFamily}, saveFormData: ${saveFormData}, thirdPartyCookiesEnabled: ${thirdPartyCookiesEnabled}, hardwareAcceleration: ${hardwareAcceleration}, initialScale: ${initialScale}, supportMultipleWindows: ${supportMultipleWindows}, regexToCancelSubFramesLoading: ${regexToCancelSubFramesLoading}, regexToCancelOverrideUrlLoading: ${regexToCancelOverrideUrlLoading}, useHybridComposition: ${useHybridComposition}, useShouldInterceptRequest: ${useShouldInterceptRequest}, useOnRenderProcessGone: ${useOnRenderProcessGone}, overScrollModeWire: ${overScrollModeWire}, networkAvailable: ${networkAvailable}, scrollBarStyleWire: ${scrollBarStyleWire}, verticalScrollbarPositionWire: ${verticalScrollbarPositionWire}, scrollBarDefaultDelayBeforeFade: ${scrollBarDefaultDelayBeforeFade}, scrollbarFadingEnabled: ${scrollbarFadingEnabled}, scrollBarFadeDuration: ${scrollBarFadeDuration}, rendererPriorityPolicy: ${rendererPriorityPolicy}, disableDefaultErrorPage: ${disableDefaultErrorPage}, verticalScrollbarThumbColorWire: ${verticalScrollbarThumbColorWire}, verticalScrollbarTrackColorWire: ${verticalScrollbarTrackColorWire}, horizontalScrollbarThumbColorWire: ${horizontalScrollbarThumbColorWire}, horizontalScrollbarTrackColorWire: ${horizontalScrollbarTrackColorWire}, algorithmicDarkeningAllowed: ${algorithmicDarkeningAllowed}, paymentRequestEnabled: ${paymentRequestEnabled}, webAuthenticationSupportWire: ${webAuthenticationSupportWire}, enterpriseAuthenticationAppLinkPolicyEnabled: ${enterpriseAuthenticationAppLinkPolicyEnabled}, defaultVideoPosterWire: ${defaultVideoPosterWire}, requestedWithHeaderOriginAllowList: ${requestedWithHeaderOriginAllowList}, disallowOverScroll: ${disallowOverScroll}, enableViewportScale: ${enableViewportScale}, suppressesIncrementalRendering: ${suppressesIncrementalRendering}, allowsAirPlayForMediaPlayback: ${allowsAirPlayForMediaPlayback}, allowsBackForwardNavigationGestures: ${allowsBackForwardNavigationGestures}, allowsLinkPreview: ${allowsLinkPreview}, ignoresViewportScaleLimits: ${ignoresViewportScaleLimits}, allowsInlineMediaPlayback: ${allowsInlineMediaPlayback}, allowsPictureInPictureMediaPlayback: ${allowsPictureInPictureMediaPlayback}, isFraudulentWebsiteWarningEnabled: ${isFraudulentWebsiteWarningEnabled}, selectionGranularity: ${selectionGranularity}, dataDetectorTypes: ${dataDetectorTypes}, sharedCookiesEnabled: ${sharedCookiesEnabled}, automaticallyAdjustsScrollIndicatorInsets: ${automaticallyAdjustsScrollIndicatorInsets}, accessibilityIgnoresInvertColors: ${accessibilityIgnoresInvertColors}, decelerationRate: ${decelerationRate}, alwaysBounceVertical: ${alwaysBounceVertical}, alwaysBounceHorizontal: ${alwaysBounceHorizontal}, bouncesHorizontally: ${bouncesHorizontally}, bouncesVertically: ${bouncesVertically}, scrollsToTop: ${scrollsToTop}, isPagingEnabled: ${isPagingEnabled}, maximumZoomScale: ${maximumZoomScale}, minimumZoomScale: ${minimumZoomScale}, contentInsetAdjustmentBehavior: ${contentInsetAdjustmentBehavior}, isDirectionalLockEnabled: ${isDirectionalLockEnabled}, mediaType: ${mediaType}, pageZoom: ${pageZoom}, limitsNavigationsToAppBoundDomains: ${limitsNavigationsToAppBoundDomains}, useOnNavigationResponse: ${useOnNavigationResponse}, applePayAPIEnabled: ${applePayAPIEnabled}, allowingReadAccessToWire: ${allowingReadAccessToWire}, disableLongPressContextMenuOnLinks: ${disableLongPressContextMenuOnLinks}, disableInputAccessoryView: ${disableInputAccessoryView}, underPageBackgroundColorWire: ${underPageBackgroundColorWire}, isTextInteractionEnabled: ${isTextInteractionEnabled}, isSiteSpecificQuirksModeEnabled: ${isSiteSpecificQuirksModeEnabled}, upgradeKnownHostsToHTTPS: ${upgradeKnownHostsToHTTPS}, isElementFullscreenEnabled: ${isElementFullscreenEnabled}, isFindInteractionEnabled: ${isFindInteractionEnabled}, minimumViewportInsetWire: ${minimumViewportInsetWire}, maximumViewportInsetWire: ${maximumViewportInsetWire}, isInspectable: ${isInspectable}, shouldPrintBackgrounds: ${shouldPrintBackgrounds}, allowBackgroundAudioPlaying: ${allowBackgroundAudioPlaying}, webViewAssetLoader: ${webViewAssetLoader}, iframeAllow: ${iframeAllow}, iframeAllowFullscreen: ${iframeAllowFullscreen}, iframeSandboxWire: ${iframeSandboxWire}, iframeReferrerPolicy: ${iframeReferrerPolicy}, iframeName: ${iframeName}, iframeCsp: ${iframeCsp}, dismissDialogues: ${dismissDialogues}, consoleLogEnabled: ${consoleLogEnabled}, passkeyBridgeEnabled: ${passkeyBridgeEnabled}, insetsForWebContentToIgnoreWire: ${insetsForWebContentToIgnoreWire}, useNetworkCapture: ${useNetworkCapture}, networkCaptureMaxBodySize: ${networkCaptureMaxBodySize}, networkCaptureBodies: ${networkCaptureBodies}, networkCaptureBinaryBodies: ${networkCaptureBinaryBodies}, networkCaptureUrlPatterns: ${networkCaptureUrlPatterns}, networkCaptureUrlPatternTypeWire: ${networkCaptureUrlPatternTypeWire}, networkCaptureResourceTypesWire: ${networkCaptureResourceTypesWire}, networkCaptureMimeTypes: ${networkCaptureMimeTypes}, networkCapture: ${networkCapture})';

  UserPreferredContentMode? get preferredContentMode =>
      preferredContentModeWire == null
      ? UserPreferredContentMode.RECOMMENDED
      : userPreferredContentModeFromWire(preferredContentModeWire);

  MixedContentMode? get mixedContentMode =>
      mixedContentModeFromWire(mixedContentModeWire);

  CacheMode? get cacheMode => cacheModeWire == null
      ? CacheMode.LOAD_DEFAULT
      : cacheModeFromWire(cacheModeWire);

  ActionModeMenuItem? get disabledActionModeMenuItems =>
      actionModeMenuItemFromWire(disabledActionModeMenuItemsWire);

  ForceDark? get forceDark =>
      forceDarkWire == null ? ForceDark.OFF : forceDarkFromWire(forceDarkWire);

  ForceDarkStrategy? get forceDarkStrategy => forceDarkStrategyWire == null
      ? ForceDarkStrategy.PREFER_WEB_THEME_OVER_USER_AGENT_DARKENING
      : forceDarkStrategyFromWire(forceDarkStrategyWire);

  OverScrollMode? get overScrollMode => overScrollModeWire == null
      ? OverScrollMode.IF_CONTENT_SCROLLS
      : overScrollModeFromWire(overScrollModeWire);

  ScrollBarStyle? get scrollBarStyle => scrollBarStyleWire == null
      ? ScrollBarStyle.SCROLLBARS_INSIDE_OVERLAY
      : scrollBarStyleFromWire(scrollBarStyleWire);

  VerticalScrollbarPosition? get verticalScrollbarPosition =>
      verticalScrollbarPositionWire == null
      ? VerticalScrollbarPosition.SCROLLBAR_POSITION_DEFAULT
      : verticalScrollbarPositionFromWire(verticalScrollbarPositionWire);

  Color? get verticalScrollbarThumbColor =>
      _colorFromJson(verticalScrollbarThumbColorWire);

  Color? get verticalScrollbarTrackColor =>
      _colorFromJson(verticalScrollbarTrackColorWire);

  Color? get horizontalScrollbarThumbColor =>
      _colorFromJson(horizontalScrollbarThumbColorWire);

  Color? get horizontalScrollbarTrackColor =>
      _colorFromJson(horizontalScrollbarTrackColorWire);

  WebAuthenticationSupport? get webAuthenticationSupport =>
      webAuthenticationSupportFromWire(webAuthenticationSupportWire);

  Uint8List? get defaultVideoPoster =>
      _defaultVideoPosterFromJson(defaultVideoPosterWire);

  WebUri? get allowingReadAccessTo =>
      _allowingReadAccessToFromJson(allowingReadAccessToWire);

  Color? get underPageBackgroundColor =>
      _colorFromJson(underPageBackgroundColorWire);

  EdgeInsets? get minimumViewportInset =>
      _minimumViewportInsetFromJson(minimumViewportInsetWire);

  EdgeInsets? get maximumViewportInset =>
      _maximumViewportInsetFromJson(maximumViewportInsetWire);

  Set<Sandbox>? get iframeSandbox => _iframeSandboxFromJson(iframeSandboxWire);

  List<AndroidWebViewInsets>? get insetsForWebContentToIgnore =>
      _insetsFromJson(insetsForWebContentToIgnoreWire);

  UrlPatternType? get networkCaptureUrlPatternType =>
      _urlPatternTypeFromJson(networkCaptureUrlPatternTypeWire);

  List<ResourceType>? get networkCaptureResourceTypes =>
      _resourceTypesFromJson(networkCaptureResourceTypesWire);

  static ZorphyBoundaryResult<InAppWebViewSettings> fromWire(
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
      return BoundaryErr<InAppWebViewSettings>(
        targetType: 'InAppWebViewSettings',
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
          'useShouldOverrideUrlLoading',
          'useOnLoadResource',
          'useOnDownloadStart',
          'userAgent',
          'applicationNameForUserAgent',
          'javaScriptEnabled',
          'javaScriptCanOpenWindowsAutomatically',
          'mediaPlaybackRequiresUserGesture',
          'minimumFontSize',
          'verticalScrollBarEnabled',
          'horizontalScrollBarEnabled',
          'resourceCustomSchemes',
          'contentBlockers',
          'preferredContentMode',
          'useShouldInterceptAjaxRequest',
          'interceptOnlyAsyncAjaxRequests',
          'useShouldInterceptFetchRequest',
          'incognito',
          'persistentStoreIdentifier',
          'cacheEnabled',
          'transparentBackground',
          'disableVerticalScroll',
          'disableHorizontalScroll',
          'disableContextMenu',
          'stylusHandwritingEnabled',
          'supportZoom',
          'allowFileAccessFromFileURLs',
          'allowUniversalAccessFromFileURLs',
          'builtInZoomControls',
          'displayZoomControls',
          'databaseEnabled',
          'domStorageEnabled',
          'useWideViewPort',
          'safeBrowsingEnabled',
          'mixedContentMode',
          'allowContentAccess',
          'allowFileAccess',
          'blockNetworkImage',
          'blockNetworkLoads',
          'cacheMode',
          'cursiveFontFamily',
          'defaultFixedFontSize',
          'defaultFontSize',
          'defaultTextEncodingName',
          'disabledActionModeMenuItems',
          'fantasyFontFamily',
          'fixedFontFamily',
          'forceDark',
          'forceDarkStrategy',
          'geolocationEnabled',
          'layoutAlgorithm',
          'loadWithOverviewMode',
          'loadsImagesAutomatically',
          'minimumLogicalFontSize',
          'needInitialFocus',
          'offscreenPreRaster',
          'sansSerifFontFamily',
          'serifFontFamily',
          'standardFontFamily',
          'saveFormData',
          'thirdPartyCookiesEnabled',
          'hardwareAcceleration',
          'initialScale',
          'supportMultipleWindows',
          'regexToCancelSubFramesLoading',
          'regexToCancelOverrideUrlLoading',
          'useHybridComposition',
          'useShouldInterceptRequest',
          'useOnRenderProcessGone',
          'overScrollMode',
          'networkAvailable',
          'scrollBarStyle',
          'verticalScrollbarPosition',
          'scrollBarDefaultDelayBeforeFade',
          'scrollbarFadingEnabled',
          'scrollBarFadeDuration',
          'rendererPriorityPolicy',
          'disableDefaultErrorPage',
          'verticalScrollbarThumbColor',
          'verticalScrollbarTrackColor',
          'horizontalScrollbarThumbColor',
          'horizontalScrollbarTrackColor',
          'algorithmicDarkeningAllowed',
          'paymentRequestEnabled',
          'webAuthenticationSupport',
          'enterpriseAuthenticationAppLinkPolicyEnabled',
          'defaultVideoPoster',
          'requestedWithHeaderOriginAllowList',
          'disallowOverScroll',
          'enableViewportScale',
          'suppressesIncrementalRendering',
          'allowsAirPlayForMediaPlayback',
          'allowsBackForwardNavigationGestures',
          'allowsLinkPreview',
          'ignoresViewportScaleLimits',
          'allowsInlineMediaPlayback',
          'allowsPictureInPictureMediaPlayback',
          'isFraudulentWebsiteWarningEnabled',
          'selectionGranularity',
          'dataDetectorTypes',
          'sharedCookiesEnabled',
          'automaticallyAdjustsScrollIndicatorInsets',
          'accessibilityIgnoresInvertColors',
          'decelerationRate',
          'alwaysBounceVertical',
          'alwaysBounceHorizontal',
          'bouncesHorizontally',
          'bouncesVertically',
          'scrollsToTop',
          'isPagingEnabled',
          'maximumZoomScale',
          'minimumZoomScale',
          'contentInsetAdjustmentBehavior',
          'isDirectionalLockEnabled',
          'mediaType',
          'pageZoom',
          'limitsNavigationsToAppBoundDomains',
          'useOnNavigationResponse',
          'applePayAPIEnabled',
          'allowingReadAccessTo',
          'disableLongPressContextMenuOnLinks',
          'disableInputAccessoryView',
          'underPageBackgroundColor',
          'isTextInteractionEnabled',
          'isSiteSpecificQuirksModeEnabled',
          'upgradeKnownHostsToHTTPS',
          'isElementFullscreenEnabled',
          'isFindInteractionEnabled',
          'minimumViewportInset',
          'maximumViewportInset',
          'isInspectable',
          'shouldPrintBackgrounds',
          'allowBackgroundAudioPlaying',
          'webViewAssetLoader',
          'iframeAllow',
          'iframeAllowFullscreen',
          'iframeSandbox',
          'iframeReferrerPolicy',
          'iframeName',
          'iframeCsp',
          'dismissDialogues',
          'consoleLogEnabled',
          'passkeyBridgeEnabled',
          'insetsForWebContentToIgnore',
          'useNetworkCapture',
          'networkCaptureMaxBodySize',
          'networkCaptureBodies',
          'networkCaptureBinaryBodies',
          'networkCaptureUrlPatterns',
          'networkCaptureUrlPatternType',
          'networkCaptureResourceTypes',
          'networkCaptureMimeTypes',
          'networkCapture',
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
    final Object? raw_useShouldOverrideUrlLoading =
        rawMap['useShouldOverrideUrlLoading'];
    bool? _useShouldOverrideUrlLoading;
    if (raw_useShouldOverrideUrlLoading != null) {
      _useShouldOverrideUrlLoading = _boundaryAs<bool>(
        raw_useShouldOverrideUrlLoading,
        useShouldOverrideUrlLoadingPointer,
        violations,
      );
    }
    final Object? raw_useOnLoadResource = rawMap['useOnLoadResource'];
    bool? _useOnLoadResource;
    if (raw_useOnLoadResource != null) {
      _useOnLoadResource = _boundaryAs<bool>(
        raw_useOnLoadResource,
        useOnLoadResourcePointer,
        violations,
      );
    }
    final Object? raw_useOnDownloadStart = rawMap['useOnDownloadStart'];
    bool? _useOnDownloadStart;
    if (raw_useOnDownloadStart != null) {
      _useOnDownloadStart = _boundaryAs<bool>(
        raw_useOnDownloadStart,
        useOnDownloadStartPointer,
        violations,
      );
    }
    final Object? raw_userAgent = rawMap['userAgent'];
    String? _userAgent;
    if (raw_userAgent != null) {
      _userAgent = _boundaryAs<String>(
        raw_userAgent,
        userAgentPointer,
        violations,
      );
    }
    final Object? raw_applicationNameForUserAgent =
        rawMap['applicationNameForUserAgent'];
    String? _applicationNameForUserAgent;
    if (raw_applicationNameForUserAgent != null) {
      _applicationNameForUserAgent = _boundaryAs<String>(
        raw_applicationNameForUserAgent,
        applicationNameForUserAgentPointer,
        violations,
      );
    }
    final Object? raw_javaScriptEnabled = rawMap['javaScriptEnabled'];
    bool? _javaScriptEnabled;
    if (raw_javaScriptEnabled != null) {
      _javaScriptEnabled = _boundaryAs<bool>(
        raw_javaScriptEnabled,
        javaScriptEnabledPointer,
        violations,
      );
    }
    final Object? raw_javaScriptCanOpenWindowsAutomatically =
        rawMap['javaScriptCanOpenWindowsAutomatically'];
    bool? _javaScriptCanOpenWindowsAutomatically;
    if (raw_javaScriptCanOpenWindowsAutomatically != null) {
      _javaScriptCanOpenWindowsAutomatically = _boundaryAs<bool>(
        raw_javaScriptCanOpenWindowsAutomatically,
        javaScriptCanOpenWindowsAutomaticallyPointer,
        violations,
      );
    }
    final Object? raw_mediaPlaybackRequiresUserGesture =
        rawMap['mediaPlaybackRequiresUserGesture'];
    bool? _mediaPlaybackRequiresUserGesture;
    if (raw_mediaPlaybackRequiresUserGesture != null) {
      _mediaPlaybackRequiresUserGesture = _boundaryAs<bool>(
        raw_mediaPlaybackRequiresUserGesture,
        mediaPlaybackRequiresUserGesturePointer,
        violations,
      );
    }
    final Object? raw_minimumFontSize = rawMap['minimumFontSize'];
    int? _minimumFontSize;
    if (raw_minimumFontSize != null) {
      _minimumFontSize = _boundaryAs<int>(
        raw_minimumFontSize,
        minimumFontSizePointer,
        violations,
      );
    }
    final Object? raw_verticalScrollBarEnabled =
        rawMap['verticalScrollBarEnabled'];
    bool? _verticalScrollBarEnabled;
    if (raw_verticalScrollBarEnabled != null) {
      _verticalScrollBarEnabled = _boundaryAs<bool>(
        raw_verticalScrollBarEnabled,
        verticalScrollBarEnabledPointer,
        violations,
      );
    }
    final Object? raw_horizontalScrollBarEnabled =
        rawMap['horizontalScrollBarEnabled'];
    bool? _horizontalScrollBarEnabled;
    if (raw_horizontalScrollBarEnabled != null) {
      _horizontalScrollBarEnabled = _boundaryAs<bool>(
        raw_horizontalScrollBarEnabled,
        horizontalScrollBarEnabledPointer,
        violations,
      );
    }
    final Object? raw_resourceCustomSchemes = rawMap['resourceCustomSchemes'];
    List<String>? _resourceCustomSchemes;
    if (raw_resourceCustomSchemes != null) {
      final list_resourceCustomSchemes = _boundaryList(
        raw_resourceCustomSchemes,
        resourceCustomSchemesPointer,
        violations,
      );
      if (list_resourceCustomSchemes != null) {
        final decoded_resourceCustomSchemes = <String>[];
        for (var i = 0; i < list_resourceCustomSchemes.length; i++) {
          final path_resourceCustomSchemes =
              resourceCustomSchemesPointer + '[$i]';
          final element_resourceCustomSchemes = _boundaryAs<String>(
            list_resourceCustomSchemes[i],
            path_resourceCustomSchemes,
            violations,
          );
          if (element_resourceCustomSchemes != null) {
            decoded_resourceCustomSchemes.add(element_resourceCustomSchemes);
          }
        }
        _resourceCustomSchemes = decoded_resourceCustomSchemes;
      }
    }
    final Object? raw_contentBlockers = rawMap['contentBlockers'];
    List<ContentBlocker>? _contentBlockers;
    if (raw_contentBlockers != null) {
      final list_contentBlockers = _boundaryList(
        raw_contentBlockers,
        contentBlockersPointer,
        violations,
      );
      if (list_contentBlockers != null) {
        final decoded_contentBlockers = <ContentBlocker>[];
        for (var i = 0; i < list_contentBlockers.length; i++) {
          final path_contentBlockers = contentBlockersPointer + '[$i]';
          final element_contentBlockers = _boundaryAs<ContentBlocker>(
            list_contentBlockers[i],
            path_contentBlockers,
            violations,
          );
          if (element_contentBlockers != null) {
            decoded_contentBlockers.add(element_contentBlockers);
          }
        }
        _contentBlockers = decoded_contentBlockers;
      }
    }
    final Object? raw_preferredContentModeWire = rawMap['preferredContentMode'];
    Object? _preferredContentModeWire;
    if (raw_preferredContentModeWire != null) {
      _preferredContentModeWire = _boundaryAs<Object>(
        raw_preferredContentModeWire,
        preferredContentModeWirePointer,
        violations,
      );
    }
    final Object? raw_useShouldInterceptAjaxRequest =
        rawMap['useShouldInterceptAjaxRequest'];
    bool? _useShouldInterceptAjaxRequest;
    if (raw_useShouldInterceptAjaxRequest != null) {
      _useShouldInterceptAjaxRequest = _boundaryAs<bool>(
        raw_useShouldInterceptAjaxRequest,
        useShouldInterceptAjaxRequestPointer,
        violations,
      );
    }
    final Object? raw_interceptOnlyAsyncAjaxRequests =
        rawMap['interceptOnlyAsyncAjaxRequests'];
    bool? _interceptOnlyAsyncAjaxRequests;
    if (raw_interceptOnlyAsyncAjaxRequests != null) {
      _interceptOnlyAsyncAjaxRequests = _boundaryAs<bool>(
        raw_interceptOnlyAsyncAjaxRequests,
        interceptOnlyAsyncAjaxRequestsPointer,
        violations,
      );
    }
    final Object? raw_useShouldInterceptFetchRequest =
        rawMap['useShouldInterceptFetchRequest'];
    bool? _useShouldInterceptFetchRequest;
    if (raw_useShouldInterceptFetchRequest != null) {
      _useShouldInterceptFetchRequest = _boundaryAs<bool>(
        raw_useShouldInterceptFetchRequest,
        useShouldInterceptFetchRequestPointer,
        violations,
      );
    }
    final Object? raw_incognito = rawMap['incognito'];
    bool? _incognito;
    if (raw_incognito != null) {
      _incognito = _boundaryAs<bool>(
        raw_incognito,
        incognitoPointer,
        violations,
      );
    }
    final Object? raw_persistentStoreIdentifier =
        rawMap['persistentStoreIdentifier'];
    String? _persistentStoreIdentifier;
    if (raw_persistentStoreIdentifier != null) {
      _persistentStoreIdentifier = _boundaryAs<String>(
        raw_persistentStoreIdentifier,
        persistentStoreIdentifierPointer,
        violations,
      );
    }
    final Object? raw_cacheEnabled = rawMap['cacheEnabled'];
    bool? _cacheEnabled;
    if (raw_cacheEnabled != null) {
      _cacheEnabled = _boundaryAs<bool>(
        raw_cacheEnabled,
        cacheEnabledPointer,
        violations,
      );
    }
    final Object? raw_transparentBackground = rawMap['transparentBackground'];
    bool? _transparentBackground;
    if (raw_transparentBackground != null) {
      _transparentBackground = _boundaryAs<bool>(
        raw_transparentBackground,
        transparentBackgroundPointer,
        violations,
      );
    }
    final Object? raw_disableVerticalScroll = rawMap['disableVerticalScroll'];
    bool? _disableVerticalScroll;
    if (raw_disableVerticalScroll != null) {
      _disableVerticalScroll = _boundaryAs<bool>(
        raw_disableVerticalScroll,
        disableVerticalScrollPointer,
        violations,
      );
    }
    final Object? raw_disableHorizontalScroll =
        rawMap['disableHorizontalScroll'];
    bool? _disableHorizontalScroll;
    if (raw_disableHorizontalScroll != null) {
      _disableHorizontalScroll = _boundaryAs<bool>(
        raw_disableHorizontalScroll,
        disableHorizontalScrollPointer,
        violations,
      );
    }
    final Object? raw_disableContextMenu = rawMap['disableContextMenu'];
    bool? _disableContextMenu;
    if (raw_disableContextMenu != null) {
      _disableContextMenu = _boundaryAs<bool>(
        raw_disableContextMenu,
        disableContextMenuPointer,
        violations,
      );
    }
    final Object? raw_stylusHandwritingEnabled =
        rawMap['stylusHandwritingEnabled'];
    bool? _stylusHandwritingEnabled;
    if (raw_stylusHandwritingEnabled != null) {
      _stylusHandwritingEnabled = _boundaryAs<bool>(
        raw_stylusHandwritingEnabled,
        stylusHandwritingEnabledPointer,
        violations,
      );
    }
    final Object? raw_supportZoom = rawMap['supportZoom'];
    bool? _supportZoom;
    if (raw_supportZoom != null) {
      _supportZoom = _boundaryAs<bool>(
        raw_supportZoom,
        supportZoomPointer,
        violations,
      );
    }
    final Object? raw_allowFileAccessFromFileURLs =
        rawMap['allowFileAccessFromFileURLs'];
    bool? _allowFileAccessFromFileURLs;
    if (raw_allowFileAccessFromFileURLs != null) {
      _allowFileAccessFromFileURLs = _boundaryAs<bool>(
        raw_allowFileAccessFromFileURLs,
        allowFileAccessFromFileURLsPointer,
        violations,
      );
    }
    final Object? raw_allowUniversalAccessFromFileURLs =
        rawMap['allowUniversalAccessFromFileURLs'];
    bool? _allowUniversalAccessFromFileURLs;
    if (raw_allowUniversalAccessFromFileURLs != null) {
      _allowUniversalAccessFromFileURLs = _boundaryAs<bool>(
        raw_allowUniversalAccessFromFileURLs,
        allowUniversalAccessFromFileURLsPointer,
        violations,
      );
    }
    final Object? raw_builtInZoomControls = rawMap['builtInZoomControls'];
    bool? _builtInZoomControls;
    if (raw_builtInZoomControls != null) {
      _builtInZoomControls = _boundaryAs<bool>(
        raw_builtInZoomControls,
        builtInZoomControlsPointer,
        violations,
      );
    }
    final Object? raw_displayZoomControls = rawMap['displayZoomControls'];
    bool? _displayZoomControls;
    if (raw_displayZoomControls != null) {
      _displayZoomControls = _boundaryAs<bool>(
        raw_displayZoomControls,
        displayZoomControlsPointer,
        violations,
      );
    }
    final Object? raw_databaseEnabled = rawMap['databaseEnabled'];
    bool? _databaseEnabled;
    if (raw_databaseEnabled != null) {
      _databaseEnabled = _boundaryAs<bool>(
        raw_databaseEnabled,
        databaseEnabledPointer,
        violations,
      );
    }
    final Object? raw_domStorageEnabled = rawMap['domStorageEnabled'];
    bool? _domStorageEnabled;
    if (raw_domStorageEnabled != null) {
      _domStorageEnabled = _boundaryAs<bool>(
        raw_domStorageEnabled,
        domStorageEnabledPointer,
        violations,
      );
    }
    final Object? raw_useWideViewPort = rawMap['useWideViewPort'];
    bool? _useWideViewPort;
    if (raw_useWideViewPort != null) {
      _useWideViewPort = _boundaryAs<bool>(
        raw_useWideViewPort,
        useWideViewPortPointer,
        violations,
      );
    }
    final Object? raw_safeBrowsingEnabled = rawMap['safeBrowsingEnabled'];
    bool? _safeBrowsingEnabled;
    if (raw_safeBrowsingEnabled != null) {
      _safeBrowsingEnabled = _boundaryAs<bool>(
        raw_safeBrowsingEnabled,
        safeBrowsingEnabledPointer,
        violations,
      );
    }
    final Object? raw_mixedContentModeWire = rawMap['mixedContentMode'];
    Object? _mixedContentModeWire;
    if (raw_mixedContentModeWire != null) {
      _mixedContentModeWire = _boundaryAs<Object>(
        raw_mixedContentModeWire,
        mixedContentModeWirePointer,
        violations,
      );
    }
    final Object? raw_allowContentAccess = rawMap['allowContentAccess'];
    bool? _allowContentAccess;
    if (raw_allowContentAccess != null) {
      _allowContentAccess = _boundaryAs<bool>(
        raw_allowContentAccess,
        allowContentAccessPointer,
        violations,
      );
    }
    final Object? raw_allowFileAccess = rawMap['allowFileAccess'];
    bool? _allowFileAccess;
    if (raw_allowFileAccess != null) {
      _allowFileAccess = _boundaryAs<bool>(
        raw_allowFileAccess,
        allowFileAccessPointer,
        violations,
      );
    }
    final Object? raw_blockNetworkImage = rawMap['blockNetworkImage'];
    bool? _blockNetworkImage;
    if (raw_blockNetworkImage != null) {
      _blockNetworkImage = _boundaryAs<bool>(
        raw_blockNetworkImage,
        blockNetworkImagePointer,
        violations,
      );
    }
    final Object? raw_blockNetworkLoads = rawMap['blockNetworkLoads'];
    bool? _blockNetworkLoads;
    if (raw_blockNetworkLoads != null) {
      _blockNetworkLoads = _boundaryAs<bool>(
        raw_blockNetworkLoads,
        blockNetworkLoadsPointer,
        violations,
      );
    }
    final Object? raw_cacheModeWire = rawMap['cacheMode'];
    Object? _cacheModeWire;
    if (raw_cacheModeWire != null) {
      _cacheModeWire = _boundaryAs<Object>(
        raw_cacheModeWire,
        cacheModeWirePointer,
        violations,
      );
    }
    final Object? raw_cursiveFontFamily = rawMap['cursiveFontFamily'];
    String? _cursiveFontFamily;
    if (raw_cursiveFontFamily != null) {
      _cursiveFontFamily = _boundaryAs<String>(
        raw_cursiveFontFamily,
        cursiveFontFamilyPointer,
        violations,
      );
    }
    final Object? raw_defaultFixedFontSize = rawMap['defaultFixedFontSize'];
    int? _defaultFixedFontSize;
    if (raw_defaultFixedFontSize != null) {
      _defaultFixedFontSize = _boundaryAs<int>(
        raw_defaultFixedFontSize,
        defaultFixedFontSizePointer,
        violations,
      );
    }
    final Object? raw_defaultFontSize = rawMap['defaultFontSize'];
    int? _defaultFontSize;
    if (raw_defaultFontSize != null) {
      _defaultFontSize = _boundaryAs<int>(
        raw_defaultFontSize,
        defaultFontSizePointer,
        violations,
      );
    }
    final Object? raw_defaultTextEncodingName =
        rawMap['defaultTextEncodingName'];
    String? _defaultTextEncodingName;
    if (raw_defaultTextEncodingName != null) {
      _defaultTextEncodingName = _boundaryAs<String>(
        raw_defaultTextEncodingName,
        defaultTextEncodingNamePointer,
        violations,
      );
    }
    final Object? raw_disabledActionModeMenuItemsWire =
        rawMap['disabledActionModeMenuItems'];
    Object? _disabledActionModeMenuItemsWire;
    if (raw_disabledActionModeMenuItemsWire != null) {
      _disabledActionModeMenuItemsWire = _boundaryAs<Object>(
        raw_disabledActionModeMenuItemsWire,
        disabledActionModeMenuItemsWirePointer,
        violations,
      );
    }
    final Object? raw_fantasyFontFamily = rawMap['fantasyFontFamily'];
    String? _fantasyFontFamily;
    if (raw_fantasyFontFamily != null) {
      _fantasyFontFamily = _boundaryAs<String>(
        raw_fantasyFontFamily,
        fantasyFontFamilyPointer,
        violations,
      );
    }
    final Object? raw_fixedFontFamily = rawMap['fixedFontFamily'];
    String? _fixedFontFamily;
    if (raw_fixedFontFamily != null) {
      _fixedFontFamily = _boundaryAs<String>(
        raw_fixedFontFamily,
        fixedFontFamilyPointer,
        violations,
      );
    }
    final Object? raw_forceDarkWire = rawMap['forceDark'];
    Object? _forceDarkWire;
    if (raw_forceDarkWire != null) {
      _forceDarkWire = _boundaryAs<Object>(
        raw_forceDarkWire,
        forceDarkWirePointer,
        violations,
      );
    }
    final Object? raw_forceDarkStrategyWire = rawMap['forceDarkStrategy'];
    Object? _forceDarkStrategyWire;
    if (raw_forceDarkStrategyWire != null) {
      _forceDarkStrategyWire = _boundaryAs<Object>(
        raw_forceDarkStrategyWire,
        forceDarkStrategyWirePointer,
        violations,
      );
    }
    final Object? raw_geolocationEnabled = rawMap['geolocationEnabled'];
    bool? _geolocationEnabled;
    if (raw_geolocationEnabled != null) {
      _geolocationEnabled = _boundaryAs<bool>(
        raw_geolocationEnabled,
        geolocationEnabledPointer,
        violations,
      );
    }
    final Object? raw_layoutAlgorithm = rawMap['layoutAlgorithm'];
    LayoutAlgorithm? _layoutAlgorithm;
    if (raw_layoutAlgorithm != null) {
      _layoutAlgorithm = ZorphyPatchWire.enumByName<LayoutAlgorithm>(
        LayoutAlgorithm.values,
        raw_layoutAlgorithm,
        layoutAlgorithmPointer,
        violations,
      );
    }
    final Object? raw_loadWithOverviewMode = rawMap['loadWithOverviewMode'];
    bool? _loadWithOverviewMode;
    if (raw_loadWithOverviewMode != null) {
      _loadWithOverviewMode = _boundaryAs<bool>(
        raw_loadWithOverviewMode,
        loadWithOverviewModePointer,
        violations,
      );
    }
    final Object? raw_loadsImagesAutomatically =
        rawMap['loadsImagesAutomatically'];
    bool? _loadsImagesAutomatically;
    if (raw_loadsImagesAutomatically != null) {
      _loadsImagesAutomatically = _boundaryAs<bool>(
        raw_loadsImagesAutomatically,
        loadsImagesAutomaticallyPointer,
        violations,
      );
    }
    final Object? raw_minimumLogicalFontSize = rawMap['minimumLogicalFontSize'];
    int? _minimumLogicalFontSize;
    if (raw_minimumLogicalFontSize != null) {
      _minimumLogicalFontSize = _boundaryAs<int>(
        raw_minimumLogicalFontSize,
        minimumLogicalFontSizePointer,
        violations,
      );
    }
    final Object? raw_needInitialFocus = rawMap['needInitialFocus'];
    bool? _needInitialFocus;
    if (raw_needInitialFocus != null) {
      _needInitialFocus = _boundaryAs<bool>(
        raw_needInitialFocus,
        needInitialFocusPointer,
        violations,
      );
    }
    final Object? raw_offscreenPreRaster = rawMap['offscreenPreRaster'];
    bool? _offscreenPreRaster;
    if (raw_offscreenPreRaster != null) {
      _offscreenPreRaster = _boundaryAs<bool>(
        raw_offscreenPreRaster,
        offscreenPreRasterPointer,
        violations,
      );
    }
    final Object? raw_sansSerifFontFamily = rawMap['sansSerifFontFamily'];
    String? _sansSerifFontFamily;
    if (raw_sansSerifFontFamily != null) {
      _sansSerifFontFamily = _boundaryAs<String>(
        raw_sansSerifFontFamily,
        sansSerifFontFamilyPointer,
        violations,
      );
    }
    final Object? raw_serifFontFamily = rawMap['serifFontFamily'];
    String? _serifFontFamily;
    if (raw_serifFontFamily != null) {
      _serifFontFamily = _boundaryAs<String>(
        raw_serifFontFamily,
        serifFontFamilyPointer,
        violations,
      );
    }
    final Object? raw_standardFontFamily = rawMap['standardFontFamily'];
    String? _standardFontFamily;
    if (raw_standardFontFamily != null) {
      _standardFontFamily = _boundaryAs<String>(
        raw_standardFontFamily,
        standardFontFamilyPointer,
        violations,
      );
    }
    final Object? raw_saveFormData = rawMap['saveFormData'];
    bool? _saveFormData;
    if (raw_saveFormData != null) {
      _saveFormData = _boundaryAs<bool>(
        raw_saveFormData,
        saveFormDataPointer,
        violations,
      );
    }
    final Object? raw_thirdPartyCookiesEnabled =
        rawMap['thirdPartyCookiesEnabled'];
    bool? _thirdPartyCookiesEnabled;
    if (raw_thirdPartyCookiesEnabled != null) {
      _thirdPartyCookiesEnabled = _boundaryAs<bool>(
        raw_thirdPartyCookiesEnabled,
        thirdPartyCookiesEnabledPointer,
        violations,
      );
    }
    final Object? raw_hardwareAcceleration = rawMap['hardwareAcceleration'];
    bool? _hardwareAcceleration;
    if (raw_hardwareAcceleration != null) {
      _hardwareAcceleration = _boundaryAs<bool>(
        raw_hardwareAcceleration,
        hardwareAccelerationPointer,
        violations,
      );
    }
    final Object? raw_initialScale = rawMap['initialScale'];
    int? _initialScale;
    if (raw_initialScale != null) {
      _initialScale = _boundaryAs<int>(
        raw_initialScale,
        initialScalePointer,
        violations,
      );
    }
    final Object? raw_supportMultipleWindows = rawMap['supportMultipleWindows'];
    bool? _supportMultipleWindows;
    if (raw_supportMultipleWindows != null) {
      _supportMultipleWindows = _boundaryAs<bool>(
        raw_supportMultipleWindows,
        supportMultipleWindowsPointer,
        violations,
      );
    }
    final Object? raw_regexToCancelSubFramesLoading =
        rawMap['regexToCancelSubFramesLoading'];
    String? _regexToCancelSubFramesLoading;
    if (raw_regexToCancelSubFramesLoading != null) {
      _regexToCancelSubFramesLoading = _boundaryAs<String>(
        raw_regexToCancelSubFramesLoading,
        regexToCancelSubFramesLoadingPointer,
        violations,
      );
    }
    final Object? raw_regexToCancelOverrideUrlLoading =
        rawMap['regexToCancelOverrideUrlLoading'];
    String? _regexToCancelOverrideUrlLoading;
    if (raw_regexToCancelOverrideUrlLoading != null) {
      _regexToCancelOverrideUrlLoading = _boundaryAs<String>(
        raw_regexToCancelOverrideUrlLoading,
        regexToCancelOverrideUrlLoadingPointer,
        violations,
      );
    }
    final Object? raw_useHybridComposition = rawMap['useHybridComposition'];
    bool? _useHybridComposition;
    if (raw_useHybridComposition != null) {
      _useHybridComposition = _boundaryAs<bool>(
        raw_useHybridComposition,
        useHybridCompositionPointer,
        violations,
      );
    }
    final Object? raw_useShouldInterceptRequest =
        rawMap['useShouldInterceptRequest'];
    bool? _useShouldInterceptRequest;
    if (raw_useShouldInterceptRequest != null) {
      _useShouldInterceptRequest = _boundaryAs<bool>(
        raw_useShouldInterceptRequest,
        useShouldInterceptRequestPointer,
        violations,
      );
    }
    final Object? raw_useOnRenderProcessGone = rawMap['useOnRenderProcessGone'];
    bool? _useOnRenderProcessGone;
    if (raw_useOnRenderProcessGone != null) {
      _useOnRenderProcessGone = _boundaryAs<bool>(
        raw_useOnRenderProcessGone,
        useOnRenderProcessGonePointer,
        violations,
      );
    }
    final Object? raw_overScrollModeWire = rawMap['overScrollMode'];
    Object? _overScrollModeWire;
    if (raw_overScrollModeWire != null) {
      _overScrollModeWire = _boundaryAs<Object>(
        raw_overScrollModeWire,
        overScrollModeWirePointer,
        violations,
      );
    }
    final Object? raw_networkAvailable = rawMap['networkAvailable'];
    bool? _networkAvailable;
    if (raw_networkAvailable != null) {
      _networkAvailable = _boundaryAs<bool>(
        raw_networkAvailable,
        networkAvailablePointer,
        violations,
      );
    }
    final Object? raw_scrollBarStyleWire = rawMap['scrollBarStyle'];
    Object? _scrollBarStyleWire;
    if (raw_scrollBarStyleWire != null) {
      _scrollBarStyleWire = _boundaryAs<Object>(
        raw_scrollBarStyleWire,
        scrollBarStyleWirePointer,
        violations,
      );
    }
    final Object? raw_verticalScrollbarPositionWire =
        rawMap['verticalScrollbarPosition'];
    Object? _verticalScrollbarPositionWire;
    if (raw_verticalScrollbarPositionWire != null) {
      _verticalScrollbarPositionWire = _boundaryAs<Object>(
        raw_verticalScrollbarPositionWire,
        verticalScrollbarPositionWirePointer,
        violations,
      );
    }
    final Object? raw_scrollBarDefaultDelayBeforeFade =
        rawMap['scrollBarDefaultDelayBeforeFade'];
    int? _scrollBarDefaultDelayBeforeFade;
    if (raw_scrollBarDefaultDelayBeforeFade != null) {
      _scrollBarDefaultDelayBeforeFade = _boundaryAs<int>(
        raw_scrollBarDefaultDelayBeforeFade,
        scrollBarDefaultDelayBeforeFadePointer,
        violations,
      );
    }
    final Object? raw_scrollbarFadingEnabled = rawMap['scrollbarFadingEnabled'];
    bool? _scrollbarFadingEnabled;
    if (raw_scrollbarFadingEnabled != null) {
      _scrollbarFadingEnabled = _boundaryAs<bool>(
        raw_scrollbarFadingEnabled,
        scrollbarFadingEnabledPointer,
        violations,
      );
    }
    final Object? raw_scrollBarFadeDuration = rawMap['scrollBarFadeDuration'];
    int? _scrollBarFadeDuration;
    if (raw_scrollBarFadeDuration != null) {
      _scrollBarFadeDuration = _boundaryAs<int>(
        raw_scrollBarFadeDuration,
        scrollBarFadeDurationPointer,
        violations,
      );
    }
    final Object? raw_rendererPriorityPolicy = rawMap['rendererPriorityPolicy'];
    RendererPriorityPolicy? _rendererPriorityPolicy;
    if (raw_rendererPriorityPolicy != null) {
      final map_rendererPriorityPolicy = _boundaryObject(
        raw_rendererPriorityPolicy,
        rendererPriorityPolicyPointer,
        violations,
      );
      if (map_rendererPriorityPolicy != null) {
        RendererPriorityPolicy.fromWire(
          map_rendererPriorityPolicy,
          mode: mode,
          depth: depth + 1,
          maxDepth: maxDepth,
        ).fold(
          (value) {
            _rendererPriorityPolicy = value;
          },
          (error) => violations.addAll(
            _boundaryPrefix(error.violations, rendererPriorityPolicyPointer),
          ),
        );
      }
    }
    final Object? raw_disableDefaultErrorPage =
        rawMap['disableDefaultErrorPage'];
    bool? _disableDefaultErrorPage;
    if (raw_disableDefaultErrorPage != null) {
      _disableDefaultErrorPage = _boundaryAs<bool>(
        raw_disableDefaultErrorPage,
        disableDefaultErrorPagePointer,
        violations,
      );
    }
    final Object? raw_verticalScrollbarThumbColorWire =
        rawMap['verticalScrollbarThumbColor'];
    Object? _verticalScrollbarThumbColorWire;
    if (raw_verticalScrollbarThumbColorWire != null) {
      _verticalScrollbarThumbColorWire = _boundaryAs<Object>(
        raw_verticalScrollbarThumbColorWire,
        verticalScrollbarThumbColorWirePointer,
        violations,
      );
    }
    final Object? raw_verticalScrollbarTrackColorWire =
        rawMap['verticalScrollbarTrackColor'];
    Object? _verticalScrollbarTrackColorWire;
    if (raw_verticalScrollbarTrackColorWire != null) {
      _verticalScrollbarTrackColorWire = _boundaryAs<Object>(
        raw_verticalScrollbarTrackColorWire,
        verticalScrollbarTrackColorWirePointer,
        violations,
      );
    }
    final Object? raw_horizontalScrollbarThumbColorWire =
        rawMap['horizontalScrollbarThumbColor'];
    Object? _horizontalScrollbarThumbColorWire;
    if (raw_horizontalScrollbarThumbColorWire != null) {
      _horizontalScrollbarThumbColorWire = _boundaryAs<Object>(
        raw_horizontalScrollbarThumbColorWire,
        horizontalScrollbarThumbColorWirePointer,
        violations,
      );
    }
    final Object? raw_horizontalScrollbarTrackColorWire =
        rawMap['horizontalScrollbarTrackColor'];
    Object? _horizontalScrollbarTrackColorWire;
    if (raw_horizontalScrollbarTrackColorWire != null) {
      _horizontalScrollbarTrackColorWire = _boundaryAs<Object>(
        raw_horizontalScrollbarTrackColorWire,
        horizontalScrollbarTrackColorWirePointer,
        violations,
      );
    }
    final Object? raw_algorithmicDarkeningAllowed =
        rawMap['algorithmicDarkeningAllowed'];
    bool? _algorithmicDarkeningAllowed;
    if (raw_algorithmicDarkeningAllowed != null) {
      _algorithmicDarkeningAllowed = _boundaryAs<bool>(
        raw_algorithmicDarkeningAllowed,
        algorithmicDarkeningAllowedPointer,
        violations,
      );
    }
    final Object? raw_paymentRequestEnabled = rawMap['paymentRequestEnabled'];
    bool? _paymentRequestEnabled;
    if (raw_paymentRequestEnabled != null) {
      _paymentRequestEnabled = _boundaryAs<bool>(
        raw_paymentRequestEnabled,
        paymentRequestEnabledPointer,
        violations,
      );
    }
    final Object? raw_webAuthenticationSupportWire =
        rawMap['webAuthenticationSupport'];
    Object? _webAuthenticationSupportWire;
    if (raw_webAuthenticationSupportWire != null) {
      _webAuthenticationSupportWire = _boundaryAs<Object>(
        raw_webAuthenticationSupportWire,
        webAuthenticationSupportWirePointer,
        violations,
      );
    }
    final Object? raw_enterpriseAuthenticationAppLinkPolicyEnabled =
        rawMap['enterpriseAuthenticationAppLinkPolicyEnabled'];
    bool? _enterpriseAuthenticationAppLinkPolicyEnabled;
    if (raw_enterpriseAuthenticationAppLinkPolicyEnabled != null) {
      _enterpriseAuthenticationAppLinkPolicyEnabled = _boundaryAs<bool>(
        raw_enterpriseAuthenticationAppLinkPolicyEnabled,
        enterpriseAuthenticationAppLinkPolicyEnabledPointer,
        violations,
      );
    }
    final Object? raw_defaultVideoPosterWire = rawMap['defaultVideoPoster'];
    Object? _defaultVideoPosterWire;
    if (raw_defaultVideoPosterWire != null) {
      _defaultVideoPosterWire = _boundaryAs<Object>(
        raw_defaultVideoPosterWire,
        defaultVideoPosterWirePointer,
        violations,
      );
    }
    final Object? raw_requestedWithHeaderOriginAllowList =
        rawMap['requestedWithHeaderOriginAllowList'];
    Set<String>? _requestedWithHeaderOriginAllowList;
    if (raw_requestedWithHeaderOriginAllowList != null) {
      final list_requestedWithHeaderOriginAllowList = _boundaryList(
        raw_requestedWithHeaderOriginAllowList,
        requestedWithHeaderOriginAllowListPointer,
        violations,
      );
      if (list_requestedWithHeaderOriginAllowList != null) {
        final decoded_requestedWithHeaderOriginAllowList = <String>{};
        for (
          var i = 0;
          i < list_requestedWithHeaderOriginAllowList.length;
          i++
        ) {
          final path_requestedWithHeaderOriginAllowList =
              requestedWithHeaderOriginAllowListPointer + '[$i]';
          final element_requestedWithHeaderOriginAllowList =
              _boundaryAs<String>(
                list_requestedWithHeaderOriginAllowList[i],
                path_requestedWithHeaderOriginAllowList,
                violations,
              );
          if (element_requestedWithHeaderOriginAllowList != null) {
            _boundarySetAdd(
              decoded_requestedWithHeaderOriginAllowList,
              element_requestedWithHeaderOriginAllowList,
              path_requestedWithHeaderOriginAllowList,
              violations,
              mode == ZorphyWireMode.strict,
            );
          }
        }
        _requestedWithHeaderOriginAllowList =
            decoded_requestedWithHeaderOriginAllowList;
      }
    }
    final Object? raw_disallowOverScroll = rawMap['disallowOverScroll'];
    bool? _disallowOverScroll;
    if (raw_disallowOverScroll != null) {
      _disallowOverScroll = _boundaryAs<bool>(
        raw_disallowOverScroll,
        disallowOverScrollPointer,
        violations,
      );
    }
    final Object? raw_enableViewportScale = rawMap['enableViewportScale'];
    bool? _enableViewportScale;
    if (raw_enableViewportScale != null) {
      _enableViewportScale = _boundaryAs<bool>(
        raw_enableViewportScale,
        enableViewportScalePointer,
        violations,
      );
    }
    final Object? raw_suppressesIncrementalRendering =
        rawMap['suppressesIncrementalRendering'];
    bool? _suppressesIncrementalRendering;
    if (raw_suppressesIncrementalRendering != null) {
      _suppressesIncrementalRendering = _boundaryAs<bool>(
        raw_suppressesIncrementalRendering,
        suppressesIncrementalRenderingPointer,
        violations,
      );
    }
    final Object? raw_allowsAirPlayForMediaPlayback =
        rawMap['allowsAirPlayForMediaPlayback'];
    bool? _allowsAirPlayForMediaPlayback;
    if (raw_allowsAirPlayForMediaPlayback != null) {
      _allowsAirPlayForMediaPlayback = _boundaryAs<bool>(
        raw_allowsAirPlayForMediaPlayback,
        allowsAirPlayForMediaPlaybackPointer,
        violations,
      );
    }
    final Object? raw_allowsBackForwardNavigationGestures =
        rawMap['allowsBackForwardNavigationGestures'];
    bool? _allowsBackForwardNavigationGestures;
    if (raw_allowsBackForwardNavigationGestures != null) {
      _allowsBackForwardNavigationGestures = _boundaryAs<bool>(
        raw_allowsBackForwardNavigationGestures,
        allowsBackForwardNavigationGesturesPointer,
        violations,
      );
    }
    final Object? raw_allowsLinkPreview = rawMap['allowsLinkPreview'];
    bool? _allowsLinkPreview;
    if (raw_allowsLinkPreview != null) {
      _allowsLinkPreview = _boundaryAs<bool>(
        raw_allowsLinkPreview,
        allowsLinkPreviewPointer,
        violations,
      );
    }
    final Object? raw_ignoresViewportScaleLimits =
        rawMap['ignoresViewportScaleLimits'];
    bool? _ignoresViewportScaleLimits;
    if (raw_ignoresViewportScaleLimits != null) {
      _ignoresViewportScaleLimits = _boundaryAs<bool>(
        raw_ignoresViewportScaleLimits,
        ignoresViewportScaleLimitsPointer,
        violations,
      );
    }
    final Object? raw_allowsInlineMediaPlayback =
        rawMap['allowsInlineMediaPlayback'];
    bool? _allowsInlineMediaPlayback;
    if (raw_allowsInlineMediaPlayback != null) {
      _allowsInlineMediaPlayback = _boundaryAs<bool>(
        raw_allowsInlineMediaPlayback,
        allowsInlineMediaPlaybackPointer,
        violations,
      );
    }
    final Object? raw_allowsPictureInPictureMediaPlayback =
        rawMap['allowsPictureInPictureMediaPlayback'];
    bool? _allowsPictureInPictureMediaPlayback;
    if (raw_allowsPictureInPictureMediaPlayback != null) {
      _allowsPictureInPictureMediaPlayback = _boundaryAs<bool>(
        raw_allowsPictureInPictureMediaPlayback,
        allowsPictureInPictureMediaPlaybackPointer,
        violations,
      );
    }
    final Object? raw_isFraudulentWebsiteWarningEnabled =
        rawMap['isFraudulentWebsiteWarningEnabled'];
    bool? _isFraudulentWebsiteWarningEnabled;
    if (raw_isFraudulentWebsiteWarningEnabled != null) {
      _isFraudulentWebsiteWarningEnabled = _boundaryAs<bool>(
        raw_isFraudulentWebsiteWarningEnabled,
        isFraudulentWebsiteWarningEnabledPointer,
        violations,
      );
    }
    final Object? raw_selectionGranularity = rawMap['selectionGranularity'];
    SelectionGranularity? _selectionGranularity;
    if (raw_selectionGranularity != null) {
      _selectionGranularity = ZorphyPatchWire.enumByName<SelectionGranularity>(
        SelectionGranularity.values,
        raw_selectionGranularity,
        selectionGranularityPointer,
        violations,
      );
    }
    final Object? raw_dataDetectorTypes = rawMap['dataDetectorTypes'];
    List<DataDetectorTypes>? _dataDetectorTypes;
    if (raw_dataDetectorTypes != null) {
      final list_dataDetectorTypes = _boundaryList(
        raw_dataDetectorTypes,
        dataDetectorTypesPointer,
        violations,
      );
      if (list_dataDetectorTypes != null) {
        final decoded_dataDetectorTypes = <DataDetectorTypes>[];
        for (var i = 0; i < list_dataDetectorTypes.length; i++) {
          final path_dataDetectorTypes = dataDetectorTypesPointer + '[$i]';
          final element_dataDetectorTypes =
              ZorphyPatchWire.enumByName<DataDetectorTypes>(
                DataDetectorTypes.values,
                list_dataDetectorTypes[i],
                path_dataDetectorTypes,
                violations,
              );
          if (element_dataDetectorTypes != null) {
            decoded_dataDetectorTypes.add(element_dataDetectorTypes);
          }
        }
        _dataDetectorTypes = decoded_dataDetectorTypes;
      }
    }
    final Object? raw_sharedCookiesEnabled = rawMap['sharedCookiesEnabled'];
    bool? _sharedCookiesEnabled;
    if (raw_sharedCookiesEnabled != null) {
      _sharedCookiesEnabled = _boundaryAs<bool>(
        raw_sharedCookiesEnabled,
        sharedCookiesEnabledPointer,
        violations,
      );
    }
    final Object? raw_automaticallyAdjustsScrollIndicatorInsets =
        rawMap['automaticallyAdjustsScrollIndicatorInsets'];
    bool? _automaticallyAdjustsScrollIndicatorInsets;
    if (raw_automaticallyAdjustsScrollIndicatorInsets != null) {
      _automaticallyAdjustsScrollIndicatorInsets = _boundaryAs<bool>(
        raw_automaticallyAdjustsScrollIndicatorInsets,
        automaticallyAdjustsScrollIndicatorInsetsPointer,
        violations,
      );
    }
    final Object? raw_accessibilityIgnoresInvertColors =
        rawMap['accessibilityIgnoresInvertColors'];
    bool? _accessibilityIgnoresInvertColors;
    if (raw_accessibilityIgnoresInvertColors != null) {
      _accessibilityIgnoresInvertColors = _boundaryAs<bool>(
        raw_accessibilityIgnoresInvertColors,
        accessibilityIgnoresInvertColorsPointer,
        violations,
      );
    }
    final Object? raw_decelerationRate = rawMap['decelerationRate'];
    ScrollViewDecelerationRate? _decelerationRate;
    if (raw_decelerationRate != null) {
      _decelerationRate =
          ZorphyPatchWire.enumByName<ScrollViewDecelerationRate>(
            ScrollViewDecelerationRate.values,
            raw_decelerationRate,
            decelerationRatePointer,
            violations,
          );
    }
    final Object? raw_alwaysBounceVertical = rawMap['alwaysBounceVertical'];
    bool? _alwaysBounceVertical;
    if (raw_alwaysBounceVertical != null) {
      _alwaysBounceVertical = _boundaryAs<bool>(
        raw_alwaysBounceVertical,
        alwaysBounceVerticalPointer,
        violations,
      );
    }
    final Object? raw_alwaysBounceHorizontal = rawMap['alwaysBounceHorizontal'];
    bool? _alwaysBounceHorizontal;
    if (raw_alwaysBounceHorizontal != null) {
      _alwaysBounceHorizontal = _boundaryAs<bool>(
        raw_alwaysBounceHorizontal,
        alwaysBounceHorizontalPointer,
        violations,
      );
    }
    final Object? raw_bouncesHorizontally = rawMap['bouncesHorizontally'];
    bool? _bouncesHorizontally;
    if (raw_bouncesHorizontally != null) {
      _bouncesHorizontally = _boundaryAs<bool>(
        raw_bouncesHorizontally,
        bouncesHorizontallyPointer,
        violations,
      );
    }
    final Object? raw_bouncesVertically = rawMap['bouncesVertically'];
    bool? _bouncesVertically;
    if (raw_bouncesVertically != null) {
      _bouncesVertically = _boundaryAs<bool>(
        raw_bouncesVertically,
        bouncesVerticallyPointer,
        violations,
      );
    }
    final Object? raw_scrollsToTop = rawMap['scrollsToTop'];
    bool? _scrollsToTop;
    if (raw_scrollsToTop != null) {
      _scrollsToTop = _boundaryAs<bool>(
        raw_scrollsToTop,
        scrollsToTopPointer,
        violations,
      );
    }
    final Object? raw_isPagingEnabled = rawMap['isPagingEnabled'];
    bool? _isPagingEnabled;
    if (raw_isPagingEnabled != null) {
      _isPagingEnabled = _boundaryAs<bool>(
        raw_isPagingEnabled,
        isPagingEnabledPointer,
        violations,
      );
    }
    final Object? raw_maximumZoomScale = rawMap['maximumZoomScale'];
    double? _maximumZoomScale;
    if (raw_maximumZoomScale != null) {
      _maximumZoomScale = _boundaryDouble(
        raw_maximumZoomScale,
        maximumZoomScalePointer,
        violations,
      );
    }
    final Object? raw_minimumZoomScale = rawMap['minimumZoomScale'];
    double? _minimumZoomScale;
    if (raw_minimumZoomScale != null) {
      _minimumZoomScale = _boundaryDouble(
        raw_minimumZoomScale,
        minimumZoomScalePointer,
        violations,
      );
    }
    final Object? raw_contentInsetAdjustmentBehavior =
        rawMap['contentInsetAdjustmentBehavior'];
    ScrollViewContentInsetAdjustmentBehavior? _contentInsetAdjustmentBehavior;
    if (raw_contentInsetAdjustmentBehavior != null) {
      _contentInsetAdjustmentBehavior =
          ZorphyPatchWire.enumByName<ScrollViewContentInsetAdjustmentBehavior>(
            ScrollViewContentInsetAdjustmentBehavior.values,
            raw_contentInsetAdjustmentBehavior,
            contentInsetAdjustmentBehaviorPointer,
            violations,
          );
    }
    final Object? raw_isDirectionalLockEnabled =
        rawMap['isDirectionalLockEnabled'];
    bool? _isDirectionalLockEnabled;
    if (raw_isDirectionalLockEnabled != null) {
      _isDirectionalLockEnabled = _boundaryAs<bool>(
        raw_isDirectionalLockEnabled,
        isDirectionalLockEnabledPointer,
        violations,
      );
    }
    final Object? raw_mediaType = rawMap['mediaType'];
    String? _mediaType;
    if (raw_mediaType != null) {
      _mediaType = _boundaryAs<String>(
        raw_mediaType,
        mediaTypePointer,
        violations,
      );
    }
    final Object? raw_pageZoom = rawMap['pageZoom'];
    double? _pageZoom;
    if (raw_pageZoom != null) {
      _pageZoom = _boundaryDouble(raw_pageZoom, pageZoomPointer, violations);
    }
    final Object? raw_limitsNavigationsToAppBoundDomains =
        rawMap['limitsNavigationsToAppBoundDomains'];
    bool? _limitsNavigationsToAppBoundDomains;
    if (raw_limitsNavigationsToAppBoundDomains != null) {
      _limitsNavigationsToAppBoundDomains = _boundaryAs<bool>(
        raw_limitsNavigationsToAppBoundDomains,
        limitsNavigationsToAppBoundDomainsPointer,
        violations,
      );
    }
    final Object? raw_useOnNavigationResponse =
        rawMap['useOnNavigationResponse'];
    bool? _useOnNavigationResponse;
    if (raw_useOnNavigationResponse != null) {
      _useOnNavigationResponse = _boundaryAs<bool>(
        raw_useOnNavigationResponse,
        useOnNavigationResponsePointer,
        violations,
      );
    }
    final Object? raw_applePayAPIEnabled = rawMap['applePayAPIEnabled'];
    bool? _applePayAPIEnabled;
    if (raw_applePayAPIEnabled != null) {
      _applePayAPIEnabled = _boundaryAs<bool>(
        raw_applePayAPIEnabled,
        applePayAPIEnabledPointer,
        violations,
      );
    }
    final Object? raw_allowingReadAccessToWire = rawMap['allowingReadAccessTo'];
    Object? _allowingReadAccessToWire;
    if (raw_allowingReadAccessToWire != null) {
      _allowingReadAccessToWire = _boundaryAs<Object>(
        raw_allowingReadAccessToWire,
        allowingReadAccessToWirePointer,
        violations,
      );
    }
    final Object? raw_disableLongPressContextMenuOnLinks =
        rawMap['disableLongPressContextMenuOnLinks'];
    bool? _disableLongPressContextMenuOnLinks;
    if (raw_disableLongPressContextMenuOnLinks != null) {
      _disableLongPressContextMenuOnLinks = _boundaryAs<bool>(
        raw_disableLongPressContextMenuOnLinks,
        disableLongPressContextMenuOnLinksPointer,
        violations,
      );
    }
    final Object? raw_disableInputAccessoryView =
        rawMap['disableInputAccessoryView'];
    bool? _disableInputAccessoryView;
    if (raw_disableInputAccessoryView != null) {
      _disableInputAccessoryView = _boundaryAs<bool>(
        raw_disableInputAccessoryView,
        disableInputAccessoryViewPointer,
        violations,
      );
    }
    final Object? raw_underPageBackgroundColorWire =
        rawMap['underPageBackgroundColor'];
    Object? _underPageBackgroundColorWire;
    if (raw_underPageBackgroundColorWire != null) {
      _underPageBackgroundColorWire = _boundaryAs<Object>(
        raw_underPageBackgroundColorWire,
        underPageBackgroundColorWirePointer,
        violations,
      );
    }
    final Object? raw_isTextInteractionEnabled =
        rawMap['isTextInteractionEnabled'];
    bool? _isTextInteractionEnabled;
    if (raw_isTextInteractionEnabled != null) {
      _isTextInteractionEnabled = _boundaryAs<bool>(
        raw_isTextInteractionEnabled,
        isTextInteractionEnabledPointer,
        violations,
      );
    }
    final Object? raw_isSiteSpecificQuirksModeEnabled =
        rawMap['isSiteSpecificQuirksModeEnabled'];
    bool? _isSiteSpecificQuirksModeEnabled;
    if (raw_isSiteSpecificQuirksModeEnabled != null) {
      _isSiteSpecificQuirksModeEnabled = _boundaryAs<bool>(
        raw_isSiteSpecificQuirksModeEnabled,
        isSiteSpecificQuirksModeEnabledPointer,
        violations,
      );
    }
    final Object? raw_upgradeKnownHostsToHTTPS =
        rawMap['upgradeKnownHostsToHTTPS'];
    bool? _upgradeKnownHostsToHTTPS;
    if (raw_upgradeKnownHostsToHTTPS != null) {
      _upgradeKnownHostsToHTTPS = _boundaryAs<bool>(
        raw_upgradeKnownHostsToHTTPS,
        upgradeKnownHostsToHTTPSPointer,
        violations,
      );
    }
    final Object? raw_isElementFullscreenEnabled =
        rawMap['isElementFullscreenEnabled'];
    bool? _isElementFullscreenEnabled;
    if (raw_isElementFullscreenEnabled != null) {
      _isElementFullscreenEnabled = _boundaryAs<bool>(
        raw_isElementFullscreenEnabled,
        isElementFullscreenEnabledPointer,
        violations,
      );
    }
    final Object? raw_isFindInteractionEnabled =
        rawMap['isFindInteractionEnabled'];
    bool? _isFindInteractionEnabled;
    if (raw_isFindInteractionEnabled != null) {
      _isFindInteractionEnabled = _boundaryAs<bool>(
        raw_isFindInteractionEnabled,
        isFindInteractionEnabledPointer,
        violations,
      );
    }
    final Object? raw_minimumViewportInsetWire = rawMap['minimumViewportInset'];
    Object? _minimumViewportInsetWire;
    if (raw_minimumViewportInsetWire != null) {
      _minimumViewportInsetWire = _boundaryAs<Object>(
        raw_minimumViewportInsetWire,
        minimumViewportInsetWirePointer,
        violations,
      );
    }
    final Object? raw_maximumViewportInsetWire = rawMap['maximumViewportInset'];
    Object? _maximumViewportInsetWire;
    if (raw_maximumViewportInsetWire != null) {
      _maximumViewportInsetWire = _boundaryAs<Object>(
        raw_maximumViewportInsetWire,
        maximumViewportInsetWirePointer,
        violations,
      );
    }
    final Object? raw_isInspectable = rawMap['isInspectable'];
    bool? _isInspectable;
    if (raw_isInspectable != null) {
      _isInspectable = _boundaryAs<bool>(
        raw_isInspectable,
        isInspectablePointer,
        violations,
      );
    }
    final Object? raw_shouldPrintBackgrounds = rawMap['shouldPrintBackgrounds'];
    bool? _shouldPrintBackgrounds;
    if (raw_shouldPrintBackgrounds != null) {
      _shouldPrintBackgrounds = _boundaryAs<bool>(
        raw_shouldPrintBackgrounds,
        shouldPrintBackgroundsPointer,
        violations,
      );
    }
    final Object? raw_allowBackgroundAudioPlaying =
        rawMap['allowBackgroundAudioPlaying'];
    bool? _allowBackgroundAudioPlaying;
    if (raw_allowBackgroundAudioPlaying != null) {
      _allowBackgroundAudioPlaying = _boundaryAs<bool>(
        raw_allowBackgroundAudioPlaying,
        allowBackgroundAudioPlayingPointer,
        violations,
      );
    }
    final Object? raw_webViewAssetLoader = rawMap['webViewAssetLoader'];
    WebViewAssetLoader? _webViewAssetLoader;
    if (raw_webViewAssetLoader != null) {
      final map_webViewAssetLoader = _boundaryObject(
        raw_webViewAssetLoader,
        webViewAssetLoaderPointer,
        violations,
      );
      if (map_webViewAssetLoader != null) {
        WebViewAssetLoader.fromWire(
          map_webViewAssetLoader,
          mode: mode,
          depth: depth + 1,
          maxDepth: maxDepth,
        ).fold(
          (value) {
            _webViewAssetLoader = value;
          },
          (error) => violations.addAll(
            _boundaryPrefix(error.violations, webViewAssetLoaderPointer),
          ),
        );
      }
    }
    final Object? raw_iframeAllow = rawMap['iframeAllow'];
    String? _iframeAllow;
    if (raw_iframeAllow != null) {
      _iframeAllow = _boundaryAs<String>(
        raw_iframeAllow,
        iframeAllowPointer,
        violations,
      );
    }
    final Object? raw_iframeAllowFullscreen = rawMap['iframeAllowFullscreen'];
    bool? _iframeAllowFullscreen;
    if (raw_iframeAllowFullscreen != null) {
      _iframeAllowFullscreen = _boundaryAs<bool>(
        raw_iframeAllowFullscreen,
        iframeAllowFullscreenPointer,
        violations,
      );
    }
    final Object? raw_iframeSandboxWire = rawMap['iframeSandbox'];
    Object? _iframeSandboxWire;
    if (raw_iframeSandboxWire != null) {
      _iframeSandboxWire = _boundaryAs<Object>(
        raw_iframeSandboxWire,
        iframeSandboxWirePointer,
        violations,
      );
    }
    final Object? raw_iframeReferrerPolicy = rawMap['iframeReferrerPolicy'];
    ReferrerPolicy? _iframeReferrerPolicy;
    if (raw_iframeReferrerPolicy != null) {
      _iframeReferrerPolicy = ZorphyPatchWire.enumByName<ReferrerPolicy>(
        ReferrerPolicy.values,
        raw_iframeReferrerPolicy,
        iframeReferrerPolicyPointer,
        violations,
      );
    }
    final Object? raw_iframeName = rawMap['iframeName'];
    String? _iframeName;
    if (raw_iframeName != null) {
      _iframeName = _boundaryAs<String>(
        raw_iframeName,
        iframeNamePointer,
        violations,
      );
    }
    final Object? raw_iframeCsp = rawMap['iframeCsp'];
    String? _iframeCsp;
    if (raw_iframeCsp != null) {
      _iframeCsp = _boundaryAs<String>(
        raw_iframeCsp,
        iframeCspPointer,
        violations,
      );
    }
    final Object? raw_dismissDialogues = rawMap['dismissDialogues'];
    bool? _dismissDialogues;
    if (raw_dismissDialogues != null) {
      _dismissDialogues = _boundaryAs<bool>(
        raw_dismissDialogues,
        dismissDialoguesPointer,
        violations,
      );
    }
    final Object? raw_consoleLogEnabled = rawMap['consoleLogEnabled'];
    bool? _consoleLogEnabled;
    if (raw_consoleLogEnabled != null) {
      _consoleLogEnabled = _boundaryAs<bool>(
        raw_consoleLogEnabled,
        consoleLogEnabledPointer,
        violations,
      );
    }
    final Object? raw_passkeyBridgeEnabled = rawMap['passkeyBridgeEnabled'];
    bool? _passkeyBridgeEnabled;
    if (raw_passkeyBridgeEnabled != null) {
      _passkeyBridgeEnabled = _boundaryAs<bool>(
        raw_passkeyBridgeEnabled,
        passkeyBridgeEnabledPointer,
        violations,
      );
    }
    final Object? raw_insetsForWebContentToIgnoreWire =
        rawMap['insetsForWebContentToIgnore'];
    Object? _insetsForWebContentToIgnoreWire;
    if (raw_insetsForWebContentToIgnoreWire != null) {
      _insetsForWebContentToIgnoreWire = _boundaryAs<Object>(
        raw_insetsForWebContentToIgnoreWire,
        insetsForWebContentToIgnoreWirePointer,
        violations,
      );
    }
    final Object? raw_useNetworkCapture = rawMap['useNetworkCapture'];
    bool? _useNetworkCapture;
    if (raw_useNetworkCapture != null) {
      _useNetworkCapture = _boundaryAs<bool>(
        raw_useNetworkCapture,
        useNetworkCapturePointer,
        violations,
      );
    }
    final Object? raw_networkCaptureMaxBodySize =
        rawMap['networkCaptureMaxBodySize'];
    int? _networkCaptureMaxBodySize;
    if (raw_networkCaptureMaxBodySize != null) {
      _networkCaptureMaxBodySize = _boundaryAs<int>(
        raw_networkCaptureMaxBodySize,
        networkCaptureMaxBodySizePointer,
        violations,
      );
    }
    final Object? raw_networkCaptureBodies = rawMap['networkCaptureBodies'];
    bool? _networkCaptureBodies;
    if (raw_networkCaptureBodies != null) {
      _networkCaptureBodies = _boundaryAs<bool>(
        raw_networkCaptureBodies,
        networkCaptureBodiesPointer,
        violations,
      );
    }
    final Object? raw_networkCaptureBinaryBodies =
        rawMap['networkCaptureBinaryBodies'];
    bool? _networkCaptureBinaryBodies;
    if (raw_networkCaptureBinaryBodies != null) {
      _networkCaptureBinaryBodies = _boundaryAs<bool>(
        raw_networkCaptureBinaryBodies,
        networkCaptureBinaryBodiesPointer,
        violations,
      );
    }
    final Object? raw_networkCaptureUrlPatterns =
        rawMap['networkCaptureUrlPatterns'];
    List<String>? _networkCaptureUrlPatterns;
    if (raw_networkCaptureUrlPatterns != null) {
      final list_networkCaptureUrlPatterns = _boundaryList(
        raw_networkCaptureUrlPatterns,
        networkCaptureUrlPatternsPointer,
        violations,
      );
      if (list_networkCaptureUrlPatterns != null) {
        final decoded_networkCaptureUrlPatterns = <String>[];
        for (var i = 0; i < list_networkCaptureUrlPatterns.length; i++) {
          final path_networkCaptureUrlPatterns =
              networkCaptureUrlPatternsPointer + '[$i]';
          final element_networkCaptureUrlPatterns = _boundaryAs<String>(
            list_networkCaptureUrlPatterns[i],
            path_networkCaptureUrlPatterns,
            violations,
          );
          if (element_networkCaptureUrlPatterns != null) {
            decoded_networkCaptureUrlPatterns.add(
              element_networkCaptureUrlPatterns,
            );
          }
        }
        _networkCaptureUrlPatterns = decoded_networkCaptureUrlPatterns;
      }
    }
    final Object? raw_networkCaptureUrlPatternTypeWire =
        rawMap['networkCaptureUrlPatternType'];
    Object? _networkCaptureUrlPatternTypeWire;
    if (raw_networkCaptureUrlPatternTypeWire != null) {
      _networkCaptureUrlPatternTypeWire = _boundaryAs<Object>(
        raw_networkCaptureUrlPatternTypeWire,
        networkCaptureUrlPatternTypeWirePointer,
        violations,
      );
    }
    final Object? raw_networkCaptureResourceTypesWire =
        rawMap['networkCaptureResourceTypes'];
    Object? _networkCaptureResourceTypesWire;
    if (raw_networkCaptureResourceTypesWire != null) {
      _networkCaptureResourceTypesWire = _boundaryAs<Object>(
        raw_networkCaptureResourceTypesWire,
        networkCaptureResourceTypesWirePointer,
        violations,
      );
    }
    final Object? raw_networkCaptureMimeTypes =
        rawMap['networkCaptureMimeTypes'];
    List<String>? _networkCaptureMimeTypes;
    if (raw_networkCaptureMimeTypes != null) {
      final list_networkCaptureMimeTypes = _boundaryList(
        raw_networkCaptureMimeTypes,
        networkCaptureMimeTypesPointer,
        violations,
      );
      if (list_networkCaptureMimeTypes != null) {
        final decoded_networkCaptureMimeTypes = <String>[];
        for (var i = 0; i < list_networkCaptureMimeTypes.length; i++) {
          final path_networkCaptureMimeTypes =
              networkCaptureMimeTypesPointer + '[$i]';
          final element_networkCaptureMimeTypes = _boundaryAs<String>(
            list_networkCaptureMimeTypes[i],
            path_networkCaptureMimeTypes,
            violations,
          );
          if (element_networkCaptureMimeTypes != null) {
            decoded_networkCaptureMimeTypes.add(
              element_networkCaptureMimeTypes,
            );
          }
        }
        _networkCaptureMimeTypes = decoded_networkCaptureMimeTypes;
      }
    }
    final Object? raw_networkCapture = rawMap['networkCapture'];
    NetworkCaptureController? _networkCapture;
    if (raw_networkCapture != null) {
      _networkCapture = _boundaryAs<NetworkCaptureController>(
        raw_networkCapture,
        networkCapturePointer,
        violations,
      );
    }
    if (violations.isNotEmpty) {
      return BoundaryErr<InAppWebViewSettings>(
        targetType: 'InAppWebViewSettings',
        violations: violations,
      );
    }
    return BoundaryOk<InAppWebViewSettings>(
      InAppWebViewSettings.fromTrusted(
        useShouldOverrideUrlLoading: _useShouldOverrideUrlLoading,
        useOnLoadResource: _useOnLoadResource,
        useOnDownloadStart: _useOnDownloadStart,
        userAgent: rawMap.containsKey('userAgent')
            ? _userAgent
            : _zorphyDefault_userAgent(),
        applicationNameForUserAgent:
            rawMap.containsKey('applicationNameForUserAgent')
            ? _applicationNameForUserAgent
            : _zorphyDefault_applicationNameForUserAgent(),
        javaScriptEnabled: rawMap.containsKey('javaScriptEnabled')
            ? _javaScriptEnabled
            : _zorphyDefault_javaScriptEnabled(),
        javaScriptCanOpenWindowsAutomatically:
            rawMap.containsKey('javaScriptCanOpenWindowsAutomatically')
            ? _javaScriptCanOpenWindowsAutomatically
            : _zorphyDefault_javaScriptCanOpenWindowsAutomatically(),
        mediaPlaybackRequiresUserGesture:
            rawMap.containsKey('mediaPlaybackRequiresUserGesture')
            ? _mediaPlaybackRequiresUserGesture
            : _zorphyDefault_mediaPlaybackRequiresUserGesture(),
        minimumFontSize: _minimumFontSize,
        verticalScrollBarEnabled: rawMap.containsKey('verticalScrollBarEnabled')
            ? _verticalScrollBarEnabled
            : _zorphyDefault_verticalScrollBarEnabled(),
        horizontalScrollBarEnabled:
            rawMap.containsKey('horizontalScrollBarEnabled')
            ? _horizontalScrollBarEnabled
            : _zorphyDefault_horizontalScrollBarEnabled(),
        resourceCustomSchemes: rawMap.containsKey('resourceCustomSchemes')
            ? _resourceCustomSchemes
            : _zorphyDefault_resourceCustomSchemes(),
        contentBlockers: _contentBlockers,
        preferredContentModeWire: _preferredContentModeWire,
        useShouldInterceptAjaxRequest: _useShouldInterceptAjaxRequest,
        interceptOnlyAsyncAjaxRequests:
            rawMap.containsKey('interceptOnlyAsyncAjaxRequests')
            ? _interceptOnlyAsyncAjaxRequests
            : _zorphyDefault_interceptOnlyAsyncAjaxRequests(),
        useShouldInterceptFetchRequest: _useShouldInterceptFetchRequest,
        incognito: rawMap.containsKey('incognito')
            ? _incognito
            : _zorphyDefault_incognito(),
        persistentStoreIdentifier: _persistentStoreIdentifier,
        cacheEnabled: rawMap.containsKey('cacheEnabled')
            ? _cacheEnabled
            : _zorphyDefault_cacheEnabled(),
        transparentBackground: rawMap.containsKey('transparentBackground')
            ? _transparentBackground
            : _zorphyDefault_transparentBackground(),
        disableVerticalScroll: rawMap.containsKey('disableVerticalScroll')
            ? _disableVerticalScroll
            : _zorphyDefault_disableVerticalScroll(),
        disableHorizontalScroll: rawMap.containsKey('disableHorizontalScroll')
            ? _disableHorizontalScroll
            : _zorphyDefault_disableHorizontalScroll(),
        disableContextMenu: rawMap.containsKey('disableContextMenu')
            ? _disableContextMenu
            : _zorphyDefault_disableContextMenu(),
        stylusHandwritingEnabled: _stylusHandwritingEnabled,
        supportZoom: rawMap.containsKey('supportZoom')
            ? _supportZoom
            : _zorphyDefault_supportZoom(),
        allowFileAccessFromFileURLs:
            rawMap.containsKey('allowFileAccessFromFileURLs')
            ? _allowFileAccessFromFileURLs
            : _zorphyDefault_allowFileAccessFromFileURLs(),
        allowUniversalAccessFromFileURLs:
            rawMap.containsKey('allowUniversalAccessFromFileURLs')
            ? _allowUniversalAccessFromFileURLs
            : _zorphyDefault_allowUniversalAccessFromFileURLs(),
        builtInZoomControls: rawMap.containsKey('builtInZoomControls')
            ? _builtInZoomControls
            : _zorphyDefault_builtInZoomControls(),
        displayZoomControls: rawMap.containsKey('displayZoomControls')
            ? _displayZoomControls
            : _zorphyDefault_displayZoomControls(),
        databaseEnabled: rawMap.containsKey('databaseEnabled')
            ? _databaseEnabled
            : _zorphyDefault_databaseEnabled(),
        domStorageEnabled: rawMap.containsKey('domStorageEnabled')
            ? _domStorageEnabled
            : _zorphyDefault_domStorageEnabled(),
        useWideViewPort: rawMap.containsKey('useWideViewPort')
            ? _useWideViewPort
            : _zorphyDefault_useWideViewPort(),
        safeBrowsingEnabled: rawMap.containsKey('safeBrowsingEnabled')
            ? _safeBrowsingEnabled
            : _zorphyDefault_safeBrowsingEnabled(),
        mixedContentModeWire: _mixedContentModeWire,
        allowContentAccess: rawMap.containsKey('allowContentAccess')
            ? _allowContentAccess
            : _zorphyDefault_allowContentAccess(),
        allowFileAccess: rawMap.containsKey('allowFileAccess')
            ? _allowFileAccess
            : _zorphyDefault_allowFileAccess(),
        blockNetworkImage: rawMap.containsKey('blockNetworkImage')
            ? _blockNetworkImage
            : _zorphyDefault_blockNetworkImage(),
        blockNetworkLoads: rawMap.containsKey('blockNetworkLoads')
            ? _blockNetworkLoads
            : _zorphyDefault_blockNetworkLoads(),
        cacheModeWire: _cacheModeWire,
        cursiveFontFamily: rawMap.containsKey('cursiveFontFamily')
            ? _cursiveFontFamily
            : _zorphyDefault_cursiveFontFamily(),
        defaultFixedFontSize: rawMap.containsKey('defaultFixedFontSize')
            ? _defaultFixedFontSize
            : _zorphyDefault_defaultFixedFontSize(),
        defaultFontSize: rawMap.containsKey('defaultFontSize')
            ? _defaultFontSize
            : _zorphyDefault_defaultFontSize(),
        defaultTextEncodingName: rawMap.containsKey('defaultTextEncodingName')
            ? _defaultTextEncodingName
            : _zorphyDefault_defaultTextEncodingName(),
        disabledActionModeMenuItemsWire: _disabledActionModeMenuItemsWire,
        fantasyFontFamily: rawMap.containsKey('fantasyFontFamily')
            ? _fantasyFontFamily
            : _zorphyDefault_fantasyFontFamily(),
        fixedFontFamily: rawMap.containsKey('fixedFontFamily')
            ? _fixedFontFamily
            : _zorphyDefault_fixedFontFamily(),
        forceDarkWire: _forceDarkWire,
        forceDarkStrategyWire: _forceDarkStrategyWire,
        geolocationEnabled: rawMap.containsKey('geolocationEnabled')
            ? _geolocationEnabled
            : _zorphyDefault_geolocationEnabled(),
        layoutAlgorithm: _layoutAlgorithm,
        loadWithOverviewMode: rawMap.containsKey('loadWithOverviewMode')
            ? _loadWithOverviewMode
            : _zorphyDefault_loadWithOverviewMode(),
        loadsImagesAutomatically: rawMap.containsKey('loadsImagesAutomatically')
            ? _loadsImagesAutomatically
            : _zorphyDefault_loadsImagesAutomatically(),
        minimumLogicalFontSize: rawMap.containsKey('minimumLogicalFontSize')
            ? _minimumLogicalFontSize
            : _zorphyDefault_minimumLogicalFontSize(),
        needInitialFocus: rawMap.containsKey('needInitialFocus')
            ? _needInitialFocus
            : _zorphyDefault_needInitialFocus(),
        offscreenPreRaster: rawMap.containsKey('offscreenPreRaster')
            ? _offscreenPreRaster
            : _zorphyDefault_offscreenPreRaster(),
        sansSerifFontFamily: rawMap.containsKey('sansSerifFontFamily')
            ? _sansSerifFontFamily
            : _zorphyDefault_sansSerifFontFamily(),
        serifFontFamily: rawMap.containsKey('serifFontFamily')
            ? _serifFontFamily
            : _zorphyDefault_serifFontFamily(),
        standardFontFamily: rawMap.containsKey('standardFontFamily')
            ? _standardFontFamily
            : _zorphyDefault_standardFontFamily(),
        saveFormData: rawMap.containsKey('saveFormData')
            ? _saveFormData
            : _zorphyDefault_saveFormData(),
        thirdPartyCookiesEnabled: rawMap.containsKey('thirdPartyCookiesEnabled')
            ? _thirdPartyCookiesEnabled
            : _zorphyDefault_thirdPartyCookiesEnabled(),
        hardwareAcceleration: rawMap.containsKey('hardwareAcceleration')
            ? _hardwareAcceleration
            : _zorphyDefault_hardwareAcceleration(),
        initialScale: rawMap.containsKey('initialScale')
            ? _initialScale
            : _zorphyDefault_initialScale(),
        supportMultipleWindows: rawMap.containsKey('supportMultipleWindows')
            ? _supportMultipleWindows
            : _zorphyDefault_supportMultipleWindows(),
        regexToCancelSubFramesLoading: _regexToCancelSubFramesLoading,
        regexToCancelOverrideUrlLoading: _regexToCancelOverrideUrlLoading,
        useHybridComposition: rawMap.containsKey('useHybridComposition')
            ? _useHybridComposition
            : _zorphyDefault_useHybridComposition(),
        useShouldInterceptRequest: _useShouldInterceptRequest,
        useOnRenderProcessGone: _useOnRenderProcessGone,
        overScrollModeWire: _overScrollModeWire,
        networkAvailable: _networkAvailable,
        scrollBarStyleWire: _scrollBarStyleWire,
        verticalScrollbarPositionWire: _verticalScrollbarPositionWire,
        scrollBarDefaultDelayBeforeFade: _scrollBarDefaultDelayBeforeFade,
        scrollbarFadingEnabled: rawMap.containsKey('scrollbarFadingEnabled')
            ? _scrollbarFadingEnabled
            : _zorphyDefault_scrollbarFadingEnabled(),
        scrollBarFadeDuration: _scrollBarFadeDuration,
        rendererPriorityPolicy: _rendererPriorityPolicy,
        disableDefaultErrorPage: rawMap.containsKey('disableDefaultErrorPage')
            ? _disableDefaultErrorPage
            : _zorphyDefault_disableDefaultErrorPage(),
        verticalScrollbarThumbColorWire: _verticalScrollbarThumbColorWire,
        verticalScrollbarTrackColorWire: _verticalScrollbarTrackColorWire,
        horizontalScrollbarThumbColorWire: _horizontalScrollbarThumbColorWire,
        horizontalScrollbarTrackColorWire: _horizontalScrollbarTrackColorWire,
        algorithmicDarkeningAllowed:
            rawMap.containsKey('algorithmicDarkeningAllowed')
            ? _algorithmicDarkeningAllowed
            : _zorphyDefault_algorithmicDarkeningAllowed(),
        paymentRequestEnabled: _paymentRequestEnabled,
        webAuthenticationSupportWire: _webAuthenticationSupportWire,
        enterpriseAuthenticationAppLinkPolicyEnabled:
            rawMap.containsKey('enterpriseAuthenticationAppLinkPolicyEnabled')
            ? _enterpriseAuthenticationAppLinkPolicyEnabled
            : _zorphyDefault_enterpriseAuthenticationAppLinkPolicyEnabled(),
        defaultVideoPosterWire: _defaultVideoPosterWire,
        requestedWithHeaderOriginAllowList: _requestedWithHeaderOriginAllowList,
        disallowOverScroll: rawMap.containsKey('disallowOverScroll')
            ? _disallowOverScroll
            : _zorphyDefault_disallowOverScroll(),
        enableViewportScale: rawMap.containsKey('enableViewportScale')
            ? _enableViewportScale
            : _zorphyDefault_enableViewportScale(),
        suppressesIncrementalRendering:
            rawMap.containsKey('suppressesIncrementalRendering')
            ? _suppressesIncrementalRendering
            : _zorphyDefault_suppressesIncrementalRendering(),
        allowsAirPlayForMediaPlayback:
            rawMap.containsKey('allowsAirPlayForMediaPlayback')
            ? _allowsAirPlayForMediaPlayback
            : _zorphyDefault_allowsAirPlayForMediaPlayback(),
        allowsBackForwardNavigationGestures:
            rawMap.containsKey('allowsBackForwardNavigationGestures')
            ? _allowsBackForwardNavigationGestures
            : _zorphyDefault_allowsBackForwardNavigationGestures(),
        allowsLinkPreview: rawMap.containsKey('allowsLinkPreview')
            ? _allowsLinkPreview
            : _zorphyDefault_allowsLinkPreview(),
        ignoresViewportScaleLimits:
            rawMap.containsKey('ignoresViewportScaleLimits')
            ? _ignoresViewportScaleLimits
            : _zorphyDefault_ignoresViewportScaleLimits(),
        allowsInlineMediaPlayback:
            rawMap.containsKey('allowsInlineMediaPlayback')
            ? _allowsInlineMediaPlayback
            : _zorphyDefault_allowsInlineMediaPlayback(),
        allowsPictureInPictureMediaPlayback:
            rawMap.containsKey('allowsPictureInPictureMediaPlayback')
            ? _allowsPictureInPictureMediaPlayback
            : _zorphyDefault_allowsPictureInPictureMediaPlayback(),
        isFraudulentWebsiteWarningEnabled:
            rawMap.containsKey('isFraudulentWebsiteWarningEnabled')
            ? _isFraudulentWebsiteWarningEnabled
            : _zorphyDefault_isFraudulentWebsiteWarningEnabled(),
        selectionGranularity: rawMap.containsKey('selectionGranularity')
            ? _selectionGranularity
            : _zorphyDefault_selectionGranularity(),
        dataDetectorTypes: _dataDetectorTypes,
        sharedCookiesEnabled: rawMap.containsKey('sharedCookiesEnabled')
            ? _sharedCookiesEnabled
            : _zorphyDefault_sharedCookiesEnabled(),
        automaticallyAdjustsScrollIndicatorInsets:
            rawMap.containsKey('automaticallyAdjustsScrollIndicatorInsets')
            ? _automaticallyAdjustsScrollIndicatorInsets
            : _zorphyDefault_automaticallyAdjustsScrollIndicatorInsets(),
        accessibilityIgnoresInvertColors:
            rawMap.containsKey('accessibilityIgnoresInvertColors')
            ? _accessibilityIgnoresInvertColors
            : _zorphyDefault_accessibilityIgnoresInvertColors(),
        decelerationRate: rawMap.containsKey('decelerationRate')
            ? _decelerationRate
            : _zorphyDefault_decelerationRate(),
        alwaysBounceVertical: rawMap.containsKey('alwaysBounceVertical')
            ? _alwaysBounceVertical
            : _zorphyDefault_alwaysBounceVertical(),
        alwaysBounceHorizontal: rawMap.containsKey('alwaysBounceHorizontal')
            ? _alwaysBounceHorizontal
            : _zorphyDefault_alwaysBounceHorizontal(),
        bouncesHorizontally: _bouncesHorizontally,
        bouncesVertically: _bouncesVertically,
        scrollsToTop: rawMap.containsKey('scrollsToTop')
            ? _scrollsToTop
            : _zorphyDefault_scrollsToTop(),
        isPagingEnabled: rawMap.containsKey('isPagingEnabled')
            ? _isPagingEnabled
            : _zorphyDefault_isPagingEnabled(),
        maximumZoomScale: rawMap.containsKey('maximumZoomScale')
            ? _maximumZoomScale
            : _zorphyDefault_maximumZoomScale(),
        minimumZoomScale: rawMap.containsKey('minimumZoomScale')
            ? _minimumZoomScale
            : _zorphyDefault_minimumZoomScale(),
        contentInsetAdjustmentBehavior:
            rawMap.containsKey('contentInsetAdjustmentBehavior')
            ? _contentInsetAdjustmentBehavior
            : _zorphyDefault_contentInsetAdjustmentBehavior(),
        isDirectionalLockEnabled: rawMap.containsKey('isDirectionalLockEnabled')
            ? _isDirectionalLockEnabled
            : _zorphyDefault_isDirectionalLockEnabled(),
        mediaType: _mediaType,
        pageZoom: rawMap.containsKey('pageZoom')
            ? _pageZoom
            : _zorphyDefault_pageZoom(),
        limitsNavigationsToAppBoundDomains:
            rawMap.containsKey('limitsNavigationsToAppBoundDomains')
            ? _limitsNavigationsToAppBoundDomains
            : _zorphyDefault_limitsNavigationsToAppBoundDomains(),
        useOnNavigationResponse: _useOnNavigationResponse,
        applePayAPIEnabled: rawMap.containsKey('applePayAPIEnabled')
            ? _applePayAPIEnabled
            : _zorphyDefault_applePayAPIEnabled(),
        allowingReadAccessToWire: _allowingReadAccessToWire,
        disableLongPressContextMenuOnLinks:
            rawMap.containsKey('disableLongPressContextMenuOnLinks')
            ? _disableLongPressContextMenuOnLinks
            : _zorphyDefault_disableLongPressContextMenuOnLinks(),
        disableInputAccessoryView:
            rawMap.containsKey('disableInputAccessoryView')
            ? _disableInputAccessoryView
            : _zorphyDefault_disableInputAccessoryView(),
        underPageBackgroundColorWire: _underPageBackgroundColorWire,
        isTextInteractionEnabled: rawMap.containsKey('isTextInteractionEnabled')
            ? _isTextInteractionEnabled
            : _zorphyDefault_isTextInteractionEnabled(),
        isSiteSpecificQuirksModeEnabled:
            rawMap.containsKey('isSiteSpecificQuirksModeEnabled')
            ? _isSiteSpecificQuirksModeEnabled
            : _zorphyDefault_isSiteSpecificQuirksModeEnabled(),
        upgradeKnownHostsToHTTPS: rawMap.containsKey('upgradeKnownHostsToHTTPS')
            ? _upgradeKnownHostsToHTTPS
            : _zorphyDefault_upgradeKnownHostsToHTTPS(),
        isElementFullscreenEnabled:
            rawMap.containsKey('isElementFullscreenEnabled')
            ? _isElementFullscreenEnabled
            : _zorphyDefault_isElementFullscreenEnabled(),
        isFindInteractionEnabled: rawMap.containsKey('isFindInteractionEnabled')
            ? _isFindInteractionEnabled
            : _zorphyDefault_isFindInteractionEnabled(),
        minimumViewportInsetWire: _minimumViewportInsetWire,
        maximumViewportInsetWire: _maximumViewportInsetWire,
        isInspectable: rawMap.containsKey('isInspectable')
            ? _isInspectable
            : _zorphyDefault_isInspectable(),
        shouldPrintBackgrounds: rawMap.containsKey('shouldPrintBackgrounds')
            ? _shouldPrintBackgrounds
            : _zorphyDefault_shouldPrintBackgrounds(),
        allowBackgroundAudioPlaying:
            rawMap.containsKey('allowBackgroundAudioPlaying')
            ? _allowBackgroundAudioPlaying
            : _zorphyDefault_allowBackgroundAudioPlaying(),
        webViewAssetLoader: _webViewAssetLoader,
        iframeAllow: _iframeAllow,
        iframeAllowFullscreen: _iframeAllowFullscreen,
        iframeSandboxWire: _iframeSandboxWire,
        iframeReferrerPolicy: _iframeReferrerPolicy,
        iframeName: _iframeName,
        iframeCsp: _iframeCsp,
        dismissDialogues: rawMap.containsKey('dismissDialogues')
            ? _dismissDialogues
            : _zorphyDefault_dismissDialogues(),
        consoleLogEnabled: rawMap.containsKey('consoleLogEnabled')
            ? _consoleLogEnabled
            : _zorphyDefault_consoleLogEnabled(),
        passkeyBridgeEnabled: rawMap.containsKey('passkeyBridgeEnabled')
            ? _passkeyBridgeEnabled
            : _zorphyDefault_passkeyBridgeEnabled(),
        insetsForWebContentToIgnoreWire: _insetsForWebContentToIgnoreWire,
        useNetworkCapture: _useNetworkCapture,
        networkCaptureMaxBodySize:
            rawMap.containsKey('networkCaptureMaxBodySize')
            ? _networkCaptureMaxBodySize
            : _zorphyDefault_networkCaptureMaxBodySize(),
        networkCaptureBodies: rawMap.containsKey('networkCaptureBodies')
            ? _networkCaptureBodies
            : _zorphyDefault_networkCaptureBodies(),
        networkCaptureBinaryBodies:
            rawMap.containsKey('networkCaptureBinaryBodies')
            ? _networkCaptureBinaryBodies
            : _zorphyDefault_networkCaptureBinaryBodies(),
        networkCaptureUrlPatterns:
            rawMap.containsKey('networkCaptureUrlPatterns')
            ? _networkCaptureUrlPatterns
            : _zorphyDefault_networkCaptureUrlPatterns(),
        networkCaptureUrlPatternTypeWire: _networkCaptureUrlPatternTypeWire,
        networkCaptureResourceTypesWire: _networkCaptureResourceTypesWire,
        networkCaptureMimeTypes: rawMap.containsKey('networkCaptureMimeTypes')
            ? _networkCaptureMimeTypes
            : _zorphyDefault_networkCaptureMimeTypes(),
        networkCapture: _networkCapture,
      ),
    );
  }

  Map<String, Object?> toWire({int depth = 0, int maxDepth = 64}) {
    if (depth > maxDepth) {
      throw StateError(
        'max_depth_exceeded: depth $depth > maxDepth $maxDepth while encoding InAppWebViewSettings',
      );
    }
    final map = <String, Object?>{};
    final _useShouldOverrideUrlLoading = this.useShouldOverrideUrlLoading;
    if (_useShouldOverrideUrlLoading != null) {
      map['useShouldOverrideUrlLoading'] = _useShouldOverrideUrlLoading;
    }
    final _useOnLoadResource = this.useOnLoadResource;
    if (_useOnLoadResource != null) {
      map['useOnLoadResource'] = _useOnLoadResource;
    }
    final _useOnDownloadStart = this.useOnDownloadStart;
    if (_useOnDownloadStart != null) {
      map['useOnDownloadStart'] = _useOnDownloadStart;
    }
    final _userAgent = this.userAgent;
    map['userAgent'] = _userAgent == null ? null : _userAgent;
    final _applicationNameForUserAgent = this.applicationNameForUserAgent;
    map['applicationNameForUserAgent'] = _applicationNameForUserAgent == null
        ? null
        : _applicationNameForUserAgent;
    final _javaScriptEnabled = this.javaScriptEnabled;
    map['javaScriptEnabled'] = _javaScriptEnabled == null
        ? null
        : _javaScriptEnabled;
    final _javaScriptCanOpenWindowsAutomatically =
        this.javaScriptCanOpenWindowsAutomatically;
    map['javaScriptCanOpenWindowsAutomatically'] =
        _javaScriptCanOpenWindowsAutomatically == null
        ? null
        : _javaScriptCanOpenWindowsAutomatically;
    final _mediaPlaybackRequiresUserGesture =
        this.mediaPlaybackRequiresUserGesture;
    map['mediaPlaybackRequiresUserGesture'] =
        _mediaPlaybackRequiresUserGesture == null
        ? null
        : _mediaPlaybackRequiresUserGesture;
    final _minimumFontSize = this.minimumFontSize;
    if (_minimumFontSize != null) {
      map['minimumFontSize'] = _minimumFontSize;
    }
    final _verticalScrollBarEnabled = this.verticalScrollBarEnabled;
    map['verticalScrollBarEnabled'] = _verticalScrollBarEnabled == null
        ? null
        : _verticalScrollBarEnabled;
    final _horizontalScrollBarEnabled = this.horizontalScrollBarEnabled;
    map['horizontalScrollBarEnabled'] = _horizontalScrollBarEnabled == null
        ? null
        : _horizontalScrollBarEnabled;
    final _resourceCustomSchemes = this.resourceCustomSchemes;
    map['resourceCustomSchemes'] = _resourceCustomSchemes == null
        ? null
        : _resourceCustomSchemes;
    final _contentBlockers = this.contentBlockers;
    if (_contentBlockers != null) {
      map['contentBlockers'] = _contentBlockers;
    }
    final _preferredContentModeWire = this.preferredContentModeWire;
    if (_preferredContentModeWire != null) {
      map['preferredContentMode'] = _preferredContentModeWire;
    }
    final _useShouldInterceptAjaxRequest = this.useShouldInterceptAjaxRequest;
    if (_useShouldInterceptAjaxRequest != null) {
      map['useShouldInterceptAjaxRequest'] = _useShouldInterceptAjaxRequest;
    }
    final _interceptOnlyAsyncAjaxRequests = this.interceptOnlyAsyncAjaxRequests;
    map['interceptOnlyAsyncAjaxRequests'] =
        _interceptOnlyAsyncAjaxRequests == null
        ? null
        : _interceptOnlyAsyncAjaxRequests;
    final _useShouldInterceptFetchRequest = this.useShouldInterceptFetchRequest;
    if (_useShouldInterceptFetchRequest != null) {
      map['useShouldInterceptFetchRequest'] = _useShouldInterceptFetchRequest;
    }
    final _incognito = this.incognito;
    map['incognito'] = _incognito == null ? null : _incognito;
    final _persistentStoreIdentifier = this.persistentStoreIdentifier;
    if (_persistentStoreIdentifier != null) {
      map['persistentStoreIdentifier'] = _persistentStoreIdentifier;
    }
    final _cacheEnabled = this.cacheEnabled;
    map['cacheEnabled'] = _cacheEnabled == null ? null : _cacheEnabled;
    final _transparentBackground = this.transparentBackground;
    map['transparentBackground'] = _transparentBackground == null
        ? null
        : _transparentBackground;
    final _disableVerticalScroll = this.disableVerticalScroll;
    map['disableVerticalScroll'] = _disableVerticalScroll == null
        ? null
        : _disableVerticalScroll;
    final _disableHorizontalScroll = this.disableHorizontalScroll;
    map['disableHorizontalScroll'] = _disableHorizontalScroll == null
        ? null
        : _disableHorizontalScroll;
    final _disableContextMenu = this.disableContextMenu;
    map['disableContextMenu'] = _disableContextMenu == null
        ? null
        : _disableContextMenu;
    final _stylusHandwritingEnabled = this.stylusHandwritingEnabled;
    if (_stylusHandwritingEnabled != null) {
      map['stylusHandwritingEnabled'] = _stylusHandwritingEnabled;
    }
    final _supportZoom = this.supportZoom;
    map['supportZoom'] = _supportZoom == null ? null : _supportZoom;
    final _allowFileAccessFromFileURLs = this.allowFileAccessFromFileURLs;
    map['allowFileAccessFromFileURLs'] = _allowFileAccessFromFileURLs == null
        ? null
        : _allowFileAccessFromFileURLs;
    final _allowUniversalAccessFromFileURLs =
        this.allowUniversalAccessFromFileURLs;
    map['allowUniversalAccessFromFileURLs'] =
        _allowUniversalAccessFromFileURLs == null
        ? null
        : _allowUniversalAccessFromFileURLs;
    final _builtInZoomControls = this.builtInZoomControls;
    map['builtInZoomControls'] = _builtInZoomControls == null
        ? null
        : _builtInZoomControls;
    final _displayZoomControls = this.displayZoomControls;
    map['displayZoomControls'] = _displayZoomControls == null
        ? null
        : _displayZoomControls;
    final _databaseEnabled = this.databaseEnabled;
    map['databaseEnabled'] = _databaseEnabled == null ? null : _databaseEnabled;
    final _domStorageEnabled = this.domStorageEnabled;
    map['domStorageEnabled'] = _domStorageEnabled == null
        ? null
        : _domStorageEnabled;
    final _useWideViewPort = this.useWideViewPort;
    map['useWideViewPort'] = _useWideViewPort == null ? null : _useWideViewPort;
    final _safeBrowsingEnabled = this.safeBrowsingEnabled;
    map['safeBrowsingEnabled'] = _safeBrowsingEnabled == null
        ? null
        : _safeBrowsingEnabled;
    final _mixedContentModeWire = this.mixedContentModeWire;
    if (_mixedContentModeWire != null) {
      map['mixedContentMode'] = _mixedContentModeWire;
    }
    final _allowContentAccess = this.allowContentAccess;
    map['allowContentAccess'] = _allowContentAccess == null
        ? null
        : _allowContentAccess;
    final _allowFileAccess = this.allowFileAccess;
    map['allowFileAccess'] = _allowFileAccess == null ? null : _allowFileAccess;
    final _blockNetworkImage = this.blockNetworkImage;
    map['blockNetworkImage'] = _blockNetworkImage == null
        ? null
        : _blockNetworkImage;
    final _blockNetworkLoads = this.blockNetworkLoads;
    map['blockNetworkLoads'] = _blockNetworkLoads == null
        ? null
        : _blockNetworkLoads;
    final _cacheModeWire = this.cacheModeWire;
    if (_cacheModeWire != null) {
      map['cacheMode'] = _cacheModeWire;
    }
    final _cursiveFontFamily = this.cursiveFontFamily;
    map['cursiveFontFamily'] = _cursiveFontFamily == null
        ? null
        : _cursiveFontFamily;
    final _defaultFixedFontSize = this.defaultFixedFontSize;
    map['defaultFixedFontSize'] = _defaultFixedFontSize == null
        ? null
        : _defaultFixedFontSize;
    final _defaultFontSize = this.defaultFontSize;
    map['defaultFontSize'] = _defaultFontSize == null ? null : _defaultFontSize;
    final _defaultTextEncodingName = this.defaultTextEncodingName;
    map['defaultTextEncodingName'] = _defaultTextEncodingName == null
        ? null
        : _defaultTextEncodingName;
    final _disabledActionModeMenuItemsWire =
        this.disabledActionModeMenuItemsWire;
    if (_disabledActionModeMenuItemsWire != null) {
      map['disabledActionModeMenuItems'] = _disabledActionModeMenuItemsWire;
    }
    final _fantasyFontFamily = this.fantasyFontFamily;
    map['fantasyFontFamily'] = _fantasyFontFamily == null
        ? null
        : _fantasyFontFamily;
    final _fixedFontFamily = this.fixedFontFamily;
    map['fixedFontFamily'] = _fixedFontFamily == null ? null : _fixedFontFamily;
    final _forceDarkWire = this.forceDarkWire;
    if (_forceDarkWire != null) {
      map['forceDark'] = _forceDarkWire;
    }
    final _forceDarkStrategyWire = this.forceDarkStrategyWire;
    if (_forceDarkStrategyWire != null) {
      map['forceDarkStrategy'] = _forceDarkStrategyWire;
    }
    final _geolocationEnabled = this.geolocationEnabled;
    map['geolocationEnabled'] = _geolocationEnabled == null
        ? null
        : _geolocationEnabled;
    final _layoutAlgorithm = this.layoutAlgorithm;
    if (_layoutAlgorithm != null) {
      map['layoutAlgorithm'] = _layoutAlgorithm.name;
    }
    final _loadWithOverviewMode = this.loadWithOverviewMode;
    map['loadWithOverviewMode'] = _loadWithOverviewMode == null
        ? null
        : _loadWithOverviewMode;
    final _loadsImagesAutomatically = this.loadsImagesAutomatically;
    map['loadsImagesAutomatically'] = _loadsImagesAutomatically == null
        ? null
        : _loadsImagesAutomatically;
    final _minimumLogicalFontSize = this.minimumLogicalFontSize;
    map['minimumLogicalFontSize'] = _minimumLogicalFontSize == null
        ? null
        : _minimumLogicalFontSize;
    final _needInitialFocus = this.needInitialFocus;
    map['needInitialFocus'] = _needInitialFocus == null
        ? null
        : _needInitialFocus;
    final _offscreenPreRaster = this.offscreenPreRaster;
    map['offscreenPreRaster'] = _offscreenPreRaster == null
        ? null
        : _offscreenPreRaster;
    final _sansSerifFontFamily = this.sansSerifFontFamily;
    map['sansSerifFontFamily'] = _sansSerifFontFamily == null
        ? null
        : _sansSerifFontFamily;
    final _serifFontFamily = this.serifFontFamily;
    map['serifFontFamily'] = _serifFontFamily == null ? null : _serifFontFamily;
    final _standardFontFamily = this.standardFontFamily;
    map['standardFontFamily'] = _standardFontFamily == null
        ? null
        : _standardFontFamily;
    final _saveFormData = this.saveFormData;
    map['saveFormData'] = _saveFormData == null ? null : _saveFormData;
    final _thirdPartyCookiesEnabled = this.thirdPartyCookiesEnabled;
    map['thirdPartyCookiesEnabled'] = _thirdPartyCookiesEnabled == null
        ? null
        : _thirdPartyCookiesEnabled;
    final _hardwareAcceleration = this.hardwareAcceleration;
    map['hardwareAcceleration'] = _hardwareAcceleration == null
        ? null
        : _hardwareAcceleration;
    final _initialScale = this.initialScale;
    map['initialScale'] = _initialScale == null ? null : _initialScale;
    final _supportMultipleWindows = this.supportMultipleWindows;
    map['supportMultipleWindows'] = _supportMultipleWindows == null
        ? null
        : _supportMultipleWindows;
    final _regexToCancelSubFramesLoading = this.regexToCancelSubFramesLoading;
    if (_regexToCancelSubFramesLoading != null) {
      map['regexToCancelSubFramesLoading'] = _regexToCancelSubFramesLoading;
    }
    final _regexToCancelOverrideUrlLoading =
        this.regexToCancelOverrideUrlLoading;
    if (_regexToCancelOverrideUrlLoading != null) {
      map['regexToCancelOverrideUrlLoading'] = _regexToCancelOverrideUrlLoading;
    }
    final _useHybridComposition = this.useHybridComposition;
    map['useHybridComposition'] = _useHybridComposition == null
        ? null
        : _useHybridComposition;
    final _useShouldInterceptRequest = this.useShouldInterceptRequest;
    if (_useShouldInterceptRequest != null) {
      map['useShouldInterceptRequest'] = _useShouldInterceptRequest;
    }
    final _useOnRenderProcessGone = this.useOnRenderProcessGone;
    if (_useOnRenderProcessGone != null) {
      map['useOnRenderProcessGone'] = _useOnRenderProcessGone;
    }
    final _overScrollModeWire = this.overScrollModeWire;
    if (_overScrollModeWire != null) {
      map['overScrollMode'] = _overScrollModeWire;
    }
    final _networkAvailable = this.networkAvailable;
    if (_networkAvailable != null) {
      map['networkAvailable'] = _networkAvailable;
    }
    final _scrollBarStyleWire = this.scrollBarStyleWire;
    if (_scrollBarStyleWire != null) {
      map['scrollBarStyle'] = _scrollBarStyleWire;
    }
    final _verticalScrollbarPositionWire = this.verticalScrollbarPositionWire;
    if (_verticalScrollbarPositionWire != null) {
      map['verticalScrollbarPosition'] = _verticalScrollbarPositionWire;
    }
    final _scrollBarDefaultDelayBeforeFade =
        this.scrollBarDefaultDelayBeforeFade;
    if (_scrollBarDefaultDelayBeforeFade != null) {
      map['scrollBarDefaultDelayBeforeFade'] = _scrollBarDefaultDelayBeforeFade;
    }
    final _scrollbarFadingEnabled = this.scrollbarFadingEnabled;
    map['scrollbarFadingEnabled'] = _scrollbarFadingEnabled == null
        ? null
        : _scrollbarFadingEnabled;
    final _scrollBarFadeDuration = this.scrollBarFadeDuration;
    if (_scrollBarFadeDuration != null) {
      map['scrollBarFadeDuration'] = _scrollBarFadeDuration;
    }
    final _rendererPriorityPolicy = this.rendererPriorityPolicy;
    if (_rendererPriorityPolicy != null) {
      map['rendererPriorityPolicy'] = _rendererPriorityPolicy.toWire(
        depth: depth + 1,
        maxDepth: maxDepth,
      );
    }
    final _disableDefaultErrorPage = this.disableDefaultErrorPage;
    map['disableDefaultErrorPage'] = _disableDefaultErrorPage == null
        ? null
        : _disableDefaultErrorPage;
    final _verticalScrollbarThumbColorWire =
        this.verticalScrollbarThumbColorWire;
    if (_verticalScrollbarThumbColorWire != null) {
      map['verticalScrollbarThumbColor'] = _verticalScrollbarThumbColorWire;
    }
    final _verticalScrollbarTrackColorWire =
        this.verticalScrollbarTrackColorWire;
    if (_verticalScrollbarTrackColorWire != null) {
      map['verticalScrollbarTrackColor'] = _verticalScrollbarTrackColorWire;
    }
    final _horizontalScrollbarThumbColorWire =
        this.horizontalScrollbarThumbColorWire;
    if (_horizontalScrollbarThumbColorWire != null) {
      map['horizontalScrollbarThumbColor'] = _horizontalScrollbarThumbColorWire;
    }
    final _horizontalScrollbarTrackColorWire =
        this.horizontalScrollbarTrackColorWire;
    if (_horizontalScrollbarTrackColorWire != null) {
      map['horizontalScrollbarTrackColor'] = _horizontalScrollbarTrackColorWire;
    }
    final _algorithmicDarkeningAllowed = this.algorithmicDarkeningAllowed;
    map['algorithmicDarkeningAllowed'] = _algorithmicDarkeningAllowed == null
        ? null
        : _algorithmicDarkeningAllowed;
    final _paymentRequestEnabled = this.paymentRequestEnabled;
    if (_paymentRequestEnabled != null) {
      map['paymentRequestEnabled'] = _paymentRequestEnabled;
    }
    final _webAuthenticationSupportWire = this.webAuthenticationSupportWire;
    if (_webAuthenticationSupportWire != null) {
      map['webAuthenticationSupport'] = _webAuthenticationSupportWire;
    }
    final _enterpriseAuthenticationAppLinkPolicyEnabled =
        this.enterpriseAuthenticationAppLinkPolicyEnabled;
    map['enterpriseAuthenticationAppLinkPolicyEnabled'] =
        _enterpriseAuthenticationAppLinkPolicyEnabled == null
        ? null
        : _enterpriseAuthenticationAppLinkPolicyEnabled;
    final _defaultVideoPosterWire = this.defaultVideoPosterWire;
    if (_defaultVideoPosterWire != null) {
      map['defaultVideoPoster'] = _defaultVideoPosterWire;
    }
    final _requestedWithHeaderOriginAllowList =
        this.requestedWithHeaderOriginAllowList;
    if (_requestedWithHeaderOriginAllowList != null) {
      map['requestedWithHeaderOriginAllowList'] = (List<Object?>.of(
        _requestedWithHeaderOriginAllowList,
        growable: false,
      )..sort());
    }
    final _disallowOverScroll = this.disallowOverScroll;
    map['disallowOverScroll'] = _disallowOverScroll == null
        ? null
        : _disallowOverScroll;
    final _enableViewportScale = this.enableViewportScale;
    map['enableViewportScale'] = _enableViewportScale == null
        ? null
        : _enableViewportScale;
    final _suppressesIncrementalRendering = this.suppressesIncrementalRendering;
    map['suppressesIncrementalRendering'] =
        _suppressesIncrementalRendering == null
        ? null
        : _suppressesIncrementalRendering;
    final _allowsAirPlayForMediaPlayback = this.allowsAirPlayForMediaPlayback;
    map['allowsAirPlayForMediaPlayback'] =
        _allowsAirPlayForMediaPlayback == null
        ? null
        : _allowsAirPlayForMediaPlayback;
    final _allowsBackForwardNavigationGestures =
        this.allowsBackForwardNavigationGestures;
    map['allowsBackForwardNavigationGestures'] =
        _allowsBackForwardNavigationGestures == null
        ? null
        : _allowsBackForwardNavigationGestures;
    final _allowsLinkPreview = this.allowsLinkPreview;
    map['allowsLinkPreview'] = _allowsLinkPreview == null
        ? null
        : _allowsLinkPreview;
    final _ignoresViewportScaleLimits = this.ignoresViewportScaleLimits;
    map['ignoresViewportScaleLimits'] = _ignoresViewportScaleLimits == null
        ? null
        : _ignoresViewportScaleLimits;
    final _allowsInlineMediaPlayback = this.allowsInlineMediaPlayback;
    map['allowsInlineMediaPlayback'] = _allowsInlineMediaPlayback == null
        ? null
        : _allowsInlineMediaPlayback;
    final _allowsPictureInPictureMediaPlayback =
        this.allowsPictureInPictureMediaPlayback;
    map['allowsPictureInPictureMediaPlayback'] =
        _allowsPictureInPictureMediaPlayback == null
        ? null
        : _allowsPictureInPictureMediaPlayback;
    final _isFraudulentWebsiteWarningEnabled =
        this.isFraudulentWebsiteWarningEnabled;
    map['isFraudulentWebsiteWarningEnabled'] =
        _isFraudulentWebsiteWarningEnabled == null
        ? null
        : _isFraudulentWebsiteWarningEnabled;
    final _selectionGranularity = this.selectionGranularity;
    map['selectionGranularity'] = _selectionGranularity == null
        ? null
        : _selectionGranularity.name;
    final _dataDetectorTypes = this.dataDetectorTypes;
    if (_dataDetectorTypes != null) {
      map['dataDetectorTypes'] = _dataDetectorTypes.map((e) => e.name).toList();
    }
    final _sharedCookiesEnabled = this.sharedCookiesEnabled;
    map['sharedCookiesEnabled'] = _sharedCookiesEnabled == null
        ? null
        : _sharedCookiesEnabled;
    final _automaticallyAdjustsScrollIndicatorInsets =
        this.automaticallyAdjustsScrollIndicatorInsets;
    map['automaticallyAdjustsScrollIndicatorInsets'] =
        _automaticallyAdjustsScrollIndicatorInsets == null
        ? null
        : _automaticallyAdjustsScrollIndicatorInsets;
    final _accessibilityIgnoresInvertColors =
        this.accessibilityIgnoresInvertColors;
    map['accessibilityIgnoresInvertColors'] =
        _accessibilityIgnoresInvertColors == null
        ? null
        : _accessibilityIgnoresInvertColors;
    final _decelerationRate = this.decelerationRate;
    map['decelerationRate'] = _decelerationRate == null
        ? null
        : _decelerationRate.name;
    final _alwaysBounceVertical = this.alwaysBounceVertical;
    map['alwaysBounceVertical'] = _alwaysBounceVertical == null
        ? null
        : _alwaysBounceVertical;
    final _alwaysBounceHorizontal = this.alwaysBounceHorizontal;
    map['alwaysBounceHorizontal'] = _alwaysBounceHorizontal == null
        ? null
        : _alwaysBounceHorizontal;
    final _bouncesHorizontally = this.bouncesHorizontally;
    if (_bouncesHorizontally != null) {
      map['bouncesHorizontally'] = _bouncesHorizontally;
    }
    final _bouncesVertically = this.bouncesVertically;
    if (_bouncesVertically != null) {
      map['bouncesVertically'] = _bouncesVertically;
    }
    final _scrollsToTop = this.scrollsToTop;
    map['scrollsToTop'] = _scrollsToTop == null ? null : _scrollsToTop;
    final _isPagingEnabled = this.isPagingEnabled;
    map['isPagingEnabled'] = _isPagingEnabled == null ? null : _isPagingEnabled;
    final _maximumZoomScale = this.maximumZoomScale;
    map['maximumZoomScale'] = _maximumZoomScale == null
        ? null
        : _maximumZoomScale;
    final _minimumZoomScale = this.minimumZoomScale;
    map['minimumZoomScale'] = _minimumZoomScale == null
        ? null
        : _minimumZoomScale;
    final _contentInsetAdjustmentBehavior = this.contentInsetAdjustmentBehavior;
    map['contentInsetAdjustmentBehavior'] =
        _contentInsetAdjustmentBehavior == null
        ? null
        : _contentInsetAdjustmentBehavior.name;
    final _isDirectionalLockEnabled = this.isDirectionalLockEnabled;
    map['isDirectionalLockEnabled'] = _isDirectionalLockEnabled == null
        ? null
        : _isDirectionalLockEnabled;
    final _mediaType = this.mediaType;
    if (_mediaType != null) {
      map['mediaType'] = _mediaType;
    }
    final _pageZoom = this.pageZoom;
    map['pageZoom'] = _pageZoom == null ? null : _pageZoom;
    final _limitsNavigationsToAppBoundDomains =
        this.limitsNavigationsToAppBoundDomains;
    map['limitsNavigationsToAppBoundDomains'] =
        _limitsNavigationsToAppBoundDomains == null
        ? null
        : _limitsNavigationsToAppBoundDomains;
    final _useOnNavigationResponse = this.useOnNavigationResponse;
    if (_useOnNavigationResponse != null) {
      map['useOnNavigationResponse'] = _useOnNavigationResponse;
    }
    final _applePayAPIEnabled = this.applePayAPIEnabled;
    map['applePayAPIEnabled'] = _applePayAPIEnabled == null
        ? null
        : _applePayAPIEnabled;
    final _allowingReadAccessToWire = this.allowingReadAccessToWire;
    if (_allowingReadAccessToWire != null) {
      map['allowingReadAccessTo'] = _allowingReadAccessToWire;
    }
    final _disableLongPressContextMenuOnLinks =
        this.disableLongPressContextMenuOnLinks;
    map['disableLongPressContextMenuOnLinks'] =
        _disableLongPressContextMenuOnLinks == null
        ? null
        : _disableLongPressContextMenuOnLinks;
    final _disableInputAccessoryView = this.disableInputAccessoryView;
    map['disableInputAccessoryView'] = _disableInputAccessoryView == null
        ? null
        : _disableInputAccessoryView;
    final _underPageBackgroundColorWire = this.underPageBackgroundColorWire;
    if (_underPageBackgroundColorWire != null) {
      map['underPageBackgroundColor'] = _underPageBackgroundColorWire;
    }
    final _isTextInteractionEnabled = this.isTextInteractionEnabled;
    map['isTextInteractionEnabled'] = _isTextInteractionEnabled == null
        ? null
        : _isTextInteractionEnabled;
    final _isSiteSpecificQuirksModeEnabled =
        this.isSiteSpecificQuirksModeEnabled;
    map['isSiteSpecificQuirksModeEnabled'] =
        _isSiteSpecificQuirksModeEnabled == null
        ? null
        : _isSiteSpecificQuirksModeEnabled;
    final _upgradeKnownHostsToHTTPS = this.upgradeKnownHostsToHTTPS;
    map['upgradeKnownHostsToHTTPS'] = _upgradeKnownHostsToHTTPS == null
        ? null
        : _upgradeKnownHostsToHTTPS;
    final _isElementFullscreenEnabled = this.isElementFullscreenEnabled;
    map['isElementFullscreenEnabled'] = _isElementFullscreenEnabled == null
        ? null
        : _isElementFullscreenEnabled;
    final _isFindInteractionEnabled = this.isFindInteractionEnabled;
    map['isFindInteractionEnabled'] = _isFindInteractionEnabled == null
        ? null
        : _isFindInteractionEnabled;
    final _minimumViewportInsetWire = this.minimumViewportInsetWire;
    if (_minimumViewportInsetWire != null) {
      map['minimumViewportInset'] = _minimumViewportInsetWire;
    }
    final _maximumViewportInsetWire = this.maximumViewportInsetWire;
    if (_maximumViewportInsetWire != null) {
      map['maximumViewportInset'] = _maximumViewportInsetWire;
    }
    final _isInspectable = this.isInspectable;
    map['isInspectable'] = _isInspectable == null ? null : _isInspectable;
    final _shouldPrintBackgrounds = this.shouldPrintBackgrounds;
    map['shouldPrintBackgrounds'] = _shouldPrintBackgrounds == null
        ? null
        : _shouldPrintBackgrounds;
    final _allowBackgroundAudioPlaying = this.allowBackgroundAudioPlaying;
    map['allowBackgroundAudioPlaying'] = _allowBackgroundAudioPlaying == null
        ? null
        : _allowBackgroundAudioPlaying;
    final _webViewAssetLoader = this.webViewAssetLoader;
    if (_webViewAssetLoader != null) {
      map['webViewAssetLoader'] = _webViewAssetLoader.toWire(
        depth: depth + 1,
        maxDepth: maxDepth,
      );
    }
    final _iframeAllow = this.iframeAllow;
    if (_iframeAllow != null) {
      map['iframeAllow'] = _iframeAllow;
    }
    final _iframeAllowFullscreen = this.iframeAllowFullscreen;
    if (_iframeAllowFullscreen != null) {
      map['iframeAllowFullscreen'] = _iframeAllowFullscreen;
    }
    final _iframeSandboxWire = this.iframeSandboxWire;
    if (_iframeSandboxWire != null) {
      map['iframeSandbox'] = _iframeSandboxWire;
    }
    final _iframeReferrerPolicy = this.iframeReferrerPolicy;
    if (_iframeReferrerPolicy != null) {
      map['iframeReferrerPolicy'] = _iframeReferrerPolicy.name;
    }
    final _iframeName = this.iframeName;
    if (_iframeName != null) {
      map['iframeName'] = _iframeName;
    }
    final _iframeCsp = this.iframeCsp;
    if (_iframeCsp != null) {
      map['iframeCsp'] = _iframeCsp;
    }
    final _dismissDialogues = this.dismissDialogues;
    map['dismissDialogues'] = _dismissDialogues == null
        ? null
        : _dismissDialogues;
    final _consoleLogEnabled = this.consoleLogEnabled;
    map['consoleLogEnabled'] = _consoleLogEnabled == null
        ? null
        : _consoleLogEnabled;
    final _passkeyBridgeEnabled = this.passkeyBridgeEnabled;
    map['passkeyBridgeEnabled'] = _passkeyBridgeEnabled == null
        ? null
        : _passkeyBridgeEnabled;
    final _insetsForWebContentToIgnoreWire =
        this.insetsForWebContentToIgnoreWire;
    if (_insetsForWebContentToIgnoreWire != null) {
      map['insetsForWebContentToIgnore'] = _insetsForWebContentToIgnoreWire;
    }
    final _useNetworkCapture = this.useNetworkCapture;
    if (_useNetworkCapture != null) {
      map['useNetworkCapture'] = _useNetworkCapture;
    }
    final _networkCaptureMaxBodySize = this.networkCaptureMaxBodySize;
    map['networkCaptureMaxBodySize'] = _networkCaptureMaxBodySize == null
        ? null
        : _networkCaptureMaxBodySize;
    final _networkCaptureBodies = this.networkCaptureBodies;
    map['networkCaptureBodies'] = _networkCaptureBodies == null
        ? null
        : _networkCaptureBodies;
    final _networkCaptureBinaryBodies = this.networkCaptureBinaryBodies;
    map['networkCaptureBinaryBodies'] = _networkCaptureBinaryBodies == null
        ? null
        : _networkCaptureBinaryBodies;
    final _networkCaptureUrlPatterns = this.networkCaptureUrlPatterns;
    map['networkCaptureUrlPatterns'] = _networkCaptureUrlPatterns == null
        ? null
        : _networkCaptureUrlPatterns;
    final _networkCaptureUrlPatternTypeWire =
        this.networkCaptureUrlPatternTypeWire;
    if (_networkCaptureUrlPatternTypeWire != null) {
      map['networkCaptureUrlPatternType'] = _networkCaptureUrlPatternTypeWire;
    }
    final _networkCaptureResourceTypesWire =
        this.networkCaptureResourceTypesWire;
    if (_networkCaptureResourceTypesWire != null) {
      map['networkCaptureResourceTypes'] = _networkCaptureResourceTypesWire;
    }
    final _networkCaptureMimeTypes = this.networkCaptureMimeTypes;
    map['networkCaptureMimeTypes'] = _networkCaptureMimeTypes == null
        ? null
        : _networkCaptureMimeTypes;
    final _networkCapture = this.networkCapture;
    if (_networkCapture != null) {
      map['networkCapture'] = _networkCapture;
    }
    return map;
  }

  static String? _zorphyDefault_userAgent() {
    return "";
  }

  static String? _zorphyDefault_applicationNameForUserAgent() {
    return "";
  }

  static bool? _zorphyDefault_javaScriptEnabled() {
    return true;
  }

  static bool? _zorphyDefault_javaScriptCanOpenWindowsAutomatically() {
    return false;
  }

  static bool? _zorphyDefault_mediaPlaybackRequiresUserGesture() {
    return true;
  }

  static bool? _zorphyDefault_verticalScrollBarEnabled() {
    return true;
  }

  static bool? _zorphyDefault_horizontalScrollBarEnabled() {
    return true;
  }

  static List<String>? _zorphyDefault_resourceCustomSchemes() {
    return const [];
  }

  static bool? _zorphyDefault_interceptOnlyAsyncAjaxRequests() {
    return true;
  }

  static bool? _zorphyDefault_incognito() {
    return false;
  }

  static bool? _zorphyDefault_cacheEnabled() {
    return true;
  }

  static bool? _zorphyDefault_transparentBackground() {
    return false;
  }

  static bool? _zorphyDefault_disableVerticalScroll() {
    return false;
  }

  static bool? _zorphyDefault_disableHorizontalScroll() {
    return false;
  }

  static bool? _zorphyDefault_disableContextMenu() {
    return false;
  }

  static bool? _zorphyDefault_supportZoom() {
    return true;
  }

  static bool? _zorphyDefault_allowFileAccessFromFileURLs() {
    return false;
  }

  static bool? _zorphyDefault_allowUniversalAccessFromFileURLs() {
    return false;
  }

  static bool? _zorphyDefault_builtInZoomControls() {
    return true;
  }

  static bool? _zorphyDefault_displayZoomControls() {
    return false;
  }

  static bool? _zorphyDefault_databaseEnabled() {
    return true;
  }

  static bool? _zorphyDefault_domStorageEnabled() {
    return true;
  }

  static bool? _zorphyDefault_useWideViewPort() {
    return true;
  }

  static bool? _zorphyDefault_safeBrowsingEnabled() {
    return true;
  }

  static bool? _zorphyDefault_allowContentAccess() {
    return true;
  }

  static bool? _zorphyDefault_allowFileAccess() {
    return true;
  }

  static bool? _zorphyDefault_blockNetworkImage() {
    return false;
  }

  static bool? _zorphyDefault_blockNetworkLoads() {
    return false;
  }

  static String? _zorphyDefault_cursiveFontFamily() {
    return "cursive";
  }

  static int? _zorphyDefault_defaultFixedFontSize() {
    return 16;
  }

  static int? _zorphyDefault_defaultFontSize() {
    return 16;
  }

  static String? _zorphyDefault_defaultTextEncodingName() {
    return "UTF-8";
  }

  static String? _zorphyDefault_fantasyFontFamily() {
    return "fantasy";
  }

  static String? _zorphyDefault_fixedFontFamily() {
    return "monospace";
  }

  static bool? _zorphyDefault_geolocationEnabled() {
    return true;
  }

  static bool? _zorphyDefault_loadWithOverviewMode() {
    return true;
  }

  static bool? _zorphyDefault_loadsImagesAutomatically() {
    return true;
  }

  static int? _zorphyDefault_minimumLogicalFontSize() {
    return 8;
  }

  static bool? _zorphyDefault_needInitialFocus() {
    return true;
  }

  static bool? _zorphyDefault_offscreenPreRaster() {
    return false;
  }

  static String? _zorphyDefault_sansSerifFontFamily() {
    return "sans-serif";
  }

  static String? _zorphyDefault_serifFontFamily() {
    return "sans-serif";
  }

  static String? _zorphyDefault_standardFontFamily() {
    return "sans-serif";
  }

  static bool? _zorphyDefault_saveFormData() {
    return true;
  }

  static bool? _zorphyDefault_thirdPartyCookiesEnabled() {
    return true;
  }

  static bool? _zorphyDefault_hardwareAcceleration() {
    return true;
  }

  static int? _zorphyDefault_initialScale() {
    return 0;
  }

  static bool? _zorphyDefault_supportMultipleWindows() {
    return false;
  }

  static bool? _zorphyDefault_useHybridComposition() {
    return true;
  }

  static bool? _zorphyDefault_scrollbarFadingEnabled() {
    return true;
  }

  static bool? _zorphyDefault_disableDefaultErrorPage() {
    return false;
  }

  static bool? _zorphyDefault_algorithmicDarkeningAllowed() {
    return false;
  }

  static bool? _zorphyDefault_enterpriseAuthenticationAppLinkPolicyEnabled() {
    return true;
  }

  static bool? _zorphyDefault_disallowOverScroll() {
    return false;
  }

  static bool? _zorphyDefault_enableViewportScale() {
    return false;
  }

  static bool? _zorphyDefault_suppressesIncrementalRendering() {
    return false;
  }

  static bool? _zorphyDefault_allowsAirPlayForMediaPlayback() {
    return true;
  }

  static bool? _zorphyDefault_allowsBackForwardNavigationGestures() {
    return true;
  }

  static bool? _zorphyDefault_allowsLinkPreview() {
    return true;
  }

  static bool? _zorphyDefault_ignoresViewportScaleLimits() {
    return false;
  }

  static bool? _zorphyDefault_allowsInlineMediaPlayback() {
    return false;
  }

  static bool? _zorphyDefault_allowsPictureInPictureMediaPlayback() {
    return true;
  }

  static bool? _zorphyDefault_isFraudulentWebsiteWarningEnabled() {
    return true;
  }

  static SelectionGranularity? _zorphyDefault_selectionGranularity() {
    return SelectionGranularity.DYNAMIC;
  }

  static bool? _zorphyDefault_sharedCookiesEnabled() {
    return false;
  }

  static bool? _zorphyDefault_automaticallyAdjustsScrollIndicatorInsets() {
    return false;
  }

  static bool? _zorphyDefault_accessibilityIgnoresInvertColors() {
    return false;
  }

  static ScrollViewDecelerationRate? _zorphyDefault_decelerationRate() {
    return ScrollViewDecelerationRate.NORMAL;
  }

  static bool? _zorphyDefault_alwaysBounceVertical() {
    return false;
  }

  static bool? _zorphyDefault_alwaysBounceHorizontal() {
    return false;
  }

  static bool? _zorphyDefault_scrollsToTop() {
    return true;
  }

  static bool? _zorphyDefault_isPagingEnabled() {
    return false;
  }

  static double? _zorphyDefault_maximumZoomScale() {
    return 1.0;
  }

  static double? _zorphyDefault_minimumZoomScale() {
    return 1.0;
  }

  static ScrollViewContentInsetAdjustmentBehavior?
  _zorphyDefault_contentInsetAdjustmentBehavior() {
    return ScrollViewContentInsetAdjustmentBehavior.NEVER;
  }

  static bool? _zorphyDefault_isDirectionalLockEnabled() {
    return false;
  }

  static double? _zorphyDefault_pageZoom() {
    return 1.0;
  }

  static bool? _zorphyDefault_limitsNavigationsToAppBoundDomains() {
    return false;
  }

  static bool? _zorphyDefault_applePayAPIEnabled() {
    return false;
  }

  static bool? _zorphyDefault_disableLongPressContextMenuOnLinks() {
    return false;
  }

  static bool? _zorphyDefault_disableInputAccessoryView() {
    return false;
  }

  static bool? _zorphyDefault_isTextInteractionEnabled() {
    return true;
  }

  static bool? _zorphyDefault_isSiteSpecificQuirksModeEnabled() {
    return true;
  }

  static bool? _zorphyDefault_upgradeKnownHostsToHTTPS() {
    return true;
  }

  static bool? _zorphyDefault_isElementFullscreenEnabled() {
    return true;
  }

  static bool? _zorphyDefault_isFindInteractionEnabled() {
    return false;
  }

  static bool? _zorphyDefault_isInspectable() {
    return false;
  }

  static bool? _zorphyDefault_shouldPrintBackgrounds() {
    return false;
  }

  static bool? _zorphyDefault_allowBackgroundAudioPlaying() {
    return false;
  }

  static bool? _zorphyDefault_dismissDialogues() {
    return false;
  }

  static bool? _zorphyDefault_consoleLogEnabled() {
    return true;
  }

  static bool? _zorphyDefault_passkeyBridgeEnabled() {
    return true;
  }

  static int? _zorphyDefault_networkCaptureMaxBodySize() {
    return 50000;
  }

  static bool? _zorphyDefault_networkCaptureBodies() {
    return true;
  }

  static bool? _zorphyDefault_networkCaptureBinaryBodies() {
    return false;
  }

  static List<String>? _zorphyDefault_networkCaptureUrlPatterns() {
    return const [];
  }

  static List<String>? _zorphyDefault_networkCaptureMimeTypes() {
    return const [];
  }

  static ZorphyBoundaryResult<InAppWebViewSettings> fromJson(
    Map<String, dynamic> json,
  ) {
    return InAppWebViewSettings.fromWire(json);
  }

  Map<String, dynamic> toJson() {
    return toWire();
  }

  /// Resolves a JSON Pointer into a [ZorphyLens] over [InAppWebViewSettings].
  ///
  /// One switch step per segment, so a pointer costs O(depth)
  /// — no regex, no mirrors, no reflective lookup.
  ///
  /// A pointer this node does not carry answers `null`.
  static ZorphyLens<InAppWebViewSettings, Object?>? resolvePath(
    String pointer,
  ) {
    return switch (pointer) {
      useShouldOverrideUrlLoadingPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: useShouldOverrideUrlLoadingPointer,
          get: (root) => root.useShouldOverrideUrlLoading,
          set: (root, value) =>
              root.copyWith(useShouldOverrideUrlLoading: value as bool?),
        ),
      useOnLoadResourcePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: useOnLoadResourcePointer,
        get: (root) => root.useOnLoadResource,
        set: (root, value) => root.copyWith(useOnLoadResource: value as bool?),
      ),
      useOnDownloadStartPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: useOnDownloadStartPointer,
        get: (root) => root.useOnDownloadStart,
        set: (root, value) => root.copyWith(useOnDownloadStart: value as bool?),
      ),
      userAgentPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: userAgentPointer,
        get: (root) => root.userAgent,
        set: (root, value) => root.copyWith(userAgent: value as String?),
      ),
      applicationNameForUserAgentPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: applicationNameForUserAgentPointer,
          get: (root) => root.applicationNameForUserAgent,
          set: (root, value) =>
              root.copyWith(applicationNameForUserAgent: value as String?),
        ),
      javaScriptEnabledPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: javaScriptEnabledPointer,
        get: (root) => root.javaScriptEnabled,
        set: (root, value) => root.copyWith(javaScriptEnabled: value as bool?),
      ),
      javaScriptCanOpenWindowsAutomaticallyPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: javaScriptCanOpenWindowsAutomaticallyPointer,
          get: (root) => root.javaScriptCanOpenWindowsAutomatically,
          set: (root, value) => root.copyWith(
            javaScriptCanOpenWindowsAutomatically: value as bool?,
          ),
        ),
      mediaPlaybackRequiresUserGesturePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: mediaPlaybackRequiresUserGesturePointer,
          get: (root) => root.mediaPlaybackRequiresUserGesture,
          set: (root, value) =>
              root.copyWith(mediaPlaybackRequiresUserGesture: value as bool?),
        ),
      minimumFontSizePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: minimumFontSizePointer,
        get: (root) => root.minimumFontSize,
        set: (root, value) => root.copyWith(minimumFontSize: value as int?),
      ),
      verticalScrollBarEnabledPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: verticalScrollBarEnabledPointer,
          get: (root) => root.verticalScrollBarEnabled,
          set: (root, value) =>
              root.copyWith(verticalScrollBarEnabled: value as bool?),
        ),
      horizontalScrollBarEnabledPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: horizontalScrollBarEnabledPointer,
          get: (root) => root.horizontalScrollBarEnabled,
          set: (root, value) =>
              root.copyWith(horizontalScrollBarEnabled: value as bool?),
        ),
      resourceCustomSchemesPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: resourceCustomSchemesPointer,
        get: (root) => root.resourceCustomSchemes,
        set: (root, value) =>
            root.copyWith(resourceCustomSchemes: value as List<String>?),
      ),
      contentBlockersPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: contentBlockersPointer,
        get: (root) => root.contentBlockers,
        set: (root, value) =>
            root.copyWith(contentBlockers: value as List<ContentBlocker>?),
      ),
      preferredContentModeWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: preferredContentModeWirePointer,
          get: (root) => root.preferredContentModeWire,
          set: (root, value) =>
              root.copyWith(preferredContentModeWire: value as Object?),
        ),
      useShouldInterceptAjaxRequestPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: useShouldInterceptAjaxRequestPointer,
          get: (root) => root.useShouldInterceptAjaxRequest,
          set: (root, value) =>
              root.copyWith(useShouldInterceptAjaxRequest: value as bool?),
        ),
      interceptOnlyAsyncAjaxRequestsPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: interceptOnlyAsyncAjaxRequestsPointer,
          get: (root) => root.interceptOnlyAsyncAjaxRequests,
          set: (root, value) =>
              root.copyWith(interceptOnlyAsyncAjaxRequests: value as bool?),
        ),
      useShouldInterceptFetchRequestPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: useShouldInterceptFetchRequestPointer,
          get: (root) => root.useShouldInterceptFetchRequest,
          set: (root, value) =>
              root.copyWith(useShouldInterceptFetchRequest: value as bool?),
        ),
      incognitoPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: incognitoPointer,
        get: (root) => root.incognito,
        set: (root, value) => root.copyWith(incognito: value as bool?),
      ),
      persistentStoreIdentifierPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: persistentStoreIdentifierPointer,
          get: (root) => root.persistentStoreIdentifier,
          set: (root, value) =>
              root.copyWith(persistentStoreIdentifier: value as String?),
        ),
      cacheEnabledPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: cacheEnabledPointer,
        get: (root) => root.cacheEnabled,
        set: (root, value) => root.copyWith(cacheEnabled: value as bool?),
      ),
      transparentBackgroundPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: transparentBackgroundPointer,
        get: (root) => root.transparentBackground,
        set: (root, value) =>
            root.copyWith(transparentBackground: value as bool?),
      ),
      disableVerticalScrollPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: disableVerticalScrollPointer,
        get: (root) => root.disableVerticalScroll,
        set: (root, value) =>
            root.copyWith(disableVerticalScroll: value as bool?),
      ),
      disableHorizontalScrollPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: disableHorizontalScrollPointer,
          get: (root) => root.disableHorizontalScroll,
          set: (root, value) =>
              root.copyWith(disableHorizontalScroll: value as bool?),
        ),
      disableContextMenuPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: disableContextMenuPointer,
        get: (root) => root.disableContextMenu,
        set: (root, value) => root.copyWith(disableContextMenu: value as bool?),
      ),
      stylusHandwritingEnabledPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: stylusHandwritingEnabledPointer,
          get: (root) => root.stylusHandwritingEnabled,
          set: (root, value) =>
              root.copyWith(stylusHandwritingEnabled: value as bool?),
        ),
      supportZoomPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: supportZoomPointer,
        get: (root) => root.supportZoom,
        set: (root, value) => root.copyWith(supportZoom: value as bool?),
      ),
      allowFileAccessFromFileURLsPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: allowFileAccessFromFileURLsPointer,
          get: (root) => root.allowFileAccessFromFileURLs,
          set: (root, value) =>
              root.copyWith(allowFileAccessFromFileURLs: value as bool?),
        ),
      allowUniversalAccessFromFileURLsPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: allowUniversalAccessFromFileURLsPointer,
          get: (root) => root.allowUniversalAccessFromFileURLs,
          set: (root, value) =>
              root.copyWith(allowUniversalAccessFromFileURLs: value as bool?),
        ),
      builtInZoomControlsPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: builtInZoomControlsPointer,
        get: (root) => root.builtInZoomControls,
        set: (root, value) =>
            root.copyWith(builtInZoomControls: value as bool?),
      ),
      displayZoomControlsPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: displayZoomControlsPointer,
        get: (root) => root.displayZoomControls,
        set: (root, value) =>
            root.copyWith(displayZoomControls: value as bool?),
      ),
      databaseEnabledPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: databaseEnabledPointer,
        get: (root) => root.databaseEnabled,
        set: (root, value) => root.copyWith(databaseEnabled: value as bool?),
      ),
      domStorageEnabledPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: domStorageEnabledPointer,
        get: (root) => root.domStorageEnabled,
        set: (root, value) => root.copyWith(domStorageEnabled: value as bool?),
      ),
      useWideViewPortPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: useWideViewPortPointer,
        get: (root) => root.useWideViewPort,
        set: (root, value) => root.copyWith(useWideViewPort: value as bool?),
      ),
      safeBrowsingEnabledPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: safeBrowsingEnabledPointer,
        get: (root) => root.safeBrowsingEnabled,
        set: (root, value) =>
            root.copyWith(safeBrowsingEnabled: value as bool?),
      ),
      mixedContentModeWirePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: mixedContentModeWirePointer,
        get: (root) => root.mixedContentModeWire,
        set: (root, value) =>
            root.copyWith(mixedContentModeWire: value as Object?),
      ),
      allowContentAccessPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: allowContentAccessPointer,
        get: (root) => root.allowContentAccess,
        set: (root, value) => root.copyWith(allowContentAccess: value as bool?),
      ),
      allowFileAccessPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: allowFileAccessPointer,
        get: (root) => root.allowFileAccess,
        set: (root, value) => root.copyWith(allowFileAccess: value as bool?),
      ),
      blockNetworkImagePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: blockNetworkImagePointer,
        get: (root) => root.blockNetworkImage,
        set: (root, value) => root.copyWith(blockNetworkImage: value as bool?),
      ),
      blockNetworkLoadsPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: blockNetworkLoadsPointer,
        get: (root) => root.blockNetworkLoads,
        set: (root, value) => root.copyWith(blockNetworkLoads: value as bool?),
      ),
      cacheModeWirePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: cacheModeWirePointer,
        get: (root) => root.cacheModeWire,
        set: (root, value) => root.copyWith(cacheModeWire: value as Object?),
      ),
      cursiveFontFamilyPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: cursiveFontFamilyPointer,
        get: (root) => root.cursiveFontFamily,
        set: (root, value) =>
            root.copyWith(cursiveFontFamily: value as String?),
      ),
      defaultFixedFontSizePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: defaultFixedFontSizePointer,
        get: (root) => root.defaultFixedFontSize,
        set: (root, value) =>
            root.copyWith(defaultFixedFontSize: value as int?),
      ),
      defaultFontSizePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: defaultFontSizePointer,
        get: (root) => root.defaultFontSize,
        set: (root, value) => root.copyWith(defaultFontSize: value as int?),
      ),
      defaultTextEncodingNamePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: defaultTextEncodingNamePointer,
          get: (root) => root.defaultTextEncodingName,
          set: (root, value) =>
              root.copyWith(defaultTextEncodingName: value as String?),
        ),
      disabledActionModeMenuItemsWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: disabledActionModeMenuItemsWirePointer,
          get: (root) => root.disabledActionModeMenuItemsWire,
          set: (root, value) =>
              root.copyWith(disabledActionModeMenuItemsWire: value as Object?),
        ),
      fantasyFontFamilyPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: fantasyFontFamilyPointer,
        get: (root) => root.fantasyFontFamily,
        set: (root, value) =>
            root.copyWith(fantasyFontFamily: value as String?),
      ),
      fixedFontFamilyPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: fixedFontFamilyPointer,
        get: (root) => root.fixedFontFamily,
        set: (root, value) => root.copyWith(fixedFontFamily: value as String?),
      ),
      forceDarkWirePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: forceDarkWirePointer,
        get: (root) => root.forceDarkWire,
        set: (root, value) => root.copyWith(forceDarkWire: value as Object?),
      ),
      forceDarkStrategyWirePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: forceDarkStrategyWirePointer,
        get: (root) => root.forceDarkStrategyWire,
        set: (root, value) =>
            root.copyWith(forceDarkStrategyWire: value as Object?),
      ),
      geolocationEnabledPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: geolocationEnabledPointer,
        get: (root) => root.geolocationEnabled,
        set: (root, value) => root.copyWith(geolocationEnabled: value as bool?),
      ),
      layoutAlgorithmPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: layoutAlgorithmPointer,
        get: (root) => root.layoutAlgorithm,
        set: (root, value) =>
            root.copyWith(layoutAlgorithm: value as LayoutAlgorithm?),
      ),
      loadWithOverviewModePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: loadWithOverviewModePointer,
        get: (root) => root.loadWithOverviewMode,
        set: (root, value) =>
            root.copyWith(loadWithOverviewMode: value as bool?),
      ),
      loadsImagesAutomaticallyPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: loadsImagesAutomaticallyPointer,
          get: (root) => root.loadsImagesAutomatically,
          set: (root, value) =>
              root.copyWith(loadsImagesAutomatically: value as bool?),
        ),
      minimumLogicalFontSizePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: minimumLogicalFontSizePointer,
          get: (root) => root.minimumLogicalFontSize,
          set: (root, value) =>
              root.copyWith(minimumLogicalFontSize: value as int?),
        ),
      needInitialFocusPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: needInitialFocusPointer,
        get: (root) => root.needInitialFocus,
        set: (root, value) => root.copyWith(needInitialFocus: value as bool?),
      ),
      offscreenPreRasterPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: offscreenPreRasterPointer,
        get: (root) => root.offscreenPreRaster,
        set: (root, value) => root.copyWith(offscreenPreRaster: value as bool?),
      ),
      sansSerifFontFamilyPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: sansSerifFontFamilyPointer,
        get: (root) => root.sansSerifFontFamily,
        set: (root, value) =>
            root.copyWith(sansSerifFontFamily: value as String?),
      ),
      serifFontFamilyPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: serifFontFamilyPointer,
        get: (root) => root.serifFontFamily,
        set: (root, value) => root.copyWith(serifFontFamily: value as String?),
      ),
      standardFontFamilyPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: standardFontFamilyPointer,
        get: (root) => root.standardFontFamily,
        set: (root, value) =>
            root.copyWith(standardFontFamily: value as String?),
      ),
      saveFormDataPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: saveFormDataPointer,
        get: (root) => root.saveFormData,
        set: (root, value) => root.copyWith(saveFormData: value as bool?),
      ),
      thirdPartyCookiesEnabledPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: thirdPartyCookiesEnabledPointer,
          get: (root) => root.thirdPartyCookiesEnabled,
          set: (root, value) =>
              root.copyWith(thirdPartyCookiesEnabled: value as bool?),
        ),
      hardwareAccelerationPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: hardwareAccelerationPointer,
        get: (root) => root.hardwareAcceleration,
        set: (root, value) =>
            root.copyWith(hardwareAcceleration: value as bool?),
      ),
      initialScalePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: initialScalePointer,
        get: (root) => root.initialScale,
        set: (root, value) => root.copyWith(initialScale: value as int?),
      ),
      supportMultipleWindowsPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: supportMultipleWindowsPointer,
          get: (root) => root.supportMultipleWindows,
          set: (root, value) =>
              root.copyWith(supportMultipleWindows: value as bool?),
        ),
      regexToCancelSubFramesLoadingPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: regexToCancelSubFramesLoadingPointer,
          get: (root) => root.regexToCancelSubFramesLoading,
          set: (root, value) =>
              root.copyWith(regexToCancelSubFramesLoading: value as String?),
        ),
      regexToCancelOverrideUrlLoadingPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: regexToCancelOverrideUrlLoadingPointer,
          get: (root) => root.regexToCancelOverrideUrlLoading,
          set: (root, value) =>
              root.copyWith(regexToCancelOverrideUrlLoading: value as String?),
        ),
      useHybridCompositionPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: useHybridCompositionPointer,
        get: (root) => root.useHybridComposition,
        set: (root, value) =>
            root.copyWith(useHybridComposition: value as bool?),
      ),
      useShouldInterceptRequestPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: useShouldInterceptRequestPointer,
          get: (root) => root.useShouldInterceptRequest,
          set: (root, value) =>
              root.copyWith(useShouldInterceptRequest: value as bool?),
        ),
      useOnRenderProcessGonePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: useOnRenderProcessGonePointer,
          get: (root) => root.useOnRenderProcessGone,
          set: (root, value) =>
              root.copyWith(useOnRenderProcessGone: value as bool?),
        ),
      overScrollModeWirePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: overScrollModeWirePointer,
        get: (root) => root.overScrollModeWire,
        set: (root, value) =>
            root.copyWith(overScrollModeWire: value as Object?),
      ),
      networkAvailablePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: networkAvailablePointer,
        get: (root) => root.networkAvailable,
        set: (root, value) => root.copyWith(networkAvailable: value as bool?),
      ),
      scrollBarStyleWirePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: scrollBarStyleWirePointer,
        get: (root) => root.scrollBarStyleWire,
        set: (root, value) =>
            root.copyWith(scrollBarStyleWire: value as Object?),
      ),
      verticalScrollbarPositionWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: verticalScrollbarPositionWirePointer,
          get: (root) => root.verticalScrollbarPositionWire,
          set: (root, value) =>
              root.copyWith(verticalScrollbarPositionWire: value as Object?),
        ),
      scrollBarDefaultDelayBeforeFadePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: scrollBarDefaultDelayBeforeFadePointer,
          get: (root) => root.scrollBarDefaultDelayBeforeFade,
          set: (root, value) =>
              root.copyWith(scrollBarDefaultDelayBeforeFade: value as int?),
        ),
      scrollbarFadingEnabledPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: scrollbarFadingEnabledPointer,
          get: (root) => root.scrollbarFadingEnabled,
          set: (root, value) =>
              root.copyWith(scrollbarFadingEnabled: value as bool?),
        ),
      scrollBarFadeDurationPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: scrollBarFadeDurationPointer,
        get: (root) => root.scrollBarFadeDuration,
        set: (root, value) =>
            root.copyWith(scrollBarFadeDuration: value as int?),
      ),
      rendererPriorityPolicyPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: rendererPriorityPolicyPointer,
          get: (root) => root.rendererPriorityPolicy,
          set: (root, value) => root.copyWith(
            rendererPriorityPolicy: value as RendererPriorityPolicy?,
          ),
        ),
      disableDefaultErrorPagePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: disableDefaultErrorPagePointer,
          get: (root) => root.disableDefaultErrorPage,
          set: (root, value) =>
              root.copyWith(disableDefaultErrorPage: value as bool?),
        ),
      verticalScrollbarThumbColorWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: verticalScrollbarThumbColorWirePointer,
          get: (root) => root.verticalScrollbarThumbColorWire,
          set: (root, value) =>
              root.copyWith(verticalScrollbarThumbColorWire: value as Object?),
        ),
      verticalScrollbarTrackColorWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: verticalScrollbarTrackColorWirePointer,
          get: (root) => root.verticalScrollbarTrackColorWire,
          set: (root, value) =>
              root.copyWith(verticalScrollbarTrackColorWire: value as Object?),
        ),
      horizontalScrollbarThumbColorWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: horizontalScrollbarThumbColorWirePointer,
          get: (root) => root.horizontalScrollbarThumbColorWire,
          set: (root, value) => root.copyWith(
            horizontalScrollbarThumbColorWire: value as Object?,
          ),
        ),
      horizontalScrollbarTrackColorWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: horizontalScrollbarTrackColorWirePointer,
          get: (root) => root.horizontalScrollbarTrackColorWire,
          set: (root, value) => root.copyWith(
            horizontalScrollbarTrackColorWire: value as Object?,
          ),
        ),
      algorithmicDarkeningAllowedPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: algorithmicDarkeningAllowedPointer,
          get: (root) => root.algorithmicDarkeningAllowed,
          set: (root, value) =>
              root.copyWith(algorithmicDarkeningAllowed: value as bool?),
        ),
      paymentRequestEnabledPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: paymentRequestEnabledPointer,
        get: (root) => root.paymentRequestEnabled,
        set: (root, value) =>
            root.copyWith(paymentRequestEnabled: value as bool?),
      ),
      webAuthenticationSupportWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: webAuthenticationSupportWirePointer,
          get: (root) => root.webAuthenticationSupportWire,
          set: (root, value) =>
              root.copyWith(webAuthenticationSupportWire: value as Object?),
        ),
      enterpriseAuthenticationAppLinkPolicyEnabledPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: enterpriseAuthenticationAppLinkPolicyEnabledPointer,
          get: (root) => root.enterpriseAuthenticationAppLinkPolicyEnabled,
          set: (root, value) => root.copyWith(
            enterpriseAuthenticationAppLinkPolicyEnabled: value as bool?,
          ),
        ),
      defaultVideoPosterWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: defaultVideoPosterWirePointer,
          get: (root) => root.defaultVideoPosterWire,
          set: (root, value) =>
              root.copyWith(defaultVideoPosterWire: value as Object?),
        ),
      requestedWithHeaderOriginAllowListPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: requestedWithHeaderOriginAllowListPointer,
          get: (root) => root.requestedWithHeaderOriginAllowList,
          set: (root, value) => root.copyWith(
            requestedWithHeaderOriginAllowList: value as Set<String>?,
          ),
        ),
      disallowOverScrollPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: disallowOverScrollPointer,
        get: (root) => root.disallowOverScroll,
        set: (root, value) => root.copyWith(disallowOverScroll: value as bool?),
      ),
      enableViewportScalePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: enableViewportScalePointer,
        get: (root) => root.enableViewportScale,
        set: (root, value) =>
            root.copyWith(enableViewportScale: value as bool?),
      ),
      suppressesIncrementalRenderingPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: suppressesIncrementalRenderingPointer,
          get: (root) => root.suppressesIncrementalRendering,
          set: (root, value) =>
              root.copyWith(suppressesIncrementalRendering: value as bool?),
        ),
      allowsAirPlayForMediaPlaybackPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: allowsAirPlayForMediaPlaybackPointer,
          get: (root) => root.allowsAirPlayForMediaPlayback,
          set: (root, value) =>
              root.copyWith(allowsAirPlayForMediaPlayback: value as bool?),
        ),
      allowsBackForwardNavigationGesturesPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: allowsBackForwardNavigationGesturesPointer,
          get: (root) => root.allowsBackForwardNavigationGestures,
          set: (root, value) => root.copyWith(
            allowsBackForwardNavigationGestures: value as bool?,
          ),
        ),
      allowsLinkPreviewPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: allowsLinkPreviewPointer,
        get: (root) => root.allowsLinkPreview,
        set: (root, value) => root.copyWith(allowsLinkPreview: value as bool?),
      ),
      ignoresViewportScaleLimitsPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: ignoresViewportScaleLimitsPointer,
          get: (root) => root.ignoresViewportScaleLimits,
          set: (root, value) =>
              root.copyWith(ignoresViewportScaleLimits: value as bool?),
        ),
      allowsInlineMediaPlaybackPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: allowsInlineMediaPlaybackPointer,
          get: (root) => root.allowsInlineMediaPlayback,
          set: (root, value) =>
              root.copyWith(allowsInlineMediaPlayback: value as bool?),
        ),
      allowsPictureInPictureMediaPlaybackPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: allowsPictureInPictureMediaPlaybackPointer,
          get: (root) => root.allowsPictureInPictureMediaPlayback,
          set: (root, value) => root.copyWith(
            allowsPictureInPictureMediaPlayback: value as bool?,
          ),
        ),
      isFraudulentWebsiteWarningEnabledPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: isFraudulentWebsiteWarningEnabledPointer,
          get: (root) => root.isFraudulentWebsiteWarningEnabled,
          set: (root, value) =>
              root.copyWith(isFraudulentWebsiteWarningEnabled: value as bool?),
        ),
      selectionGranularityPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: selectionGranularityPointer,
        get: (root) => root.selectionGranularity,
        set: (root, value) =>
            root.copyWith(selectionGranularity: value as SelectionGranularity?),
      ),
      dataDetectorTypesPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: dataDetectorTypesPointer,
        get: (root) => root.dataDetectorTypes,
        set: (root, value) =>
            root.copyWith(dataDetectorTypes: value as List<DataDetectorTypes>?),
      ),
      sharedCookiesEnabledPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: sharedCookiesEnabledPointer,
        get: (root) => root.sharedCookiesEnabled,
        set: (root, value) =>
            root.copyWith(sharedCookiesEnabled: value as bool?),
      ),
      automaticallyAdjustsScrollIndicatorInsetsPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: automaticallyAdjustsScrollIndicatorInsetsPointer,
          get: (root) => root.automaticallyAdjustsScrollIndicatorInsets,
          set: (root, value) => root.copyWith(
            automaticallyAdjustsScrollIndicatorInsets: value as bool?,
          ),
        ),
      accessibilityIgnoresInvertColorsPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: accessibilityIgnoresInvertColorsPointer,
          get: (root) => root.accessibilityIgnoresInvertColors,
          set: (root, value) =>
              root.copyWith(accessibilityIgnoresInvertColors: value as bool?),
        ),
      decelerationRatePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: decelerationRatePointer,
        get: (root) => root.decelerationRate,
        set: (root, value) => root.copyWith(
          decelerationRate: value as ScrollViewDecelerationRate?,
        ),
      ),
      alwaysBounceVerticalPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: alwaysBounceVerticalPointer,
        get: (root) => root.alwaysBounceVertical,
        set: (root, value) =>
            root.copyWith(alwaysBounceVertical: value as bool?),
      ),
      alwaysBounceHorizontalPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: alwaysBounceHorizontalPointer,
          get: (root) => root.alwaysBounceHorizontal,
          set: (root, value) =>
              root.copyWith(alwaysBounceHorizontal: value as bool?),
        ),
      bouncesHorizontallyPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: bouncesHorizontallyPointer,
        get: (root) => root.bouncesHorizontally,
        set: (root, value) =>
            root.copyWith(bouncesHorizontally: value as bool?),
      ),
      bouncesVerticallyPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: bouncesVerticallyPointer,
        get: (root) => root.bouncesVertically,
        set: (root, value) => root.copyWith(bouncesVertically: value as bool?),
      ),
      scrollsToTopPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: scrollsToTopPointer,
        get: (root) => root.scrollsToTop,
        set: (root, value) => root.copyWith(scrollsToTop: value as bool?),
      ),
      isPagingEnabledPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: isPagingEnabledPointer,
        get: (root) => root.isPagingEnabled,
        set: (root, value) => root.copyWith(isPagingEnabled: value as bool?),
      ),
      maximumZoomScalePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: maximumZoomScalePointer,
        get: (root) => root.maximumZoomScale,
        set: (root, value) => root.copyWith(maximumZoomScale: value as double?),
      ),
      minimumZoomScalePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: minimumZoomScalePointer,
        get: (root) => root.minimumZoomScale,
        set: (root, value) => root.copyWith(minimumZoomScale: value as double?),
      ),
      contentInsetAdjustmentBehaviorPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: contentInsetAdjustmentBehaviorPointer,
          get: (root) => root.contentInsetAdjustmentBehavior,
          set: (root, value) => root.copyWith(
            contentInsetAdjustmentBehavior:
                value as ScrollViewContentInsetAdjustmentBehavior?,
          ),
        ),
      isDirectionalLockEnabledPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: isDirectionalLockEnabledPointer,
          get: (root) => root.isDirectionalLockEnabled,
          set: (root, value) =>
              root.copyWith(isDirectionalLockEnabled: value as bool?),
        ),
      mediaTypePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: mediaTypePointer,
        get: (root) => root.mediaType,
        set: (root, value) => root.copyWith(mediaType: value as String?),
      ),
      pageZoomPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: pageZoomPointer,
        get: (root) => root.pageZoom,
        set: (root, value) => root.copyWith(pageZoom: value as double?),
      ),
      limitsNavigationsToAppBoundDomainsPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: limitsNavigationsToAppBoundDomainsPointer,
          get: (root) => root.limitsNavigationsToAppBoundDomains,
          set: (root, value) =>
              root.copyWith(limitsNavigationsToAppBoundDomains: value as bool?),
        ),
      useOnNavigationResponsePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: useOnNavigationResponsePointer,
          get: (root) => root.useOnNavigationResponse,
          set: (root, value) =>
              root.copyWith(useOnNavigationResponse: value as bool?),
        ),
      applePayAPIEnabledPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: applePayAPIEnabledPointer,
        get: (root) => root.applePayAPIEnabled,
        set: (root, value) => root.copyWith(applePayAPIEnabled: value as bool?),
      ),
      allowingReadAccessToWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: allowingReadAccessToWirePointer,
          get: (root) => root.allowingReadAccessToWire,
          set: (root, value) =>
              root.copyWith(allowingReadAccessToWire: value as Object?),
        ),
      disableLongPressContextMenuOnLinksPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: disableLongPressContextMenuOnLinksPointer,
          get: (root) => root.disableLongPressContextMenuOnLinks,
          set: (root, value) =>
              root.copyWith(disableLongPressContextMenuOnLinks: value as bool?),
        ),
      disableInputAccessoryViewPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: disableInputAccessoryViewPointer,
          get: (root) => root.disableInputAccessoryView,
          set: (root, value) =>
              root.copyWith(disableInputAccessoryView: value as bool?),
        ),
      underPageBackgroundColorWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: underPageBackgroundColorWirePointer,
          get: (root) => root.underPageBackgroundColorWire,
          set: (root, value) =>
              root.copyWith(underPageBackgroundColorWire: value as Object?),
        ),
      isTextInteractionEnabledPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: isTextInteractionEnabledPointer,
          get: (root) => root.isTextInteractionEnabled,
          set: (root, value) =>
              root.copyWith(isTextInteractionEnabled: value as bool?),
        ),
      isSiteSpecificQuirksModeEnabledPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: isSiteSpecificQuirksModeEnabledPointer,
          get: (root) => root.isSiteSpecificQuirksModeEnabled,
          set: (root, value) =>
              root.copyWith(isSiteSpecificQuirksModeEnabled: value as bool?),
        ),
      upgradeKnownHostsToHTTPSPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: upgradeKnownHostsToHTTPSPointer,
          get: (root) => root.upgradeKnownHostsToHTTPS,
          set: (root, value) =>
              root.copyWith(upgradeKnownHostsToHTTPS: value as bool?),
        ),
      isElementFullscreenEnabledPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: isElementFullscreenEnabledPointer,
          get: (root) => root.isElementFullscreenEnabled,
          set: (root, value) =>
              root.copyWith(isElementFullscreenEnabled: value as bool?),
        ),
      isFindInteractionEnabledPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: isFindInteractionEnabledPointer,
          get: (root) => root.isFindInteractionEnabled,
          set: (root, value) =>
              root.copyWith(isFindInteractionEnabled: value as bool?),
        ),
      minimumViewportInsetWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: minimumViewportInsetWirePointer,
          get: (root) => root.minimumViewportInsetWire,
          set: (root, value) =>
              root.copyWith(minimumViewportInsetWire: value as Object?),
        ),
      maximumViewportInsetWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: maximumViewportInsetWirePointer,
          get: (root) => root.maximumViewportInsetWire,
          set: (root, value) =>
              root.copyWith(maximumViewportInsetWire: value as Object?),
        ),
      isInspectablePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: isInspectablePointer,
        get: (root) => root.isInspectable,
        set: (root, value) => root.copyWith(isInspectable: value as bool?),
      ),
      shouldPrintBackgroundsPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: shouldPrintBackgroundsPointer,
          get: (root) => root.shouldPrintBackgrounds,
          set: (root, value) =>
              root.copyWith(shouldPrintBackgrounds: value as bool?),
        ),
      allowBackgroundAudioPlayingPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: allowBackgroundAudioPlayingPointer,
          get: (root) => root.allowBackgroundAudioPlaying,
          set: (root, value) =>
              root.copyWith(allowBackgroundAudioPlaying: value as bool?),
        ),
      webViewAssetLoaderPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: webViewAssetLoaderPointer,
        get: (root) => root.webViewAssetLoader,
        set: (root, value) =>
            root.copyWith(webViewAssetLoader: value as WebViewAssetLoader?),
      ),
      iframeAllowPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: iframeAllowPointer,
        get: (root) => root.iframeAllow,
        set: (root, value) => root.copyWith(iframeAllow: value as String?),
      ),
      iframeAllowFullscreenPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: iframeAllowFullscreenPointer,
        get: (root) => root.iframeAllowFullscreen,
        set: (root, value) =>
            root.copyWith(iframeAllowFullscreen: value as bool?),
      ),
      iframeSandboxWirePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: iframeSandboxWirePointer,
        get: (root) => root.iframeSandboxWire,
        set: (root, value) =>
            root.copyWith(iframeSandboxWire: value as Object?),
      ),
      iframeReferrerPolicyPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: iframeReferrerPolicyPointer,
        get: (root) => root.iframeReferrerPolicy,
        set: (root, value) =>
            root.copyWith(iframeReferrerPolicy: value as ReferrerPolicy?),
      ),
      iframeNamePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: iframeNamePointer,
        get: (root) => root.iframeName,
        set: (root, value) => root.copyWith(iframeName: value as String?),
      ),
      iframeCspPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: iframeCspPointer,
        get: (root) => root.iframeCsp,
        set: (root, value) => root.copyWith(iframeCsp: value as String?),
      ),
      dismissDialoguesPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: dismissDialoguesPointer,
        get: (root) => root.dismissDialogues,
        set: (root, value) => root.copyWith(dismissDialogues: value as bool?),
      ),
      consoleLogEnabledPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: consoleLogEnabledPointer,
        get: (root) => root.consoleLogEnabled,
        set: (root, value) => root.copyWith(consoleLogEnabled: value as bool?),
      ),
      passkeyBridgeEnabledPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: passkeyBridgeEnabledPointer,
        get: (root) => root.passkeyBridgeEnabled,
        set: (root, value) =>
            root.copyWith(passkeyBridgeEnabled: value as bool?),
      ),
      insetsForWebContentToIgnoreWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: insetsForWebContentToIgnoreWirePointer,
          get: (root) => root.insetsForWebContentToIgnoreWire,
          set: (root, value) =>
              root.copyWith(insetsForWebContentToIgnoreWire: value as Object?),
        ),
      useNetworkCapturePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: useNetworkCapturePointer,
        get: (root) => root.useNetworkCapture,
        set: (root, value) => root.copyWith(useNetworkCapture: value as bool?),
      ),
      networkCaptureMaxBodySizePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: networkCaptureMaxBodySizePointer,
          get: (root) => root.networkCaptureMaxBodySize,
          set: (root, value) =>
              root.copyWith(networkCaptureMaxBodySize: value as int?),
        ),
      networkCaptureBodiesPointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: networkCaptureBodiesPointer,
        get: (root) => root.networkCaptureBodies,
        set: (root, value) =>
            root.copyWith(networkCaptureBodies: value as bool?),
      ),
      networkCaptureBinaryBodiesPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: networkCaptureBinaryBodiesPointer,
          get: (root) => root.networkCaptureBinaryBodies,
          set: (root, value) =>
              root.copyWith(networkCaptureBinaryBodies: value as bool?),
        ),
      networkCaptureUrlPatternsPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: networkCaptureUrlPatternsPointer,
          get: (root) => root.networkCaptureUrlPatterns,
          set: (root, value) =>
              root.copyWith(networkCaptureUrlPatterns: value as List<String>?),
        ),
      networkCaptureUrlPatternTypeWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: networkCaptureUrlPatternTypeWirePointer,
          get: (root) => root.networkCaptureUrlPatternTypeWire,
          set: (root, value) =>
              root.copyWith(networkCaptureUrlPatternTypeWire: value as Object?),
        ),
      networkCaptureResourceTypesWirePointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: networkCaptureResourceTypesWirePointer,
          get: (root) => root.networkCaptureResourceTypesWire,
          set: (root, value) =>
              root.copyWith(networkCaptureResourceTypesWire: value as Object?),
        ),
      networkCaptureMimeTypesPointer =>
        ZorphyLens<InAppWebViewSettings, Object?>(
          path: networkCaptureMimeTypesPointer,
          get: (root) => root.networkCaptureMimeTypes,
          set: (root, value) =>
              root.copyWith(networkCaptureMimeTypes: value as List<String>?),
        ),
      networkCapturePointer => ZorphyLens<InAppWebViewSettings, Object?>(
        path: networkCapturePointer,
        get: (root) => root.networkCapture,
        set: (root, value) =>
            root.copyWith(networkCapture: value as NetworkCaptureController?),
      ),
      _ => null,
    };
  }
}

abstract interface class InAppWebViewSettingsCopyWith {
  InAppWebViewSettings call({
    bool? useShouldOverrideUrlLoading,
    bool? useOnLoadResource,
    bool? useOnDownloadStart,
    String? userAgent,
    String? applicationNameForUserAgent,
    bool? javaScriptEnabled,
    bool? javaScriptCanOpenWindowsAutomatically,
    bool? mediaPlaybackRequiresUserGesture,
    int? minimumFontSize,
    bool? verticalScrollBarEnabled,
    bool? horizontalScrollBarEnabled,
    List<String>? resourceCustomSchemes,
    List<ContentBlocker>? contentBlockers,
    Object? preferredContentModeWire,
    bool? useShouldInterceptAjaxRequest,
    bool? interceptOnlyAsyncAjaxRequests,
    bool? useShouldInterceptFetchRequest,
    bool? incognito,
    String? persistentStoreIdentifier,
    bool? cacheEnabled,
    bool? transparentBackground,
    bool? disableVerticalScroll,
    bool? disableHorizontalScroll,
    bool? disableContextMenu,
    bool? stylusHandwritingEnabled,
    bool? supportZoom,
    bool? allowFileAccessFromFileURLs,
    bool? allowUniversalAccessFromFileURLs,
    bool? builtInZoomControls,
    bool? displayZoomControls,
    bool? databaseEnabled,
    bool? domStorageEnabled,
    bool? useWideViewPort,
    bool? safeBrowsingEnabled,
    Object? mixedContentModeWire,
    bool? allowContentAccess,
    bool? allowFileAccess,
    bool? blockNetworkImage,
    bool? blockNetworkLoads,
    Object? cacheModeWire,
    String? cursiveFontFamily,
    int? defaultFixedFontSize,
    int? defaultFontSize,
    String? defaultTextEncodingName,
    Object? disabledActionModeMenuItemsWire,
    String? fantasyFontFamily,
    String? fixedFontFamily,
    Object? forceDarkWire,
    Object? forceDarkStrategyWire,
    bool? geolocationEnabled,
    LayoutAlgorithm? layoutAlgorithm,
    bool? loadWithOverviewMode,
    bool? loadsImagesAutomatically,
    int? minimumLogicalFontSize,
    bool? needInitialFocus,
    bool? offscreenPreRaster,
    String? sansSerifFontFamily,
    String? serifFontFamily,
    String? standardFontFamily,
    bool? saveFormData,
    bool? thirdPartyCookiesEnabled,
    bool? hardwareAcceleration,
    int? initialScale,
    bool? supportMultipleWindows,
    String? regexToCancelSubFramesLoading,
    String? regexToCancelOverrideUrlLoading,
    bool? useHybridComposition,
    bool? useShouldInterceptRequest,
    bool? useOnRenderProcessGone,
    Object? overScrollModeWire,
    bool? networkAvailable,
    Object? scrollBarStyleWire,
    Object? verticalScrollbarPositionWire,
    int? scrollBarDefaultDelayBeforeFade,
    bool? scrollbarFadingEnabled,
    int? scrollBarFadeDuration,
    RendererPriorityPolicy? rendererPriorityPolicy,
    bool? disableDefaultErrorPage,
    Object? verticalScrollbarThumbColorWire,
    Object? verticalScrollbarTrackColorWire,
    Object? horizontalScrollbarThumbColorWire,
    Object? horizontalScrollbarTrackColorWire,
    bool? algorithmicDarkeningAllowed,
    bool? paymentRequestEnabled,
    Object? webAuthenticationSupportWire,
    bool? enterpriseAuthenticationAppLinkPolicyEnabled,
    Object? defaultVideoPosterWire,
    Set<String>? requestedWithHeaderOriginAllowList,
    bool? disallowOverScroll,
    bool? enableViewportScale,
    bool? suppressesIncrementalRendering,
    bool? allowsAirPlayForMediaPlayback,
    bool? allowsBackForwardNavigationGestures,
    bool? allowsLinkPreview,
    bool? ignoresViewportScaleLimits,
    bool? allowsInlineMediaPlayback,
    bool? allowsPictureInPictureMediaPlayback,
    bool? isFraudulentWebsiteWarningEnabled,
    SelectionGranularity? selectionGranularity,
    List<DataDetectorTypes>? dataDetectorTypes,
    bool? sharedCookiesEnabled,
    bool? automaticallyAdjustsScrollIndicatorInsets,
    bool? accessibilityIgnoresInvertColors,
    ScrollViewDecelerationRate? decelerationRate,
    bool? alwaysBounceVertical,
    bool? alwaysBounceHorizontal,
    bool? bouncesHorizontally,
    bool? bouncesVertically,
    bool? scrollsToTop,
    bool? isPagingEnabled,
    double? maximumZoomScale,
    double? minimumZoomScale,
    ScrollViewContentInsetAdjustmentBehavior? contentInsetAdjustmentBehavior,
    bool? isDirectionalLockEnabled,
    String? mediaType,
    double? pageZoom,
    bool? limitsNavigationsToAppBoundDomains,
    bool? useOnNavigationResponse,
    bool? applePayAPIEnabled,
    Object? allowingReadAccessToWire,
    bool? disableLongPressContextMenuOnLinks,
    bool? disableInputAccessoryView,
    Object? underPageBackgroundColorWire,
    bool? isTextInteractionEnabled,
    bool? isSiteSpecificQuirksModeEnabled,
    bool? upgradeKnownHostsToHTTPS,
    bool? isElementFullscreenEnabled,
    bool? isFindInteractionEnabled,
    Object? minimumViewportInsetWire,
    Object? maximumViewportInsetWire,
    bool? isInspectable,
    bool? shouldPrintBackgrounds,
    bool? allowBackgroundAudioPlaying,
    WebViewAssetLoader? webViewAssetLoader,
    String? iframeAllow,
    bool? iframeAllowFullscreen,
    Object? iframeSandboxWire,
    ReferrerPolicy? iframeReferrerPolicy,
    String? iframeName,
    String? iframeCsp,
    bool? dismissDialogues,
    bool? consoleLogEnabled,
    bool? passkeyBridgeEnabled,
    Object? insetsForWebContentToIgnoreWire,
    bool? useNetworkCapture,
    int? networkCaptureMaxBodySize,
    bool? networkCaptureBodies,
    bool? networkCaptureBinaryBodies,
    List<String>? networkCaptureUrlPatterns,
    Object? networkCaptureUrlPatternTypeWire,
    Object? networkCaptureResourceTypesWire,
    List<String>? networkCaptureMimeTypes,
    NetworkCaptureController? networkCapture,
  });
}

final class _InAppWebViewSettingsCopyWith
    implements InAppWebViewSettingsCopyWith {
  const _InAppWebViewSettingsCopyWith(this._value);

  final InAppWebViewSettings _value;

  @override
  InAppWebViewSettings call({
    Object? useShouldOverrideUrlLoading = _sentinel,
    Object? useOnLoadResource = _sentinel,
    Object? useOnDownloadStart = _sentinel,
    Object? userAgent = _sentinel,
    Object? applicationNameForUserAgent = _sentinel,
    Object? javaScriptEnabled = _sentinel,
    Object? javaScriptCanOpenWindowsAutomatically = _sentinel,
    Object? mediaPlaybackRequiresUserGesture = _sentinel,
    Object? minimumFontSize = _sentinel,
    Object? verticalScrollBarEnabled = _sentinel,
    Object? horizontalScrollBarEnabled = _sentinel,
    Object? resourceCustomSchemes = _sentinel,
    Object? contentBlockers = _sentinel,
    Object? preferredContentModeWire = _sentinel,
    Object? useShouldInterceptAjaxRequest = _sentinel,
    Object? interceptOnlyAsyncAjaxRequests = _sentinel,
    Object? useShouldInterceptFetchRequest = _sentinel,
    Object? incognito = _sentinel,
    Object? persistentStoreIdentifier = _sentinel,
    Object? cacheEnabled = _sentinel,
    Object? transparentBackground = _sentinel,
    Object? disableVerticalScroll = _sentinel,
    Object? disableHorizontalScroll = _sentinel,
    Object? disableContextMenu = _sentinel,
    Object? stylusHandwritingEnabled = _sentinel,
    Object? supportZoom = _sentinel,
    Object? allowFileAccessFromFileURLs = _sentinel,
    Object? allowUniversalAccessFromFileURLs = _sentinel,
    Object? builtInZoomControls = _sentinel,
    Object? displayZoomControls = _sentinel,
    Object? databaseEnabled = _sentinel,
    Object? domStorageEnabled = _sentinel,
    Object? useWideViewPort = _sentinel,
    Object? safeBrowsingEnabled = _sentinel,
    Object? mixedContentModeWire = _sentinel,
    Object? allowContentAccess = _sentinel,
    Object? allowFileAccess = _sentinel,
    Object? blockNetworkImage = _sentinel,
    Object? blockNetworkLoads = _sentinel,
    Object? cacheModeWire = _sentinel,
    Object? cursiveFontFamily = _sentinel,
    Object? defaultFixedFontSize = _sentinel,
    Object? defaultFontSize = _sentinel,
    Object? defaultTextEncodingName = _sentinel,
    Object? disabledActionModeMenuItemsWire = _sentinel,
    Object? fantasyFontFamily = _sentinel,
    Object? fixedFontFamily = _sentinel,
    Object? forceDarkWire = _sentinel,
    Object? forceDarkStrategyWire = _sentinel,
    Object? geolocationEnabled = _sentinel,
    Object? layoutAlgorithm = _sentinel,
    Object? loadWithOverviewMode = _sentinel,
    Object? loadsImagesAutomatically = _sentinel,
    Object? minimumLogicalFontSize = _sentinel,
    Object? needInitialFocus = _sentinel,
    Object? offscreenPreRaster = _sentinel,
    Object? sansSerifFontFamily = _sentinel,
    Object? serifFontFamily = _sentinel,
    Object? standardFontFamily = _sentinel,
    Object? saveFormData = _sentinel,
    Object? thirdPartyCookiesEnabled = _sentinel,
    Object? hardwareAcceleration = _sentinel,
    Object? initialScale = _sentinel,
    Object? supportMultipleWindows = _sentinel,
    Object? regexToCancelSubFramesLoading = _sentinel,
    Object? regexToCancelOverrideUrlLoading = _sentinel,
    Object? useHybridComposition = _sentinel,
    Object? useShouldInterceptRequest = _sentinel,
    Object? useOnRenderProcessGone = _sentinel,
    Object? overScrollModeWire = _sentinel,
    Object? networkAvailable = _sentinel,
    Object? scrollBarStyleWire = _sentinel,
    Object? verticalScrollbarPositionWire = _sentinel,
    Object? scrollBarDefaultDelayBeforeFade = _sentinel,
    Object? scrollbarFadingEnabled = _sentinel,
    Object? scrollBarFadeDuration = _sentinel,
    Object? rendererPriorityPolicy = _sentinel,
    Object? disableDefaultErrorPage = _sentinel,
    Object? verticalScrollbarThumbColorWire = _sentinel,
    Object? verticalScrollbarTrackColorWire = _sentinel,
    Object? horizontalScrollbarThumbColorWire = _sentinel,
    Object? horizontalScrollbarTrackColorWire = _sentinel,
    Object? algorithmicDarkeningAllowed = _sentinel,
    Object? paymentRequestEnabled = _sentinel,
    Object? webAuthenticationSupportWire = _sentinel,
    Object? enterpriseAuthenticationAppLinkPolicyEnabled = _sentinel,
    Object? defaultVideoPosterWire = _sentinel,
    Object? requestedWithHeaderOriginAllowList = _sentinel,
    Object? disallowOverScroll = _sentinel,
    Object? enableViewportScale = _sentinel,
    Object? suppressesIncrementalRendering = _sentinel,
    Object? allowsAirPlayForMediaPlayback = _sentinel,
    Object? allowsBackForwardNavigationGestures = _sentinel,
    Object? allowsLinkPreview = _sentinel,
    Object? ignoresViewportScaleLimits = _sentinel,
    Object? allowsInlineMediaPlayback = _sentinel,
    Object? allowsPictureInPictureMediaPlayback = _sentinel,
    Object? isFraudulentWebsiteWarningEnabled = _sentinel,
    Object? selectionGranularity = _sentinel,
    Object? dataDetectorTypes = _sentinel,
    Object? sharedCookiesEnabled = _sentinel,
    Object? automaticallyAdjustsScrollIndicatorInsets = _sentinel,
    Object? accessibilityIgnoresInvertColors = _sentinel,
    Object? decelerationRate = _sentinel,
    Object? alwaysBounceVertical = _sentinel,
    Object? alwaysBounceHorizontal = _sentinel,
    Object? bouncesHorizontally = _sentinel,
    Object? bouncesVertically = _sentinel,
    Object? scrollsToTop = _sentinel,
    Object? isPagingEnabled = _sentinel,
    Object? maximumZoomScale = _sentinel,
    Object? minimumZoomScale = _sentinel,
    Object? contentInsetAdjustmentBehavior = _sentinel,
    Object? isDirectionalLockEnabled = _sentinel,
    Object? mediaType = _sentinel,
    Object? pageZoom = _sentinel,
    Object? limitsNavigationsToAppBoundDomains = _sentinel,
    Object? useOnNavigationResponse = _sentinel,
    Object? applePayAPIEnabled = _sentinel,
    Object? allowingReadAccessToWire = _sentinel,
    Object? disableLongPressContextMenuOnLinks = _sentinel,
    Object? disableInputAccessoryView = _sentinel,
    Object? underPageBackgroundColorWire = _sentinel,
    Object? isTextInteractionEnabled = _sentinel,
    Object? isSiteSpecificQuirksModeEnabled = _sentinel,
    Object? upgradeKnownHostsToHTTPS = _sentinel,
    Object? isElementFullscreenEnabled = _sentinel,
    Object? isFindInteractionEnabled = _sentinel,
    Object? minimumViewportInsetWire = _sentinel,
    Object? maximumViewportInsetWire = _sentinel,
    Object? isInspectable = _sentinel,
    Object? shouldPrintBackgrounds = _sentinel,
    Object? allowBackgroundAudioPlaying = _sentinel,
    Object? webViewAssetLoader = _sentinel,
    Object? iframeAllow = _sentinel,
    Object? iframeAllowFullscreen = _sentinel,
    Object? iframeSandboxWire = _sentinel,
    Object? iframeReferrerPolicy = _sentinel,
    Object? iframeName = _sentinel,
    Object? iframeCsp = _sentinel,
    Object? dismissDialogues = _sentinel,
    Object? consoleLogEnabled = _sentinel,
    Object? passkeyBridgeEnabled = _sentinel,
    Object? insetsForWebContentToIgnoreWire = _sentinel,
    Object? useNetworkCapture = _sentinel,
    Object? networkCaptureMaxBodySize = _sentinel,
    Object? networkCaptureBodies = _sentinel,
    Object? networkCaptureBinaryBodies = _sentinel,
    Object? networkCaptureUrlPatterns = _sentinel,
    Object? networkCaptureUrlPatternTypeWire = _sentinel,
    Object? networkCaptureResourceTypesWire = _sentinel,
    Object? networkCaptureMimeTypes = _sentinel,
    Object? networkCapture = _sentinel,
  }) {
    _value;
    return InAppWebViewSettings.fromTrusted(
      useShouldOverrideUrlLoading:
          _zorphyCopyWithIdentical(useShouldOverrideUrlLoading, _sentinel)
          ? _value.useShouldOverrideUrlLoading
          : useShouldOverrideUrlLoading as bool?,
      useOnLoadResource: _zorphyCopyWithIdentical(useOnLoadResource, _sentinel)
          ? _value.useOnLoadResource
          : useOnLoadResource as bool?,
      useOnDownloadStart:
          _zorphyCopyWithIdentical(useOnDownloadStart, _sentinel)
          ? _value.useOnDownloadStart
          : useOnDownloadStart as bool?,
      userAgent: _zorphyCopyWithIdentical(userAgent, _sentinel)
          ? _value.userAgent
          : userAgent as String?,
      applicationNameForUserAgent:
          _zorphyCopyWithIdentical(applicationNameForUserAgent, _sentinel)
          ? _value.applicationNameForUserAgent
          : applicationNameForUserAgent as String?,
      javaScriptEnabled: _zorphyCopyWithIdentical(javaScriptEnabled, _sentinel)
          ? _value.javaScriptEnabled
          : javaScriptEnabled as bool?,
      javaScriptCanOpenWindowsAutomatically:
          _zorphyCopyWithIdentical(
            javaScriptCanOpenWindowsAutomatically,
            _sentinel,
          )
          ? _value.javaScriptCanOpenWindowsAutomatically
          : javaScriptCanOpenWindowsAutomatically as bool?,
      mediaPlaybackRequiresUserGesture:
          _zorphyCopyWithIdentical(mediaPlaybackRequiresUserGesture, _sentinel)
          ? _value.mediaPlaybackRequiresUserGesture
          : mediaPlaybackRequiresUserGesture as bool?,
      minimumFontSize: _zorphyCopyWithIdentical(minimumFontSize, _sentinel)
          ? _value.minimumFontSize
          : minimumFontSize as int?,
      verticalScrollBarEnabled:
          _zorphyCopyWithIdentical(verticalScrollBarEnabled, _sentinel)
          ? _value.verticalScrollBarEnabled
          : verticalScrollBarEnabled as bool?,
      horizontalScrollBarEnabled:
          _zorphyCopyWithIdentical(horizontalScrollBarEnabled, _sentinel)
          ? _value.horizontalScrollBarEnabled
          : horizontalScrollBarEnabled as bool?,
      resourceCustomSchemes:
          _zorphyCopyWithIdentical(resourceCustomSchemes, _sentinel)
          ? _value.resourceCustomSchemes
          : resourceCustomSchemes as List<String>?,
      contentBlockers: _zorphyCopyWithIdentical(contentBlockers, _sentinel)
          ? _value.contentBlockers
          : contentBlockers as List<ContentBlocker>?,
      preferredContentModeWire:
          _zorphyCopyWithIdentical(preferredContentModeWire, _sentinel)
          ? _value.preferredContentModeWire
          : preferredContentModeWire as Object?,
      useShouldInterceptAjaxRequest:
          _zorphyCopyWithIdentical(useShouldInterceptAjaxRequest, _sentinel)
          ? _value.useShouldInterceptAjaxRequest
          : useShouldInterceptAjaxRequest as bool?,
      interceptOnlyAsyncAjaxRequests:
          _zorphyCopyWithIdentical(interceptOnlyAsyncAjaxRequests, _sentinel)
          ? _value.interceptOnlyAsyncAjaxRequests
          : interceptOnlyAsyncAjaxRequests as bool?,
      useShouldInterceptFetchRequest:
          _zorphyCopyWithIdentical(useShouldInterceptFetchRequest, _sentinel)
          ? _value.useShouldInterceptFetchRequest
          : useShouldInterceptFetchRequest as bool?,
      incognito: _zorphyCopyWithIdentical(incognito, _sentinel)
          ? _value.incognito
          : incognito as bool?,
      persistentStoreIdentifier:
          _zorphyCopyWithIdentical(persistentStoreIdentifier, _sentinel)
          ? _value.persistentStoreIdentifier
          : persistentStoreIdentifier as String?,
      cacheEnabled: _zorphyCopyWithIdentical(cacheEnabled, _sentinel)
          ? _value.cacheEnabled
          : cacheEnabled as bool?,
      transparentBackground:
          _zorphyCopyWithIdentical(transparentBackground, _sentinel)
          ? _value.transparentBackground
          : transparentBackground as bool?,
      disableVerticalScroll:
          _zorphyCopyWithIdentical(disableVerticalScroll, _sentinel)
          ? _value.disableVerticalScroll
          : disableVerticalScroll as bool?,
      disableHorizontalScroll:
          _zorphyCopyWithIdentical(disableHorizontalScroll, _sentinel)
          ? _value.disableHorizontalScroll
          : disableHorizontalScroll as bool?,
      disableContextMenu:
          _zorphyCopyWithIdentical(disableContextMenu, _sentinel)
          ? _value.disableContextMenu
          : disableContextMenu as bool?,
      stylusHandwritingEnabled:
          _zorphyCopyWithIdentical(stylusHandwritingEnabled, _sentinel)
          ? _value.stylusHandwritingEnabled
          : stylusHandwritingEnabled as bool?,
      supportZoom: _zorphyCopyWithIdentical(supportZoom, _sentinel)
          ? _value.supportZoom
          : supportZoom as bool?,
      allowFileAccessFromFileURLs:
          _zorphyCopyWithIdentical(allowFileAccessFromFileURLs, _sentinel)
          ? _value.allowFileAccessFromFileURLs
          : allowFileAccessFromFileURLs as bool?,
      allowUniversalAccessFromFileURLs:
          _zorphyCopyWithIdentical(allowUniversalAccessFromFileURLs, _sentinel)
          ? _value.allowUniversalAccessFromFileURLs
          : allowUniversalAccessFromFileURLs as bool?,
      builtInZoomControls:
          _zorphyCopyWithIdentical(builtInZoomControls, _sentinel)
          ? _value.builtInZoomControls
          : builtInZoomControls as bool?,
      displayZoomControls:
          _zorphyCopyWithIdentical(displayZoomControls, _sentinel)
          ? _value.displayZoomControls
          : displayZoomControls as bool?,
      databaseEnabled: _zorphyCopyWithIdentical(databaseEnabled, _sentinel)
          ? _value.databaseEnabled
          : databaseEnabled as bool?,
      domStorageEnabled: _zorphyCopyWithIdentical(domStorageEnabled, _sentinel)
          ? _value.domStorageEnabled
          : domStorageEnabled as bool?,
      useWideViewPort: _zorphyCopyWithIdentical(useWideViewPort, _sentinel)
          ? _value.useWideViewPort
          : useWideViewPort as bool?,
      safeBrowsingEnabled:
          _zorphyCopyWithIdentical(safeBrowsingEnabled, _sentinel)
          ? _value.safeBrowsingEnabled
          : safeBrowsingEnabled as bool?,
      mixedContentModeWire:
          _zorphyCopyWithIdentical(mixedContentModeWire, _sentinel)
          ? _value.mixedContentModeWire
          : mixedContentModeWire as Object?,
      allowContentAccess:
          _zorphyCopyWithIdentical(allowContentAccess, _sentinel)
          ? _value.allowContentAccess
          : allowContentAccess as bool?,
      allowFileAccess: _zorphyCopyWithIdentical(allowFileAccess, _sentinel)
          ? _value.allowFileAccess
          : allowFileAccess as bool?,
      blockNetworkImage: _zorphyCopyWithIdentical(blockNetworkImage, _sentinel)
          ? _value.blockNetworkImage
          : blockNetworkImage as bool?,
      blockNetworkLoads: _zorphyCopyWithIdentical(blockNetworkLoads, _sentinel)
          ? _value.blockNetworkLoads
          : blockNetworkLoads as bool?,
      cacheModeWire: _zorphyCopyWithIdentical(cacheModeWire, _sentinel)
          ? _value.cacheModeWire
          : cacheModeWire as Object?,
      cursiveFontFamily: _zorphyCopyWithIdentical(cursiveFontFamily, _sentinel)
          ? _value.cursiveFontFamily
          : cursiveFontFamily as String?,
      defaultFixedFontSize:
          _zorphyCopyWithIdentical(defaultFixedFontSize, _sentinel)
          ? _value.defaultFixedFontSize
          : defaultFixedFontSize as int?,
      defaultFontSize: _zorphyCopyWithIdentical(defaultFontSize, _sentinel)
          ? _value.defaultFontSize
          : defaultFontSize as int?,
      defaultTextEncodingName:
          _zorphyCopyWithIdentical(defaultTextEncodingName, _sentinel)
          ? _value.defaultTextEncodingName
          : defaultTextEncodingName as String?,
      disabledActionModeMenuItemsWire:
          _zorphyCopyWithIdentical(disabledActionModeMenuItemsWire, _sentinel)
          ? _value.disabledActionModeMenuItemsWire
          : disabledActionModeMenuItemsWire as Object?,
      fantasyFontFamily: _zorphyCopyWithIdentical(fantasyFontFamily, _sentinel)
          ? _value.fantasyFontFamily
          : fantasyFontFamily as String?,
      fixedFontFamily: _zorphyCopyWithIdentical(fixedFontFamily, _sentinel)
          ? _value.fixedFontFamily
          : fixedFontFamily as String?,
      forceDarkWire: _zorphyCopyWithIdentical(forceDarkWire, _sentinel)
          ? _value.forceDarkWire
          : forceDarkWire as Object?,
      forceDarkStrategyWire:
          _zorphyCopyWithIdentical(forceDarkStrategyWire, _sentinel)
          ? _value.forceDarkStrategyWire
          : forceDarkStrategyWire as Object?,
      geolocationEnabled:
          _zorphyCopyWithIdentical(geolocationEnabled, _sentinel)
          ? _value.geolocationEnabled
          : geolocationEnabled as bool?,
      layoutAlgorithm: _zorphyCopyWithIdentical(layoutAlgorithm, _sentinel)
          ? _value.layoutAlgorithm
          : layoutAlgorithm as LayoutAlgorithm?,
      loadWithOverviewMode:
          _zorphyCopyWithIdentical(loadWithOverviewMode, _sentinel)
          ? _value.loadWithOverviewMode
          : loadWithOverviewMode as bool?,
      loadsImagesAutomatically:
          _zorphyCopyWithIdentical(loadsImagesAutomatically, _sentinel)
          ? _value.loadsImagesAutomatically
          : loadsImagesAutomatically as bool?,
      minimumLogicalFontSize:
          _zorphyCopyWithIdentical(minimumLogicalFontSize, _sentinel)
          ? _value.minimumLogicalFontSize
          : minimumLogicalFontSize as int?,
      needInitialFocus: _zorphyCopyWithIdentical(needInitialFocus, _sentinel)
          ? _value.needInitialFocus
          : needInitialFocus as bool?,
      offscreenPreRaster:
          _zorphyCopyWithIdentical(offscreenPreRaster, _sentinel)
          ? _value.offscreenPreRaster
          : offscreenPreRaster as bool?,
      sansSerifFontFamily:
          _zorphyCopyWithIdentical(sansSerifFontFamily, _sentinel)
          ? _value.sansSerifFontFamily
          : sansSerifFontFamily as String?,
      serifFontFamily: _zorphyCopyWithIdentical(serifFontFamily, _sentinel)
          ? _value.serifFontFamily
          : serifFontFamily as String?,
      standardFontFamily:
          _zorphyCopyWithIdentical(standardFontFamily, _sentinel)
          ? _value.standardFontFamily
          : standardFontFamily as String?,
      saveFormData: _zorphyCopyWithIdentical(saveFormData, _sentinel)
          ? _value.saveFormData
          : saveFormData as bool?,
      thirdPartyCookiesEnabled:
          _zorphyCopyWithIdentical(thirdPartyCookiesEnabled, _sentinel)
          ? _value.thirdPartyCookiesEnabled
          : thirdPartyCookiesEnabled as bool?,
      hardwareAcceleration:
          _zorphyCopyWithIdentical(hardwareAcceleration, _sentinel)
          ? _value.hardwareAcceleration
          : hardwareAcceleration as bool?,
      initialScale: _zorphyCopyWithIdentical(initialScale, _sentinel)
          ? _value.initialScale
          : initialScale as int?,
      supportMultipleWindows:
          _zorphyCopyWithIdentical(supportMultipleWindows, _sentinel)
          ? _value.supportMultipleWindows
          : supportMultipleWindows as bool?,
      regexToCancelSubFramesLoading:
          _zorphyCopyWithIdentical(regexToCancelSubFramesLoading, _sentinel)
          ? _value.regexToCancelSubFramesLoading
          : regexToCancelSubFramesLoading as String?,
      regexToCancelOverrideUrlLoading:
          _zorphyCopyWithIdentical(regexToCancelOverrideUrlLoading, _sentinel)
          ? _value.regexToCancelOverrideUrlLoading
          : regexToCancelOverrideUrlLoading as String?,
      useHybridComposition:
          _zorphyCopyWithIdentical(useHybridComposition, _sentinel)
          ? _value.useHybridComposition
          : useHybridComposition as bool?,
      useShouldInterceptRequest:
          _zorphyCopyWithIdentical(useShouldInterceptRequest, _sentinel)
          ? _value.useShouldInterceptRequest
          : useShouldInterceptRequest as bool?,
      useOnRenderProcessGone:
          _zorphyCopyWithIdentical(useOnRenderProcessGone, _sentinel)
          ? _value.useOnRenderProcessGone
          : useOnRenderProcessGone as bool?,
      overScrollModeWire:
          _zorphyCopyWithIdentical(overScrollModeWire, _sentinel)
          ? _value.overScrollModeWire
          : overScrollModeWire as Object?,
      networkAvailable: _zorphyCopyWithIdentical(networkAvailable, _sentinel)
          ? _value.networkAvailable
          : networkAvailable as bool?,
      scrollBarStyleWire:
          _zorphyCopyWithIdentical(scrollBarStyleWire, _sentinel)
          ? _value.scrollBarStyleWire
          : scrollBarStyleWire as Object?,
      verticalScrollbarPositionWire:
          _zorphyCopyWithIdentical(verticalScrollbarPositionWire, _sentinel)
          ? _value.verticalScrollbarPositionWire
          : verticalScrollbarPositionWire as Object?,
      scrollBarDefaultDelayBeforeFade:
          _zorphyCopyWithIdentical(scrollBarDefaultDelayBeforeFade, _sentinel)
          ? _value.scrollBarDefaultDelayBeforeFade
          : scrollBarDefaultDelayBeforeFade as int?,
      scrollbarFadingEnabled:
          _zorphyCopyWithIdentical(scrollbarFadingEnabled, _sentinel)
          ? _value.scrollbarFadingEnabled
          : scrollbarFadingEnabled as bool?,
      scrollBarFadeDuration:
          _zorphyCopyWithIdentical(scrollBarFadeDuration, _sentinel)
          ? _value.scrollBarFadeDuration
          : scrollBarFadeDuration as int?,
      rendererPriorityPolicy:
          _zorphyCopyWithIdentical(rendererPriorityPolicy, _sentinel)
          ? _value.rendererPriorityPolicy
          : rendererPriorityPolicy as RendererPriorityPolicy?,
      disableDefaultErrorPage:
          _zorphyCopyWithIdentical(disableDefaultErrorPage, _sentinel)
          ? _value.disableDefaultErrorPage
          : disableDefaultErrorPage as bool?,
      verticalScrollbarThumbColorWire:
          _zorphyCopyWithIdentical(verticalScrollbarThumbColorWire, _sentinel)
          ? _value.verticalScrollbarThumbColorWire
          : verticalScrollbarThumbColorWire as Object?,
      verticalScrollbarTrackColorWire:
          _zorphyCopyWithIdentical(verticalScrollbarTrackColorWire, _sentinel)
          ? _value.verticalScrollbarTrackColorWire
          : verticalScrollbarTrackColorWire as Object?,
      horizontalScrollbarThumbColorWire:
          _zorphyCopyWithIdentical(horizontalScrollbarThumbColorWire, _sentinel)
          ? _value.horizontalScrollbarThumbColorWire
          : horizontalScrollbarThumbColorWire as Object?,
      horizontalScrollbarTrackColorWire:
          _zorphyCopyWithIdentical(horizontalScrollbarTrackColorWire, _sentinel)
          ? _value.horizontalScrollbarTrackColorWire
          : horizontalScrollbarTrackColorWire as Object?,
      algorithmicDarkeningAllowed:
          _zorphyCopyWithIdentical(algorithmicDarkeningAllowed, _sentinel)
          ? _value.algorithmicDarkeningAllowed
          : algorithmicDarkeningAllowed as bool?,
      paymentRequestEnabled:
          _zorphyCopyWithIdentical(paymentRequestEnabled, _sentinel)
          ? _value.paymentRequestEnabled
          : paymentRequestEnabled as bool?,
      webAuthenticationSupportWire:
          _zorphyCopyWithIdentical(webAuthenticationSupportWire, _sentinel)
          ? _value.webAuthenticationSupportWire
          : webAuthenticationSupportWire as Object?,
      enterpriseAuthenticationAppLinkPolicyEnabled:
          _zorphyCopyWithIdentical(
            enterpriseAuthenticationAppLinkPolicyEnabled,
            _sentinel,
          )
          ? _value.enterpriseAuthenticationAppLinkPolicyEnabled
          : enterpriseAuthenticationAppLinkPolicyEnabled as bool?,
      defaultVideoPosterWire:
          _zorphyCopyWithIdentical(defaultVideoPosterWire, _sentinel)
          ? _value.defaultVideoPosterWire
          : defaultVideoPosterWire as Object?,
      requestedWithHeaderOriginAllowList:
          _zorphyCopyWithIdentical(
            requestedWithHeaderOriginAllowList,
            _sentinel,
          )
          ? _value.requestedWithHeaderOriginAllowList
          : requestedWithHeaderOriginAllowList as Set<String>?,
      disallowOverScroll:
          _zorphyCopyWithIdentical(disallowOverScroll, _sentinel)
          ? _value.disallowOverScroll
          : disallowOverScroll as bool?,
      enableViewportScale:
          _zorphyCopyWithIdentical(enableViewportScale, _sentinel)
          ? _value.enableViewportScale
          : enableViewportScale as bool?,
      suppressesIncrementalRendering:
          _zorphyCopyWithIdentical(suppressesIncrementalRendering, _sentinel)
          ? _value.suppressesIncrementalRendering
          : suppressesIncrementalRendering as bool?,
      allowsAirPlayForMediaPlayback:
          _zorphyCopyWithIdentical(allowsAirPlayForMediaPlayback, _sentinel)
          ? _value.allowsAirPlayForMediaPlayback
          : allowsAirPlayForMediaPlayback as bool?,
      allowsBackForwardNavigationGestures:
          _zorphyCopyWithIdentical(
            allowsBackForwardNavigationGestures,
            _sentinel,
          )
          ? _value.allowsBackForwardNavigationGestures
          : allowsBackForwardNavigationGestures as bool?,
      allowsLinkPreview: _zorphyCopyWithIdentical(allowsLinkPreview, _sentinel)
          ? _value.allowsLinkPreview
          : allowsLinkPreview as bool?,
      ignoresViewportScaleLimits:
          _zorphyCopyWithIdentical(ignoresViewportScaleLimits, _sentinel)
          ? _value.ignoresViewportScaleLimits
          : ignoresViewportScaleLimits as bool?,
      allowsInlineMediaPlayback:
          _zorphyCopyWithIdentical(allowsInlineMediaPlayback, _sentinel)
          ? _value.allowsInlineMediaPlayback
          : allowsInlineMediaPlayback as bool?,
      allowsPictureInPictureMediaPlayback:
          _zorphyCopyWithIdentical(
            allowsPictureInPictureMediaPlayback,
            _sentinel,
          )
          ? _value.allowsPictureInPictureMediaPlayback
          : allowsPictureInPictureMediaPlayback as bool?,
      isFraudulentWebsiteWarningEnabled:
          _zorphyCopyWithIdentical(isFraudulentWebsiteWarningEnabled, _sentinel)
          ? _value.isFraudulentWebsiteWarningEnabled
          : isFraudulentWebsiteWarningEnabled as bool?,
      selectionGranularity:
          _zorphyCopyWithIdentical(selectionGranularity, _sentinel)
          ? _value.selectionGranularity
          : selectionGranularity as SelectionGranularity?,
      dataDetectorTypes: _zorphyCopyWithIdentical(dataDetectorTypes, _sentinel)
          ? _value.dataDetectorTypes
          : dataDetectorTypes as List<DataDetectorTypes>?,
      sharedCookiesEnabled:
          _zorphyCopyWithIdentical(sharedCookiesEnabled, _sentinel)
          ? _value.sharedCookiesEnabled
          : sharedCookiesEnabled as bool?,
      automaticallyAdjustsScrollIndicatorInsets:
          _zorphyCopyWithIdentical(
            automaticallyAdjustsScrollIndicatorInsets,
            _sentinel,
          )
          ? _value.automaticallyAdjustsScrollIndicatorInsets
          : automaticallyAdjustsScrollIndicatorInsets as bool?,
      accessibilityIgnoresInvertColors:
          _zorphyCopyWithIdentical(accessibilityIgnoresInvertColors, _sentinel)
          ? _value.accessibilityIgnoresInvertColors
          : accessibilityIgnoresInvertColors as bool?,
      decelerationRate: _zorphyCopyWithIdentical(decelerationRate, _sentinel)
          ? _value.decelerationRate
          : decelerationRate as ScrollViewDecelerationRate?,
      alwaysBounceVertical:
          _zorphyCopyWithIdentical(alwaysBounceVertical, _sentinel)
          ? _value.alwaysBounceVertical
          : alwaysBounceVertical as bool?,
      alwaysBounceHorizontal:
          _zorphyCopyWithIdentical(alwaysBounceHorizontal, _sentinel)
          ? _value.alwaysBounceHorizontal
          : alwaysBounceHorizontal as bool?,
      bouncesHorizontally:
          _zorphyCopyWithIdentical(bouncesHorizontally, _sentinel)
          ? _value.bouncesHorizontally
          : bouncesHorizontally as bool?,
      bouncesVertically: _zorphyCopyWithIdentical(bouncesVertically, _sentinel)
          ? _value.bouncesVertically
          : bouncesVertically as bool?,
      scrollsToTop: _zorphyCopyWithIdentical(scrollsToTop, _sentinel)
          ? _value.scrollsToTop
          : scrollsToTop as bool?,
      isPagingEnabled: _zorphyCopyWithIdentical(isPagingEnabled, _sentinel)
          ? _value.isPagingEnabled
          : isPagingEnabled as bool?,
      maximumZoomScale: _zorphyCopyWithIdentical(maximumZoomScale, _sentinel)
          ? _value.maximumZoomScale
          : maximumZoomScale as double?,
      minimumZoomScale: _zorphyCopyWithIdentical(minimumZoomScale, _sentinel)
          ? _value.minimumZoomScale
          : minimumZoomScale as double?,
      contentInsetAdjustmentBehavior:
          _zorphyCopyWithIdentical(contentInsetAdjustmentBehavior, _sentinel)
          ? _value.contentInsetAdjustmentBehavior
          : contentInsetAdjustmentBehavior
                as ScrollViewContentInsetAdjustmentBehavior?,
      isDirectionalLockEnabled:
          _zorphyCopyWithIdentical(isDirectionalLockEnabled, _sentinel)
          ? _value.isDirectionalLockEnabled
          : isDirectionalLockEnabled as bool?,
      mediaType: _zorphyCopyWithIdentical(mediaType, _sentinel)
          ? _value.mediaType
          : mediaType as String?,
      pageZoom: _zorphyCopyWithIdentical(pageZoom, _sentinel)
          ? _value.pageZoom
          : pageZoom as double?,
      limitsNavigationsToAppBoundDomains:
          _zorphyCopyWithIdentical(
            limitsNavigationsToAppBoundDomains,
            _sentinel,
          )
          ? _value.limitsNavigationsToAppBoundDomains
          : limitsNavigationsToAppBoundDomains as bool?,
      useOnNavigationResponse:
          _zorphyCopyWithIdentical(useOnNavigationResponse, _sentinel)
          ? _value.useOnNavigationResponse
          : useOnNavigationResponse as bool?,
      applePayAPIEnabled:
          _zorphyCopyWithIdentical(applePayAPIEnabled, _sentinel)
          ? _value.applePayAPIEnabled
          : applePayAPIEnabled as bool?,
      allowingReadAccessToWire:
          _zorphyCopyWithIdentical(allowingReadAccessToWire, _sentinel)
          ? _value.allowingReadAccessToWire
          : allowingReadAccessToWire as Object?,
      disableLongPressContextMenuOnLinks:
          _zorphyCopyWithIdentical(
            disableLongPressContextMenuOnLinks,
            _sentinel,
          )
          ? _value.disableLongPressContextMenuOnLinks
          : disableLongPressContextMenuOnLinks as bool?,
      disableInputAccessoryView:
          _zorphyCopyWithIdentical(disableInputAccessoryView, _sentinel)
          ? _value.disableInputAccessoryView
          : disableInputAccessoryView as bool?,
      underPageBackgroundColorWire:
          _zorphyCopyWithIdentical(underPageBackgroundColorWire, _sentinel)
          ? _value.underPageBackgroundColorWire
          : underPageBackgroundColorWire as Object?,
      isTextInteractionEnabled:
          _zorphyCopyWithIdentical(isTextInteractionEnabled, _sentinel)
          ? _value.isTextInteractionEnabled
          : isTextInteractionEnabled as bool?,
      isSiteSpecificQuirksModeEnabled:
          _zorphyCopyWithIdentical(isSiteSpecificQuirksModeEnabled, _sentinel)
          ? _value.isSiteSpecificQuirksModeEnabled
          : isSiteSpecificQuirksModeEnabled as bool?,
      upgradeKnownHostsToHTTPS:
          _zorphyCopyWithIdentical(upgradeKnownHostsToHTTPS, _sentinel)
          ? _value.upgradeKnownHostsToHTTPS
          : upgradeKnownHostsToHTTPS as bool?,
      isElementFullscreenEnabled:
          _zorphyCopyWithIdentical(isElementFullscreenEnabled, _sentinel)
          ? _value.isElementFullscreenEnabled
          : isElementFullscreenEnabled as bool?,
      isFindInteractionEnabled:
          _zorphyCopyWithIdentical(isFindInteractionEnabled, _sentinel)
          ? _value.isFindInteractionEnabled
          : isFindInteractionEnabled as bool?,
      minimumViewportInsetWire:
          _zorphyCopyWithIdentical(minimumViewportInsetWire, _sentinel)
          ? _value.minimumViewportInsetWire
          : minimumViewportInsetWire as Object?,
      maximumViewportInsetWire:
          _zorphyCopyWithIdentical(maximumViewportInsetWire, _sentinel)
          ? _value.maximumViewportInsetWire
          : maximumViewportInsetWire as Object?,
      isInspectable: _zorphyCopyWithIdentical(isInspectable, _sentinel)
          ? _value.isInspectable
          : isInspectable as bool?,
      shouldPrintBackgrounds:
          _zorphyCopyWithIdentical(shouldPrintBackgrounds, _sentinel)
          ? _value.shouldPrintBackgrounds
          : shouldPrintBackgrounds as bool?,
      allowBackgroundAudioPlaying:
          _zorphyCopyWithIdentical(allowBackgroundAudioPlaying, _sentinel)
          ? _value.allowBackgroundAudioPlaying
          : allowBackgroundAudioPlaying as bool?,
      webViewAssetLoader:
          _zorphyCopyWithIdentical(webViewAssetLoader, _sentinel)
          ? _value.webViewAssetLoader
          : webViewAssetLoader as WebViewAssetLoader?,
      iframeAllow: _zorphyCopyWithIdentical(iframeAllow, _sentinel)
          ? _value.iframeAllow
          : iframeAllow as String?,
      iframeAllowFullscreen:
          _zorphyCopyWithIdentical(iframeAllowFullscreen, _sentinel)
          ? _value.iframeAllowFullscreen
          : iframeAllowFullscreen as bool?,
      iframeSandboxWire: _zorphyCopyWithIdentical(iframeSandboxWire, _sentinel)
          ? _value.iframeSandboxWire
          : iframeSandboxWire as Object?,
      iframeReferrerPolicy:
          _zorphyCopyWithIdentical(iframeReferrerPolicy, _sentinel)
          ? _value.iframeReferrerPolicy
          : iframeReferrerPolicy as ReferrerPolicy?,
      iframeName: _zorphyCopyWithIdentical(iframeName, _sentinel)
          ? _value.iframeName
          : iframeName as String?,
      iframeCsp: _zorphyCopyWithIdentical(iframeCsp, _sentinel)
          ? _value.iframeCsp
          : iframeCsp as String?,
      dismissDialogues: _zorphyCopyWithIdentical(dismissDialogues, _sentinel)
          ? _value.dismissDialogues
          : dismissDialogues as bool?,
      consoleLogEnabled: _zorphyCopyWithIdentical(consoleLogEnabled, _sentinel)
          ? _value.consoleLogEnabled
          : consoleLogEnabled as bool?,
      passkeyBridgeEnabled:
          _zorphyCopyWithIdentical(passkeyBridgeEnabled, _sentinel)
          ? _value.passkeyBridgeEnabled
          : passkeyBridgeEnabled as bool?,
      insetsForWebContentToIgnoreWire:
          _zorphyCopyWithIdentical(insetsForWebContentToIgnoreWire, _sentinel)
          ? _value.insetsForWebContentToIgnoreWire
          : insetsForWebContentToIgnoreWire as Object?,
      useNetworkCapture: _zorphyCopyWithIdentical(useNetworkCapture, _sentinel)
          ? _value.useNetworkCapture
          : useNetworkCapture as bool?,
      networkCaptureMaxBodySize:
          _zorphyCopyWithIdentical(networkCaptureMaxBodySize, _sentinel)
          ? _value.networkCaptureMaxBodySize
          : networkCaptureMaxBodySize as int?,
      networkCaptureBodies:
          _zorphyCopyWithIdentical(networkCaptureBodies, _sentinel)
          ? _value.networkCaptureBodies
          : networkCaptureBodies as bool?,
      networkCaptureBinaryBodies:
          _zorphyCopyWithIdentical(networkCaptureBinaryBodies, _sentinel)
          ? _value.networkCaptureBinaryBodies
          : networkCaptureBinaryBodies as bool?,
      networkCaptureUrlPatterns:
          _zorphyCopyWithIdentical(networkCaptureUrlPatterns, _sentinel)
          ? _value.networkCaptureUrlPatterns
          : networkCaptureUrlPatterns as List<String>?,
      networkCaptureUrlPatternTypeWire:
          _zorphyCopyWithIdentical(networkCaptureUrlPatternTypeWire, _sentinel)
          ? _value.networkCaptureUrlPatternTypeWire
          : networkCaptureUrlPatternTypeWire as Object?,
      networkCaptureResourceTypesWire:
          _zorphyCopyWithIdentical(networkCaptureResourceTypesWire, _sentinel)
          ? _value.networkCaptureResourceTypesWire
          : networkCaptureResourceTypesWire as Object?,
      networkCaptureMimeTypes:
          _zorphyCopyWithIdentical(networkCaptureMimeTypes, _sentinel)
          ? _value.networkCaptureMimeTypes
          : networkCaptureMimeTypes as List<String>?,
      networkCapture: _zorphyCopyWithIdentical(networkCapture, _sentinel)
          ? _value.networkCapture
          : networkCapture as NetworkCaptureController?,
    );
  }
}

class InAppWebViewSettingsMockData {
  InAppWebViewSettingsMockData._();

  static InAppWebViewSettings single({int seed = 0, int depth = 0}) {
    if (depth > 8) {
      throw UnsupportedError(
        'InAppWebViewSettingsMockData cannot seed a cyclic contract graph: the nested chain is deeper than 8 levels',
      );
    }
    return InAppWebViewSettings.fromTrusted(
      useShouldOverrideUrlLoading: (seed + 107) % 2 == 0,
      useOnLoadResource: seed.isEven,
      useOnDownloadStart: seed.isEven,
      userAgent: 'useragent-${seed}',
      applicationNameForUserAgent: 'applicationnameforuseragent-${seed}',
      javaScriptEnabled: seed.isEven,
      javaScriptCanOpenWindowsAutomatically: (seed + 309) % 2 == 0,
      mediaPlaybackRequiresUserGesture: (seed + 257) % 2 == 0,
      minimumFontSize: seed % 97 + 742,
      verticalScrollBarEnabled: (seed + 281) % 2 == 0,
      horizontalScrollBarEnabled: (seed + 991) % 2 == 0,
      resourceCustomSchemes: ['resourcecustomschemes-${seed}'],
      contentBlockers: [],
      useShouldInterceptAjaxRequest: (seed + 351) % 2 == 0,
      interceptOnlyAsyncAjaxRequests: seed.isEven,
      useShouldInterceptFetchRequest: (seed + 413) % 2 == 0,
      incognito: seed.isEven,
      persistentStoreIdentifier: 'persistentstoreidentifier-${seed}',
      cacheEnabled: (seed + 143) % 2 == 0,
      transparentBackground: seed.isEven,
      disableVerticalScroll: (seed + 83) % 2 == 0,
      disableHorizontalScroll: (seed + 113) % 2 == 0,
      disableContextMenu: seed.isEven,
      stylusHandwritingEnabled: seed.isEven,
      supportZoom: seed.isEven,
      allowFileAccessFromFileURLs: (seed + 707) % 2 == 0,
      allowUniversalAccessFromFileURLs: seed.isEven,
      builtInZoomControls: seed.isEven,
      displayZoomControls: (seed + 291) % 2 == 0,
      databaseEnabled: seed.isEven,
      domStorageEnabled: seed.isEven,
      useWideViewPort: seed.isEven,
      safeBrowsingEnabled: (seed + 301) % 2 == 0,
      allowContentAccess: seed.isEven,
      allowFileAccess: (seed + 201) % 2 == 0,
      blockNetworkImage: seed.isEven,
      blockNetworkLoads: seed.isEven,
      cursiveFontFamily: 'cursivefontfamily-${seed}',
      defaultFixedFontSize: seed % 97 + 875,
      defaultFontSize: seed % 97 + 209,
      defaultTextEncodingName: 'defaulttextencodingname-${seed}',
      fantasyFontFamily: 'fantasyfontfamily-${seed}',
      fixedFontFamily: 'fixedfontfamily-${seed}',
      geolocationEnabled: (seed + 395) % 2 == 0,
      layoutAlgorithm:
          LayoutAlgorithm.values[seed % LayoutAlgorithm.values.length],
      loadWithOverviewMode: seed.isEven,
      loadsImagesAutomatically: seed.isEven,
      minimumLogicalFontSize: seed % 97 + 731,
      needInitialFocus: seed.isEven,
      offscreenPreRaster: (seed + 325) % 2 == 0,
      sansSerifFontFamily: 'sansseriffontfamily-${seed}',
      serifFontFamily: 'seriffontfamily-${seed}',
      standardFontFamily: 'standardfontfamily-${seed}',
      saveFormData: (seed + 43) % 2 == 0,
      thirdPartyCookiesEnabled: (seed + 657) % 2 == 0,
      hardwareAcceleration: seed.isEven,
      initialScale: seed % 97 + 214,
      supportMultipleWindows: seed.isEven,
      regexToCancelSubFramesLoading: 'regextocancelsubframesloading-${seed}',
      regexToCancelOverrideUrlLoading:
          'regextocanceloverrideurlloading-${seed}',
      useHybridComposition: (seed + 895) % 2 == 0,
      useShouldInterceptRequest: (seed + 103) % 2 == 0,
      useOnRenderProcessGone: seed.isEven,
      networkAvailable: (seed + 795) % 2 == 0,
      scrollBarDefaultDelayBeforeFade: seed % 97 + 339,
      scrollbarFadingEnabled: seed.isEven,
      scrollBarFadeDuration: seed % 97 + 958,
      rendererPriorityPolicy: RendererPriorityPolicyMockData.maybeSingle(
        seed: seed,
        depth: depth + 1,
      ),
      disableDefaultErrorPage: seed.isEven,
      algorithmicDarkeningAllowed: seed.isEven,
      paymentRequestEnabled: seed.isEven,
      enterpriseAuthenticationAppLinkPolicyEnabled: (seed + 485) % 2 == 0,
      requestedWithHeaderOriginAllowList: {
        'requestedwithheaderoriginallowlist-${seed}',
      },
      disallowOverScroll: seed.isEven,
      enableViewportScale: (seed + 297) % 2 == 0,
      suppressesIncrementalRendering: (seed + 741) % 2 == 0,
      allowsAirPlayForMediaPlayback: seed.isEven,
      allowsBackForwardNavigationGestures: seed.isEven,
      allowsLinkPreview: seed.isEven,
      ignoresViewportScaleLimits: (seed + 707) % 2 == 0,
      allowsInlineMediaPlayback: seed.isEven,
      allowsPictureInPictureMediaPlayback: seed.isEven,
      isFraudulentWebsiteWarningEnabled: seed.isEven,
      selectionGranularity: SelectionGranularity
          .values[seed % SelectionGranularity.values.length],
      dataDetectorTypes: [
        DataDetectorTypes.values[seed % DataDetectorTypes.values.length],
      ],
      sharedCookiesEnabled: (seed + 31) % 2 == 0,
      automaticallyAdjustsScrollIndicatorInsets: (seed + 143) % 2 == 0,
      accessibilityIgnoresInvertColors: (seed + 409) % 2 == 0,
      decelerationRate: ScrollViewDecelerationRate
          .values[seed % ScrollViewDecelerationRate.values.length],
      alwaysBounceVertical: (seed + 837) % 2 == 0,
      alwaysBounceHorizontal: (seed + 787) % 2 == 0,
      bouncesHorizontally: seed.isEven,
      bouncesVertically: seed.isEven,
      scrollsToTop: seed.isEven,
      isPagingEnabled: (seed + 731) % 2 == 0,
      maximumZoomScale: (seed % 97 + 335).toDouble() + 0.5,
      minimumZoomScale: (seed % 97 + 993).toDouble() + 0.5,
      contentInsetAdjustmentBehavior:
          ScrollViewContentInsetAdjustmentBehavior.values[seed %
              ScrollViewContentInsetAdjustmentBehavior.values.length],
      isDirectionalLockEnabled: seed.isEven,
      mediaType: 'mediatype-${seed}',
      pageZoom: (seed % 97 + 74).toDouble() + 0.5,
      limitsNavigationsToAppBoundDomains: seed.isEven,
      useOnNavigationResponse: (seed + 219) % 2 == 0,
      applePayAPIEnabled: (seed + 189) % 2 == 0,
      disableLongPressContextMenuOnLinks: (seed + 787) % 2 == 0,
      disableInputAccessoryView: (seed + 333) % 2 == 0,
      isTextInteractionEnabled: seed.isEven,
      isSiteSpecificQuirksModeEnabled: seed.isEven,
      upgradeKnownHostsToHTTPS: seed.isEven,
      isElementFullscreenEnabled: seed.isEven,
      isFindInteractionEnabled: seed.isEven,
      isInspectable: seed.isEven,
      shouldPrintBackgrounds: (seed + 19) % 2 == 0,
      allowBackgroundAudioPlaying: (seed + 759) % 2 == 0,
      webViewAssetLoader: WebViewAssetLoaderMockData.maybeSingle(
        seed: seed,
        depth: depth + 1,
      ),
      iframeAllow: 'iframeallow-${seed}',
      iframeAllowFullscreen: seed.isEven,
      iframeReferrerPolicy:
          ReferrerPolicy.values[seed % ReferrerPolicy.values.length],
      iframeName: 'iframename-${seed}',
      iframeCsp: 'iframecsp-${seed}',
      dismissDialogues: (seed + 249) % 2 == 0,
      consoleLogEnabled: seed.isEven,
      passkeyBridgeEnabled: seed.isEven,
      useNetworkCapture: (seed + 823) % 2 == 0,
      networkCaptureMaxBodySize: seed % 97 + 615,
      networkCaptureBodies: seed.isEven,
      networkCaptureBinaryBodies: (seed + 33) % 2 == 0,
      networkCaptureUrlPatterns: ['networkcaptureurlpatterns-${seed}'],
      networkCaptureMimeTypes: ['networkcapturemimetypes-${seed}'],
    );
  }

  static InAppWebViewSettings? maybeSingle({int seed = 0, int depth = 0}) {
    try {
      return single(seed: seed, depth: depth);
    } on UnsupportedError {
      return null;
    }
  }

  static List<InAppWebViewSettings> list({int count = 10}) {
    return List<InAppWebViewSettings>.generate(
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

List<FieldViolation> _boundaryPrefix(
  List<FieldViolation> violations,
  String path,
) {
  return violations
      .map(
        (violation) => FieldViolation(
          path: path + violation.path,
          expected: violation.expected,
          actual: violation.actual,
          code: violation.code,
        ),
      )
      .toList();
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

Map<String, Object?>? _boundaryObject(
  Object? value,
  String path,
  List<FieldViolation> violations,
) {
  if (value is Map<String, Object?>) return value;
  violations.add(
    FieldViolation(
      path: path,
      expected: 'Map<String, Object?>',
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

void _boundarySetAdd<T>(
  Set<T> target,
  T value,
  String path,
  List<FieldViolation> violations,
  bool strict,
) {
  if (target.add(value)) return;
  if (!strict) return;
  violations.add(
    FieldViolation(
      path: path,
      expected: 'unique Set<T> element',
      actual: _boundaryDescribe(value),
      code: 'duplicateElement',
    ),
  );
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

/// Typed lenses over [InAppWebViewSettings] — one per writable field.
///
/// Compose with `then` to reach a nested value:
/// `InAppWebViewSettings.lenses.<field>.then(<Nested>.lenses.<leaf>)`.
final class InAppWebViewSettingsLenses {
  const InAppWebViewSettingsLenses();

  ZorphyLens<InAppWebViewSettings, bool?> get useShouldOverrideUrlLoading =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.useShouldOverrideUrlLoadingPointer,
        get: _getUseShouldOverrideUrlLoading,
        set: _setUseShouldOverrideUrlLoading,
      );

  static bool? _getUseShouldOverrideUrlLoading(InAppWebViewSettings root) =>
      root.useShouldOverrideUrlLoading;

  static InAppWebViewSettings _setUseShouldOverrideUrlLoading(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldOverrideUrlLoading: value);

  ZorphyLens<InAppWebViewSettings, bool?> get useOnLoadResource =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.useOnLoadResourcePointer,
        get: _getUseOnLoadResource,
        set: _setUseOnLoadResource,
      );

  static bool? _getUseOnLoadResource(InAppWebViewSettings root) =>
      root.useOnLoadResource;

  static InAppWebViewSettings _setUseOnLoadResource(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnLoadResource: value);

  ZorphyLens<InAppWebViewSettings, bool?> get useOnDownloadStart =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.useOnDownloadStartPointer,
        get: _getUseOnDownloadStart,
        set: _setUseOnDownloadStart,
      );

  static bool? _getUseOnDownloadStart(InAppWebViewSettings root) =>
      root.useOnDownloadStart;

  static InAppWebViewSettings _setUseOnDownloadStart(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnDownloadStart: value);

  ZorphyLens<InAppWebViewSettings, String?> get userAgent =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.userAgentPointer,
        get: _getUserAgent,
        set: _setUserAgent,
      );

  static String? _getUserAgent(InAppWebViewSettings root) => root.userAgent;

  static InAppWebViewSettings _setUserAgent(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(userAgent: value);

  ZorphyLens<InAppWebViewSettings, String?> get applicationNameForUserAgent =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.applicationNameForUserAgentPointer,
        get: _getApplicationNameForUserAgent,
        set: _setApplicationNameForUserAgent,
      );

  static String? _getApplicationNameForUserAgent(InAppWebViewSettings root) =>
      root.applicationNameForUserAgent;

  static InAppWebViewSettings _setApplicationNameForUserAgent(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(applicationNameForUserAgent: value);

  ZorphyLens<InAppWebViewSettings, bool?> get javaScriptEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.javaScriptEnabledPointer,
        get: _getJavaScriptEnabled,
        set: _setJavaScriptEnabled,
      );

  static bool? _getJavaScriptEnabled(InAppWebViewSettings root) =>
      root.javaScriptEnabled;

  static InAppWebViewSettings _setJavaScriptEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(javaScriptEnabled: value);

  ZorphyLens<InAppWebViewSettings, bool?>
  get javaScriptCanOpenWindowsAutomatically =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.javaScriptCanOpenWindowsAutomaticallyPointer,
        get: _getJavaScriptCanOpenWindowsAutomatically,
        set: _setJavaScriptCanOpenWindowsAutomatically,
      );

  static bool? _getJavaScriptCanOpenWindowsAutomatically(
    InAppWebViewSettings root,
  ) => root.javaScriptCanOpenWindowsAutomatically;

  static InAppWebViewSettings _setJavaScriptCanOpenWindowsAutomatically(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(javaScriptCanOpenWindowsAutomatically: value);

  ZorphyLens<InAppWebViewSettings, bool?>
  get mediaPlaybackRequiresUserGesture =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.mediaPlaybackRequiresUserGesturePointer,
        get: _getMediaPlaybackRequiresUserGesture,
        set: _setMediaPlaybackRequiresUserGesture,
      );

  static bool? _getMediaPlaybackRequiresUserGesture(
    InAppWebViewSettings root,
  ) => root.mediaPlaybackRequiresUserGesture;

  static InAppWebViewSettings _setMediaPlaybackRequiresUserGesture(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(mediaPlaybackRequiresUserGesture: value);

  ZorphyLens<InAppWebViewSettings, int?> get minimumFontSize =>
      const ZorphyLens<InAppWebViewSettings, int?>(
        path: InAppWebViewSettings.minimumFontSizePointer,
        get: _getMinimumFontSize,
        set: _setMinimumFontSize,
      );

  static int? _getMinimumFontSize(InAppWebViewSettings root) =>
      root.minimumFontSize;

  static InAppWebViewSettings _setMinimumFontSize(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(minimumFontSize: value);

  ZorphyLens<InAppWebViewSettings, bool?> get verticalScrollBarEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.verticalScrollBarEnabledPointer,
        get: _getVerticalScrollBarEnabled,
        set: _setVerticalScrollBarEnabled,
      );

  static bool? _getVerticalScrollBarEnabled(InAppWebViewSettings root) =>
      root.verticalScrollBarEnabled;

  static InAppWebViewSettings _setVerticalScrollBarEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(verticalScrollBarEnabled: value);

  ZorphyLens<InAppWebViewSettings, bool?> get horizontalScrollBarEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.horizontalScrollBarEnabledPointer,
        get: _getHorizontalScrollBarEnabled,
        set: _setHorizontalScrollBarEnabled,
      );

  static bool? _getHorizontalScrollBarEnabled(InAppWebViewSettings root) =>
      root.horizontalScrollBarEnabled;

  static InAppWebViewSettings _setHorizontalScrollBarEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(horizontalScrollBarEnabled: value);

  ZorphyLens<InAppWebViewSettings, List<String>?> get resourceCustomSchemes =>
      const ZorphyLens<InAppWebViewSettings, List<String>?>(
        path: InAppWebViewSettings.resourceCustomSchemesPointer,
        get: _getResourceCustomSchemes,
        set: _setResourceCustomSchemes,
      );

  static List<String>? _getResourceCustomSchemes(InAppWebViewSettings root) =>
      root.resourceCustomSchemes;

  static InAppWebViewSettings _setResourceCustomSchemes(
    InAppWebViewSettings root,
    List<String>? value,
  ) => root.copyWith(resourceCustomSchemes: value);

  ZorphyLens<InAppWebViewSettings, List<ContentBlocker>?> get contentBlockers =>
      const ZorphyLens<InAppWebViewSettings, List<ContentBlocker>?>(
        path: InAppWebViewSettings.contentBlockersPointer,
        get: _getContentBlockers,
        set: _setContentBlockers,
      );

  static List<ContentBlocker>? _getContentBlockers(InAppWebViewSettings root) =>
      root.contentBlockers;

  static InAppWebViewSettings _setContentBlockers(
    InAppWebViewSettings root,
    List<ContentBlocker>? value,
  ) => root.copyWith(contentBlockers: value);

  ZorphyLens<InAppWebViewSettings, Object?> get preferredContentModeWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.preferredContentModeWirePointer,
        get: _getPreferredContentModeWire,
        set: _setPreferredContentModeWire,
      );

  static Object? _getPreferredContentModeWire(InAppWebViewSettings root) =>
      root.preferredContentModeWire;

  static InAppWebViewSettings _setPreferredContentModeWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(preferredContentModeWire: value);

  ZorphyLens<InAppWebViewSettings, bool?> get useShouldInterceptAjaxRequest =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.useShouldInterceptAjaxRequestPointer,
        get: _getUseShouldInterceptAjaxRequest,
        set: _setUseShouldInterceptAjaxRequest,
      );

  static bool? _getUseShouldInterceptAjaxRequest(InAppWebViewSettings root) =>
      root.useShouldInterceptAjaxRequest;

  static InAppWebViewSettings _setUseShouldInterceptAjaxRequest(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldInterceptAjaxRequest: value);

  ZorphyLens<InAppWebViewSettings, bool?> get interceptOnlyAsyncAjaxRequests =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.interceptOnlyAsyncAjaxRequestsPointer,
        get: _getInterceptOnlyAsyncAjaxRequests,
        set: _setInterceptOnlyAsyncAjaxRequests,
      );

  static bool? _getInterceptOnlyAsyncAjaxRequests(InAppWebViewSettings root) =>
      root.interceptOnlyAsyncAjaxRequests;

  static InAppWebViewSettings _setInterceptOnlyAsyncAjaxRequests(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(interceptOnlyAsyncAjaxRequests: value);

  ZorphyLens<InAppWebViewSettings, bool?> get useShouldInterceptFetchRequest =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.useShouldInterceptFetchRequestPointer,
        get: _getUseShouldInterceptFetchRequest,
        set: _setUseShouldInterceptFetchRequest,
      );

  static bool? _getUseShouldInterceptFetchRequest(InAppWebViewSettings root) =>
      root.useShouldInterceptFetchRequest;

  static InAppWebViewSettings _setUseShouldInterceptFetchRequest(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldInterceptFetchRequest: value);

  ZorphyLens<InAppWebViewSettings, bool?> get incognito =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.incognitoPointer,
        get: _getIncognito,
        set: _setIncognito,
      );

  static bool? _getIncognito(InAppWebViewSettings root) => root.incognito;

  static InAppWebViewSettings _setIncognito(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(incognito: value);

  ZorphyLens<InAppWebViewSettings, String?> get persistentStoreIdentifier =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.persistentStoreIdentifierPointer,
        get: _getPersistentStoreIdentifier,
        set: _setPersistentStoreIdentifier,
      );

  static String? _getPersistentStoreIdentifier(InAppWebViewSettings root) =>
      root.persistentStoreIdentifier;

  static InAppWebViewSettings _setPersistentStoreIdentifier(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(persistentStoreIdentifier: value);

  ZorphyLens<InAppWebViewSettings, bool?> get cacheEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.cacheEnabledPointer,
        get: _getCacheEnabled,
        set: _setCacheEnabled,
      );

  static bool? _getCacheEnabled(InAppWebViewSettings root) => root.cacheEnabled;

  static InAppWebViewSettings _setCacheEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(cacheEnabled: value);

  ZorphyLens<InAppWebViewSettings, bool?> get transparentBackground =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.transparentBackgroundPointer,
        get: _getTransparentBackground,
        set: _setTransparentBackground,
      );

  static bool? _getTransparentBackground(InAppWebViewSettings root) =>
      root.transparentBackground;

  static InAppWebViewSettings _setTransparentBackground(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(transparentBackground: value);

  ZorphyLens<InAppWebViewSettings, bool?> get disableVerticalScroll =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.disableVerticalScrollPointer,
        get: _getDisableVerticalScroll,
        set: _setDisableVerticalScroll,
      );

  static bool? _getDisableVerticalScroll(InAppWebViewSettings root) =>
      root.disableVerticalScroll;

  static InAppWebViewSettings _setDisableVerticalScroll(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disableVerticalScroll: value);

  ZorphyLens<InAppWebViewSettings, bool?> get disableHorizontalScroll =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.disableHorizontalScrollPointer,
        get: _getDisableHorizontalScroll,
        set: _setDisableHorizontalScroll,
      );

  static bool? _getDisableHorizontalScroll(InAppWebViewSettings root) =>
      root.disableHorizontalScroll;

  static InAppWebViewSettings _setDisableHorizontalScroll(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disableHorizontalScroll: value);

  ZorphyLens<InAppWebViewSettings, bool?> get disableContextMenu =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.disableContextMenuPointer,
        get: _getDisableContextMenu,
        set: _setDisableContextMenu,
      );

  static bool? _getDisableContextMenu(InAppWebViewSettings root) =>
      root.disableContextMenu;

  static InAppWebViewSettings _setDisableContextMenu(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disableContextMenu: value);

  ZorphyLens<InAppWebViewSettings, bool?> get stylusHandwritingEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.stylusHandwritingEnabledPointer,
        get: _getStylusHandwritingEnabled,
        set: _setStylusHandwritingEnabled,
      );

  static bool? _getStylusHandwritingEnabled(InAppWebViewSettings root) =>
      root.stylusHandwritingEnabled;

  static InAppWebViewSettings _setStylusHandwritingEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(stylusHandwritingEnabled: value);

  ZorphyLens<InAppWebViewSettings, bool?> get supportZoom =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.supportZoomPointer,
        get: _getSupportZoom,
        set: _setSupportZoom,
      );

  static bool? _getSupportZoom(InAppWebViewSettings root) => root.supportZoom;

  static InAppWebViewSettings _setSupportZoom(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(supportZoom: value);

  ZorphyLens<InAppWebViewSettings, bool?> get allowFileAccessFromFileURLs =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.allowFileAccessFromFileURLsPointer,
        get: _getAllowFileAccessFromFileURLs,
        set: _setAllowFileAccessFromFileURLs,
      );

  static bool? _getAllowFileAccessFromFileURLs(InAppWebViewSettings root) =>
      root.allowFileAccessFromFileURLs;

  static InAppWebViewSettings _setAllowFileAccessFromFileURLs(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowFileAccessFromFileURLs: value);

  ZorphyLens<InAppWebViewSettings, bool?>
  get allowUniversalAccessFromFileURLs =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.allowUniversalAccessFromFileURLsPointer,
        get: _getAllowUniversalAccessFromFileURLs,
        set: _setAllowUniversalAccessFromFileURLs,
      );

  static bool? _getAllowUniversalAccessFromFileURLs(
    InAppWebViewSettings root,
  ) => root.allowUniversalAccessFromFileURLs;

  static InAppWebViewSettings _setAllowUniversalAccessFromFileURLs(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowUniversalAccessFromFileURLs: value);

  ZorphyLens<InAppWebViewSettings, bool?> get builtInZoomControls =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.builtInZoomControlsPointer,
        get: _getBuiltInZoomControls,
        set: _setBuiltInZoomControls,
      );

  static bool? _getBuiltInZoomControls(InAppWebViewSettings root) =>
      root.builtInZoomControls;

  static InAppWebViewSettings _setBuiltInZoomControls(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(builtInZoomControls: value);

  ZorphyLens<InAppWebViewSettings, bool?> get displayZoomControls =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.displayZoomControlsPointer,
        get: _getDisplayZoomControls,
        set: _setDisplayZoomControls,
      );

  static bool? _getDisplayZoomControls(InAppWebViewSettings root) =>
      root.displayZoomControls;

  static InAppWebViewSettings _setDisplayZoomControls(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(displayZoomControls: value);

  ZorphyLens<InAppWebViewSettings, bool?> get databaseEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.databaseEnabledPointer,
        get: _getDatabaseEnabled,
        set: _setDatabaseEnabled,
      );

  static bool? _getDatabaseEnabled(InAppWebViewSettings root) =>
      root.databaseEnabled;

  static InAppWebViewSettings _setDatabaseEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(databaseEnabled: value);

  ZorphyLens<InAppWebViewSettings, bool?> get domStorageEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.domStorageEnabledPointer,
        get: _getDomStorageEnabled,
        set: _setDomStorageEnabled,
      );

  static bool? _getDomStorageEnabled(InAppWebViewSettings root) =>
      root.domStorageEnabled;

  static InAppWebViewSettings _setDomStorageEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(domStorageEnabled: value);

  ZorphyLens<InAppWebViewSettings, bool?> get useWideViewPort =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.useWideViewPortPointer,
        get: _getUseWideViewPort,
        set: _setUseWideViewPort,
      );

  static bool? _getUseWideViewPort(InAppWebViewSettings root) =>
      root.useWideViewPort;

  static InAppWebViewSettings _setUseWideViewPort(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useWideViewPort: value);

  ZorphyLens<InAppWebViewSettings, bool?> get safeBrowsingEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.safeBrowsingEnabledPointer,
        get: _getSafeBrowsingEnabled,
        set: _setSafeBrowsingEnabled,
      );

  static bool? _getSafeBrowsingEnabled(InAppWebViewSettings root) =>
      root.safeBrowsingEnabled;

  static InAppWebViewSettings _setSafeBrowsingEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(safeBrowsingEnabled: value);

  ZorphyLens<InAppWebViewSettings, Object?> get mixedContentModeWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.mixedContentModeWirePointer,
        get: _getMixedContentModeWire,
        set: _setMixedContentModeWire,
      );

  static Object? _getMixedContentModeWire(InAppWebViewSettings root) =>
      root.mixedContentModeWire;

  static InAppWebViewSettings _setMixedContentModeWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(mixedContentModeWire: value);

  ZorphyLens<InAppWebViewSettings, bool?> get allowContentAccess =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.allowContentAccessPointer,
        get: _getAllowContentAccess,
        set: _setAllowContentAccess,
      );

  static bool? _getAllowContentAccess(InAppWebViewSettings root) =>
      root.allowContentAccess;

  static InAppWebViewSettings _setAllowContentAccess(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowContentAccess: value);

  ZorphyLens<InAppWebViewSettings, bool?> get allowFileAccess =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.allowFileAccessPointer,
        get: _getAllowFileAccess,
        set: _setAllowFileAccess,
      );

  static bool? _getAllowFileAccess(InAppWebViewSettings root) =>
      root.allowFileAccess;

  static InAppWebViewSettings _setAllowFileAccess(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowFileAccess: value);

  ZorphyLens<InAppWebViewSettings, bool?> get blockNetworkImage =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.blockNetworkImagePointer,
        get: _getBlockNetworkImage,
        set: _setBlockNetworkImage,
      );

  static bool? _getBlockNetworkImage(InAppWebViewSettings root) =>
      root.blockNetworkImage;

  static InAppWebViewSettings _setBlockNetworkImage(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(blockNetworkImage: value);

  ZorphyLens<InAppWebViewSettings, bool?> get blockNetworkLoads =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.blockNetworkLoadsPointer,
        get: _getBlockNetworkLoads,
        set: _setBlockNetworkLoads,
      );

  static bool? _getBlockNetworkLoads(InAppWebViewSettings root) =>
      root.blockNetworkLoads;

  static InAppWebViewSettings _setBlockNetworkLoads(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(blockNetworkLoads: value);

  ZorphyLens<InAppWebViewSettings, Object?> get cacheModeWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.cacheModeWirePointer,
        get: _getCacheModeWire,
        set: _setCacheModeWire,
      );

  static Object? _getCacheModeWire(InAppWebViewSettings root) =>
      root.cacheModeWire;

  static InAppWebViewSettings _setCacheModeWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(cacheModeWire: value);

  ZorphyLens<InAppWebViewSettings, String?> get cursiveFontFamily =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.cursiveFontFamilyPointer,
        get: _getCursiveFontFamily,
        set: _setCursiveFontFamily,
      );

  static String? _getCursiveFontFamily(InAppWebViewSettings root) =>
      root.cursiveFontFamily;

  static InAppWebViewSettings _setCursiveFontFamily(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(cursiveFontFamily: value);

  ZorphyLens<InAppWebViewSettings, int?> get defaultFixedFontSize =>
      const ZorphyLens<InAppWebViewSettings, int?>(
        path: InAppWebViewSettings.defaultFixedFontSizePointer,
        get: _getDefaultFixedFontSize,
        set: _setDefaultFixedFontSize,
      );

  static int? _getDefaultFixedFontSize(InAppWebViewSettings root) =>
      root.defaultFixedFontSize;

  static InAppWebViewSettings _setDefaultFixedFontSize(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(defaultFixedFontSize: value);

  ZorphyLens<InAppWebViewSettings, int?> get defaultFontSize =>
      const ZorphyLens<InAppWebViewSettings, int?>(
        path: InAppWebViewSettings.defaultFontSizePointer,
        get: _getDefaultFontSize,
        set: _setDefaultFontSize,
      );

  static int? _getDefaultFontSize(InAppWebViewSettings root) =>
      root.defaultFontSize;

  static InAppWebViewSettings _setDefaultFontSize(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(defaultFontSize: value);

  ZorphyLens<InAppWebViewSettings, String?> get defaultTextEncodingName =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.defaultTextEncodingNamePointer,
        get: _getDefaultTextEncodingName,
        set: _setDefaultTextEncodingName,
      );

  static String? _getDefaultTextEncodingName(InAppWebViewSettings root) =>
      root.defaultTextEncodingName;

  static InAppWebViewSettings _setDefaultTextEncodingName(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(defaultTextEncodingName: value);

  ZorphyLens<InAppWebViewSettings, Object?>
  get disabledActionModeMenuItemsWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.disabledActionModeMenuItemsWirePointer,
        get: _getDisabledActionModeMenuItemsWire,
        set: _setDisabledActionModeMenuItemsWire,
      );

  static Object? _getDisabledActionModeMenuItemsWire(
    InAppWebViewSettings root,
  ) => root.disabledActionModeMenuItemsWire;

  static InAppWebViewSettings _setDisabledActionModeMenuItemsWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(disabledActionModeMenuItemsWire: value);

  ZorphyLens<InAppWebViewSettings, String?> get fantasyFontFamily =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.fantasyFontFamilyPointer,
        get: _getFantasyFontFamily,
        set: _setFantasyFontFamily,
      );

  static String? _getFantasyFontFamily(InAppWebViewSettings root) =>
      root.fantasyFontFamily;

  static InAppWebViewSettings _setFantasyFontFamily(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(fantasyFontFamily: value);

  ZorphyLens<InAppWebViewSettings, String?> get fixedFontFamily =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.fixedFontFamilyPointer,
        get: _getFixedFontFamily,
        set: _setFixedFontFamily,
      );

  static String? _getFixedFontFamily(InAppWebViewSettings root) =>
      root.fixedFontFamily;

  static InAppWebViewSettings _setFixedFontFamily(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(fixedFontFamily: value);

  ZorphyLens<InAppWebViewSettings, Object?> get forceDarkWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.forceDarkWirePointer,
        get: _getForceDarkWire,
        set: _setForceDarkWire,
      );

  static Object? _getForceDarkWire(InAppWebViewSettings root) =>
      root.forceDarkWire;

  static InAppWebViewSettings _setForceDarkWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(forceDarkWire: value);

  ZorphyLens<InAppWebViewSettings, Object?> get forceDarkStrategyWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.forceDarkStrategyWirePointer,
        get: _getForceDarkStrategyWire,
        set: _setForceDarkStrategyWire,
      );

  static Object? _getForceDarkStrategyWire(InAppWebViewSettings root) =>
      root.forceDarkStrategyWire;

  static InAppWebViewSettings _setForceDarkStrategyWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(forceDarkStrategyWire: value);

  ZorphyLens<InAppWebViewSettings, bool?> get geolocationEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.geolocationEnabledPointer,
        get: _getGeolocationEnabled,
        set: _setGeolocationEnabled,
      );

  static bool? _getGeolocationEnabled(InAppWebViewSettings root) =>
      root.geolocationEnabled;

  static InAppWebViewSettings _setGeolocationEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(geolocationEnabled: value);

  ZorphyLens<InAppWebViewSettings, LayoutAlgorithm?> get layoutAlgorithm =>
      const ZorphyLens<InAppWebViewSettings, LayoutAlgorithm?>(
        path: InAppWebViewSettings.layoutAlgorithmPointer,
        get: _getLayoutAlgorithm,
        set: _setLayoutAlgorithm,
      );

  static LayoutAlgorithm? _getLayoutAlgorithm(InAppWebViewSettings root) =>
      root.layoutAlgorithm;

  static InAppWebViewSettings _setLayoutAlgorithm(
    InAppWebViewSettings root,
    LayoutAlgorithm? value,
  ) => root.copyWith(layoutAlgorithm: value);

  ZorphyLens<InAppWebViewSettings, bool?> get loadWithOverviewMode =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.loadWithOverviewModePointer,
        get: _getLoadWithOverviewMode,
        set: _setLoadWithOverviewMode,
      );

  static bool? _getLoadWithOverviewMode(InAppWebViewSettings root) =>
      root.loadWithOverviewMode;

  static InAppWebViewSettings _setLoadWithOverviewMode(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(loadWithOverviewMode: value);

  ZorphyLens<InAppWebViewSettings, bool?> get loadsImagesAutomatically =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.loadsImagesAutomaticallyPointer,
        get: _getLoadsImagesAutomatically,
        set: _setLoadsImagesAutomatically,
      );

  static bool? _getLoadsImagesAutomatically(InAppWebViewSettings root) =>
      root.loadsImagesAutomatically;

  static InAppWebViewSettings _setLoadsImagesAutomatically(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(loadsImagesAutomatically: value);

  ZorphyLens<InAppWebViewSettings, int?> get minimumLogicalFontSize =>
      const ZorphyLens<InAppWebViewSettings, int?>(
        path: InAppWebViewSettings.minimumLogicalFontSizePointer,
        get: _getMinimumLogicalFontSize,
        set: _setMinimumLogicalFontSize,
      );

  static int? _getMinimumLogicalFontSize(InAppWebViewSettings root) =>
      root.minimumLogicalFontSize;

  static InAppWebViewSettings _setMinimumLogicalFontSize(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(minimumLogicalFontSize: value);

  ZorphyLens<InAppWebViewSettings, bool?> get needInitialFocus =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.needInitialFocusPointer,
        get: _getNeedInitialFocus,
        set: _setNeedInitialFocus,
      );

  static bool? _getNeedInitialFocus(InAppWebViewSettings root) =>
      root.needInitialFocus;

  static InAppWebViewSettings _setNeedInitialFocus(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(needInitialFocus: value);

  ZorphyLens<InAppWebViewSettings, bool?> get offscreenPreRaster =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.offscreenPreRasterPointer,
        get: _getOffscreenPreRaster,
        set: _setOffscreenPreRaster,
      );

  static bool? _getOffscreenPreRaster(InAppWebViewSettings root) =>
      root.offscreenPreRaster;

  static InAppWebViewSettings _setOffscreenPreRaster(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(offscreenPreRaster: value);

  ZorphyLens<InAppWebViewSettings, String?> get sansSerifFontFamily =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.sansSerifFontFamilyPointer,
        get: _getSansSerifFontFamily,
        set: _setSansSerifFontFamily,
      );

  static String? _getSansSerifFontFamily(InAppWebViewSettings root) =>
      root.sansSerifFontFamily;

  static InAppWebViewSettings _setSansSerifFontFamily(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(sansSerifFontFamily: value);

  ZorphyLens<InAppWebViewSettings, String?> get serifFontFamily =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.serifFontFamilyPointer,
        get: _getSerifFontFamily,
        set: _setSerifFontFamily,
      );

  static String? _getSerifFontFamily(InAppWebViewSettings root) =>
      root.serifFontFamily;

  static InAppWebViewSettings _setSerifFontFamily(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(serifFontFamily: value);

  ZorphyLens<InAppWebViewSettings, String?> get standardFontFamily =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.standardFontFamilyPointer,
        get: _getStandardFontFamily,
        set: _setStandardFontFamily,
      );

  static String? _getStandardFontFamily(InAppWebViewSettings root) =>
      root.standardFontFamily;

  static InAppWebViewSettings _setStandardFontFamily(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(standardFontFamily: value);

  ZorphyLens<InAppWebViewSettings, bool?> get saveFormData =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.saveFormDataPointer,
        get: _getSaveFormData,
        set: _setSaveFormData,
      );

  static bool? _getSaveFormData(InAppWebViewSettings root) => root.saveFormData;

  static InAppWebViewSettings _setSaveFormData(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(saveFormData: value);

  ZorphyLens<InAppWebViewSettings, bool?> get thirdPartyCookiesEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.thirdPartyCookiesEnabledPointer,
        get: _getThirdPartyCookiesEnabled,
        set: _setThirdPartyCookiesEnabled,
      );

  static bool? _getThirdPartyCookiesEnabled(InAppWebViewSettings root) =>
      root.thirdPartyCookiesEnabled;

  static InAppWebViewSettings _setThirdPartyCookiesEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(thirdPartyCookiesEnabled: value);

  ZorphyLens<InAppWebViewSettings, bool?> get hardwareAcceleration =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.hardwareAccelerationPointer,
        get: _getHardwareAcceleration,
        set: _setHardwareAcceleration,
      );

  static bool? _getHardwareAcceleration(InAppWebViewSettings root) =>
      root.hardwareAcceleration;

  static InAppWebViewSettings _setHardwareAcceleration(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(hardwareAcceleration: value);

  ZorphyLens<InAppWebViewSettings, int?> get initialScale =>
      const ZorphyLens<InAppWebViewSettings, int?>(
        path: InAppWebViewSettings.initialScalePointer,
        get: _getInitialScale,
        set: _setInitialScale,
      );

  static int? _getInitialScale(InAppWebViewSettings root) => root.initialScale;

  static InAppWebViewSettings _setInitialScale(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(initialScale: value);

  ZorphyLens<InAppWebViewSettings, bool?> get supportMultipleWindows =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.supportMultipleWindowsPointer,
        get: _getSupportMultipleWindows,
        set: _setSupportMultipleWindows,
      );

  static bool? _getSupportMultipleWindows(InAppWebViewSettings root) =>
      root.supportMultipleWindows;

  static InAppWebViewSettings _setSupportMultipleWindows(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(supportMultipleWindows: value);

  ZorphyLens<InAppWebViewSettings, String?> get regexToCancelSubFramesLoading =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.regexToCancelSubFramesLoadingPointer,
        get: _getRegexToCancelSubFramesLoading,
        set: _setRegexToCancelSubFramesLoading,
      );

  static String? _getRegexToCancelSubFramesLoading(InAppWebViewSettings root) =>
      root.regexToCancelSubFramesLoading;

  static InAppWebViewSettings _setRegexToCancelSubFramesLoading(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(regexToCancelSubFramesLoading: value);

  ZorphyLens<InAppWebViewSettings, String?>
  get regexToCancelOverrideUrlLoading =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.regexToCancelOverrideUrlLoadingPointer,
        get: _getRegexToCancelOverrideUrlLoading,
        set: _setRegexToCancelOverrideUrlLoading,
      );

  static String? _getRegexToCancelOverrideUrlLoading(
    InAppWebViewSettings root,
  ) => root.regexToCancelOverrideUrlLoading;

  static InAppWebViewSettings _setRegexToCancelOverrideUrlLoading(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(regexToCancelOverrideUrlLoading: value);

  ZorphyLens<InAppWebViewSettings, bool?> get useHybridComposition =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.useHybridCompositionPointer,
        get: _getUseHybridComposition,
        set: _setUseHybridComposition,
      );

  static bool? _getUseHybridComposition(InAppWebViewSettings root) =>
      root.useHybridComposition;

  static InAppWebViewSettings _setUseHybridComposition(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useHybridComposition: value);

  ZorphyLens<InAppWebViewSettings, bool?> get useShouldInterceptRequest =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.useShouldInterceptRequestPointer,
        get: _getUseShouldInterceptRequest,
        set: _setUseShouldInterceptRequest,
      );

  static bool? _getUseShouldInterceptRequest(InAppWebViewSettings root) =>
      root.useShouldInterceptRequest;

  static InAppWebViewSettings _setUseShouldInterceptRequest(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldInterceptRequest: value);

  ZorphyLens<InAppWebViewSettings, bool?> get useOnRenderProcessGone =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.useOnRenderProcessGonePointer,
        get: _getUseOnRenderProcessGone,
        set: _setUseOnRenderProcessGone,
      );

  static bool? _getUseOnRenderProcessGone(InAppWebViewSettings root) =>
      root.useOnRenderProcessGone;

  static InAppWebViewSettings _setUseOnRenderProcessGone(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnRenderProcessGone: value);

  ZorphyLens<InAppWebViewSettings, Object?> get overScrollModeWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.overScrollModeWirePointer,
        get: _getOverScrollModeWire,
        set: _setOverScrollModeWire,
      );

  static Object? _getOverScrollModeWire(InAppWebViewSettings root) =>
      root.overScrollModeWire;

  static InAppWebViewSettings _setOverScrollModeWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(overScrollModeWire: value);

  ZorphyLens<InAppWebViewSettings, bool?> get networkAvailable =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.networkAvailablePointer,
        get: _getNetworkAvailable,
        set: _setNetworkAvailable,
      );

  static bool? _getNetworkAvailable(InAppWebViewSettings root) =>
      root.networkAvailable;

  static InAppWebViewSettings _setNetworkAvailable(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(networkAvailable: value);

  ZorphyLens<InAppWebViewSettings, Object?> get scrollBarStyleWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.scrollBarStyleWirePointer,
        get: _getScrollBarStyleWire,
        set: _setScrollBarStyleWire,
      );

  static Object? _getScrollBarStyleWire(InAppWebViewSettings root) =>
      root.scrollBarStyleWire;

  static InAppWebViewSettings _setScrollBarStyleWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(scrollBarStyleWire: value);

  ZorphyLens<InAppWebViewSettings, Object?> get verticalScrollbarPositionWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.verticalScrollbarPositionWirePointer,
        get: _getVerticalScrollbarPositionWire,
        set: _setVerticalScrollbarPositionWire,
      );

  static Object? _getVerticalScrollbarPositionWire(InAppWebViewSettings root) =>
      root.verticalScrollbarPositionWire;

  static InAppWebViewSettings _setVerticalScrollbarPositionWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(verticalScrollbarPositionWire: value);

  ZorphyLens<InAppWebViewSettings, int?> get scrollBarDefaultDelayBeforeFade =>
      const ZorphyLens<InAppWebViewSettings, int?>(
        path: InAppWebViewSettings.scrollBarDefaultDelayBeforeFadePointer,
        get: _getScrollBarDefaultDelayBeforeFade,
        set: _setScrollBarDefaultDelayBeforeFade,
      );

  static int? _getScrollBarDefaultDelayBeforeFade(InAppWebViewSettings root) =>
      root.scrollBarDefaultDelayBeforeFade;

  static InAppWebViewSettings _setScrollBarDefaultDelayBeforeFade(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(scrollBarDefaultDelayBeforeFade: value);

  ZorphyLens<InAppWebViewSettings, bool?> get scrollbarFadingEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.scrollbarFadingEnabledPointer,
        get: _getScrollbarFadingEnabled,
        set: _setScrollbarFadingEnabled,
      );

  static bool? _getScrollbarFadingEnabled(InAppWebViewSettings root) =>
      root.scrollbarFadingEnabled;

  static InAppWebViewSettings _setScrollbarFadingEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(scrollbarFadingEnabled: value);

  ZorphyLens<InAppWebViewSettings, int?> get scrollBarFadeDuration =>
      const ZorphyLens<InAppWebViewSettings, int?>(
        path: InAppWebViewSettings.scrollBarFadeDurationPointer,
        get: _getScrollBarFadeDuration,
        set: _setScrollBarFadeDuration,
      );

  static int? _getScrollBarFadeDuration(InAppWebViewSettings root) =>
      root.scrollBarFadeDuration;

  static InAppWebViewSettings _setScrollBarFadeDuration(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(scrollBarFadeDuration: value);

  ZorphyLens<InAppWebViewSettings, RendererPriorityPolicy?>
  get rendererPriorityPolicy =>
      const ZorphyLens<InAppWebViewSettings, RendererPriorityPolicy?>(
        path: InAppWebViewSettings.rendererPriorityPolicyPointer,
        get: _getRendererPriorityPolicy,
        set: _setRendererPriorityPolicy,
      );

  static RendererPriorityPolicy? _getRendererPriorityPolicy(
    InAppWebViewSettings root,
  ) => root.rendererPriorityPolicy;

  static InAppWebViewSettings _setRendererPriorityPolicy(
    InAppWebViewSettings root,
    RendererPriorityPolicy? value,
  ) => root.copyWith(rendererPriorityPolicy: value);

  ZorphyLens<InAppWebViewSettings, bool?> get disableDefaultErrorPage =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.disableDefaultErrorPagePointer,
        get: _getDisableDefaultErrorPage,
        set: _setDisableDefaultErrorPage,
      );

  static bool? _getDisableDefaultErrorPage(InAppWebViewSettings root) =>
      root.disableDefaultErrorPage;

  static InAppWebViewSettings _setDisableDefaultErrorPage(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disableDefaultErrorPage: value);

  ZorphyLens<InAppWebViewSettings, Object?>
  get verticalScrollbarThumbColorWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.verticalScrollbarThumbColorWirePointer,
        get: _getVerticalScrollbarThumbColorWire,
        set: _setVerticalScrollbarThumbColorWire,
      );

  static Object? _getVerticalScrollbarThumbColorWire(
    InAppWebViewSettings root,
  ) => root.verticalScrollbarThumbColorWire;

  static InAppWebViewSettings _setVerticalScrollbarThumbColorWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(verticalScrollbarThumbColorWire: value);

  ZorphyLens<InAppWebViewSettings, Object?>
  get verticalScrollbarTrackColorWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.verticalScrollbarTrackColorWirePointer,
        get: _getVerticalScrollbarTrackColorWire,
        set: _setVerticalScrollbarTrackColorWire,
      );

  static Object? _getVerticalScrollbarTrackColorWire(
    InAppWebViewSettings root,
  ) => root.verticalScrollbarTrackColorWire;

  static InAppWebViewSettings _setVerticalScrollbarTrackColorWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(verticalScrollbarTrackColorWire: value);

  ZorphyLens<InAppWebViewSettings, Object?>
  get horizontalScrollbarThumbColorWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.horizontalScrollbarThumbColorWirePointer,
        get: _getHorizontalScrollbarThumbColorWire,
        set: _setHorizontalScrollbarThumbColorWire,
      );

  static Object? _getHorizontalScrollbarThumbColorWire(
    InAppWebViewSettings root,
  ) => root.horizontalScrollbarThumbColorWire;

  static InAppWebViewSettings _setHorizontalScrollbarThumbColorWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(horizontalScrollbarThumbColorWire: value);

  ZorphyLens<InAppWebViewSettings, Object?>
  get horizontalScrollbarTrackColorWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.horizontalScrollbarTrackColorWirePointer,
        get: _getHorizontalScrollbarTrackColorWire,
        set: _setHorizontalScrollbarTrackColorWire,
      );

  static Object? _getHorizontalScrollbarTrackColorWire(
    InAppWebViewSettings root,
  ) => root.horizontalScrollbarTrackColorWire;

  static InAppWebViewSettings _setHorizontalScrollbarTrackColorWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(horizontalScrollbarTrackColorWire: value);

  ZorphyLens<InAppWebViewSettings, bool?> get algorithmicDarkeningAllowed =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.algorithmicDarkeningAllowedPointer,
        get: _getAlgorithmicDarkeningAllowed,
        set: _setAlgorithmicDarkeningAllowed,
      );

  static bool? _getAlgorithmicDarkeningAllowed(InAppWebViewSettings root) =>
      root.algorithmicDarkeningAllowed;

  static InAppWebViewSettings _setAlgorithmicDarkeningAllowed(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(algorithmicDarkeningAllowed: value);

  ZorphyLens<InAppWebViewSettings, bool?> get paymentRequestEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.paymentRequestEnabledPointer,
        get: _getPaymentRequestEnabled,
        set: _setPaymentRequestEnabled,
      );

  static bool? _getPaymentRequestEnabled(InAppWebViewSettings root) =>
      root.paymentRequestEnabled;

  static InAppWebViewSettings _setPaymentRequestEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(paymentRequestEnabled: value);

  ZorphyLens<InAppWebViewSettings, Object?> get webAuthenticationSupportWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.webAuthenticationSupportWirePointer,
        get: _getWebAuthenticationSupportWire,
        set: _setWebAuthenticationSupportWire,
      );

  static Object? _getWebAuthenticationSupportWire(InAppWebViewSettings root) =>
      root.webAuthenticationSupportWire;

  static InAppWebViewSettings _setWebAuthenticationSupportWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(webAuthenticationSupportWire: value);

  ZorphyLens<InAppWebViewSettings, bool?>
  get enterpriseAuthenticationAppLinkPolicyEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings
            .enterpriseAuthenticationAppLinkPolicyEnabledPointer,
        get: _getEnterpriseAuthenticationAppLinkPolicyEnabled,
        set: _setEnterpriseAuthenticationAppLinkPolicyEnabled,
      );

  static bool? _getEnterpriseAuthenticationAppLinkPolicyEnabled(
    InAppWebViewSettings root,
  ) => root.enterpriseAuthenticationAppLinkPolicyEnabled;

  static InAppWebViewSettings _setEnterpriseAuthenticationAppLinkPolicyEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(enterpriseAuthenticationAppLinkPolicyEnabled: value);

  ZorphyLens<InAppWebViewSettings, Object?> get defaultVideoPosterWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.defaultVideoPosterWirePointer,
        get: _getDefaultVideoPosterWire,
        set: _setDefaultVideoPosterWire,
      );

  static Object? _getDefaultVideoPosterWire(InAppWebViewSettings root) =>
      root.defaultVideoPosterWire;

  static InAppWebViewSettings _setDefaultVideoPosterWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(defaultVideoPosterWire: value);

  ZorphyLens<InAppWebViewSettings, Set<String>?>
  get requestedWithHeaderOriginAllowList =>
      const ZorphyLens<InAppWebViewSettings, Set<String>?>(
        path: InAppWebViewSettings.requestedWithHeaderOriginAllowListPointer,
        get: _getRequestedWithHeaderOriginAllowList,
        set: _setRequestedWithHeaderOriginAllowList,
      );

  static Set<String>? _getRequestedWithHeaderOriginAllowList(
    InAppWebViewSettings root,
  ) => root.requestedWithHeaderOriginAllowList;

  static InAppWebViewSettings _setRequestedWithHeaderOriginAllowList(
    InAppWebViewSettings root,
    Set<String>? value,
  ) => root.copyWith(requestedWithHeaderOriginAllowList: value);

  ZorphyLens<InAppWebViewSettings, bool?> get disallowOverScroll =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.disallowOverScrollPointer,
        get: _getDisallowOverScroll,
        set: _setDisallowOverScroll,
      );

  static bool? _getDisallowOverScroll(InAppWebViewSettings root) =>
      root.disallowOverScroll;

  static InAppWebViewSettings _setDisallowOverScroll(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disallowOverScroll: value);

  ZorphyLens<InAppWebViewSettings, bool?> get enableViewportScale =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.enableViewportScalePointer,
        get: _getEnableViewportScale,
        set: _setEnableViewportScale,
      );

  static bool? _getEnableViewportScale(InAppWebViewSettings root) =>
      root.enableViewportScale;

  static InAppWebViewSettings _setEnableViewportScale(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(enableViewportScale: value);

  ZorphyLens<InAppWebViewSettings, bool?> get suppressesIncrementalRendering =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.suppressesIncrementalRenderingPointer,
        get: _getSuppressesIncrementalRendering,
        set: _setSuppressesIncrementalRendering,
      );

  static bool? _getSuppressesIncrementalRendering(InAppWebViewSettings root) =>
      root.suppressesIncrementalRendering;

  static InAppWebViewSettings _setSuppressesIncrementalRendering(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(suppressesIncrementalRendering: value);

  ZorphyLens<InAppWebViewSettings, bool?> get allowsAirPlayForMediaPlayback =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.allowsAirPlayForMediaPlaybackPointer,
        get: _getAllowsAirPlayForMediaPlayback,
        set: _setAllowsAirPlayForMediaPlayback,
      );

  static bool? _getAllowsAirPlayForMediaPlayback(InAppWebViewSettings root) =>
      root.allowsAirPlayForMediaPlayback;

  static InAppWebViewSettings _setAllowsAirPlayForMediaPlayback(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsAirPlayForMediaPlayback: value);

  ZorphyLens<InAppWebViewSettings, bool?>
  get allowsBackForwardNavigationGestures =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.allowsBackForwardNavigationGesturesPointer,
        get: _getAllowsBackForwardNavigationGestures,
        set: _setAllowsBackForwardNavigationGestures,
      );

  static bool? _getAllowsBackForwardNavigationGestures(
    InAppWebViewSettings root,
  ) => root.allowsBackForwardNavigationGestures;

  static InAppWebViewSettings _setAllowsBackForwardNavigationGestures(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsBackForwardNavigationGestures: value);

  ZorphyLens<InAppWebViewSettings, bool?> get allowsLinkPreview =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.allowsLinkPreviewPointer,
        get: _getAllowsLinkPreview,
        set: _setAllowsLinkPreview,
      );

  static bool? _getAllowsLinkPreview(InAppWebViewSettings root) =>
      root.allowsLinkPreview;

  static InAppWebViewSettings _setAllowsLinkPreview(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsLinkPreview: value);

  ZorphyLens<InAppWebViewSettings, bool?> get ignoresViewportScaleLimits =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.ignoresViewportScaleLimitsPointer,
        get: _getIgnoresViewportScaleLimits,
        set: _setIgnoresViewportScaleLimits,
      );

  static bool? _getIgnoresViewportScaleLimits(InAppWebViewSettings root) =>
      root.ignoresViewportScaleLimits;

  static InAppWebViewSettings _setIgnoresViewportScaleLimits(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(ignoresViewportScaleLimits: value);

  ZorphyLens<InAppWebViewSettings, bool?> get allowsInlineMediaPlayback =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.allowsInlineMediaPlaybackPointer,
        get: _getAllowsInlineMediaPlayback,
        set: _setAllowsInlineMediaPlayback,
      );

  static bool? _getAllowsInlineMediaPlayback(InAppWebViewSettings root) =>
      root.allowsInlineMediaPlayback;

  static InAppWebViewSettings _setAllowsInlineMediaPlayback(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsInlineMediaPlayback: value);

  ZorphyLens<InAppWebViewSettings, bool?>
  get allowsPictureInPictureMediaPlayback =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.allowsPictureInPictureMediaPlaybackPointer,
        get: _getAllowsPictureInPictureMediaPlayback,
        set: _setAllowsPictureInPictureMediaPlayback,
      );

  static bool? _getAllowsPictureInPictureMediaPlayback(
    InAppWebViewSettings root,
  ) => root.allowsPictureInPictureMediaPlayback;

  static InAppWebViewSettings _setAllowsPictureInPictureMediaPlayback(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsPictureInPictureMediaPlayback: value);

  ZorphyLens<InAppWebViewSettings, bool?>
  get isFraudulentWebsiteWarningEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.isFraudulentWebsiteWarningEnabledPointer,
        get: _getIsFraudulentWebsiteWarningEnabled,
        set: _setIsFraudulentWebsiteWarningEnabled,
      );

  static bool? _getIsFraudulentWebsiteWarningEnabled(
    InAppWebViewSettings root,
  ) => root.isFraudulentWebsiteWarningEnabled;

  static InAppWebViewSettings _setIsFraudulentWebsiteWarningEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isFraudulentWebsiteWarningEnabled: value);

  ZorphyLens<InAppWebViewSettings, SelectionGranularity?>
  get selectionGranularity =>
      const ZorphyLens<InAppWebViewSettings, SelectionGranularity?>(
        path: InAppWebViewSettings.selectionGranularityPointer,
        get: _getSelectionGranularity,
        set: _setSelectionGranularity,
      );

  static SelectionGranularity? _getSelectionGranularity(
    InAppWebViewSettings root,
  ) => root.selectionGranularity;

  static InAppWebViewSettings _setSelectionGranularity(
    InAppWebViewSettings root,
    SelectionGranularity? value,
  ) => root.copyWith(selectionGranularity: value);

  ZorphyLens<InAppWebViewSettings, List<DataDetectorTypes>?>
  get dataDetectorTypes =>
      const ZorphyLens<InAppWebViewSettings, List<DataDetectorTypes>?>(
        path: InAppWebViewSettings.dataDetectorTypesPointer,
        get: _getDataDetectorTypes,
        set: _setDataDetectorTypes,
      );

  static List<DataDetectorTypes>? _getDataDetectorTypes(
    InAppWebViewSettings root,
  ) => root.dataDetectorTypes;

  static InAppWebViewSettings _setDataDetectorTypes(
    InAppWebViewSettings root,
    List<DataDetectorTypes>? value,
  ) => root.copyWith(dataDetectorTypes: value);

  ZorphyLens<InAppWebViewSettings, bool?> get sharedCookiesEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.sharedCookiesEnabledPointer,
        get: _getSharedCookiesEnabled,
        set: _setSharedCookiesEnabled,
      );

  static bool? _getSharedCookiesEnabled(InAppWebViewSettings root) =>
      root.sharedCookiesEnabled;

  static InAppWebViewSettings _setSharedCookiesEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(sharedCookiesEnabled: value);

  ZorphyLens<InAppWebViewSettings, bool?>
  get automaticallyAdjustsScrollIndicatorInsets =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings
            .automaticallyAdjustsScrollIndicatorInsetsPointer,
        get: _getAutomaticallyAdjustsScrollIndicatorInsets,
        set: _setAutomaticallyAdjustsScrollIndicatorInsets,
      );

  static bool? _getAutomaticallyAdjustsScrollIndicatorInsets(
    InAppWebViewSettings root,
  ) => root.automaticallyAdjustsScrollIndicatorInsets;

  static InAppWebViewSettings _setAutomaticallyAdjustsScrollIndicatorInsets(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(automaticallyAdjustsScrollIndicatorInsets: value);

  ZorphyLens<InAppWebViewSettings, bool?>
  get accessibilityIgnoresInvertColors =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.accessibilityIgnoresInvertColorsPointer,
        get: _getAccessibilityIgnoresInvertColors,
        set: _setAccessibilityIgnoresInvertColors,
      );

  static bool? _getAccessibilityIgnoresInvertColors(
    InAppWebViewSettings root,
  ) => root.accessibilityIgnoresInvertColors;

  static InAppWebViewSettings _setAccessibilityIgnoresInvertColors(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(accessibilityIgnoresInvertColors: value);

  ZorphyLens<InAppWebViewSettings, ScrollViewDecelerationRate?>
  get decelerationRate =>
      const ZorphyLens<InAppWebViewSettings, ScrollViewDecelerationRate?>(
        path: InAppWebViewSettings.decelerationRatePointer,
        get: _getDecelerationRate,
        set: _setDecelerationRate,
      );

  static ScrollViewDecelerationRate? _getDecelerationRate(
    InAppWebViewSettings root,
  ) => root.decelerationRate;

  static InAppWebViewSettings _setDecelerationRate(
    InAppWebViewSettings root,
    ScrollViewDecelerationRate? value,
  ) => root.copyWith(decelerationRate: value);

  ZorphyLens<InAppWebViewSettings, bool?> get alwaysBounceVertical =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.alwaysBounceVerticalPointer,
        get: _getAlwaysBounceVertical,
        set: _setAlwaysBounceVertical,
      );

  static bool? _getAlwaysBounceVertical(InAppWebViewSettings root) =>
      root.alwaysBounceVertical;

  static InAppWebViewSettings _setAlwaysBounceVertical(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(alwaysBounceVertical: value);

  ZorphyLens<InAppWebViewSettings, bool?> get alwaysBounceHorizontal =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.alwaysBounceHorizontalPointer,
        get: _getAlwaysBounceHorizontal,
        set: _setAlwaysBounceHorizontal,
      );

  static bool? _getAlwaysBounceHorizontal(InAppWebViewSettings root) =>
      root.alwaysBounceHorizontal;

  static InAppWebViewSettings _setAlwaysBounceHorizontal(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(alwaysBounceHorizontal: value);

  ZorphyLens<InAppWebViewSettings, bool?> get bouncesHorizontally =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.bouncesHorizontallyPointer,
        get: _getBouncesHorizontally,
        set: _setBouncesHorizontally,
      );

  static bool? _getBouncesHorizontally(InAppWebViewSettings root) =>
      root.bouncesHorizontally;

  static InAppWebViewSettings _setBouncesHorizontally(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(bouncesHorizontally: value);

  ZorphyLens<InAppWebViewSettings, bool?> get bouncesVertically =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.bouncesVerticallyPointer,
        get: _getBouncesVertically,
        set: _setBouncesVertically,
      );

  static bool? _getBouncesVertically(InAppWebViewSettings root) =>
      root.bouncesVertically;

  static InAppWebViewSettings _setBouncesVertically(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(bouncesVertically: value);

  ZorphyLens<InAppWebViewSettings, bool?> get scrollsToTop =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.scrollsToTopPointer,
        get: _getScrollsToTop,
        set: _setScrollsToTop,
      );

  static bool? _getScrollsToTop(InAppWebViewSettings root) => root.scrollsToTop;

  static InAppWebViewSettings _setScrollsToTop(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(scrollsToTop: value);

  ZorphyLens<InAppWebViewSettings, bool?> get isPagingEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.isPagingEnabledPointer,
        get: _getIsPagingEnabled,
        set: _setIsPagingEnabled,
      );

  static bool? _getIsPagingEnabled(InAppWebViewSettings root) =>
      root.isPagingEnabled;

  static InAppWebViewSettings _setIsPagingEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isPagingEnabled: value);

  ZorphyLens<InAppWebViewSettings, double?> get maximumZoomScale =>
      const ZorphyLens<InAppWebViewSettings, double?>(
        path: InAppWebViewSettings.maximumZoomScalePointer,
        get: _getMaximumZoomScale,
        set: _setMaximumZoomScale,
      );

  static double? _getMaximumZoomScale(InAppWebViewSettings root) =>
      root.maximumZoomScale;

  static InAppWebViewSettings _setMaximumZoomScale(
    InAppWebViewSettings root,
    double? value,
  ) => root.copyWith(maximumZoomScale: value);

  ZorphyLens<InAppWebViewSettings, double?> get minimumZoomScale =>
      const ZorphyLens<InAppWebViewSettings, double?>(
        path: InAppWebViewSettings.minimumZoomScalePointer,
        get: _getMinimumZoomScale,
        set: _setMinimumZoomScale,
      );

  static double? _getMinimumZoomScale(InAppWebViewSettings root) =>
      root.minimumZoomScale;

  static InAppWebViewSettings _setMinimumZoomScale(
    InAppWebViewSettings root,
    double? value,
  ) => root.copyWith(minimumZoomScale: value);

  ZorphyLens<InAppWebViewSettings, ScrollViewContentInsetAdjustmentBehavior?>
  get contentInsetAdjustmentBehavior =>
      const ZorphyLens<
        InAppWebViewSettings,
        ScrollViewContentInsetAdjustmentBehavior?
      >(
        path: InAppWebViewSettings.contentInsetAdjustmentBehaviorPointer,
        get: _getContentInsetAdjustmentBehavior,
        set: _setContentInsetAdjustmentBehavior,
      );

  static ScrollViewContentInsetAdjustmentBehavior?
  _getContentInsetAdjustmentBehavior(InAppWebViewSettings root) =>
      root.contentInsetAdjustmentBehavior;

  static InAppWebViewSettings _setContentInsetAdjustmentBehavior(
    InAppWebViewSettings root,
    ScrollViewContentInsetAdjustmentBehavior? value,
  ) => root.copyWith(contentInsetAdjustmentBehavior: value);

  ZorphyLens<InAppWebViewSettings, bool?> get isDirectionalLockEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.isDirectionalLockEnabledPointer,
        get: _getIsDirectionalLockEnabled,
        set: _setIsDirectionalLockEnabled,
      );

  static bool? _getIsDirectionalLockEnabled(InAppWebViewSettings root) =>
      root.isDirectionalLockEnabled;

  static InAppWebViewSettings _setIsDirectionalLockEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isDirectionalLockEnabled: value);

  ZorphyLens<InAppWebViewSettings, String?> get mediaType =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.mediaTypePointer,
        get: _getMediaType,
        set: _setMediaType,
      );

  static String? _getMediaType(InAppWebViewSettings root) => root.mediaType;

  static InAppWebViewSettings _setMediaType(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(mediaType: value);

  ZorphyLens<InAppWebViewSettings, double?> get pageZoom =>
      const ZorphyLens<InAppWebViewSettings, double?>(
        path: InAppWebViewSettings.pageZoomPointer,
        get: _getPageZoom,
        set: _setPageZoom,
      );

  static double? _getPageZoom(InAppWebViewSettings root) => root.pageZoom;

  static InAppWebViewSettings _setPageZoom(
    InAppWebViewSettings root,
    double? value,
  ) => root.copyWith(pageZoom: value);

  ZorphyLens<InAppWebViewSettings, bool?>
  get limitsNavigationsToAppBoundDomains =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.limitsNavigationsToAppBoundDomainsPointer,
        get: _getLimitsNavigationsToAppBoundDomains,
        set: _setLimitsNavigationsToAppBoundDomains,
      );

  static bool? _getLimitsNavigationsToAppBoundDomains(
    InAppWebViewSettings root,
  ) => root.limitsNavigationsToAppBoundDomains;

  static InAppWebViewSettings _setLimitsNavigationsToAppBoundDomains(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(limitsNavigationsToAppBoundDomains: value);

  ZorphyLens<InAppWebViewSettings, bool?> get useOnNavigationResponse =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.useOnNavigationResponsePointer,
        get: _getUseOnNavigationResponse,
        set: _setUseOnNavigationResponse,
      );

  static bool? _getUseOnNavigationResponse(InAppWebViewSettings root) =>
      root.useOnNavigationResponse;

  static InAppWebViewSettings _setUseOnNavigationResponse(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnNavigationResponse: value);

  ZorphyLens<InAppWebViewSettings, bool?> get applePayAPIEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.applePayAPIEnabledPointer,
        get: _getApplePayAPIEnabled,
        set: _setApplePayAPIEnabled,
      );

  static bool? _getApplePayAPIEnabled(InAppWebViewSettings root) =>
      root.applePayAPIEnabled;

  static InAppWebViewSettings _setApplePayAPIEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(applePayAPIEnabled: value);

  ZorphyLens<InAppWebViewSettings, Object?> get allowingReadAccessToWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.allowingReadAccessToWirePointer,
        get: _getAllowingReadAccessToWire,
        set: _setAllowingReadAccessToWire,
      );

  static Object? _getAllowingReadAccessToWire(InAppWebViewSettings root) =>
      root.allowingReadAccessToWire;

  static InAppWebViewSettings _setAllowingReadAccessToWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(allowingReadAccessToWire: value);

  ZorphyLens<InAppWebViewSettings, bool?>
  get disableLongPressContextMenuOnLinks =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.disableLongPressContextMenuOnLinksPointer,
        get: _getDisableLongPressContextMenuOnLinks,
        set: _setDisableLongPressContextMenuOnLinks,
      );

  static bool? _getDisableLongPressContextMenuOnLinks(
    InAppWebViewSettings root,
  ) => root.disableLongPressContextMenuOnLinks;

  static InAppWebViewSettings _setDisableLongPressContextMenuOnLinks(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disableLongPressContextMenuOnLinks: value);

  ZorphyLens<InAppWebViewSettings, bool?> get disableInputAccessoryView =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.disableInputAccessoryViewPointer,
        get: _getDisableInputAccessoryView,
        set: _setDisableInputAccessoryView,
      );

  static bool? _getDisableInputAccessoryView(InAppWebViewSettings root) =>
      root.disableInputAccessoryView;

  static InAppWebViewSettings _setDisableInputAccessoryView(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disableInputAccessoryView: value);

  ZorphyLens<InAppWebViewSettings, Object?> get underPageBackgroundColorWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.underPageBackgroundColorWirePointer,
        get: _getUnderPageBackgroundColorWire,
        set: _setUnderPageBackgroundColorWire,
      );

  static Object? _getUnderPageBackgroundColorWire(InAppWebViewSettings root) =>
      root.underPageBackgroundColorWire;

  static InAppWebViewSettings _setUnderPageBackgroundColorWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(underPageBackgroundColorWire: value);

  ZorphyLens<InAppWebViewSettings, bool?> get isTextInteractionEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.isTextInteractionEnabledPointer,
        get: _getIsTextInteractionEnabled,
        set: _setIsTextInteractionEnabled,
      );

  static bool? _getIsTextInteractionEnabled(InAppWebViewSettings root) =>
      root.isTextInteractionEnabled;

  static InAppWebViewSettings _setIsTextInteractionEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isTextInteractionEnabled: value);

  ZorphyLens<InAppWebViewSettings, bool?> get isSiteSpecificQuirksModeEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.isSiteSpecificQuirksModeEnabledPointer,
        get: _getIsSiteSpecificQuirksModeEnabled,
        set: _setIsSiteSpecificQuirksModeEnabled,
      );

  static bool? _getIsSiteSpecificQuirksModeEnabled(InAppWebViewSettings root) =>
      root.isSiteSpecificQuirksModeEnabled;

  static InAppWebViewSettings _setIsSiteSpecificQuirksModeEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isSiteSpecificQuirksModeEnabled: value);

  ZorphyLens<InAppWebViewSettings, bool?> get upgradeKnownHostsToHTTPS =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.upgradeKnownHostsToHTTPSPointer,
        get: _getUpgradeKnownHostsToHTTPS,
        set: _setUpgradeKnownHostsToHTTPS,
      );

  static bool? _getUpgradeKnownHostsToHTTPS(InAppWebViewSettings root) =>
      root.upgradeKnownHostsToHTTPS;

  static InAppWebViewSettings _setUpgradeKnownHostsToHTTPS(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(upgradeKnownHostsToHTTPS: value);

  ZorphyLens<InAppWebViewSettings, bool?> get isElementFullscreenEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.isElementFullscreenEnabledPointer,
        get: _getIsElementFullscreenEnabled,
        set: _setIsElementFullscreenEnabled,
      );

  static bool? _getIsElementFullscreenEnabled(InAppWebViewSettings root) =>
      root.isElementFullscreenEnabled;

  static InAppWebViewSettings _setIsElementFullscreenEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isElementFullscreenEnabled: value);

  ZorphyLens<InAppWebViewSettings, bool?> get isFindInteractionEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.isFindInteractionEnabledPointer,
        get: _getIsFindInteractionEnabled,
        set: _setIsFindInteractionEnabled,
      );

  static bool? _getIsFindInteractionEnabled(InAppWebViewSettings root) =>
      root.isFindInteractionEnabled;

  static InAppWebViewSettings _setIsFindInteractionEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isFindInteractionEnabled: value);

  ZorphyLens<InAppWebViewSettings, Object?> get minimumViewportInsetWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.minimumViewportInsetWirePointer,
        get: _getMinimumViewportInsetWire,
        set: _setMinimumViewportInsetWire,
      );

  static Object? _getMinimumViewportInsetWire(InAppWebViewSettings root) =>
      root.minimumViewportInsetWire;

  static InAppWebViewSettings _setMinimumViewportInsetWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(minimumViewportInsetWire: value);

  ZorphyLens<InAppWebViewSettings, Object?> get maximumViewportInsetWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.maximumViewportInsetWirePointer,
        get: _getMaximumViewportInsetWire,
        set: _setMaximumViewportInsetWire,
      );

  static Object? _getMaximumViewportInsetWire(InAppWebViewSettings root) =>
      root.maximumViewportInsetWire;

  static InAppWebViewSettings _setMaximumViewportInsetWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(maximumViewportInsetWire: value);

  ZorphyLens<InAppWebViewSettings, bool?> get isInspectable =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.isInspectablePointer,
        get: _getIsInspectable,
        set: _setIsInspectable,
      );

  static bool? _getIsInspectable(InAppWebViewSettings root) =>
      root.isInspectable;

  static InAppWebViewSettings _setIsInspectable(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isInspectable: value);

  ZorphyLens<InAppWebViewSettings, bool?> get shouldPrintBackgrounds =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.shouldPrintBackgroundsPointer,
        get: _getShouldPrintBackgrounds,
        set: _setShouldPrintBackgrounds,
      );

  static bool? _getShouldPrintBackgrounds(InAppWebViewSettings root) =>
      root.shouldPrintBackgrounds;

  static InAppWebViewSettings _setShouldPrintBackgrounds(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(shouldPrintBackgrounds: value);

  ZorphyLens<InAppWebViewSettings, bool?> get allowBackgroundAudioPlaying =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.allowBackgroundAudioPlayingPointer,
        get: _getAllowBackgroundAudioPlaying,
        set: _setAllowBackgroundAudioPlaying,
      );

  static bool? _getAllowBackgroundAudioPlaying(InAppWebViewSettings root) =>
      root.allowBackgroundAudioPlaying;

  static InAppWebViewSettings _setAllowBackgroundAudioPlaying(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowBackgroundAudioPlaying: value);

  ZorphyLens<InAppWebViewSettings, WebViewAssetLoader?>
  get webViewAssetLoader =>
      const ZorphyLens<InAppWebViewSettings, WebViewAssetLoader?>(
        path: InAppWebViewSettings.webViewAssetLoaderPointer,
        get: _getWebViewAssetLoader,
        set: _setWebViewAssetLoader,
      );

  static WebViewAssetLoader? _getWebViewAssetLoader(
    InAppWebViewSettings root,
  ) => root.webViewAssetLoader;

  static InAppWebViewSettings _setWebViewAssetLoader(
    InAppWebViewSettings root,
    WebViewAssetLoader? value,
  ) => root.copyWith(webViewAssetLoader: value);

  ZorphyLens<InAppWebViewSettings, String?> get iframeAllow =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.iframeAllowPointer,
        get: _getIframeAllow,
        set: _setIframeAllow,
      );

  static String? _getIframeAllow(InAppWebViewSettings root) => root.iframeAllow;

  static InAppWebViewSettings _setIframeAllow(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(iframeAllow: value);

  ZorphyLens<InAppWebViewSettings, bool?> get iframeAllowFullscreen =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.iframeAllowFullscreenPointer,
        get: _getIframeAllowFullscreen,
        set: _setIframeAllowFullscreen,
      );

  static bool? _getIframeAllowFullscreen(InAppWebViewSettings root) =>
      root.iframeAllowFullscreen;

  static InAppWebViewSettings _setIframeAllowFullscreen(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(iframeAllowFullscreen: value);

  ZorphyLens<InAppWebViewSettings, Object?> get iframeSandboxWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.iframeSandboxWirePointer,
        get: _getIframeSandboxWire,
        set: _setIframeSandboxWire,
      );

  static Object? _getIframeSandboxWire(InAppWebViewSettings root) =>
      root.iframeSandboxWire;

  static InAppWebViewSettings _setIframeSandboxWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(iframeSandboxWire: value);

  ZorphyLens<InAppWebViewSettings, ReferrerPolicy?> get iframeReferrerPolicy =>
      const ZorphyLens<InAppWebViewSettings, ReferrerPolicy?>(
        path: InAppWebViewSettings.iframeReferrerPolicyPointer,
        get: _getIframeReferrerPolicy,
        set: _setIframeReferrerPolicy,
      );

  static ReferrerPolicy? _getIframeReferrerPolicy(InAppWebViewSettings root) =>
      root.iframeReferrerPolicy;

  static InAppWebViewSettings _setIframeReferrerPolicy(
    InAppWebViewSettings root,
    ReferrerPolicy? value,
  ) => root.copyWith(iframeReferrerPolicy: value);

  ZorphyLens<InAppWebViewSettings, String?> get iframeName =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.iframeNamePointer,
        get: _getIframeName,
        set: _setIframeName,
      );

  static String? _getIframeName(InAppWebViewSettings root) => root.iframeName;

  static InAppWebViewSettings _setIframeName(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(iframeName: value);

  ZorphyLens<InAppWebViewSettings, String?> get iframeCsp =>
      const ZorphyLens<InAppWebViewSettings, String?>(
        path: InAppWebViewSettings.iframeCspPointer,
        get: _getIframeCsp,
        set: _setIframeCsp,
      );

  static String? _getIframeCsp(InAppWebViewSettings root) => root.iframeCsp;

  static InAppWebViewSettings _setIframeCsp(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(iframeCsp: value);

  ZorphyLens<InAppWebViewSettings, bool?> get dismissDialogues =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.dismissDialoguesPointer,
        get: _getDismissDialogues,
        set: _setDismissDialogues,
      );

  static bool? _getDismissDialogues(InAppWebViewSettings root) =>
      root.dismissDialogues;

  static InAppWebViewSettings _setDismissDialogues(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(dismissDialogues: value);

  ZorphyLens<InAppWebViewSettings, bool?> get consoleLogEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.consoleLogEnabledPointer,
        get: _getConsoleLogEnabled,
        set: _setConsoleLogEnabled,
      );

  static bool? _getConsoleLogEnabled(InAppWebViewSettings root) =>
      root.consoleLogEnabled;

  static InAppWebViewSettings _setConsoleLogEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(consoleLogEnabled: value);

  ZorphyLens<InAppWebViewSettings, bool?> get passkeyBridgeEnabled =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.passkeyBridgeEnabledPointer,
        get: _getPasskeyBridgeEnabled,
        set: _setPasskeyBridgeEnabled,
      );

  static bool? _getPasskeyBridgeEnabled(InAppWebViewSettings root) =>
      root.passkeyBridgeEnabled;

  static InAppWebViewSettings _setPasskeyBridgeEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(passkeyBridgeEnabled: value);

  ZorphyLens<InAppWebViewSettings, Object?>
  get insetsForWebContentToIgnoreWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.insetsForWebContentToIgnoreWirePointer,
        get: _getInsetsForWebContentToIgnoreWire,
        set: _setInsetsForWebContentToIgnoreWire,
      );

  static Object? _getInsetsForWebContentToIgnoreWire(
    InAppWebViewSettings root,
  ) => root.insetsForWebContentToIgnoreWire;

  static InAppWebViewSettings _setInsetsForWebContentToIgnoreWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(insetsForWebContentToIgnoreWire: value);

  ZorphyLens<InAppWebViewSettings, bool?> get useNetworkCapture =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.useNetworkCapturePointer,
        get: _getUseNetworkCapture,
        set: _setUseNetworkCapture,
      );

  static bool? _getUseNetworkCapture(InAppWebViewSettings root) =>
      root.useNetworkCapture;

  static InAppWebViewSettings _setUseNetworkCapture(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useNetworkCapture: value);

  ZorphyLens<InAppWebViewSettings, int?> get networkCaptureMaxBodySize =>
      const ZorphyLens<InAppWebViewSettings, int?>(
        path: InAppWebViewSettings.networkCaptureMaxBodySizePointer,
        get: _getNetworkCaptureMaxBodySize,
        set: _setNetworkCaptureMaxBodySize,
      );

  static int? _getNetworkCaptureMaxBodySize(InAppWebViewSettings root) =>
      root.networkCaptureMaxBodySize;

  static InAppWebViewSettings _setNetworkCaptureMaxBodySize(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(networkCaptureMaxBodySize: value);

  ZorphyLens<InAppWebViewSettings, bool?> get networkCaptureBodies =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.networkCaptureBodiesPointer,
        get: _getNetworkCaptureBodies,
        set: _setNetworkCaptureBodies,
      );

  static bool? _getNetworkCaptureBodies(InAppWebViewSettings root) =>
      root.networkCaptureBodies;

  static InAppWebViewSettings _setNetworkCaptureBodies(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(networkCaptureBodies: value);

  ZorphyLens<InAppWebViewSettings, bool?> get networkCaptureBinaryBodies =>
      const ZorphyLens<InAppWebViewSettings, bool?>(
        path: InAppWebViewSettings.networkCaptureBinaryBodiesPointer,
        get: _getNetworkCaptureBinaryBodies,
        set: _setNetworkCaptureBinaryBodies,
      );

  static bool? _getNetworkCaptureBinaryBodies(InAppWebViewSettings root) =>
      root.networkCaptureBinaryBodies;

  static InAppWebViewSettings _setNetworkCaptureBinaryBodies(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(networkCaptureBinaryBodies: value);

  ZorphyLens<InAppWebViewSettings, List<String>?>
  get networkCaptureUrlPatterns =>
      const ZorphyLens<InAppWebViewSettings, List<String>?>(
        path: InAppWebViewSettings.networkCaptureUrlPatternsPointer,
        get: _getNetworkCaptureUrlPatterns,
        set: _setNetworkCaptureUrlPatterns,
      );

  static List<String>? _getNetworkCaptureUrlPatterns(
    InAppWebViewSettings root,
  ) => root.networkCaptureUrlPatterns;

  static InAppWebViewSettings _setNetworkCaptureUrlPatterns(
    InAppWebViewSettings root,
    List<String>? value,
  ) => root.copyWith(networkCaptureUrlPatterns: value);

  ZorphyLens<InAppWebViewSettings, Object?>
  get networkCaptureUrlPatternTypeWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.networkCaptureUrlPatternTypeWirePointer,
        get: _getNetworkCaptureUrlPatternTypeWire,
        set: _setNetworkCaptureUrlPatternTypeWire,
      );

  static Object? _getNetworkCaptureUrlPatternTypeWire(
    InAppWebViewSettings root,
  ) => root.networkCaptureUrlPatternTypeWire;

  static InAppWebViewSettings _setNetworkCaptureUrlPatternTypeWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(networkCaptureUrlPatternTypeWire: value);

  ZorphyLens<InAppWebViewSettings, Object?>
  get networkCaptureResourceTypesWire =>
      const ZorphyLens<InAppWebViewSettings, Object?>(
        path: InAppWebViewSettings.networkCaptureResourceTypesWirePointer,
        get: _getNetworkCaptureResourceTypesWire,
        set: _setNetworkCaptureResourceTypesWire,
      );

  static Object? _getNetworkCaptureResourceTypesWire(
    InAppWebViewSettings root,
  ) => root.networkCaptureResourceTypesWire;

  static InAppWebViewSettings _setNetworkCaptureResourceTypesWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(networkCaptureResourceTypesWire: value);

  ZorphyLens<InAppWebViewSettings, List<String>?> get networkCaptureMimeTypes =>
      const ZorphyLens<InAppWebViewSettings, List<String>?>(
        path: InAppWebViewSettings.networkCaptureMimeTypesPointer,
        get: _getNetworkCaptureMimeTypes,
        set: _setNetworkCaptureMimeTypes,
      );

  static List<String>? _getNetworkCaptureMimeTypes(InAppWebViewSettings root) =>
      root.networkCaptureMimeTypes;

  static InAppWebViewSettings _setNetworkCaptureMimeTypes(
    InAppWebViewSettings root,
    List<String>? value,
  ) => root.copyWith(networkCaptureMimeTypes: value);

  ZorphyLens<InAppWebViewSettings, NetworkCaptureController?>
  get networkCapture =>
      const ZorphyLens<InAppWebViewSettings, NetworkCaptureController?>(
        path: InAppWebViewSettings.networkCapturePointer,
        get: _getNetworkCapture,
        set: _setNetworkCapture,
      );

  static NetworkCaptureController? _getNetworkCapture(
    InAppWebViewSettings root,
  ) => root.networkCapture;

  static InAppWebViewSettings _setNetworkCapture(
    InAppWebViewSettings root,
    NetworkCaptureController? value,
  ) => root.copyWith(networkCapture: value);
}

/// Typed field descriptors over [InAppWebViewSettings] — one
/// `ZorphyField` per payload field, inherited fields
/// included (issue #247).
///
/// Query with the predicate methods, sort with `asc` /
/// `desc`, resolve wire pointers through
/// `InAppWebViewSettingsFields.all`.
abstract final class InAppWebViewSettingsFields {
  static const ZorphyField<InAppWebViewSettings, bool?>
  useShouldOverrideUrlLoading = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'useShouldOverrideUrlLoading',
    jsonKey: 'useShouldOverrideUrlLoading',
    pointer: InAppWebViewSettings.useShouldOverrideUrlLoadingPointer,
    get: _getUseShouldOverrideUrlLoading,
    set: _setUseShouldOverrideUrlLoading,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> useOnLoadResource =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'useOnLoadResource',
        jsonKey: 'useOnLoadResource',
        pointer: InAppWebViewSettings.useOnLoadResourcePointer,
        get: _getUseOnLoadResource,
        set: _setUseOnLoadResource,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> useOnDownloadStart =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'useOnDownloadStart',
        jsonKey: 'useOnDownloadStart',
        pointer: InAppWebViewSettings.useOnDownloadStartPointer,
        get: _getUseOnDownloadStart,
        set: _setUseOnDownloadStart,
      );

  static const ZorphyField<InAppWebViewSettings, String?> userAgent =
      ZorphyField<InAppWebViewSettings, String?>(
        name: 'userAgent',
        jsonKey: 'userAgent',
        pointer: InAppWebViewSettings.userAgentPointer,
        get: _getUserAgent,
        set: _setUserAgent,
      );

  static const ZorphyField<InAppWebViewSettings, String?>
  applicationNameForUserAgent = ZorphyField<InAppWebViewSettings, String?>(
    name: 'applicationNameForUserAgent',
    jsonKey: 'applicationNameForUserAgent',
    pointer: InAppWebViewSettings.applicationNameForUserAgentPointer,
    get: _getApplicationNameForUserAgent,
    set: _setApplicationNameForUserAgent,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> javaScriptEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'javaScriptEnabled',
        jsonKey: 'javaScriptEnabled',
        pointer: InAppWebViewSettings.javaScriptEnabledPointer,
        get: _getJavaScriptEnabled,
        set: _setJavaScriptEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  javaScriptCanOpenWindowsAutomatically =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'javaScriptCanOpenWindowsAutomatically',
        jsonKey: 'javaScriptCanOpenWindowsAutomatically',
        pointer:
            InAppWebViewSettings.javaScriptCanOpenWindowsAutomaticallyPointer,
        get: _getJavaScriptCanOpenWindowsAutomatically,
        set: _setJavaScriptCanOpenWindowsAutomatically,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  mediaPlaybackRequiresUserGesture = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'mediaPlaybackRequiresUserGesture',
    jsonKey: 'mediaPlaybackRequiresUserGesture',
    pointer: InAppWebViewSettings.mediaPlaybackRequiresUserGesturePointer,
    get: _getMediaPlaybackRequiresUserGesture,
    set: _setMediaPlaybackRequiresUserGesture,
  );

  static const ZorphyField<InAppWebViewSettings, int?> minimumFontSize =
      ZorphyField<InAppWebViewSettings, int?>(
        name: 'minimumFontSize',
        jsonKey: 'minimumFontSize',
        pointer: InAppWebViewSettings.minimumFontSizePointer,
        get: _getMinimumFontSize,
        set: _setMinimumFontSize,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  verticalScrollBarEnabled = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'verticalScrollBarEnabled',
    jsonKey: 'verticalScrollBarEnabled',
    pointer: InAppWebViewSettings.verticalScrollBarEnabledPointer,
    get: _getVerticalScrollBarEnabled,
    set: _setVerticalScrollBarEnabled,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  horizontalScrollBarEnabled = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'horizontalScrollBarEnabled',
    jsonKey: 'horizontalScrollBarEnabled',
    pointer: InAppWebViewSettings.horizontalScrollBarEnabledPointer,
    get: _getHorizontalScrollBarEnabled,
    set: _setHorizontalScrollBarEnabled,
  );

  static const ZorphyField<InAppWebViewSettings, List<String>?>
  resourceCustomSchemes = ZorphyField<InAppWebViewSettings, List<String>?>(
    name: 'resourceCustomSchemes',
    jsonKey: 'resourceCustomSchemes',
    pointer: InAppWebViewSettings.resourceCustomSchemesPointer,
    get: _getResourceCustomSchemes,
    set: _setResourceCustomSchemes,
  );

  static const ZorphyField<InAppWebViewSettings, List<ContentBlocker>?>
  contentBlockers = ZorphyField<InAppWebViewSettings, List<ContentBlocker>?>(
    name: 'contentBlockers',
    jsonKey: 'contentBlockers',
    pointer: InAppWebViewSettings.contentBlockersPointer,
    get: _getContentBlockers,
    set: _setContentBlockers,
  );

  static const ZorphyField<InAppWebViewSettings, Object?>
  preferredContentModeWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'preferredContentModeWire',
    jsonKey: 'preferredContentMode',
    pointer: InAppWebViewSettings.preferredContentModeWirePointer,
    wireName: 'preferredContentMode',
    get: _getPreferredContentModeWire,
    set: _setPreferredContentModeWire,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  useShouldInterceptAjaxRequest = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'useShouldInterceptAjaxRequest',
    jsonKey: 'useShouldInterceptAjaxRequest',
    pointer: InAppWebViewSettings.useShouldInterceptAjaxRequestPointer,
    get: _getUseShouldInterceptAjaxRequest,
    set: _setUseShouldInterceptAjaxRequest,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  interceptOnlyAsyncAjaxRequests = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'interceptOnlyAsyncAjaxRequests',
    jsonKey: 'interceptOnlyAsyncAjaxRequests',
    pointer: InAppWebViewSettings.interceptOnlyAsyncAjaxRequestsPointer,
    get: _getInterceptOnlyAsyncAjaxRequests,
    set: _setInterceptOnlyAsyncAjaxRequests,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  useShouldInterceptFetchRequest = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'useShouldInterceptFetchRequest',
    jsonKey: 'useShouldInterceptFetchRequest',
    pointer: InAppWebViewSettings.useShouldInterceptFetchRequestPointer,
    get: _getUseShouldInterceptFetchRequest,
    set: _setUseShouldInterceptFetchRequest,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> incognito =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'incognito',
        jsonKey: 'incognito',
        pointer: InAppWebViewSettings.incognitoPointer,
        get: _getIncognito,
        set: _setIncognito,
      );

  static const ZorphyField<InAppWebViewSettings, String?>
  persistentStoreIdentifier = ZorphyField<InAppWebViewSettings, String?>(
    name: 'persistentStoreIdentifier',
    jsonKey: 'persistentStoreIdentifier',
    pointer: InAppWebViewSettings.persistentStoreIdentifierPointer,
    get: _getPersistentStoreIdentifier,
    set: _setPersistentStoreIdentifier,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> cacheEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'cacheEnabled',
        jsonKey: 'cacheEnabled',
        pointer: InAppWebViewSettings.cacheEnabledPointer,
        get: _getCacheEnabled,
        set: _setCacheEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> transparentBackground =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'transparentBackground',
        jsonKey: 'transparentBackground',
        pointer: InAppWebViewSettings.transparentBackgroundPointer,
        get: _getTransparentBackground,
        set: _setTransparentBackground,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> disableVerticalScroll =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'disableVerticalScroll',
        jsonKey: 'disableVerticalScroll',
        pointer: InAppWebViewSettings.disableVerticalScrollPointer,
        get: _getDisableVerticalScroll,
        set: _setDisableVerticalScroll,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  disableHorizontalScroll = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'disableHorizontalScroll',
    jsonKey: 'disableHorizontalScroll',
    pointer: InAppWebViewSettings.disableHorizontalScrollPointer,
    get: _getDisableHorizontalScroll,
    set: _setDisableHorizontalScroll,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> disableContextMenu =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'disableContextMenu',
        jsonKey: 'disableContextMenu',
        pointer: InAppWebViewSettings.disableContextMenuPointer,
        get: _getDisableContextMenu,
        set: _setDisableContextMenu,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  stylusHandwritingEnabled = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'stylusHandwritingEnabled',
    jsonKey: 'stylusHandwritingEnabled',
    pointer: InAppWebViewSettings.stylusHandwritingEnabledPointer,
    get: _getStylusHandwritingEnabled,
    set: _setStylusHandwritingEnabled,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> supportZoom =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'supportZoom',
        jsonKey: 'supportZoom',
        pointer: InAppWebViewSettings.supportZoomPointer,
        get: _getSupportZoom,
        set: _setSupportZoom,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  allowFileAccessFromFileURLs = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'allowFileAccessFromFileURLs',
    jsonKey: 'allowFileAccessFromFileURLs',
    pointer: InAppWebViewSettings.allowFileAccessFromFileURLsPointer,
    get: _getAllowFileAccessFromFileURLs,
    set: _setAllowFileAccessFromFileURLs,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  allowUniversalAccessFromFileURLs = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'allowUniversalAccessFromFileURLs',
    jsonKey: 'allowUniversalAccessFromFileURLs',
    pointer: InAppWebViewSettings.allowUniversalAccessFromFileURLsPointer,
    get: _getAllowUniversalAccessFromFileURLs,
    set: _setAllowUniversalAccessFromFileURLs,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> builtInZoomControls =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'builtInZoomControls',
        jsonKey: 'builtInZoomControls',
        pointer: InAppWebViewSettings.builtInZoomControlsPointer,
        get: _getBuiltInZoomControls,
        set: _setBuiltInZoomControls,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> displayZoomControls =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'displayZoomControls',
        jsonKey: 'displayZoomControls',
        pointer: InAppWebViewSettings.displayZoomControlsPointer,
        get: _getDisplayZoomControls,
        set: _setDisplayZoomControls,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> databaseEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'databaseEnabled',
        jsonKey: 'databaseEnabled',
        pointer: InAppWebViewSettings.databaseEnabledPointer,
        get: _getDatabaseEnabled,
        set: _setDatabaseEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> domStorageEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'domStorageEnabled',
        jsonKey: 'domStorageEnabled',
        pointer: InAppWebViewSettings.domStorageEnabledPointer,
        get: _getDomStorageEnabled,
        set: _setDomStorageEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> useWideViewPort =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'useWideViewPort',
        jsonKey: 'useWideViewPort',
        pointer: InAppWebViewSettings.useWideViewPortPointer,
        get: _getUseWideViewPort,
        set: _setUseWideViewPort,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> safeBrowsingEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'safeBrowsingEnabled',
        jsonKey: 'safeBrowsingEnabled',
        pointer: InAppWebViewSettings.safeBrowsingEnabledPointer,
        get: _getSafeBrowsingEnabled,
        set: _setSafeBrowsingEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, Object?> mixedContentModeWire =
      ZorphyField<InAppWebViewSettings, Object?>(
        name: 'mixedContentModeWire',
        jsonKey: 'mixedContentMode',
        pointer: InAppWebViewSettings.mixedContentModeWirePointer,
        wireName: 'mixedContentMode',
        get: _getMixedContentModeWire,
        set: _setMixedContentModeWire,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> allowContentAccess =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'allowContentAccess',
        jsonKey: 'allowContentAccess',
        pointer: InAppWebViewSettings.allowContentAccessPointer,
        get: _getAllowContentAccess,
        set: _setAllowContentAccess,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> allowFileAccess =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'allowFileAccess',
        jsonKey: 'allowFileAccess',
        pointer: InAppWebViewSettings.allowFileAccessPointer,
        get: _getAllowFileAccess,
        set: _setAllowFileAccess,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> blockNetworkImage =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'blockNetworkImage',
        jsonKey: 'blockNetworkImage',
        pointer: InAppWebViewSettings.blockNetworkImagePointer,
        get: _getBlockNetworkImage,
        set: _setBlockNetworkImage,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> blockNetworkLoads =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'blockNetworkLoads',
        jsonKey: 'blockNetworkLoads',
        pointer: InAppWebViewSettings.blockNetworkLoadsPointer,
        get: _getBlockNetworkLoads,
        set: _setBlockNetworkLoads,
      );

  static const ZorphyField<InAppWebViewSettings, Object?> cacheModeWire =
      ZorphyField<InAppWebViewSettings, Object?>(
        name: 'cacheModeWire',
        jsonKey: 'cacheMode',
        pointer: InAppWebViewSettings.cacheModeWirePointer,
        wireName: 'cacheMode',
        get: _getCacheModeWire,
        set: _setCacheModeWire,
      );

  static const ZorphyField<InAppWebViewSettings, String?> cursiveFontFamily =
      ZorphyField<InAppWebViewSettings, String?>(
        name: 'cursiveFontFamily',
        jsonKey: 'cursiveFontFamily',
        pointer: InAppWebViewSettings.cursiveFontFamilyPointer,
        get: _getCursiveFontFamily,
        set: _setCursiveFontFamily,
      );

  static const ZorphyField<InAppWebViewSettings, int?> defaultFixedFontSize =
      ZorphyField<InAppWebViewSettings, int?>(
        name: 'defaultFixedFontSize',
        jsonKey: 'defaultFixedFontSize',
        pointer: InAppWebViewSettings.defaultFixedFontSizePointer,
        get: _getDefaultFixedFontSize,
        set: _setDefaultFixedFontSize,
      );

  static const ZorphyField<InAppWebViewSettings, int?> defaultFontSize =
      ZorphyField<InAppWebViewSettings, int?>(
        name: 'defaultFontSize',
        jsonKey: 'defaultFontSize',
        pointer: InAppWebViewSettings.defaultFontSizePointer,
        get: _getDefaultFontSize,
        set: _setDefaultFontSize,
      );

  static const ZorphyField<InAppWebViewSettings, String?>
  defaultTextEncodingName = ZorphyField<InAppWebViewSettings, String?>(
    name: 'defaultTextEncodingName',
    jsonKey: 'defaultTextEncodingName',
    pointer: InAppWebViewSettings.defaultTextEncodingNamePointer,
    get: _getDefaultTextEncodingName,
    set: _setDefaultTextEncodingName,
  );

  static const ZorphyField<InAppWebViewSettings, Object?>
  disabledActionModeMenuItemsWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'disabledActionModeMenuItemsWire',
    jsonKey: 'disabledActionModeMenuItems',
    pointer: InAppWebViewSettings.disabledActionModeMenuItemsWirePointer,
    wireName: 'disabledActionModeMenuItems',
    get: _getDisabledActionModeMenuItemsWire,
    set: _setDisabledActionModeMenuItemsWire,
  );

  static const ZorphyField<InAppWebViewSettings, String?> fantasyFontFamily =
      ZorphyField<InAppWebViewSettings, String?>(
        name: 'fantasyFontFamily',
        jsonKey: 'fantasyFontFamily',
        pointer: InAppWebViewSettings.fantasyFontFamilyPointer,
        get: _getFantasyFontFamily,
        set: _setFantasyFontFamily,
      );

  static const ZorphyField<InAppWebViewSettings, String?> fixedFontFamily =
      ZorphyField<InAppWebViewSettings, String?>(
        name: 'fixedFontFamily',
        jsonKey: 'fixedFontFamily',
        pointer: InAppWebViewSettings.fixedFontFamilyPointer,
        get: _getFixedFontFamily,
        set: _setFixedFontFamily,
      );

  static const ZorphyField<InAppWebViewSettings, Object?> forceDarkWire =
      ZorphyField<InAppWebViewSettings, Object?>(
        name: 'forceDarkWire',
        jsonKey: 'forceDark',
        pointer: InAppWebViewSettings.forceDarkWirePointer,
        wireName: 'forceDark',
        get: _getForceDarkWire,
        set: _setForceDarkWire,
      );

  static const ZorphyField<InAppWebViewSettings, Object?>
  forceDarkStrategyWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'forceDarkStrategyWire',
    jsonKey: 'forceDarkStrategy',
    pointer: InAppWebViewSettings.forceDarkStrategyWirePointer,
    wireName: 'forceDarkStrategy',
    get: _getForceDarkStrategyWire,
    set: _setForceDarkStrategyWire,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> geolocationEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'geolocationEnabled',
        jsonKey: 'geolocationEnabled',
        pointer: InAppWebViewSettings.geolocationEnabledPointer,
        get: _getGeolocationEnabled,
        set: _setGeolocationEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, LayoutAlgorithm?>
  layoutAlgorithm = ZorphyField<InAppWebViewSettings, LayoutAlgorithm?>(
    name: 'layoutAlgorithm',
    jsonKey: 'layoutAlgorithm',
    pointer: InAppWebViewSettings.layoutAlgorithmPointer,
    get: _getLayoutAlgorithm,
    set: _setLayoutAlgorithm,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> loadWithOverviewMode =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'loadWithOverviewMode',
        jsonKey: 'loadWithOverviewMode',
        pointer: InAppWebViewSettings.loadWithOverviewModePointer,
        get: _getLoadWithOverviewMode,
        set: _setLoadWithOverviewMode,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  loadsImagesAutomatically = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'loadsImagesAutomatically',
    jsonKey: 'loadsImagesAutomatically',
    pointer: InAppWebViewSettings.loadsImagesAutomaticallyPointer,
    get: _getLoadsImagesAutomatically,
    set: _setLoadsImagesAutomatically,
  );

  static const ZorphyField<InAppWebViewSettings, int?> minimumLogicalFontSize =
      ZorphyField<InAppWebViewSettings, int?>(
        name: 'minimumLogicalFontSize',
        jsonKey: 'minimumLogicalFontSize',
        pointer: InAppWebViewSettings.minimumLogicalFontSizePointer,
        get: _getMinimumLogicalFontSize,
        set: _setMinimumLogicalFontSize,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> needInitialFocus =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'needInitialFocus',
        jsonKey: 'needInitialFocus',
        pointer: InAppWebViewSettings.needInitialFocusPointer,
        get: _getNeedInitialFocus,
        set: _setNeedInitialFocus,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> offscreenPreRaster =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'offscreenPreRaster',
        jsonKey: 'offscreenPreRaster',
        pointer: InAppWebViewSettings.offscreenPreRasterPointer,
        get: _getOffscreenPreRaster,
        set: _setOffscreenPreRaster,
      );

  static const ZorphyField<InAppWebViewSettings, String?> sansSerifFontFamily =
      ZorphyField<InAppWebViewSettings, String?>(
        name: 'sansSerifFontFamily',
        jsonKey: 'sansSerifFontFamily',
        pointer: InAppWebViewSettings.sansSerifFontFamilyPointer,
        get: _getSansSerifFontFamily,
        set: _setSansSerifFontFamily,
      );

  static const ZorphyField<InAppWebViewSettings, String?> serifFontFamily =
      ZorphyField<InAppWebViewSettings, String?>(
        name: 'serifFontFamily',
        jsonKey: 'serifFontFamily',
        pointer: InAppWebViewSettings.serifFontFamilyPointer,
        get: _getSerifFontFamily,
        set: _setSerifFontFamily,
      );

  static const ZorphyField<InAppWebViewSettings, String?> standardFontFamily =
      ZorphyField<InAppWebViewSettings, String?>(
        name: 'standardFontFamily',
        jsonKey: 'standardFontFamily',
        pointer: InAppWebViewSettings.standardFontFamilyPointer,
        get: _getStandardFontFamily,
        set: _setStandardFontFamily,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> saveFormData =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'saveFormData',
        jsonKey: 'saveFormData',
        pointer: InAppWebViewSettings.saveFormDataPointer,
        get: _getSaveFormData,
        set: _setSaveFormData,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  thirdPartyCookiesEnabled = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'thirdPartyCookiesEnabled',
    jsonKey: 'thirdPartyCookiesEnabled',
    pointer: InAppWebViewSettings.thirdPartyCookiesEnabledPointer,
    get: _getThirdPartyCookiesEnabled,
    set: _setThirdPartyCookiesEnabled,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> hardwareAcceleration =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'hardwareAcceleration',
        jsonKey: 'hardwareAcceleration',
        pointer: InAppWebViewSettings.hardwareAccelerationPointer,
        get: _getHardwareAcceleration,
        set: _setHardwareAcceleration,
      );

  static const ZorphyField<InAppWebViewSettings, int?> initialScale =
      ZorphyField<InAppWebViewSettings, int?>(
        name: 'initialScale',
        jsonKey: 'initialScale',
        pointer: InAppWebViewSettings.initialScalePointer,
        get: _getInitialScale,
        set: _setInitialScale,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> supportMultipleWindows =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'supportMultipleWindows',
        jsonKey: 'supportMultipleWindows',
        pointer: InAppWebViewSettings.supportMultipleWindowsPointer,
        get: _getSupportMultipleWindows,
        set: _setSupportMultipleWindows,
      );

  static const ZorphyField<InAppWebViewSettings, String?>
  regexToCancelSubFramesLoading = ZorphyField<InAppWebViewSettings, String?>(
    name: 'regexToCancelSubFramesLoading',
    jsonKey: 'regexToCancelSubFramesLoading',
    pointer: InAppWebViewSettings.regexToCancelSubFramesLoadingPointer,
    get: _getRegexToCancelSubFramesLoading,
    set: _setRegexToCancelSubFramesLoading,
  );

  static const ZorphyField<InAppWebViewSettings, String?>
  regexToCancelOverrideUrlLoading = ZorphyField<InAppWebViewSettings, String?>(
    name: 'regexToCancelOverrideUrlLoading',
    jsonKey: 'regexToCancelOverrideUrlLoading',
    pointer: InAppWebViewSettings.regexToCancelOverrideUrlLoadingPointer,
    get: _getRegexToCancelOverrideUrlLoading,
    set: _setRegexToCancelOverrideUrlLoading,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> useHybridComposition =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'useHybridComposition',
        jsonKey: 'useHybridComposition',
        pointer: InAppWebViewSettings.useHybridCompositionPointer,
        get: _getUseHybridComposition,
        set: _setUseHybridComposition,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  useShouldInterceptRequest = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'useShouldInterceptRequest',
    jsonKey: 'useShouldInterceptRequest',
    pointer: InAppWebViewSettings.useShouldInterceptRequestPointer,
    get: _getUseShouldInterceptRequest,
    set: _setUseShouldInterceptRequest,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> useOnRenderProcessGone =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'useOnRenderProcessGone',
        jsonKey: 'useOnRenderProcessGone',
        pointer: InAppWebViewSettings.useOnRenderProcessGonePointer,
        get: _getUseOnRenderProcessGone,
        set: _setUseOnRenderProcessGone,
      );

  static const ZorphyField<InAppWebViewSettings, Object?> overScrollModeWire =
      ZorphyField<InAppWebViewSettings, Object?>(
        name: 'overScrollModeWire',
        jsonKey: 'overScrollMode',
        pointer: InAppWebViewSettings.overScrollModeWirePointer,
        wireName: 'overScrollMode',
        get: _getOverScrollModeWire,
        set: _setOverScrollModeWire,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> networkAvailable =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'networkAvailable',
        jsonKey: 'networkAvailable',
        pointer: InAppWebViewSettings.networkAvailablePointer,
        get: _getNetworkAvailable,
        set: _setNetworkAvailable,
      );

  static const ZorphyField<InAppWebViewSettings, Object?> scrollBarStyleWire =
      ZorphyField<InAppWebViewSettings, Object?>(
        name: 'scrollBarStyleWire',
        jsonKey: 'scrollBarStyle',
        pointer: InAppWebViewSettings.scrollBarStyleWirePointer,
        wireName: 'scrollBarStyle',
        get: _getScrollBarStyleWire,
        set: _setScrollBarStyleWire,
      );

  static const ZorphyField<InAppWebViewSettings, Object?>
  verticalScrollbarPositionWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'verticalScrollbarPositionWire',
    jsonKey: 'verticalScrollbarPosition',
    pointer: InAppWebViewSettings.verticalScrollbarPositionWirePointer,
    wireName: 'verticalScrollbarPosition',
    get: _getVerticalScrollbarPositionWire,
    set: _setVerticalScrollbarPositionWire,
  );

  static const ZorphyField<InAppWebViewSettings, int?>
  scrollBarDefaultDelayBeforeFade = ZorphyField<InAppWebViewSettings, int?>(
    name: 'scrollBarDefaultDelayBeforeFade',
    jsonKey: 'scrollBarDefaultDelayBeforeFade',
    pointer: InAppWebViewSettings.scrollBarDefaultDelayBeforeFadePointer,
    get: _getScrollBarDefaultDelayBeforeFade,
    set: _setScrollBarDefaultDelayBeforeFade,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> scrollbarFadingEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'scrollbarFadingEnabled',
        jsonKey: 'scrollbarFadingEnabled',
        pointer: InAppWebViewSettings.scrollbarFadingEnabledPointer,
        get: _getScrollbarFadingEnabled,
        set: _setScrollbarFadingEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, int?> scrollBarFadeDuration =
      ZorphyField<InAppWebViewSettings, int?>(
        name: 'scrollBarFadeDuration',
        jsonKey: 'scrollBarFadeDuration',
        pointer: InAppWebViewSettings.scrollBarFadeDurationPointer,
        get: _getScrollBarFadeDuration,
        set: _setScrollBarFadeDuration,
      );

  static const ZorphyField<InAppWebViewSettings, RendererPriorityPolicy?>
  rendererPriorityPolicy =
      ZorphyField<InAppWebViewSettings, RendererPriorityPolicy?>(
        name: 'rendererPriorityPolicy',
        jsonKey: 'rendererPriorityPolicy',
        pointer: InAppWebViewSettings.rendererPriorityPolicyPointer,
        get: _getRendererPriorityPolicy,
        set: _setRendererPriorityPolicy,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  disableDefaultErrorPage = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'disableDefaultErrorPage',
    jsonKey: 'disableDefaultErrorPage',
    pointer: InAppWebViewSettings.disableDefaultErrorPagePointer,
    get: _getDisableDefaultErrorPage,
    set: _setDisableDefaultErrorPage,
  );

  static const ZorphyField<InAppWebViewSettings, Object?>
  verticalScrollbarThumbColorWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'verticalScrollbarThumbColorWire',
    jsonKey: 'verticalScrollbarThumbColor',
    pointer: InAppWebViewSettings.verticalScrollbarThumbColorWirePointer,
    wireName: 'verticalScrollbarThumbColor',
    get: _getVerticalScrollbarThumbColorWire,
    set: _setVerticalScrollbarThumbColorWire,
  );

  static const ZorphyField<InAppWebViewSettings, Object?>
  verticalScrollbarTrackColorWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'verticalScrollbarTrackColorWire',
    jsonKey: 'verticalScrollbarTrackColor',
    pointer: InAppWebViewSettings.verticalScrollbarTrackColorWirePointer,
    wireName: 'verticalScrollbarTrackColor',
    get: _getVerticalScrollbarTrackColorWire,
    set: _setVerticalScrollbarTrackColorWire,
  );

  static const ZorphyField<InAppWebViewSettings, Object?>
  horizontalScrollbarThumbColorWire =
      ZorphyField<InAppWebViewSettings, Object?>(
        name: 'horizontalScrollbarThumbColorWire',
        jsonKey: 'horizontalScrollbarThumbColor',
        pointer: InAppWebViewSettings.horizontalScrollbarThumbColorWirePointer,
        wireName: 'horizontalScrollbarThumbColor',
        get: _getHorizontalScrollbarThumbColorWire,
        set: _setHorizontalScrollbarThumbColorWire,
      );

  static const ZorphyField<InAppWebViewSettings, Object?>
  horizontalScrollbarTrackColorWire =
      ZorphyField<InAppWebViewSettings, Object?>(
        name: 'horizontalScrollbarTrackColorWire',
        jsonKey: 'horizontalScrollbarTrackColor',
        pointer: InAppWebViewSettings.horizontalScrollbarTrackColorWirePointer,
        wireName: 'horizontalScrollbarTrackColor',
        get: _getHorizontalScrollbarTrackColorWire,
        set: _setHorizontalScrollbarTrackColorWire,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  algorithmicDarkeningAllowed = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'algorithmicDarkeningAllowed',
    jsonKey: 'algorithmicDarkeningAllowed',
    pointer: InAppWebViewSettings.algorithmicDarkeningAllowedPointer,
    get: _getAlgorithmicDarkeningAllowed,
    set: _setAlgorithmicDarkeningAllowed,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> paymentRequestEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'paymentRequestEnabled',
        jsonKey: 'paymentRequestEnabled',
        pointer: InAppWebViewSettings.paymentRequestEnabledPointer,
        get: _getPaymentRequestEnabled,
        set: _setPaymentRequestEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, Object?>
  webAuthenticationSupportWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'webAuthenticationSupportWire',
    jsonKey: 'webAuthenticationSupport',
    pointer: InAppWebViewSettings.webAuthenticationSupportWirePointer,
    wireName: 'webAuthenticationSupport',
    get: _getWebAuthenticationSupportWire,
    set: _setWebAuthenticationSupportWire,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  enterpriseAuthenticationAppLinkPolicyEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'enterpriseAuthenticationAppLinkPolicyEnabled',
        jsonKey: 'enterpriseAuthenticationAppLinkPolicyEnabled',
        pointer: InAppWebViewSettings
            .enterpriseAuthenticationAppLinkPolicyEnabledPointer,
        get: _getEnterpriseAuthenticationAppLinkPolicyEnabled,
        set: _setEnterpriseAuthenticationAppLinkPolicyEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, Object?>
  defaultVideoPosterWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'defaultVideoPosterWire',
    jsonKey: 'defaultVideoPoster',
    pointer: InAppWebViewSettings.defaultVideoPosterWirePointer,
    wireName: 'defaultVideoPoster',
    get: _getDefaultVideoPosterWire,
    set: _setDefaultVideoPosterWire,
  );

  static const ZorphyField<InAppWebViewSettings, Set<String>?>
  requestedWithHeaderOriginAllowList =
      ZorphyField<InAppWebViewSettings, Set<String>?>(
        name: 'requestedWithHeaderOriginAllowList',
        jsonKey: 'requestedWithHeaderOriginAllowList',
        pointer: InAppWebViewSettings.requestedWithHeaderOriginAllowListPointer,
        get: _getRequestedWithHeaderOriginAllowList,
        set: _setRequestedWithHeaderOriginAllowList,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> disallowOverScroll =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'disallowOverScroll',
        jsonKey: 'disallowOverScroll',
        pointer: InAppWebViewSettings.disallowOverScrollPointer,
        get: _getDisallowOverScroll,
        set: _setDisallowOverScroll,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> enableViewportScale =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'enableViewportScale',
        jsonKey: 'enableViewportScale',
        pointer: InAppWebViewSettings.enableViewportScalePointer,
        get: _getEnableViewportScale,
        set: _setEnableViewportScale,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  suppressesIncrementalRendering = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'suppressesIncrementalRendering',
    jsonKey: 'suppressesIncrementalRendering',
    pointer: InAppWebViewSettings.suppressesIncrementalRenderingPointer,
    get: _getSuppressesIncrementalRendering,
    set: _setSuppressesIncrementalRendering,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  allowsAirPlayForMediaPlayback = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'allowsAirPlayForMediaPlayback',
    jsonKey: 'allowsAirPlayForMediaPlayback',
    pointer: InAppWebViewSettings.allowsAirPlayForMediaPlaybackPointer,
    get: _getAllowsAirPlayForMediaPlayback,
    set: _setAllowsAirPlayForMediaPlayback,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  allowsBackForwardNavigationGestures =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'allowsBackForwardNavigationGestures',
        jsonKey: 'allowsBackForwardNavigationGestures',
        pointer:
            InAppWebViewSettings.allowsBackForwardNavigationGesturesPointer,
        get: _getAllowsBackForwardNavigationGestures,
        set: _setAllowsBackForwardNavigationGestures,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> allowsLinkPreview =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'allowsLinkPreview',
        jsonKey: 'allowsLinkPreview',
        pointer: InAppWebViewSettings.allowsLinkPreviewPointer,
        get: _getAllowsLinkPreview,
        set: _setAllowsLinkPreview,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  ignoresViewportScaleLimits = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'ignoresViewportScaleLimits',
    jsonKey: 'ignoresViewportScaleLimits',
    pointer: InAppWebViewSettings.ignoresViewportScaleLimitsPointer,
    get: _getIgnoresViewportScaleLimits,
    set: _setIgnoresViewportScaleLimits,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  allowsInlineMediaPlayback = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'allowsInlineMediaPlayback',
    jsonKey: 'allowsInlineMediaPlayback',
    pointer: InAppWebViewSettings.allowsInlineMediaPlaybackPointer,
    get: _getAllowsInlineMediaPlayback,
    set: _setAllowsInlineMediaPlayback,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  allowsPictureInPictureMediaPlayback =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'allowsPictureInPictureMediaPlayback',
        jsonKey: 'allowsPictureInPictureMediaPlayback',
        pointer:
            InAppWebViewSettings.allowsPictureInPictureMediaPlaybackPointer,
        get: _getAllowsPictureInPictureMediaPlayback,
        set: _setAllowsPictureInPictureMediaPlayback,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  isFraudulentWebsiteWarningEnabled = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'isFraudulentWebsiteWarningEnabled',
    jsonKey: 'isFraudulentWebsiteWarningEnabled',
    pointer: InAppWebViewSettings.isFraudulentWebsiteWarningEnabledPointer,
    get: _getIsFraudulentWebsiteWarningEnabled,
    set: _setIsFraudulentWebsiteWarningEnabled,
  );

  static const ZorphyField<InAppWebViewSettings, SelectionGranularity?>
  selectionGranularity =
      ZorphyField<InAppWebViewSettings, SelectionGranularity?>(
        name: 'selectionGranularity',
        jsonKey: 'selectionGranularity',
        pointer: InAppWebViewSettings.selectionGranularityPointer,
        get: _getSelectionGranularity,
        set: _setSelectionGranularity,
      );

  static const ZorphyField<InAppWebViewSettings, List<DataDetectorTypes>?>
  dataDetectorTypes =
      ZorphyField<InAppWebViewSettings, List<DataDetectorTypes>?>(
        name: 'dataDetectorTypes',
        jsonKey: 'dataDetectorTypes',
        pointer: InAppWebViewSettings.dataDetectorTypesPointer,
        get: _getDataDetectorTypes,
        set: _setDataDetectorTypes,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> sharedCookiesEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'sharedCookiesEnabled',
        jsonKey: 'sharedCookiesEnabled',
        pointer: InAppWebViewSettings.sharedCookiesEnabledPointer,
        get: _getSharedCookiesEnabled,
        set: _setSharedCookiesEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  automaticallyAdjustsScrollIndicatorInsets =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'automaticallyAdjustsScrollIndicatorInsets',
        jsonKey: 'automaticallyAdjustsScrollIndicatorInsets',
        pointer: InAppWebViewSettings
            .automaticallyAdjustsScrollIndicatorInsetsPointer,
        get: _getAutomaticallyAdjustsScrollIndicatorInsets,
        set: _setAutomaticallyAdjustsScrollIndicatorInsets,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  accessibilityIgnoresInvertColors = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'accessibilityIgnoresInvertColors',
    jsonKey: 'accessibilityIgnoresInvertColors',
    pointer: InAppWebViewSettings.accessibilityIgnoresInvertColorsPointer,
    get: _getAccessibilityIgnoresInvertColors,
    set: _setAccessibilityIgnoresInvertColors,
  );

  static const ZorphyField<InAppWebViewSettings, ScrollViewDecelerationRate?>
  decelerationRate =
      ZorphyField<InAppWebViewSettings, ScrollViewDecelerationRate?>(
        name: 'decelerationRate',
        jsonKey: 'decelerationRate',
        pointer: InAppWebViewSettings.decelerationRatePointer,
        get: _getDecelerationRate,
        set: _setDecelerationRate,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> alwaysBounceVertical =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'alwaysBounceVertical',
        jsonKey: 'alwaysBounceVertical',
        pointer: InAppWebViewSettings.alwaysBounceVerticalPointer,
        get: _getAlwaysBounceVertical,
        set: _setAlwaysBounceVertical,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> alwaysBounceHorizontal =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'alwaysBounceHorizontal',
        jsonKey: 'alwaysBounceHorizontal',
        pointer: InAppWebViewSettings.alwaysBounceHorizontalPointer,
        get: _getAlwaysBounceHorizontal,
        set: _setAlwaysBounceHorizontal,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> bouncesHorizontally =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'bouncesHorizontally',
        jsonKey: 'bouncesHorizontally',
        pointer: InAppWebViewSettings.bouncesHorizontallyPointer,
        get: _getBouncesHorizontally,
        set: _setBouncesHorizontally,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> bouncesVertically =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'bouncesVertically',
        jsonKey: 'bouncesVertically',
        pointer: InAppWebViewSettings.bouncesVerticallyPointer,
        get: _getBouncesVertically,
        set: _setBouncesVertically,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> scrollsToTop =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'scrollsToTop',
        jsonKey: 'scrollsToTop',
        pointer: InAppWebViewSettings.scrollsToTopPointer,
        get: _getScrollsToTop,
        set: _setScrollsToTop,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> isPagingEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'isPagingEnabled',
        jsonKey: 'isPagingEnabled',
        pointer: InAppWebViewSettings.isPagingEnabledPointer,
        get: _getIsPagingEnabled,
        set: _setIsPagingEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, double?> maximumZoomScale =
      ZorphyField<InAppWebViewSettings, double?>(
        name: 'maximumZoomScale',
        jsonKey: 'maximumZoomScale',
        pointer: InAppWebViewSettings.maximumZoomScalePointer,
        get: _getMaximumZoomScale,
        set: _setMaximumZoomScale,
      );

  static const ZorphyField<InAppWebViewSettings, double?> minimumZoomScale =
      ZorphyField<InAppWebViewSettings, double?>(
        name: 'minimumZoomScale',
        jsonKey: 'minimumZoomScale',
        pointer: InAppWebViewSettings.minimumZoomScalePointer,
        get: _getMinimumZoomScale,
        set: _setMinimumZoomScale,
      );

  static const ZorphyField<
    InAppWebViewSettings,
    ScrollViewContentInsetAdjustmentBehavior?
  >
  contentInsetAdjustmentBehavior =
      ZorphyField<
        InAppWebViewSettings,
        ScrollViewContentInsetAdjustmentBehavior?
      >(
        name: 'contentInsetAdjustmentBehavior',
        jsonKey: 'contentInsetAdjustmentBehavior',
        pointer: InAppWebViewSettings.contentInsetAdjustmentBehaviorPointer,
        get: _getContentInsetAdjustmentBehavior,
        set: _setContentInsetAdjustmentBehavior,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  isDirectionalLockEnabled = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'isDirectionalLockEnabled',
    jsonKey: 'isDirectionalLockEnabled',
    pointer: InAppWebViewSettings.isDirectionalLockEnabledPointer,
    get: _getIsDirectionalLockEnabled,
    set: _setIsDirectionalLockEnabled,
  );

  static const ZorphyField<InAppWebViewSettings, String?> mediaType =
      ZorphyField<InAppWebViewSettings, String?>(
        name: 'mediaType',
        jsonKey: 'mediaType',
        pointer: InAppWebViewSettings.mediaTypePointer,
        get: _getMediaType,
        set: _setMediaType,
      );

  static const ZorphyField<InAppWebViewSettings, double?> pageZoom =
      ZorphyField<InAppWebViewSettings, double?>(
        name: 'pageZoom',
        jsonKey: 'pageZoom',
        pointer: InAppWebViewSettings.pageZoomPointer,
        get: _getPageZoom,
        set: _setPageZoom,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  limitsNavigationsToAppBoundDomains = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'limitsNavigationsToAppBoundDomains',
    jsonKey: 'limitsNavigationsToAppBoundDomains',
    pointer: InAppWebViewSettings.limitsNavigationsToAppBoundDomainsPointer,
    get: _getLimitsNavigationsToAppBoundDomains,
    set: _setLimitsNavigationsToAppBoundDomains,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  useOnNavigationResponse = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'useOnNavigationResponse',
    jsonKey: 'useOnNavigationResponse',
    pointer: InAppWebViewSettings.useOnNavigationResponsePointer,
    get: _getUseOnNavigationResponse,
    set: _setUseOnNavigationResponse,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> applePayAPIEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'applePayAPIEnabled',
        jsonKey: 'applePayAPIEnabled',
        pointer: InAppWebViewSettings.applePayAPIEnabledPointer,
        get: _getApplePayAPIEnabled,
        set: _setApplePayAPIEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, Object?>
  allowingReadAccessToWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'allowingReadAccessToWire',
    jsonKey: 'allowingReadAccessTo',
    pointer: InAppWebViewSettings.allowingReadAccessToWirePointer,
    wireName: 'allowingReadAccessTo',
    get: _getAllowingReadAccessToWire,
    set: _setAllowingReadAccessToWire,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  disableLongPressContextMenuOnLinks = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'disableLongPressContextMenuOnLinks',
    jsonKey: 'disableLongPressContextMenuOnLinks',
    pointer: InAppWebViewSettings.disableLongPressContextMenuOnLinksPointer,
    get: _getDisableLongPressContextMenuOnLinks,
    set: _setDisableLongPressContextMenuOnLinks,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  disableInputAccessoryView = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'disableInputAccessoryView',
    jsonKey: 'disableInputAccessoryView',
    pointer: InAppWebViewSettings.disableInputAccessoryViewPointer,
    get: _getDisableInputAccessoryView,
    set: _setDisableInputAccessoryView,
  );

  static const ZorphyField<InAppWebViewSettings, Object?>
  underPageBackgroundColorWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'underPageBackgroundColorWire',
    jsonKey: 'underPageBackgroundColor',
    pointer: InAppWebViewSettings.underPageBackgroundColorWirePointer,
    wireName: 'underPageBackgroundColor',
    get: _getUnderPageBackgroundColorWire,
    set: _setUnderPageBackgroundColorWire,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  isTextInteractionEnabled = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'isTextInteractionEnabled',
    jsonKey: 'isTextInteractionEnabled',
    pointer: InAppWebViewSettings.isTextInteractionEnabledPointer,
    get: _getIsTextInteractionEnabled,
    set: _setIsTextInteractionEnabled,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  isSiteSpecificQuirksModeEnabled = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'isSiteSpecificQuirksModeEnabled',
    jsonKey: 'isSiteSpecificQuirksModeEnabled',
    pointer: InAppWebViewSettings.isSiteSpecificQuirksModeEnabledPointer,
    get: _getIsSiteSpecificQuirksModeEnabled,
    set: _setIsSiteSpecificQuirksModeEnabled,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  upgradeKnownHostsToHTTPS = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'upgradeKnownHostsToHTTPS',
    jsonKey: 'upgradeKnownHostsToHTTPS',
    pointer: InAppWebViewSettings.upgradeKnownHostsToHTTPSPointer,
    get: _getUpgradeKnownHostsToHTTPS,
    set: _setUpgradeKnownHostsToHTTPS,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  isElementFullscreenEnabled = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'isElementFullscreenEnabled',
    jsonKey: 'isElementFullscreenEnabled',
    pointer: InAppWebViewSettings.isElementFullscreenEnabledPointer,
    get: _getIsElementFullscreenEnabled,
    set: _setIsElementFullscreenEnabled,
  );

  static const ZorphyField<InAppWebViewSettings, bool?>
  isFindInteractionEnabled = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'isFindInteractionEnabled',
    jsonKey: 'isFindInteractionEnabled',
    pointer: InAppWebViewSettings.isFindInteractionEnabledPointer,
    get: _getIsFindInteractionEnabled,
    set: _setIsFindInteractionEnabled,
  );

  static const ZorphyField<InAppWebViewSettings, Object?>
  minimumViewportInsetWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'minimumViewportInsetWire',
    jsonKey: 'minimumViewportInset',
    pointer: InAppWebViewSettings.minimumViewportInsetWirePointer,
    wireName: 'minimumViewportInset',
    get: _getMinimumViewportInsetWire,
    set: _setMinimumViewportInsetWire,
  );

  static const ZorphyField<InAppWebViewSettings, Object?>
  maximumViewportInsetWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'maximumViewportInsetWire',
    jsonKey: 'maximumViewportInset',
    pointer: InAppWebViewSettings.maximumViewportInsetWirePointer,
    wireName: 'maximumViewportInset',
    get: _getMaximumViewportInsetWire,
    set: _setMaximumViewportInsetWire,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> isInspectable =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'isInspectable',
        jsonKey: 'isInspectable',
        pointer: InAppWebViewSettings.isInspectablePointer,
        get: _getIsInspectable,
        set: _setIsInspectable,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> shouldPrintBackgrounds =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'shouldPrintBackgrounds',
        jsonKey: 'shouldPrintBackgrounds',
        pointer: InAppWebViewSettings.shouldPrintBackgroundsPointer,
        get: _getShouldPrintBackgrounds,
        set: _setShouldPrintBackgrounds,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  allowBackgroundAudioPlaying = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'allowBackgroundAudioPlaying',
    jsonKey: 'allowBackgroundAudioPlaying',
    pointer: InAppWebViewSettings.allowBackgroundAudioPlayingPointer,
    get: _getAllowBackgroundAudioPlaying,
    set: _setAllowBackgroundAudioPlaying,
  );

  static const ZorphyField<InAppWebViewSettings, WebViewAssetLoader?>
  webViewAssetLoader = ZorphyField<InAppWebViewSettings, WebViewAssetLoader?>(
    name: 'webViewAssetLoader',
    jsonKey: 'webViewAssetLoader',
    pointer: InAppWebViewSettings.webViewAssetLoaderPointer,
    get: _getWebViewAssetLoader,
    set: _setWebViewAssetLoader,
  );

  static const ZorphyField<InAppWebViewSettings, String?> iframeAllow =
      ZorphyField<InAppWebViewSettings, String?>(
        name: 'iframeAllow',
        jsonKey: 'iframeAllow',
        pointer: InAppWebViewSettings.iframeAllowPointer,
        get: _getIframeAllow,
        set: _setIframeAllow,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> iframeAllowFullscreen =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'iframeAllowFullscreen',
        jsonKey: 'iframeAllowFullscreen',
        pointer: InAppWebViewSettings.iframeAllowFullscreenPointer,
        get: _getIframeAllowFullscreen,
        set: _setIframeAllowFullscreen,
      );

  static const ZorphyField<InAppWebViewSettings, Object?> iframeSandboxWire =
      ZorphyField<InAppWebViewSettings, Object?>(
        name: 'iframeSandboxWire',
        jsonKey: 'iframeSandbox',
        pointer: InAppWebViewSettings.iframeSandboxWirePointer,
        wireName: 'iframeSandbox',
        get: _getIframeSandboxWire,
        set: _setIframeSandboxWire,
      );

  static const ZorphyField<InAppWebViewSettings, ReferrerPolicy?>
  iframeReferrerPolicy = ZorphyField<InAppWebViewSettings, ReferrerPolicy?>(
    name: 'iframeReferrerPolicy',
    jsonKey: 'iframeReferrerPolicy',
    pointer: InAppWebViewSettings.iframeReferrerPolicyPointer,
    get: _getIframeReferrerPolicy,
    set: _setIframeReferrerPolicy,
  );

  static const ZorphyField<InAppWebViewSettings, String?> iframeName =
      ZorphyField<InAppWebViewSettings, String?>(
        name: 'iframeName',
        jsonKey: 'iframeName',
        pointer: InAppWebViewSettings.iframeNamePointer,
        get: _getIframeName,
        set: _setIframeName,
      );

  static const ZorphyField<InAppWebViewSettings, String?> iframeCsp =
      ZorphyField<InAppWebViewSettings, String?>(
        name: 'iframeCsp',
        jsonKey: 'iframeCsp',
        pointer: InAppWebViewSettings.iframeCspPointer,
        get: _getIframeCsp,
        set: _setIframeCsp,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> dismissDialogues =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'dismissDialogues',
        jsonKey: 'dismissDialogues',
        pointer: InAppWebViewSettings.dismissDialoguesPointer,
        get: _getDismissDialogues,
        set: _setDismissDialogues,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> consoleLogEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'consoleLogEnabled',
        jsonKey: 'consoleLogEnabled',
        pointer: InAppWebViewSettings.consoleLogEnabledPointer,
        get: _getConsoleLogEnabled,
        set: _setConsoleLogEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, bool?> passkeyBridgeEnabled =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'passkeyBridgeEnabled',
        jsonKey: 'passkeyBridgeEnabled',
        pointer: InAppWebViewSettings.passkeyBridgeEnabledPointer,
        get: _getPasskeyBridgeEnabled,
        set: _setPasskeyBridgeEnabled,
      );

  static const ZorphyField<InAppWebViewSettings, Object?>
  insetsForWebContentToIgnoreWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'insetsForWebContentToIgnoreWire',
    jsonKey: 'insetsForWebContentToIgnore',
    pointer: InAppWebViewSettings.insetsForWebContentToIgnoreWirePointer,
    wireName: 'insetsForWebContentToIgnore',
    get: _getInsetsForWebContentToIgnoreWire,
    set: _setInsetsForWebContentToIgnoreWire,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> useNetworkCapture =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'useNetworkCapture',
        jsonKey: 'useNetworkCapture',
        pointer: InAppWebViewSettings.useNetworkCapturePointer,
        get: _getUseNetworkCapture,
        set: _setUseNetworkCapture,
      );

  static const ZorphyField<InAppWebViewSettings, int?>
  networkCaptureMaxBodySize = ZorphyField<InAppWebViewSettings, int?>(
    name: 'networkCaptureMaxBodySize',
    jsonKey: 'networkCaptureMaxBodySize',
    pointer: InAppWebViewSettings.networkCaptureMaxBodySizePointer,
    get: _getNetworkCaptureMaxBodySize,
    set: _setNetworkCaptureMaxBodySize,
  );

  static const ZorphyField<InAppWebViewSettings, bool?> networkCaptureBodies =
      ZorphyField<InAppWebViewSettings, bool?>(
        name: 'networkCaptureBodies',
        jsonKey: 'networkCaptureBodies',
        pointer: InAppWebViewSettings.networkCaptureBodiesPointer,
        get: _getNetworkCaptureBodies,
        set: _setNetworkCaptureBodies,
      );

  static const ZorphyField<InAppWebViewSettings, bool?>
  networkCaptureBinaryBodies = ZorphyField<InAppWebViewSettings, bool?>(
    name: 'networkCaptureBinaryBodies',
    jsonKey: 'networkCaptureBinaryBodies',
    pointer: InAppWebViewSettings.networkCaptureBinaryBodiesPointer,
    get: _getNetworkCaptureBinaryBodies,
    set: _setNetworkCaptureBinaryBodies,
  );

  static const ZorphyField<InAppWebViewSettings, List<String>?>
  networkCaptureUrlPatterns = ZorphyField<InAppWebViewSettings, List<String>?>(
    name: 'networkCaptureUrlPatterns',
    jsonKey: 'networkCaptureUrlPatterns',
    pointer: InAppWebViewSettings.networkCaptureUrlPatternsPointer,
    get: _getNetworkCaptureUrlPatterns,
    set: _setNetworkCaptureUrlPatterns,
  );

  static const ZorphyField<InAppWebViewSettings, Object?>
  networkCaptureUrlPatternTypeWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'networkCaptureUrlPatternTypeWire',
    jsonKey: 'networkCaptureUrlPatternType',
    pointer: InAppWebViewSettings.networkCaptureUrlPatternTypeWirePointer,
    wireName: 'networkCaptureUrlPatternType',
    get: _getNetworkCaptureUrlPatternTypeWire,
    set: _setNetworkCaptureUrlPatternTypeWire,
  );

  static const ZorphyField<InAppWebViewSettings, Object?>
  networkCaptureResourceTypesWire = ZorphyField<InAppWebViewSettings, Object?>(
    name: 'networkCaptureResourceTypesWire',
    jsonKey: 'networkCaptureResourceTypes',
    pointer: InAppWebViewSettings.networkCaptureResourceTypesWirePointer,
    wireName: 'networkCaptureResourceTypes',
    get: _getNetworkCaptureResourceTypesWire,
    set: _setNetworkCaptureResourceTypesWire,
  );

  static const ZorphyField<InAppWebViewSettings, List<String>?>
  networkCaptureMimeTypes = ZorphyField<InAppWebViewSettings, List<String>?>(
    name: 'networkCaptureMimeTypes',
    jsonKey: 'networkCaptureMimeTypes',
    pointer: InAppWebViewSettings.networkCaptureMimeTypesPointer,
    get: _getNetworkCaptureMimeTypes,
    set: _setNetworkCaptureMimeTypes,
  );

  static const ZorphyField<InAppWebViewSettings, NetworkCaptureController?>
  networkCapture = ZorphyField<InAppWebViewSettings, NetworkCaptureController?>(
    name: 'networkCapture',
    jsonKey: 'networkCapture',
    pointer: InAppWebViewSettings.networkCapturePointer,
    get: _getNetworkCapture,
    set: _setNetworkCapture,
  );

  static final List<ZorphyField<InAppWebViewSettings, Object?>> all =
      List.unmodifiable([
        useShouldOverrideUrlLoading.asObject,
        useOnLoadResource.asObject,
        useOnDownloadStart.asObject,
        userAgent.asObject,
        applicationNameForUserAgent.asObject,
        javaScriptEnabled.asObject,
        javaScriptCanOpenWindowsAutomatically.asObject,
        mediaPlaybackRequiresUserGesture.asObject,
        minimumFontSize.asObject,
        verticalScrollBarEnabled.asObject,
        horizontalScrollBarEnabled.asObject,
        resourceCustomSchemes.asObject,
        contentBlockers.asObject,
        preferredContentModeWire.asObject,
        useShouldInterceptAjaxRequest.asObject,
        interceptOnlyAsyncAjaxRequests.asObject,
        useShouldInterceptFetchRequest.asObject,
        incognito.asObject,
        persistentStoreIdentifier.asObject,
        cacheEnabled.asObject,
        transparentBackground.asObject,
        disableVerticalScroll.asObject,
        disableHorizontalScroll.asObject,
        disableContextMenu.asObject,
        stylusHandwritingEnabled.asObject,
        supportZoom.asObject,
        allowFileAccessFromFileURLs.asObject,
        allowUniversalAccessFromFileURLs.asObject,
        builtInZoomControls.asObject,
        displayZoomControls.asObject,
        databaseEnabled.asObject,
        domStorageEnabled.asObject,
        useWideViewPort.asObject,
        safeBrowsingEnabled.asObject,
        mixedContentModeWire.asObject,
        allowContentAccess.asObject,
        allowFileAccess.asObject,
        blockNetworkImage.asObject,
        blockNetworkLoads.asObject,
        cacheModeWire.asObject,
        cursiveFontFamily.asObject,
        defaultFixedFontSize.asObject,
        defaultFontSize.asObject,
        defaultTextEncodingName.asObject,
        disabledActionModeMenuItemsWire.asObject,
        fantasyFontFamily.asObject,
        fixedFontFamily.asObject,
        forceDarkWire.asObject,
        forceDarkStrategyWire.asObject,
        geolocationEnabled.asObject,
        layoutAlgorithm.asObject,
        loadWithOverviewMode.asObject,
        loadsImagesAutomatically.asObject,
        minimumLogicalFontSize.asObject,
        needInitialFocus.asObject,
        offscreenPreRaster.asObject,
        sansSerifFontFamily.asObject,
        serifFontFamily.asObject,
        standardFontFamily.asObject,
        saveFormData.asObject,
        thirdPartyCookiesEnabled.asObject,
        hardwareAcceleration.asObject,
        initialScale.asObject,
        supportMultipleWindows.asObject,
        regexToCancelSubFramesLoading.asObject,
        regexToCancelOverrideUrlLoading.asObject,
        useHybridComposition.asObject,
        useShouldInterceptRequest.asObject,
        useOnRenderProcessGone.asObject,
        overScrollModeWire.asObject,
        networkAvailable.asObject,
        scrollBarStyleWire.asObject,
        verticalScrollbarPositionWire.asObject,
        scrollBarDefaultDelayBeforeFade.asObject,
        scrollbarFadingEnabled.asObject,
        scrollBarFadeDuration.asObject,
        rendererPriorityPolicy.asObject,
        disableDefaultErrorPage.asObject,
        verticalScrollbarThumbColorWire.asObject,
        verticalScrollbarTrackColorWire.asObject,
        horizontalScrollbarThumbColorWire.asObject,
        horizontalScrollbarTrackColorWire.asObject,
        algorithmicDarkeningAllowed.asObject,
        paymentRequestEnabled.asObject,
        webAuthenticationSupportWire.asObject,
        enterpriseAuthenticationAppLinkPolicyEnabled.asObject,
        defaultVideoPosterWire.asObject,
        requestedWithHeaderOriginAllowList.asObject,
        disallowOverScroll.asObject,
        enableViewportScale.asObject,
        suppressesIncrementalRendering.asObject,
        allowsAirPlayForMediaPlayback.asObject,
        allowsBackForwardNavigationGestures.asObject,
        allowsLinkPreview.asObject,
        ignoresViewportScaleLimits.asObject,
        allowsInlineMediaPlayback.asObject,
        allowsPictureInPictureMediaPlayback.asObject,
        isFraudulentWebsiteWarningEnabled.asObject,
        selectionGranularity.asObject,
        dataDetectorTypes.asObject,
        sharedCookiesEnabled.asObject,
        automaticallyAdjustsScrollIndicatorInsets.asObject,
        accessibilityIgnoresInvertColors.asObject,
        decelerationRate.asObject,
        alwaysBounceVertical.asObject,
        alwaysBounceHorizontal.asObject,
        bouncesHorizontally.asObject,
        bouncesVertically.asObject,
        scrollsToTop.asObject,
        isPagingEnabled.asObject,
        maximumZoomScale.asObject,
        minimumZoomScale.asObject,
        contentInsetAdjustmentBehavior.asObject,
        isDirectionalLockEnabled.asObject,
        mediaType.asObject,
        pageZoom.asObject,
        limitsNavigationsToAppBoundDomains.asObject,
        useOnNavigationResponse.asObject,
        applePayAPIEnabled.asObject,
        allowingReadAccessToWire.asObject,
        disableLongPressContextMenuOnLinks.asObject,
        disableInputAccessoryView.asObject,
        underPageBackgroundColorWire.asObject,
        isTextInteractionEnabled.asObject,
        isSiteSpecificQuirksModeEnabled.asObject,
        upgradeKnownHostsToHTTPS.asObject,
        isElementFullscreenEnabled.asObject,
        isFindInteractionEnabled.asObject,
        minimumViewportInsetWire.asObject,
        maximumViewportInsetWire.asObject,
        isInspectable.asObject,
        shouldPrintBackgrounds.asObject,
        allowBackgroundAudioPlaying.asObject,
        webViewAssetLoader.asObject,
        iframeAllow.asObject,
        iframeAllowFullscreen.asObject,
        iframeSandboxWire.asObject,
        iframeReferrerPolicy.asObject,
        iframeName.asObject,
        iframeCsp.asObject,
        dismissDialogues.asObject,
        consoleLogEnabled.asObject,
        passkeyBridgeEnabled.asObject,
        insetsForWebContentToIgnoreWire.asObject,
        useNetworkCapture.asObject,
        networkCaptureMaxBodySize.asObject,
        networkCaptureBodies.asObject,
        networkCaptureBinaryBodies.asObject,
        networkCaptureUrlPatterns.asObject,
        networkCaptureUrlPatternTypeWire.asObject,
        networkCaptureResourceTypesWire.asObject,
        networkCaptureMimeTypes.asObject,
        networkCapture.asObject,
      ]);

  static bool? _getUseShouldOverrideUrlLoading(InAppWebViewSettings root) =>
      root.useShouldOverrideUrlLoading;

  static InAppWebViewSettings _setUseShouldOverrideUrlLoading(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldOverrideUrlLoading: value);

  static bool? _getUseOnLoadResource(InAppWebViewSettings root) =>
      root.useOnLoadResource;

  static InAppWebViewSettings _setUseOnLoadResource(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnLoadResource: value);

  static bool? _getUseOnDownloadStart(InAppWebViewSettings root) =>
      root.useOnDownloadStart;

  static InAppWebViewSettings _setUseOnDownloadStart(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnDownloadStart: value);

  static String? _getUserAgent(InAppWebViewSettings root) => root.userAgent;

  static InAppWebViewSettings _setUserAgent(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(userAgent: value);

  static String? _getApplicationNameForUserAgent(InAppWebViewSettings root) =>
      root.applicationNameForUserAgent;

  static InAppWebViewSettings _setApplicationNameForUserAgent(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(applicationNameForUserAgent: value);

  static bool? _getJavaScriptEnabled(InAppWebViewSettings root) =>
      root.javaScriptEnabled;

  static InAppWebViewSettings _setJavaScriptEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(javaScriptEnabled: value);

  static bool? _getJavaScriptCanOpenWindowsAutomatically(
    InAppWebViewSettings root,
  ) => root.javaScriptCanOpenWindowsAutomatically;

  static InAppWebViewSettings _setJavaScriptCanOpenWindowsAutomatically(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(javaScriptCanOpenWindowsAutomatically: value);

  static bool? _getMediaPlaybackRequiresUserGesture(
    InAppWebViewSettings root,
  ) => root.mediaPlaybackRequiresUserGesture;

  static InAppWebViewSettings _setMediaPlaybackRequiresUserGesture(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(mediaPlaybackRequiresUserGesture: value);

  static int? _getMinimumFontSize(InAppWebViewSettings root) =>
      root.minimumFontSize;

  static InAppWebViewSettings _setMinimumFontSize(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(minimumFontSize: value);

  static bool? _getVerticalScrollBarEnabled(InAppWebViewSettings root) =>
      root.verticalScrollBarEnabled;

  static InAppWebViewSettings _setVerticalScrollBarEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(verticalScrollBarEnabled: value);

  static bool? _getHorizontalScrollBarEnabled(InAppWebViewSettings root) =>
      root.horizontalScrollBarEnabled;

  static InAppWebViewSettings _setHorizontalScrollBarEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(horizontalScrollBarEnabled: value);

  static List<String>? _getResourceCustomSchemes(InAppWebViewSettings root) =>
      root.resourceCustomSchemes;

  static InAppWebViewSettings _setResourceCustomSchemes(
    InAppWebViewSettings root,
    List<String>? value,
  ) => root.copyWith(resourceCustomSchemes: value);

  static List<ContentBlocker>? _getContentBlockers(InAppWebViewSettings root) =>
      root.contentBlockers;

  static InAppWebViewSettings _setContentBlockers(
    InAppWebViewSettings root,
    List<ContentBlocker>? value,
  ) => root.copyWith(contentBlockers: value);

  static Object? _getPreferredContentModeWire(InAppWebViewSettings root) =>
      root.preferredContentModeWire;

  static InAppWebViewSettings _setPreferredContentModeWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(preferredContentModeWire: value);

  static bool? _getUseShouldInterceptAjaxRequest(InAppWebViewSettings root) =>
      root.useShouldInterceptAjaxRequest;

  static InAppWebViewSettings _setUseShouldInterceptAjaxRequest(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldInterceptAjaxRequest: value);

  static bool? _getInterceptOnlyAsyncAjaxRequests(InAppWebViewSettings root) =>
      root.interceptOnlyAsyncAjaxRequests;

  static InAppWebViewSettings _setInterceptOnlyAsyncAjaxRequests(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(interceptOnlyAsyncAjaxRequests: value);

  static bool? _getUseShouldInterceptFetchRequest(InAppWebViewSettings root) =>
      root.useShouldInterceptFetchRequest;

  static InAppWebViewSettings _setUseShouldInterceptFetchRequest(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldInterceptFetchRequest: value);

  static bool? _getIncognito(InAppWebViewSettings root) => root.incognito;

  static InAppWebViewSettings _setIncognito(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(incognito: value);

  static String? _getPersistentStoreIdentifier(InAppWebViewSettings root) =>
      root.persistentStoreIdentifier;

  static InAppWebViewSettings _setPersistentStoreIdentifier(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(persistentStoreIdentifier: value);

  static bool? _getCacheEnabled(InAppWebViewSettings root) => root.cacheEnabled;

  static InAppWebViewSettings _setCacheEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(cacheEnabled: value);

  static bool? _getTransparentBackground(InAppWebViewSettings root) =>
      root.transparentBackground;

  static InAppWebViewSettings _setTransparentBackground(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(transparentBackground: value);

  static bool? _getDisableVerticalScroll(InAppWebViewSettings root) =>
      root.disableVerticalScroll;

  static InAppWebViewSettings _setDisableVerticalScroll(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disableVerticalScroll: value);

  static bool? _getDisableHorizontalScroll(InAppWebViewSettings root) =>
      root.disableHorizontalScroll;

  static InAppWebViewSettings _setDisableHorizontalScroll(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disableHorizontalScroll: value);

  static bool? _getDisableContextMenu(InAppWebViewSettings root) =>
      root.disableContextMenu;

  static InAppWebViewSettings _setDisableContextMenu(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disableContextMenu: value);

  static bool? _getStylusHandwritingEnabled(InAppWebViewSettings root) =>
      root.stylusHandwritingEnabled;

  static InAppWebViewSettings _setStylusHandwritingEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(stylusHandwritingEnabled: value);

  static bool? _getSupportZoom(InAppWebViewSettings root) => root.supportZoom;

  static InAppWebViewSettings _setSupportZoom(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(supportZoom: value);

  static bool? _getAllowFileAccessFromFileURLs(InAppWebViewSettings root) =>
      root.allowFileAccessFromFileURLs;

  static InAppWebViewSettings _setAllowFileAccessFromFileURLs(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowFileAccessFromFileURLs: value);

  static bool? _getAllowUniversalAccessFromFileURLs(
    InAppWebViewSettings root,
  ) => root.allowUniversalAccessFromFileURLs;

  static InAppWebViewSettings _setAllowUniversalAccessFromFileURLs(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowUniversalAccessFromFileURLs: value);

  static bool? _getBuiltInZoomControls(InAppWebViewSettings root) =>
      root.builtInZoomControls;

  static InAppWebViewSettings _setBuiltInZoomControls(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(builtInZoomControls: value);

  static bool? _getDisplayZoomControls(InAppWebViewSettings root) =>
      root.displayZoomControls;

  static InAppWebViewSettings _setDisplayZoomControls(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(displayZoomControls: value);

  static bool? _getDatabaseEnabled(InAppWebViewSettings root) =>
      root.databaseEnabled;

  static InAppWebViewSettings _setDatabaseEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(databaseEnabled: value);

  static bool? _getDomStorageEnabled(InAppWebViewSettings root) =>
      root.domStorageEnabled;

  static InAppWebViewSettings _setDomStorageEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(domStorageEnabled: value);

  static bool? _getUseWideViewPort(InAppWebViewSettings root) =>
      root.useWideViewPort;

  static InAppWebViewSettings _setUseWideViewPort(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useWideViewPort: value);

  static bool? _getSafeBrowsingEnabled(InAppWebViewSettings root) =>
      root.safeBrowsingEnabled;

  static InAppWebViewSettings _setSafeBrowsingEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(safeBrowsingEnabled: value);

  static Object? _getMixedContentModeWire(InAppWebViewSettings root) =>
      root.mixedContentModeWire;

  static InAppWebViewSettings _setMixedContentModeWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(mixedContentModeWire: value);

  static bool? _getAllowContentAccess(InAppWebViewSettings root) =>
      root.allowContentAccess;

  static InAppWebViewSettings _setAllowContentAccess(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowContentAccess: value);

  static bool? _getAllowFileAccess(InAppWebViewSettings root) =>
      root.allowFileAccess;

  static InAppWebViewSettings _setAllowFileAccess(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowFileAccess: value);

  static bool? _getBlockNetworkImage(InAppWebViewSettings root) =>
      root.blockNetworkImage;

  static InAppWebViewSettings _setBlockNetworkImage(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(blockNetworkImage: value);

  static bool? _getBlockNetworkLoads(InAppWebViewSettings root) =>
      root.blockNetworkLoads;

  static InAppWebViewSettings _setBlockNetworkLoads(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(blockNetworkLoads: value);

  static Object? _getCacheModeWire(InAppWebViewSettings root) =>
      root.cacheModeWire;

  static InAppWebViewSettings _setCacheModeWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(cacheModeWire: value);

  static String? _getCursiveFontFamily(InAppWebViewSettings root) =>
      root.cursiveFontFamily;

  static InAppWebViewSettings _setCursiveFontFamily(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(cursiveFontFamily: value);

  static int? _getDefaultFixedFontSize(InAppWebViewSettings root) =>
      root.defaultFixedFontSize;

  static InAppWebViewSettings _setDefaultFixedFontSize(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(defaultFixedFontSize: value);

  static int? _getDefaultFontSize(InAppWebViewSettings root) =>
      root.defaultFontSize;

  static InAppWebViewSettings _setDefaultFontSize(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(defaultFontSize: value);

  static String? _getDefaultTextEncodingName(InAppWebViewSettings root) =>
      root.defaultTextEncodingName;

  static InAppWebViewSettings _setDefaultTextEncodingName(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(defaultTextEncodingName: value);

  static Object? _getDisabledActionModeMenuItemsWire(
    InAppWebViewSettings root,
  ) => root.disabledActionModeMenuItemsWire;

  static InAppWebViewSettings _setDisabledActionModeMenuItemsWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(disabledActionModeMenuItemsWire: value);

  static String? _getFantasyFontFamily(InAppWebViewSettings root) =>
      root.fantasyFontFamily;

  static InAppWebViewSettings _setFantasyFontFamily(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(fantasyFontFamily: value);

  static String? _getFixedFontFamily(InAppWebViewSettings root) =>
      root.fixedFontFamily;

  static InAppWebViewSettings _setFixedFontFamily(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(fixedFontFamily: value);

  static Object? _getForceDarkWire(InAppWebViewSettings root) =>
      root.forceDarkWire;

  static InAppWebViewSettings _setForceDarkWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(forceDarkWire: value);

  static Object? _getForceDarkStrategyWire(InAppWebViewSettings root) =>
      root.forceDarkStrategyWire;

  static InAppWebViewSettings _setForceDarkStrategyWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(forceDarkStrategyWire: value);

  static bool? _getGeolocationEnabled(InAppWebViewSettings root) =>
      root.geolocationEnabled;

  static InAppWebViewSettings _setGeolocationEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(geolocationEnabled: value);

  static LayoutAlgorithm? _getLayoutAlgorithm(InAppWebViewSettings root) =>
      root.layoutAlgorithm;

  static InAppWebViewSettings _setLayoutAlgorithm(
    InAppWebViewSettings root,
    LayoutAlgorithm? value,
  ) => root.copyWith(layoutAlgorithm: value);

  static bool? _getLoadWithOverviewMode(InAppWebViewSettings root) =>
      root.loadWithOverviewMode;

  static InAppWebViewSettings _setLoadWithOverviewMode(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(loadWithOverviewMode: value);

  static bool? _getLoadsImagesAutomatically(InAppWebViewSettings root) =>
      root.loadsImagesAutomatically;

  static InAppWebViewSettings _setLoadsImagesAutomatically(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(loadsImagesAutomatically: value);

  static int? _getMinimumLogicalFontSize(InAppWebViewSettings root) =>
      root.minimumLogicalFontSize;

  static InAppWebViewSettings _setMinimumLogicalFontSize(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(minimumLogicalFontSize: value);

  static bool? _getNeedInitialFocus(InAppWebViewSettings root) =>
      root.needInitialFocus;

  static InAppWebViewSettings _setNeedInitialFocus(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(needInitialFocus: value);

  static bool? _getOffscreenPreRaster(InAppWebViewSettings root) =>
      root.offscreenPreRaster;

  static InAppWebViewSettings _setOffscreenPreRaster(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(offscreenPreRaster: value);

  static String? _getSansSerifFontFamily(InAppWebViewSettings root) =>
      root.sansSerifFontFamily;

  static InAppWebViewSettings _setSansSerifFontFamily(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(sansSerifFontFamily: value);

  static String? _getSerifFontFamily(InAppWebViewSettings root) =>
      root.serifFontFamily;

  static InAppWebViewSettings _setSerifFontFamily(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(serifFontFamily: value);

  static String? _getStandardFontFamily(InAppWebViewSettings root) =>
      root.standardFontFamily;

  static InAppWebViewSettings _setStandardFontFamily(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(standardFontFamily: value);

  static bool? _getSaveFormData(InAppWebViewSettings root) => root.saveFormData;

  static InAppWebViewSettings _setSaveFormData(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(saveFormData: value);

  static bool? _getThirdPartyCookiesEnabled(InAppWebViewSettings root) =>
      root.thirdPartyCookiesEnabled;

  static InAppWebViewSettings _setThirdPartyCookiesEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(thirdPartyCookiesEnabled: value);

  static bool? _getHardwareAcceleration(InAppWebViewSettings root) =>
      root.hardwareAcceleration;

  static InAppWebViewSettings _setHardwareAcceleration(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(hardwareAcceleration: value);

  static int? _getInitialScale(InAppWebViewSettings root) => root.initialScale;

  static InAppWebViewSettings _setInitialScale(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(initialScale: value);

  static bool? _getSupportMultipleWindows(InAppWebViewSettings root) =>
      root.supportMultipleWindows;

  static InAppWebViewSettings _setSupportMultipleWindows(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(supportMultipleWindows: value);

  static String? _getRegexToCancelSubFramesLoading(InAppWebViewSettings root) =>
      root.regexToCancelSubFramesLoading;

  static InAppWebViewSettings _setRegexToCancelSubFramesLoading(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(regexToCancelSubFramesLoading: value);

  static String? _getRegexToCancelOverrideUrlLoading(
    InAppWebViewSettings root,
  ) => root.regexToCancelOverrideUrlLoading;

  static InAppWebViewSettings _setRegexToCancelOverrideUrlLoading(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(regexToCancelOverrideUrlLoading: value);

  static bool? _getUseHybridComposition(InAppWebViewSettings root) =>
      root.useHybridComposition;

  static InAppWebViewSettings _setUseHybridComposition(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useHybridComposition: value);

  static bool? _getUseShouldInterceptRequest(InAppWebViewSettings root) =>
      root.useShouldInterceptRequest;

  static InAppWebViewSettings _setUseShouldInterceptRequest(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useShouldInterceptRequest: value);

  static bool? _getUseOnRenderProcessGone(InAppWebViewSettings root) =>
      root.useOnRenderProcessGone;

  static InAppWebViewSettings _setUseOnRenderProcessGone(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnRenderProcessGone: value);

  static Object? _getOverScrollModeWire(InAppWebViewSettings root) =>
      root.overScrollModeWire;

  static InAppWebViewSettings _setOverScrollModeWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(overScrollModeWire: value);

  static bool? _getNetworkAvailable(InAppWebViewSettings root) =>
      root.networkAvailable;

  static InAppWebViewSettings _setNetworkAvailable(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(networkAvailable: value);

  static Object? _getScrollBarStyleWire(InAppWebViewSettings root) =>
      root.scrollBarStyleWire;

  static InAppWebViewSettings _setScrollBarStyleWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(scrollBarStyleWire: value);

  static Object? _getVerticalScrollbarPositionWire(InAppWebViewSettings root) =>
      root.verticalScrollbarPositionWire;

  static InAppWebViewSettings _setVerticalScrollbarPositionWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(verticalScrollbarPositionWire: value);

  static int? _getScrollBarDefaultDelayBeforeFade(InAppWebViewSettings root) =>
      root.scrollBarDefaultDelayBeforeFade;

  static InAppWebViewSettings _setScrollBarDefaultDelayBeforeFade(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(scrollBarDefaultDelayBeforeFade: value);

  static bool? _getScrollbarFadingEnabled(InAppWebViewSettings root) =>
      root.scrollbarFadingEnabled;

  static InAppWebViewSettings _setScrollbarFadingEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(scrollbarFadingEnabled: value);

  static int? _getScrollBarFadeDuration(InAppWebViewSettings root) =>
      root.scrollBarFadeDuration;

  static InAppWebViewSettings _setScrollBarFadeDuration(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(scrollBarFadeDuration: value);

  static RendererPriorityPolicy? _getRendererPriorityPolicy(
    InAppWebViewSettings root,
  ) => root.rendererPriorityPolicy;

  static InAppWebViewSettings _setRendererPriorityPolicy(
    InAppWebViewSettings root,
    RendererPriorityPolicy? value,
  ) => root.copyWith(rendererPriorityPolicy: value);

  static bool? _getDisableDefaultErrorPage(InAppWebViewSettings root) =>
      root.disableDefaultErrorPage;

  static InAppWebViewSettings _setDisableDefaultErrorPage(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disableDefaultErrorPage: value);

  static Object? _getVerticalScrollbarThumbColorWire(
    InAppWebViewSettings root,
  ) => root.verticalScrollbarThumbColorWire;

  static InAppWebViewSettings _setVerticalScrollbarThumbColorWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(verticalScrollbarThumbColorWire: value);

  static Object? _getVerticalScrollbarTrackColorWire(
    InAppWebViewSettings root,
  ) => root.verticalScrollbarTrackColorWire;

  static InAppWebViewSettings _setVerticalScrollbarTrackColorWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(verticalScrollbarTrackColorWire: value);

  static Object? _getHorizontalScrollbarThumbColorWire(
    InAppWebViewSettings root,
  ) => root.horizontalScrollbarThumbColorWire;

  static InAppWebViewSettings _setHorizontalScrollbarThumbColorWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(horizontalScrollbarThumbColorWire: value);

  static Object? _getHorizontalScrollbarTrackColorWire(
    InAppWebViewSettings root,
  ) => root.horizontalScrollbarTrackColorWire;

  static InAppWebViewSettings _setHorizontalScrollbarTrackColorWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(horizontalScrollbarTrackColorWire: value);

  static bool? _getAlgorithmicDarkeningAllowed(InAppWebViewSettings root) =>
      root.algorithmicDarkeningAllowed;

  static InAppWebViewSettings _setAlgorithmicDarkeningAllowed(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(algorithmicDarkeningAllowed: value);

  static bool? _getPaymentRequestEnabled(InAppWebViewSettings root) =>
      root.paymentRequestEnabled;

  static InAppWebViewSettings _setPaymentRequestEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(paymentRequestEnabled: value);

  static Object? _getWebAuthenticationSupportWire(InAppWebViewSettings root) =>
      root.webAuthenticationSupportWire;

  static InAppWebViewSettings _setWebAuthenticationSupportWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(webAuthenticationSupportWire: value);

  static bool? _getEnterpriseAuthenticationAppLinkPolicyEnabled(
    InAppWebViewSettings root,
  ) => root.enterpriseAuthenticationAppLinkPolicyEnabled;

  static InAppWebViewSettings _setEnterpriseAuthenticationAppLinkPolicyEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(enterpriseAuthenticationAppLinkPolicyEnabled: value);

  static Object? _getDefaultVideoPosterWire(InAppWebViewSettings root) =>
      root.defaultVideoPosterWire;

  static InAppWebViewSettings _setDefaultVideoPosterWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(defaultVideoPosterWire: value);

  static Set<String>? _getRequestedWithHeaderOriginAllowList(
    InAppWebViewSettings root,
  ) => root.requestedWithHeaderOriginAllowList;

  static InAppWebViewSettings _setRequestedWithHeaderOriginAllowList(
    InAppWebViewSettings root,
    Set<String>? value,
  ) => root.copyWith(requestedWithHeaderOriginAllowList: value);

  static bool? _getDisallowOverScroll(InAppWebViewSettings root) =>
      root.disallowOverScroll;

  static InAppWebViewSettings _setDisallowOverScroll(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disallowOverScroll: value);

  static bool? _getEnableViewportScale(InAppWebViewSettings root) =>
      root.enableViewportScale;

  static InAppWebViewSettings _setEnableViewportScale(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(enableViewportScale: value);

  static bool? _getSuppressesIncrementalRendering(InAppWebViewSettings root) =>
      root.suppressesIncrementalRendering;

  static InAppWebViewSettings _setSuppressesIncrementalRendering(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(suppressesIncrementalRendering: value);

  static bool? _getAllowsAirPlayForMediaPlayback(InAppWebViewSettings root) =>
      root.allowsAirPlayForMediaPlayback;

  static InAppWebViewSettings _setAllowsAirPlayForMediaPlayback(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsAirPlayForMediaPlayback: value);

  static bool? _getAllowsBackForwardNavigationGestures(
    InAppWebViewSettings root,
  ) => root.allowsBackForwardNavigationGestures;

  static InAppWebViewSettings _setAllowsBackForwardNavigationGestures(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsBackForwardNavigationGestures: value);

  static bool? _getAllowsLinkPreview(InAppWebViewSettings root) =>
      root.allowsLinkPreview;

  static InAppWebViewSettings _setAllowsLinkPreview(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsLinkPreview: value);

  static bool? _getIgnoresViewportScaleLimits(InAppWebViewSettings root) =>
      root.ignoresViewportScaleLimits;

  static InAppWebViewSettings _setIgnoresViewportScaleLimits(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(ignoresViewportScaleLimits: value);

  static bool? _getAllowsInlineMediaPlayback(InAppWebViewSettings root) =>
      root.allowsInlineMediaPlayback;

  static InAppWebViewSettings _setAllowsInlineMediaPlayback(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsInlineMediaPlayback: value);

  static bool? _getAllowsPictureInPictureMediaPlayback(
    InAppWebViewSettings root,
  ) => root.allowsPictureInPictureMediaPlayback;

  static InAppWebViewSettings _setAllowsPictureInPictureMediaPlayback(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowsPictureInPictureMediaPlayback: value);

  static bool? _getIsFraudulentWebsiteWarningEnabled(
    InAppWebViewSettings root,
  ) => root.isFraudulentWebsiteWarningEnabled;

  static InAppWebViewSettings _setIsFraudulentWebsiteWarningEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isFraudulentWebsiteWarningEnabled: value);

  static SelectionGranularity? _getSelectionGranularity(
    InAppWebViewSettings root,
  ) => root.selectionGranularity;

  static InAppWebViewSettings _setSelectionGranularity(
    InAppWebViewSettings root,
    SelectionGranularity? value,
  ) => root.copyWith(selectionGranularity: value);

  static List<DataDetectorTypes>? _getDataDetectorTypes(
    InAppWebViewSettings root,
  ) => root.dataDetectorTypes;

  static InAppWebViewSettings _setDataDetectorTypes(
    InAppWebViewSettings root,
    List<DataDetectorTypes>? value,
  ) => root.copyWith(dataDetectorTypes: value);

  static bool? _getSharedCookiesEnabled(InAppWebViewSettings root) =>
      root.sharedCookiesEnabled;

  static InAppWebViewSettings _setSharedCookiesEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(sharedCookiesEnabled: value);

  static bool? _getAutomaticallyAdjustsScrollIndicatorInsets(
    InAppWebViewSettings root,
  ) => root.automaticallyAdjustsScrollIndicatorInsets;

  static InAppWebViewSettings _setAutomaticallyAdjustsScrollIndicatorInsets(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(automaticallyAdjustsScrollIndicatorInsets: value);

  static bool? _getAccessibilityIgnoresInvertColors(
    InAppWebViewSettings root,
  ) => root.accessibilityIgnoresInvertColors;

  static InAppWebViewSettings _setAccessibilityIgnoresInvertColors(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(accessibilityIgnoresInvertColors: value);

  static ScrollViewDecelerationRate? _getDecelerationRate(
    InAppWebViewSettings root,
  ) => root.decelerationRate;

  static InAppWebViewSettings _setDecelerationRate(
    InAppWebViewSettings root,
    ScrollViewDecelerationRate? value,
  ) => root.copyWith(decelerationRate: value);

  static bool? _getAlwaysBounceVertical(InAppWebViewSettings root) =>
      root.alwaysBounceVertical;

  static InAppWebViewSettings _setAlwaysBounceVertical(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(alwaysBounceVertical: value);

  static bool? _getAlwaysBounceHorizontal(InAppWebViewSettings root) =>
      root.alwaysBounceHorizontal;

  static InAppWebViewSettings _setAlwaysBounceHorizontal(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(alwaysBounceHorizontal: value);

  static bool? _getBouncesHorizontally(InAppWebViewSettings root) =>
      root.bouncesHorizontally;

  static InAppWebViewSettings _setBouncesHorizontally(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(bouncesHorizontally: value);

  static bool? _getBouncesVertically(InAppWebViewSettings root) =>
      root.bouncesVertically;

  static InAppWebViewSettings _setBouncesVertically(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(bouncesVertically: value);

  static bool? _getScrollsToTop(InAppWebViewSettings root) => root.scrollsToTop;

  static InAppWebViewSettings _setScrollsToTop(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(scrollsToTop: value);

  static bool? _getIsPagingEnabled(InAppWebViewSettings root) =>
      root.isPagingEnabled;

  static InAppWebViewSettings _setIsPagingEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isPagingEnabled: value);

  static double? _getMaximumZoomScale(InAppWebViewSettings root) =>
      root.maximumZoomScale;

  static InAppWebViewSettings _setMaximumZoomScale(
    InAppWebViewSettings root,
    double? value,
  ) => root.copyWith(maximumZoomScale: value);

  static double? _getMinimumZoomScale(InAppWebViewSettings root) =>
      root.minimumZoomScale;

  static InAppWebViewSettings _setMinimumZoomScale(
    InAppWebViewSettings root,
    double? value,
  ) => root.copyWith(minimumZoomScale: value);

  static ScrollViewContentInsetAdjustmentBehavior?
  _getContentInsetAdjustmentBehavior(InAppWebViewSettings root) =>
      root.contentInsetAdjustmentBehavior;

  static InAppWebViewSettings _setContentInsetAdjustmentBehavior(
    InAppWebViewSettings root,
    ScrollViewContentInsetAdjustmentBehavior? value,
  ) => root.copyWith(contentInsetAdjustmentBehavior: value);

  static bool? _getIsDirectionalLockEnabled(InAppWebViewSettings root) =>
      root.isDirectionalLockEnabled;

  static InAppWebViewSettings _setIsDirectionalLockEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isDirectionalLockEnabled: value);

  static String? _getMediaType(InAppWebViewSettings root) => root.mediaType;

  static InAppWebViewSettings _setMediaType(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(mediaType: value);

  static double? _getPageZoom(InAppWebViewSettings root) => root.pageZoom;

  static InAppWebViewSettings _setPageZoom(
    InAppWebViewSettings root,
    double? value,
  ) => root.copyWith(pageZoom: value);

  static bool? _getLimitsNavigationsToAppBoundDomains(
    InAppWebViewSettings root,
  ) => root.limitsNavigationsToAppBoundDomains;

  static InAppWebViewSettings _setLimitsNavigationsToAppBoundDomains(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(limitsNavigationsToAppBoundDomains: value);

  static bool? _getUseOnNavigationResponse(InAppWebViewSettings root) =>
      root.useOnNavigationResponse;

  static InAppWebViewSettings _setUseOnNavigationResponse(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useOnNavigationResponse: value);

  static bool? _getApplePayAPIEnabled(InAppWebViewSettings root) =>
      root.applePayAPIEnabled;

  static InAppWebViewSettings _setApplePayAPIEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(applePayAPIEnabled: value);

  static Object? _getAllowingReadAccessToWire(InAppWebViewSettings root) =>
      root.allowingReadAccessToWire;

  static InAppWebViewSettings _setAllowingReadAccessToWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(allowingReadAccessToWire: value);

  static bool? _getDisableLongPressContextMenuOnLinks(
    InAppWebViewSettings root,
  ) => root.disableLongPressContextMenuOnLinks;

  static InAppWebViewSettings _setDisableLongPressContextMenuOnLinks(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disableLongPressContextMenuOnLinks: value);

  static bool? _getDisableInputAccessoryView(InAppWebViewSettings root) =>
      root.disableInputAccessoryView;

  static InAppWebViewSettings _setDisableInputAccessoryView(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(disableInputAccessoryView: value);

  static Object? _getUnderPageBackgroundColorWire(InAppWebViewSettings root) =>
      root.underPageBackgroundColorWire;

  static InAppWebViewSettings _setUnderPageBackgroundColorWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(underPageBackgroundColorWire: value);

  static bool? _getIsTextInteractionEnabled(InAppWebViewSettings root) =>
      root.isTextInteractionEnabled;

  static InAppWebViewSettings _setIsTextInteractionEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isTextInteractionEnabled: value);

  static bool? _getIsSiteSpecificQuirksModeEnabled(InAppWebViewSettings root) =>
      root.isSiteSpecificQuirksModeEnabled;

  static InAppWebViewSettings _setIsSiteSpecificQuirksModeEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isSiteSpecificQuirksModeEnabled: value);

  static bool? _getUpgradeKnownHostsToHTTPS(InAppWebViewSettings root) =>
      root.upgradeKnownHostsToHTTPS;

  static InAppWebViewSettings _setUpgradeKnownHostsToHTTPS(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(upgradeKnownHostsToHTTPS: value);

  static bool? _getIsElementFullscreenEnabled(InAppWebViewSettings root) =>
      root.isElementFullscreenEnabled;

  static InAppWebViewSettings _setIsElementFullscreenEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isElementFullscreenEnabled: value);

  static bool? _getIsFindInteractionEnabled(InAppWebViewSettings root) =>
      root.isFindInteractionEnabled;

  static InAppWebViewSettings _setIsFindInteractionEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isFindInteractionEnabled: value);

  static Object? _getMinimumViewportInsetWire(InAppWebViewSettings root) =>
      root.minimumViewportInsetWire;

  static InAppWebViewSettings _setMinimumViewportInsetWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(minimumViewportInsetWire: value);

  static Object? _getMaximumViewportInsetWire(InAppWebViewSettings root) =>
      root.maximumViewportInsetWire;

  static InAppWebViewSettings _setMaximumViewportInsetWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(maximumViewportInsetWire: value);

  static bool? _getIsInspectable(InAppWebViewSettings root) =>
      root.isInspectable;

  static InAppWebViewSettings _setIsInspectable(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(isInspectable: value);

  static bool? _getShouldPrintBackgrounds(InAppWebViewSettings root) =>
      root.shouldPrintBackgrounds;

  static InAppWebViewSettings _setShouldPrintBackgrounds(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(shouldPrintBackgrounds: value);

  static bool? _getAllowBackgroundAudioPlaying(InAppWebViewSettings root) =>
      root.allowBackgroundAudioPlaying;

  static InAppWebViewSettings _setAllowBackgroundAudioPlaying(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(allowBackgroundAudioPlaying: value);

  static WebViewAssetLoader? _getWebViewAssetLoader(
    InAppWebViewSettings root,
  ) => root.webViewAssetLoader;

  static InAppWebViewSettings _setWebViewAssetLoader(
    InAppWebViewSettings root,
    WebViewAssetLoader? value,
  ) => root.copyWith(webViewAssetLoader: value);

  static String? _getIframeAllow(InAppWebViewSettings root) => root.iframeAllow;

  static InAppWebViewSettings _setIframeAllow(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(iframeAllow: value);

  static bool? _getIframeAllowFullscreen(InAppWebViewSettings root) =>
      root.iframeAllowFullscreen;

  static InAppWebViewSettings _setIframeAllowFullscreen(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(iframeAllowFullscreen: value);

  static Object? _getIframeSandboxWire(InAppWebViewSettings root) =>
      root.iframeSandboxWire;

  static InAppWebViewSettings _setIframeSandboxWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(iframeSandboxWire: value);

  static ReferrerPolicy? _getIframeReferrerPolicy(InAppWebViewSettings root) =>
      root.iframeReferrerPolicy;

  static InAppWebViewSettings _setIframeReferrerPolicy(
    InAppWebViewSettings root,
    ReferrerPolicy? value,
  ) => root.copyWith(iframeReferrerPolicy: value);

  static String? _getIframeName(InAppWebViewSettings root) => root.iframeName;

  static InAppWebViewSettings _setIframeName(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(iframeName: value);

  static String? _getIframeCsp(InAppWebViewSettings root) => root.iframeCsp;

  static InAppWebViewSettings _setIframeCsp(
    InAppWebViewSettings root,
    String? value,
  ) => root.copyWith(iframeCsp: value);

  static bool? _getDismissDialogues(InAppWebViewSettings root) =>
      root.dismissDialogues;

  static InAppWebViewSettings _setDismissDialogues(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(dismissDialogues: value);

  static bool? _getConsoleLogEnabled(InAppWebViewSettings root) =>
      root.consoleLogEnabled;

  static InAppWebViewSettings _setConsoleLogEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(consoleLogEnabled: value);

  static bool? _getPasskeyBridgeEnabled(InAppWebViewSettings root) =>
      root.passkeyBridgeEnabled;

  static InAppWebViewSettings _setPasskeyBridgeEnabled(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(passkeyBridgeEnabled: value);

  static Object? _getInsetsForWebContentToIgnoreWire(
    InAppWebViewSettings root,
  ) => root.insetsForWebContentToIgnoreWire;

  static InAppWebViewSettings _setInsetsForWebContentToIgnoreWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(insetsForWebContentToIgnoreWire: value);

  static bool? _getUseNetworkCapture(InAppWebViewSettings root) =>
      root.useNetworkCapture;

  static InAppWebViewSettings _setUseNetworkCapture(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(useNetworkCapture: value);

  static int? _getNetworkCaptureMaxBodySize(InAppWebViewSettings root) =>
      root.networkCaptureMaxBodySize;

  static InAppWebViewSettings _setNetworkCaptureMaxBodySize(
    InAppWebViewSettings root,
    int? value,
  ) => root.copyWith(networkCaptureMaxBodySize: value);

  static bool? _getNetworkCaptureBodies(InAppWebViewSettings root) =>
      root.networkCaptureBodies;

  static InAppWebViewSettings _setNetworkCaptureBodies(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(networkCaptureBodies: value);

  static bool? _getNetworkCaptureBinaryBodies(InAppWebViewSettings root) =>
      root.networkCaptureBinaryBodies;

  static InAppWebViewSettings _setNetworkCaptureBinaryBodies(
    InAppWebViewSettings root,
    bool? value,
  ) => root.copyWith(networkCaptureBinaryBodies: value);

  static List<String>? _getNetworkCaptureUrlPatterns(
    InAppWebViewSettings root,
  ) => root.networkCaptureUrlPatterns;

  static InAppWebViewSettings _setNetworkCaptureUrlPatterns(
    InAppWebViewSettings root,
    List<String>? value,
  ) => root.copyWith(networkCaptureUrlPatterns: value);

  static Object? _getNetworkCaptureUrlPatternTypeWire(
    InAppWebViewSettings root,
  ) => root.networkCaptureUrlPatternTypeWire;

  static InAppWebViewSettings _setNetworkCaptureUrlPatternTypeWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(networkCaptureUrlPatternTypeWire: value);

  static Object? _getNetworkCaptureResourceTypesWire(
    InAppWebViewSettings root,
  ) => root.networkCaptureResourceTypesWire;

  static InAppWebViewSettings _setNetworkCaptureResourceTypesWire(
    InAppWebViewSettings root,
    Object? value,
  ) => root.copyWith(networkCaptureResourceTypesWire: value);

  static List<String>? _getNetworkCaptureMimeTypes(InAppWebViewSettings root) =>
      root.networkCaptureMimeTypes;

  static InAppWebViewSettings _setNetworkCaptureMimeTypes(
    InAppWebViewSettings root,
    List<String>? value,
  ) => root.copyWith(networkCaptureMimeTypes: value);

  static NetworkCaptureController? _getNetworkCapture(
    InAppWebViewSettings root,
  ) => root.networkCapture;

  static InAppWebViewSettings _setNetworkCapture(
    InAppWebViewSettings root,
    NetworkCaptureController? value,
  ) => root.copyWith(networkCapture: value);
}
