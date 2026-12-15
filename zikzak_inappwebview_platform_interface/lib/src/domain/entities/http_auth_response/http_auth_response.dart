// Migrated from @ExchangeableObject codegen by zorphy_migrator — post-processed
// for zikzak_inappwebview: int-wire action enum glue + fork defaults.

import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../enums/http_auth_response_action.dart';

part 'http_auth_response.zorphy.dart';

///Class that represents the response used by the [PlatformWebViewCreationParams.onReceivedHttpAuthRequest] event.
abstract interface class _$HttpAuthResponseRich {
  HttpAuthResponseAction? get action;
}

@ZorphyValue()
abstract class $HttpAuthResponse implements _$HttpAuthResponseRich {
  const $HttpAuthResponse({this.username = "", this.password = "", this.permanentPersistence = false});

  ///Represents the username used for the authentication if the [action] corresponds to [HttpAuthResponseAction.PROCEED]
  final String username;

  ///Represents the password used for the authentication if the [action] corresponds to [HttpAuthResponseAction.PROCEED]
  final String password;

  ///Indicate if the given credentials need to be saved permanently.
  final bool permanentPersistence;

  ///Indicate the [HttpAuthResponseAction] to take in response of the authentication challenge.
  @ZorphyField(wireName: 'action')
  Object? get actionWire;

  @override
  HttpAuthResponseAction? get action => actionWire == null ? HttpAuthResponseAction.CANCEL : _actionFromJson(actionWire);
}

HttpAuthResponseAction? _actionFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < HttpAuthResponseAction.values.length
      ? HttpAuthResponseAction.values[value]
      : null;
}

