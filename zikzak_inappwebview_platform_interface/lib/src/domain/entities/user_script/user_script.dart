import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../types/content_world.dart';
import '../enums/user_script_injection_time.dart';
import '../platform_webview_feature/platform_webview_feature.dart';

part 'user_script.zorphy.dart';

///Class that represents a script that the `WebView` injects into the web page.
abstract interface class _$UserScriptRich {
  ContentWorld? get contentWorld;
  UserScriptInjectionTime get injectionTime;
}

@ZorphyValue()
abstract class $UserScript implements _$UserScriptRich {
  const $UserScript({this.allowedOriginRules = const {'*'}, this.forMainFrameOnly = true});

  ///A set of matching rules for the allowed origins.
  ///
  ///**NOTE**: available only on Android and only if [WebViewFeature.DOCUMENT_START_SCRIPT] feature is supported.
  final Set<String> allowedOriginRules;

  ///A scope of execution in which to evaluate the script to prevent conflicts between different scripts.
  ///For more information about content worlds, see [ContentWorld].
  @ZorphyField(wireName: 'contentWorld')
  Object? get contentWorldWire;

  @override
  ContentWorld? get contentWorld => _contentWorldFromJson(contentWorldWire);

  ///A Boolean value that indicates whether to inject the script into the main frame.
  ///Specify true to inject the script only into the main frame, or false to inject it into all frames.
  ///The default value is `true`.
  ///
  ///**NOTE**: available only on iOS and MacOS.
  final bool forMainFrameOnly;

  ///The script’s group name.
  String? get groupName;

  ///The time at which to inject the script into the `WebView`.
  @ZorphyField(wireName: 'injectionTime')
  Object? get injectionTimeWire;

  @override
  UserScriptInjectionTime get injectionTime => _injectionTimeFromJson(injectionTimeWire);

  ///The script’s source code.
  String get source;
}

ContentWorld? _contentWorldFromJson(Object? value) => value == null
    ? ContentWorld.PAGE
    : ContentWorld.world(name: (value as Map)['name'] as String);

UserScriptInjectionTime _injectionTimeFromJson(Object? value) =>
    UserScriptInjectionTime.values[value as int];

