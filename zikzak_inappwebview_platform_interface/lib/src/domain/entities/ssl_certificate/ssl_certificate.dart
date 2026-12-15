// Hand-written (migration skip/fork — see PROGRESS.md migration map):
// SslCertificate carries custom platform-dependent deserialization (iOS
// parses the X509Certificate data; Android reads the map fields directly)
// that Zorphy value objects cannot express. Plain Dart class with an
// identical public API and wire format to the old codegen.

import '../../../util.dart';
import '../../../x509_certificate/x509_certificate.dart';
import '../../../x509_certificate/asn1_distinguished_names.dart';

import '../ssl_certificate_dname/ssl_certificate_dname.dart';

///Represents an SSL certificate.
class SslCertificate {
  ///Name of the entity this certificate is issued by.
  SslCertificateDName? issuedBy;

  ///Name of the entity this certificate is issued to.
  SslCertificateDName? issuedTo;

  ///Not-after date from the validity period.
  DateTime? validNotAfterDate;

  ///Not-before date from the validity period.
  DateTime? validNotBeforeDate;

  ///The original source certificate, if available.
  X509Certificate? x509Certificate;

  SslCertificate({
    this.issuedBy,
    this.issuedTo,
    this.validNotAfterDate,
    this.validNotBeforeDate,
    this.x509Certificate,
  });

  ///Gets a possible [SslCertificate] instance from a [Map] value.
  static SslCertificate? fromMap(Map<String, dynamic>? map) {
    if (map == null) {
      return null;
    }

    X509Certificate? x509Certificate;
    try {
      x509Certificate = X509Certificate.fromData(data: map["x509Certificate"]);
    } catch (e, stacktrace) {
      print(e);
      print(stacktrace);
    }

    if (Util.isIOS) {
      if (x509Certificate != null) {
        return SslCertificate(
          issuedBy: SslCertificateDName.fromTrusted(
            CName:
                x509Certificate.issuer(
                  dn: ASN1DistinguishedNames.COMMON_NAME,
                ) ??
                "",
            DName: x509Certificate.issuerDistinguishedName ?? "",
            OName:
                x509Certificate.issuer(
                  dn: ASN1DistinguishedNames.ORGANIZATION_NAME,
                ) ??
                "",
            UName:
                x509Certificate.issuer(
                  dn: ASN1DistinguishedNames.ORGANIZATIONAL_UNIT_NAME,
                ) ??
                "",
          ),
          issuedTo: SslCertificateDName.fromTrusted(
            CName:
                x509Certificate.subject(
                  dn: ASN1DistinguishedNames.COMMON_NAME,
                ) ??
                "",
            DName: x509Certificate.subjectDistinguishedName ?? "",
            OName:
                x509Certificate.subject(
                  dn: ASN1DistinguishedNames.ORGANIZATION_NAME,
                ) ??
                "",
            UName:
                x509Certificate.subject(
                  dn: ASN1DistinguishedNames.ORGANIZATIONAL_UNIT_NAME,
                ) ??
                "",
          ),
          validNotAfterDate: x509Certificate.notAfter,
          validNotBeforeDate: x509Certificate.notBefore,
          x509Certificate: x509Certificate,
        );
      }
      return null;
    }

    return SslCertificate(
      issuedBy: map["issuedBy"] != null
          // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
          ? SslCertificateDName.fromWire(
              map["issuedBy"]!.cast<String, dynamic>(),
            ).getOrThrow()
          : null,
      issuedTo: map["issuedTo"] != null
          // Trust boundary policy: strict — a malformed native payload surfaces via getOrThrow().
          ? SslCertificateDName.fromWire(
              map["issuedTo"]!.cast<String, dynamic>(),
            ).getOrThrow()
          : null,
      validNotAfterDate: map["validNotAfterDate"] != null
          ? DateTime.fromMillisecondsSinceEpoch(map["validNotAfterDate"])
          : null,
      validNotBeforeDate: map["validNotBeforeDate"] != null
          ? DateTime.fromMillisecondsSinceEpoch(map["validNotBeforeDate"])
          : null,
      x509Certificate: x509Certificate,
    );
  }

  ///Converts instance to a map.
  Map<String, dynamic> toMap() {
    return {
      "issuedBy": issuedBy?.toWire(),
      "issuedTo": issuedTo?.toWire(),
      "validNotAfterDate": validNotAfterDate?.millisecondsSinceEpoch,
      "validNotBeforeDate": validNotBeforeDate?.millisecondsSinceEpoch,
      "x509Certificate": x509Certificate?.toMap(),
    };
  }

  ///Converts instance to a map.
  Map<String, dynamic> toJson() {
    return toMap();
  }
}
