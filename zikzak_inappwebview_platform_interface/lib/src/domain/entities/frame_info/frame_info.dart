// Migrated from @ExchangeableObject codegen by zorphy_migrator — post-processed
// for zikzak_inappwebview: sibling-entity (URLRequest/SecurityOrigin) wire glue.

import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../url_request/url_request.dart';
import '../security_origin/security_origin.dart';

part 'frame_info.zorphy.dart';

///An object that contains information about a frame on a webpage.
abstract interface class _$FrameInfoRich {
  URLRequest? get request;
  SecurityOrigin? get securityOrigin;
}

@ZorphyValue()
abstract class $FrameInfo implements _$FrameInfoRich {
  ///A Boolean value indicating whether the frame is the web site's main frame or a subframe.
  bool get isMainFrame;

  ///The frame’s current request.
  @ZorphyField(wireName: 'request')
  Object? get requestWire;

  @override
  URLRequest? get request => _requestFromJson(requestWire);

  ///The frame’s security origin.
  @ZorphyField(wireName: 'securityOrigin')
  Object? get securityOriginWire;

  @override
  SecurityOrigin? get securityOrigin => _securityOriginFromJson(securityOriginWire);
}

URLRequest? _requestFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : URLRequest.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

SecurityOrigin? _securityOriginFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : SecurityOrigin.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

