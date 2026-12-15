// Migrated from @ExchangeableObject codegen by zorphy_migrator — post-processed
// for zikzak_inappwebview: int-wire action enum glue + fork default.

import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../enums/server_trust_auth_response_action.dart';

part 'server_trust_auth_response.zorphy.dart';

///Class that represents the response used by the [PlatformWebViewCreationParams.onReceivedServerTrustAuthRequest] event.
abstract interface class _$ServerTrustAuthResponseRich {
  ServerTrustAuthResponseAction? get action;
}

@ZorphyValue()
abstract class $ServerTrustAuthResponse implements _$ServerTrustAuthResponseRich {
  ///Indicate the [ServerTrustAuthResponseAction] to take in response of the server trust authentication challenge.
  @ZorphyField(wireName: 'action')
  Object? get actionWire;

  @override
  ServerTrustAuthResponseAction? get action => actionWire == null ? ServerTrustAuthResponseAction.CANCEL : _actionFromJson(actionWire);
}

ServerTrustAuthResponseAction? _actionFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < ServerTrustAuthResponseAction.values.length
      ? ServerTrustAuthResponseAction.values[value]
      : null;
}

