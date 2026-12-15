import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../enums/in_app_webview_hit_test_result_type.dart';

part 'in_app_webview_hit_test_result.zorphy.dart';

///Class that represents the hit result for hitting an HTML elements.
abstract interface class _$InAppWebViewHitTestResultRich {
  InAppWebViewHitTestResultType? get type;
}

@ZorphyValue()
abstract class $InAppWebViewHitTestResult implements _$InAppWebViewHitTestResultRich {
  ///The type of the hit test result.
  @ZorphyField(wireName: 'type')
  Object? get typeWire;

  @override
  InAppWebViewHitTestResultType? get type => _typeFromJson(typeWire);

  ///Additional type-dependant information about the result.
  String? get extra;
}

InAppWebViewHitTestResultType? _typeFromJson(Object? value) =>
    inAppWebViewHitTestResultTypeFromWire(value);

