// Migrated from @ExchangeableObject codegen by zorphy_migrator — hand-written
// entity (the migrator flagged the custom @ExchangeableObjectProperty
// deserializer + SslCertificate reference as manual): X509Certificate data
// deserializer, string-wire enum lookups, and the hand-written SslCertificate
// glue replicate the old wire.

import 'dart:typed_data';

import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../x509_certificate/x509_certificate.dart';
import '../enums/url_protection_space_proxy_type.dart';
import '../enums/url_protection_space_authentication_method.dart';
import '../ssl_error/ssl_error.dart';
import '../ssl_certificate/ssl_certificate.dart';

part 'url_protection_space.zorphy.dart';

///Class that represents the physical properties of a server.
abstract interface class _$URLProtectionSpaceRich {
  SslCertificate? get sslCertificate;
  SslError? get sslError;
  URLProtectionSpaceProxyType? get proxyType;
  List<X509Certificate>? get distinguishedNames;
  URLProtectionSpaceAuthenticationMethod? get authenticationMethod;
}


@ZorphyValue()
abstract class $URLProtectionSpace implements _$URLProtectionSpaceRich {
  ///The hostname of the server.
  String get host;

  ///The protocol of the server - e.g. "http", "ftp", "https".
  String? get protocol;

  ///A string indicating a protocol-specific subdivision of a single host.
  ///For http and https, this maps to the realm string in http authentication challenges.
  ///For many other protocols it is unused.
  String? get realm;

  ///The port of the server.
  int? get port;

  ///The SSL certificate used.
  @ZorphyField(wireName: 'sslCertificate')
  Object? get sslCertificateWire;

  @override
  SslCertificate? get sslCertificate => _sslCertificateFromJson(sslCertificateWire);

  ///The SSL Error associated.
  @ZorphyField(wireName: 'sslError')
  Object? get sslErrorWire;

  @override
  SslError? get sslError => _sslErrorFromJson(sslErrorWire);

  ///The authentication method used by the receiver.
  @ZorphyField(wireName: 'authenticationMethod')
  Object? get authenticationMethodWire;

  URLProtectionSpaceAuthenticationMethod? get authenticationMethod =>
      _authenticationMethodFromJson(authenticationMethodWire);

  ///The acceptable certificate-issuing authorities for client certificate authentication.
  ///This value is `null` if the authentication method of the protection space is not client certificate.
  ///The returned issuing authorities are encoded with Distinguished Encoding Rules (DER).
  @ZorphyField(wireName: 'distinguishedNames')
  Object? get distinguishedNamesWire;

  @override
  List<X509Certificate>? get distinguishedNames => _distinguishedNamesFromJson(distinguishedNamesWire);

  ///The proxy type of this protection space.
  @ZorphyField(wireName: 'proxyType')
  Object? get proxyTypeWire;

  @override
  URLProtectionSpaceProxyType? get proxyType => _proxyTypeFromJson(proxyTypeWire);

  ///A Boolean value indicating whether the credentials must be sent securely.
  bool? get receivesCredentialSecurely;
}

SslCertificate? _sslCertificateFromJson(Object? value) => value == null
    ? null
    : SslCertificate.fromMap((value as Map).cast<String, dynamic>());

SslError? _sslErrorFromJson(Object? value) => value == null
    ? null
    // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
    : SslError.fromWire((value as Map).cast<String, dynamic>()).getOrThrow();

///URLProtectionSpaceAuthenticationMethod wire values are the NSURL strings
///(the old `_value`), which differ from the member names — lookup by value.
URLProtectionSpaceAuthenticationMethod? _authenticationMethodFromJson(
    Object? value) {
  if (value is! String) return null;
  return _authenticationMethodWire[value];
}

const _authenticationMethodWire =
    <String, URLProtectionSpaceAuthenticationMethod>{
      'NSURLAuthenticationMethodClientCertificate':
              .NSURL_AUTHENTICATION_METHOD_CLIENT_CERTIFICATE,
      'NSURLAuthenticationMethodNegotiate':
              .NSURL_AUTHENTICATION_METHOD_NEGOTIATE,
      'NSURLAuthenticationMethodNTLM': URLProtectionSpaceAuthenticationMethod
          .NSURL_AUTHENTICATION_METHOD_NTLM,
      'NSURLAuthenticationMethodServerTrust':
              .NSURL_AUTHENTICATION_METHOD_SERVER_TRUST,
    };

List<X509Certificate>? _distinguishedNamesFromJson(Object? value) {
  if (value is! List) return null;
  final distinguishedNames = <X509Certificate>[];
  for (final data in value) {
    try {
      distinguishedNames.add(X509Certificate.fromData(data: data as Uint8List));
    } catch (e, stacktrace) {
      print(e);
      print(stacktrace);
    }
  }
  return distinguishedNames;
}

///URLProtectionSpaceProxyType wire values are the NSURL strings (the old
///`_nativeValue`), which differ from the member names — lookup by value.
const _proxyTypeWire = <String, URLProtectionSpaceProxyType>{
  'NSURLProtectionSpaceHTTPProxy':
      URLProtectionSpaceProxyType.URL_PROTECTION_SPACE_HTTP_PROXY,
  'NSURLProtectionSpaceHTTPSProxy':
      URLProtectionSpaceProxyType.URL_PROTECTION_SPACE_HTTPS_PROXY,
  'NSURLProtectionSpaceFTPProxy':
      URLProtectionSpaceProxyType.URL_PROTECTION_SPACE_FTP_PROXY,
  'NSURLProtectionSpaceSOCKSProxy':
      URLProtectionSpaceProxyType.URL_PROTECTION_SPACE_SOCKS_PROXY,
};

URLProtectionSpaceProxyType? _proxyTypeFromJson(Object? value) =>
    value is String ? _proxyTypeWire[value] : null;

