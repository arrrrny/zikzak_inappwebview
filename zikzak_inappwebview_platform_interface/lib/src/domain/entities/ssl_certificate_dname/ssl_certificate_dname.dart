import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../ssl_certificate/ssl_certificate.dart';

part 'ssl_certificate_dname.zorphy.dart';

///Distinguished name helper class. Used by [SslCertificate].
@ZorphyValue()
abstract class $SslCertificateDName {
  const $SslCertificateDName({this.CName = "", this.DName = "", this.OName = "", this.UName = ""});

  ///Common-name (CN) component of the name
  final String? CName;

  ///Distinguished name (normally includes CN, O, and OU names)
  final String? DName;

  ///Organization (O) component of the name
  final String? OName;

  ///Organizational Unit (OU) component of the name
  final String? UName;
}