// Migrated from @ExchangeableObject codegen by zorphy_migrator — post-processed
// for zikzak_inappwebview: flattened super-fields (the fork wire format for
// CreateWindowAction extends NavigationAction) + sibling-entity and
// platform-native NavigationType wire glue.

import 'package:flutter/foundation.dart';
import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../window_features/window_features.dart';
import '../url_request/url_request.dart';
import '../frame_info/frame_info.dart';
import '../enums/navigation_type.dart';

part 'create_window_action.zorphy.dart';

///Class that represents the navigation request used by the [PlatformWebViewCreationParams.onCreateWindow] event.
abstract interface class _$CreateWindowActionRich {
  WindowFeatures? get windowFeatures;
  URLRequest get request;
  NavigationType? get navigationType;
  FrameInfo? get sourceFrame;
  FrameInfo? get targetFrame;
}

@ZorphyValue()
abstract class $CreateWindowAction implements _$CreateWindowActionRich {
  ///The window id. Used by `WebView` to create a new WebView.
  int get windowId;

  ///Indicates if the new window should be a dialog, rather than a full-size window.
  bool? get isDialog;

  ///Window features requested by the webpage.
  @ZorphyField(wireName: 'windowFeatures')
  Object? get windowFeaturesWire;

  @override
  WindowFeatures? get windowFeatures => _windowFeaturesFromJson(windowFeaturesWire);
  @ZorphyField(wireName: 'request')
  Object? get requestWire;

  @override
  URLRequest get request => _requestFromJson(requestWire);
  bool get isForMainFrame;
  bool? get hasGesture;
  bool? get isRedirect;
  @ZorphyField(wireName: 'navigationType')
  Object? get navigationTypeWire;

  @override
  NavigationType? get navigationType => _navigationTypeFromJson(navigationTypeWire);
  @ZorphyField(wireName: 'sourceFrame')
  Object? get sourceFrameWire;

  @override
  FrameInfo? get sourceFrame => _sourceFrameFromJson(sourceFrameWire);
  @ZorphyField(wireName: 'targetFrame')
  Object? get targetFrameWire;

  @override
  FrameInfo? get targetFrame => _targetFrameFromJson(targetFrameWire);
}

WindowFeatures? _windowFeaturesFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : WindowFeatures.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

URLRequest _requestFromJson(Object? value) =>
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    URLRequest.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

FrameInfo? _sourceFrameFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : FrameInfo.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

FrameInfo? _targetFrameFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : FrameInfo.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

///NavigationType wire values are platform-dependent (the old
///ExchangeableEnum codegen dispatched on `defaultTargetPlatform`): iOS/macOS
///send the `WKNavigationType` raw values, Windows sends the WebView2
///navigation-kind ints, Android sends nothing. These helpers replicate the
///old `toNativeValue`/`fromNativeValue` switch so the wire is unchanged.
NavigationType? _navigationTypeFromJson(Object? value) {
  if (value is String) {
    for (final type in NavigationType.values) {
      if (type.name == value) return type;
    }
    return null;
  }
  if (value is int) {
    switch (defaultTargetPlatform) {
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return switch (value) {
          0 => NavigationType.LINK_ACTIVATED,
          1 => NavigationType.FORM_SUBMITTED,
          2 => NavigationType.BACK_FORWARD,
          3 => NavigationType.RELOAD,
          4 => NavigationType.FORM_RESUBMITTED,
          -1 => NavigationType.OTHER,
          _ => null,
        };
      case TargetPlatform.windows:
        return switch (value) {
          0 => NavigationType.LINK_ACTIVATED,
          1 => NavigationType.BACK_FORWARD,
          2 => NavigationType.RELOAD,
          3 => NavigationType.OTHER,
          _ => null,
        };
      default:
        return null;
    }
  }
  return null;
}

