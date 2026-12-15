import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../platform_cookie_manager.dart';
import '../enums/http_cookie_same_site_policy.dart';

part 'cookie.zorphy.dart';

///Class that represents a cookie returned by the [PlatformCookieManager].
abstract interface class _$CookieRich {
  HTTPCookieSameSitePolicy? get sameSite;
  dynamic get value;
}

@ZorphyValue()
abstract class $Cookie implements _$CookieRich {
  ///The cookie name.
  String get name;

  ///The cookie value.
  @ZorphyField(wireName: 'value')
  Object? get valueWire;

  @override
  dynamic get value => valueWire;

  ///The cookie expiration date in milliseconds.
  int? get expiresDate;

  ///Indicates if the cookie is a session only cookie.
  bool? get isSessionOnly;

  ///The cookie domain.
  String? get domain;

  ///The cookie same site policy.
  @ZorphyField(wireName: 'sameSite')
  Object? get sameSiteWire;

  @override
  HTTPCookieSameSitePolicy? get sameSite => _sameSiteFromJson(sameSiteWire);

  ///Indicates if the cookie is secure or not.
  bool? get isSecure;

  ///Indicates if the cookie is a http only cookie.
  bool? get isHttpOnly;

  ///The cookie path.
  String? get path;
}

HTTPCookieSameSitePolicy? _sameSiteFromJson(Object? value) =>
    httpCookieSameSitePolicyFromWire(value);

