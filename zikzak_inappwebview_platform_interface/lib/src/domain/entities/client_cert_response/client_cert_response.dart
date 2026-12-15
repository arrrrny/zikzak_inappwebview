// Migrated from @ExchangeableObject codegen by zorphy_migrator — hand-written
// entity (the migrator flagged the custom @ExchangeableObjectConstructor as
// manual): fork constructor defaults are preserved via @JsonKey
// defaultValue; the constructor asserts (dev-time validation only) are
// dropped.

import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../enums/client_cert_response_action.dart';

part 'client_cert_response.zorphy.dart';

///Class that represents the response used by the [PlatformWebViewCreationParams.onReceivedClientCertRequest] event.
abstract interface class _$ClientCertResponseRich {
  ClientCertResponseAction? get action;
}

@ZorphyValue()
abstract class $ClientCertResponse implements _$ClientCertResponseRich {
  const $ClientCertResponse({this.certificatePassword = "", this.keyStoreType = "PKCS12"});

  ///The file path of the certificate to use.
  String get certificatePath;

  ///The certificate password.
  final String? certificatePassword;

  ///An Android-specific property used by Java [KeyStore](https://developer.android.com/reference/java/security/KeyStore) class to get the instance.
  final String? keyStoreType;

  ///Indicate the [ClientCertResponseAction] to take in response of the client certificate challenge.
  @ZorphyField(wireName: 'action')
  Object? get actionWire;

  @override
  ClientCertResponseAction? get action => actionWire == null ? ClientCertResponseAction.CANCEL : _actionFromJson(actionWire);
}

ClientCertResponseAction? _actionFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < ClientCertResponseAction.values.length
      ? ClientCertResponseAction.values[value]
      : null;
}

