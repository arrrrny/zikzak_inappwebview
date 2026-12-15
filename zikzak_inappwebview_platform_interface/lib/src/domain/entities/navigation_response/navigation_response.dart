// Migrated from @ExchangeableObject codegen by zorphy_migrator — post-processed
// for zikzak_inappwebview: sibling-entity (URLResponse) wire glue.

import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../url_response/url_response.dart';

part 'navigation_response.zorphy.dart';

///Class that represents the navigation response used by the [PlatformWebViewCreationParams.onNavigationResponse] event.
abstract interface class _$NavigationResponseRich {
  URLResponse? get response;
}

@ZorphyValue()
abstract class $NavigationResponse implements _$NavigationResponseRich {
  ///The URL for the response.
  @ZorphyField(wireName: 'response')
  Object? get responseWire;

  @override
  URLResponse? get response => _responseFromJson(responseWire);

  ///A Boolean value that indicates whether the response targets the web view’s main frame.
  bool get isForMainFrame;

  ///A Boolean value that indicates whether WebKit is capable of displaying the response’s MIME type natively.
  bool get canShowMIMEType;
}

URLResponse? _responseFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : URLResponse.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

