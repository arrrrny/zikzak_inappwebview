// Migrated from @ExchangeableObject codegen by zorphy_migrator — hand-written
// entity (the migrator flagged the custom @ExchangeableObjectProperty
// deserializer as manual): X509Certificate data deserializer + int-wire
// persistence glue replicate the old wire.

import 'dart:typed_data';

import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../x509_certificate/x509_certificate.dart';
import '../enums/url_credential_persistence.dart';

part 'url_credential.zorphy.dart';

///Class that represents a server or client credential.
abstract interface class _$URLCredentialRich {
  List<X509Certificate>? get certificates;
  URLCredentialPersistence? get persistence;
}

@ZorphyValue()
abstract class $URLCredential implements _$URLCredentialRich {
  ///The credential’s user name.
  String? get username;

  ///The credential’s password.
  String? get password;

  ///The intermediate certificates of the credential, if it is a client certificate credential.
  @ZorphyField(wireName: 'certificates')
  Object? get certificatesWire;

  @override
  List<X509Certificate>? get certificates => _certificatesFromJson(certificatesWire);

  ///The credential’s persistence setting.
  @ZorphyField(wireName: 'persistence')
  Object? get persistenceWire;

  @override
  URLCredentialPersistence? get persistence => _persistenceFromJson(persistenceWire);
}

List<X509Certificate>? _certificatesFromJson(Object? value) {
  if (value is! List) return null;
  final certificates = <X509Certificate>[];
  for (final data in value) {
    try {
      certificates.add(X509Certificate.fromData(data: data as Uint8List));
    } catch (e, stacktrace) {
      print(e);
      print(stacktrace);
    }
  }
  return certificates;
}

URLCredentialPersistence? _persistenceFromJson(Object? value) {
  if (value is! int) return null;
  return value >= 0 && value < URLCredentialPersistence.values.length
      ? URLCredentialPersistence.values[value]
      : null;
}

