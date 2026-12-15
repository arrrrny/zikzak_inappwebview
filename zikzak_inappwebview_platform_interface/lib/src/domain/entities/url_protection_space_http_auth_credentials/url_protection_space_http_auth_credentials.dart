// Migrated from @ExchangeableObject codegen by zorphy_migrator — post-processed
// for zikzak_inappwebview: sibling-entity (URLProtectionSpace + URLCredential
// list) wire glue.

import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../url_protection_space/url_protection_space.dart';
import '../url_credential/url_credential.dart';
import '../../../platform_http_auth_credentials_database.dart';

part 'url_protection_space_http_auth_credentials.zorphy.dart';

///Class that represents a [URLProtectionSpace] with all of its [URLCredential]s.
///It used by [PlatformHttpAuthCredentialDatabase.getAllAuthCredentials].
abstract interface class _$URLProtectionSpaceHttpAuthCredentialsRich {
  URLProtectionSpace? get protectionSpace;
  List<URLCredential>? get credentials;
}

@ZorphyValue()
abstract class $URLProtectionSpaceHttpAuthCredentials implements _$URLProtectionSpaceHttpAuthCredentialsRich {
  ///The protection space.
  @ZorphyField(wireName: 'protectionSpace')
  Object? get protectionSpaceWire;

  @override
  URLProtectionSpace? get protectionSpace => _protectionSpaceFromJson(protectionSpaceWire);

  ///The list of all its http authentication credentials.
  @ZorphyField(wireName: 'credentials')
  Object? get credentialsWire;

  @override
  List<URLCredential>? get credentials => _credentialsFromJson(credentialsWire);
}

URLProtectionSpace? _protectionSpaceFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : URLProtectionSpace.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

List<URLCredential>? _credentialsFromJson(Object? value) {
  if (value is! List) return null;
  return value
      // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
      .map((e) => URLCredential.fromWire((e as Map).cast<String, dynamic>()).getOrThrow())
      .toList();
}

