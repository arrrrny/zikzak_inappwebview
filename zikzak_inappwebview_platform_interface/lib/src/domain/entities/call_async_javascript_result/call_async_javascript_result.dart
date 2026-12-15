import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'call_async_javascript_result.zorphy.dart';

abstract interface class _$CallAsyncJavaScriptResultRich {
  dynamic get value;
}

///Class that represents either a success or a failure, including an associated value in each case for [PlatformInAppWebViewController.callAsyncJavaScript].
@ZorphyValue()
abstract class $CallAsyncJavaScriptResult
    implements _$CallAsyncJavaScriptResultRich {
  ///It contains the success value.
  @ZorphyField(wireName: 'value')
  Object? get valueWire;

  @override
  dynamic get value => valueWire;

  ///It contains the failure value.
  String? get error;
}
