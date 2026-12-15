import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../web_uri.dart';
import '../enums/proxy_scheme_filter.dart';

part 'proxy_rule.zorphy.dart';

///Class that holds a scheme filter and a proxy URL.
abstract interface class _$ProxyRuleRich {
  WebUri get url;
  ProxySchemeFilter? get schemeFilter;
}

@ZorphyValue()
abstract class $ProxyRule implements _$ProxyRuleRich {
  ///Represents the proxy URL.
  @ZorphyField(wireName: 'url')
  Object? get urlWire;

  @override
  WebUri get url => _urlFromJson(urlWire);

  ///Represents the scheme filter.
  @ZorphyField(wireName: 'schemeFilter')
  Object? get schemeFilterWire;

  @override
  ProxySchemeFilter? get schemeFilter => _schemeFilterFromJson(schemeFilterWire);
}

WebUri _urlFromJson(Object? value) => WebUri(value as String);

ProxySchemeFilter? _schemeFilterFromJson(Object? value) =>
    proxySchemeFilterFromWire(value);

