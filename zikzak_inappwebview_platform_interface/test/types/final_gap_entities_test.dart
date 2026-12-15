// Public-API regression tests for the last uncovered valueObjects + enums:
// css_link_html_tag_attributes, the js-dialogue requests (before-unload /
// confirm / prompt), pdf_configuration, ssl_certificate_dname,
// url_protection_space_http_auth_credentials, and the CustomTabs enums.
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

void main() {
  group('CSSLinkHtmlTagAttributes', () {
    test('wire + round-trip', () {
      final a = CSSLinkHtmlTagAttributes.fromTrusted(
        id: 'l1',
        media: 'screen',
        crossOriginWire: 'anonymous',
        integrity: 'sha256-x',
        referrerPolicyWire: 'origin',
        disabled: true,
        alternate: false,
        title: 't',
      );
      final map = a.toJson();
      expect(map['id'], 'l1');
      expect(map['media'], 'screen');
      expect(map['crossOrigin'], 'anonymous');
      expect(map['integrity'], 'sha256-x');
      expect(map['referrerPolicy'], 'origin');
      expect(map['disabled'], true);
      expect(map['alternate'], false);
      expect(map['title'], 't');
      final back = CSSLinkHtmlTagAttributes.fromWire(map).getOrThrow();
      expect(back.crossOrigin, CrossOrigin.ANONYMOUS);
      expect(back.referrerPolicy, ReferrerPolicy.ORIGIN);
      expect(back.id, 'l1');
    });
  });

  group('JsBeforeUnloadRequest', () {
    test('wire + round-trip', () {
      final r = JsBeforeUnloadRequest.fromTrusted(
        urlWire:  WebUri('https://a.dev/').toString(),
        message: 'leave?',
      );
      expect(r.toJson(), {'url': 'https://a.dev/', 'message': 'leave?'});
      final back = JsBeforeUnloadRequest.fromWire(r.toJson()).getOrThrow();
      expect(back.url?.toString(), 'https://a.dev/');
      expect(back.message, 'leave?');
    });
  });

  group('JsConfirmRequest', () {
    test('wire + round-trip', () {
      final r = JsConfirmRequest.fromTrusted(
        urlWire:  WebUri('https://a.dev/').toString(),
        message: 'ok?',
        isMainFrame: true,
      );
      expect(r.toJson(), {
        'url': 'https://a.dev/',
        'message': 'ok?',
        'isMainFrame': true,
      });
      final back = JsConfirmRequest.fromWire(r.toJson()).getOrThrow();
      expect(back.isMainFrame, true);
      expect(back.message, 'ok?');
    });
  });

  group('JsPromptRequest', () {
    test('wire + round-trip', () {
      final r = JsPromptRequest.fromTrusted(
        urlWire:  WebUri('https://a.dev/').toString(),
        message: 'value?',
        defaultValue: 'd',
        isMainFrame: false,
      );
      expect(r.toJson(), {
        'url': 'https://a.dev/',
        'message': 'value?',
        'defaultValue': 'd',
        'isMainFrame': false,
      });
      final back = JsPromptRequest.fromWire(r.toJson()).getOrThrow();
      expect(back.defaultValue, 'd');
      expect(back.isMainFrame, false);
    });
  });

  group('PDFConfiguration', () {
    test('wire: rect as nested map', () {
      final c = PDFConfiguration.fromTrusted(
        rectWire:  InAppWebViewRect.fromTrusted(x: 0, y: 1, width: 100, height: 50).toWire(),
      );
      expect(
        c.toJson(),
        containsPair('rect', {
          'x': 0.0,
          'y': 1.0,
          'width': 100.0,
          'height': 50.0,
        }),
      );
      final back = PDFConfiguration.fromWire(c.toJson()).getOrThrow();
      expect(back.rect?.height, 50.0);
      expect(PDFConfiguration.fromWire({}).getOrThrow().rect, isNull);
    });
  });

  group('SslCertificateDName', () {
    test('wire + round-trip', () {
      final d = SslCertificateDName.fromTrusted(
        CName: 'c',
        DName: 'd',
        OName: 'o',
        UName: 'u',
      );
      expect(d.toJson(), {
        'CName': 'c',
        'DName': 'd',
        'OName': 'o',
        'UName': 'u',
      });
      final back = SslCertificateDName.fromWire(d.toJson()).getOrThrow();
      expect(back.CName, 'c');
      expect(back.UName, 'u');
    });
  });

  group('URLProtectionSpaceHttpAuthCredentials', () {
    test('wire nests protectionSpace + credentials', () {
      final c = URLProtectionSpaceHttpAuthCredentials.fromTrusted(
        protectionSpaceWire:  URLProtectionSpace.fromTrusted(
          host: 'a.dev',
          port: 443,
          protocol: 'https',
          realm: 'r',
          authenticationMethodWire: URLProtectionSpaceAuthenticationMethod
              .NSURL_AUTHENTICATION_METHOD_SERVER_TRUST,
        ).toWire(),
        credentialsWire:  [
          URLCredential.fromTrusted(
            username: 'u',
            password: 'p',
            persistenceWire:  URLCredentialPersistence.FOR_SESSION.index,
          ),
        ].map((e) => e.toJson()).toList(),
      );
      final map = c.toJson();
      expect(map['protectionSpace'], isA<Map<String, dynamic>>());
      expect(map['credentials'], isA<List<dynamic>>());
      final back = URLProtectionSpaceHttpAuthCredentials.fromWire(map).getOrThrow();
      expect(back.protectionSpace?.host, 'a.dev');
      expect(back.credentials?.single.username, 'u');
      expect(
        back.protectionSpace?.authenticationMethod,
        URLProtectionSpaceAuthenticationMethod
            .NSURL_AUTHENTICATION_METHOD_SERVER_TRUST,
      );
    });
  });

  group('CustomTabs enums', () {
    test('CustomTabsNavigationEventType wire [1..6]', () {
      expect(
        customTabsNavigationEventTypeToWire(
          CustomTabsNavigationEventType.STARTED,
        ),
        1,
      );
      expect(
        customTabsNavigationEventTypeToWire(
          CustomTabsNavigationEventType.FINISHED,
        ),
        2,
      );
      expect(
        customTabsNavigationEventTypeToWire(
          CustomTabsNavigationEventType.FAILED,
        ),
        3,
      );
      expect(
        customTabsNavigationEventTypeToWire(
          CustomTabsNavigationEventType.ABORTED,
        ),
        4,
      );
      expect(
        customTabsNavigationEventTypeToWire(
          CustomTabsNavigationEventType.TAB_SHOWN,
        ),
        5,
      );
      expect(
        customTabsNavigationEventTypeToWire(
          CustomTabsNavigationEventType.TAB_HIDDEN,
        ),
        6,
      );
      expect(
        customTabsNavigationEventTypeFromWire(3),
        CustomTabsNavigationEventType.FAILED,
      );
      expect(customTabsNavigationEventTypeFromWire(0), isNull);
    });

    test('CustomTabsPostMessageResultType wire [0,-1,-2,-3]', () {
      expect(
        customTabsPostMessageResultTypeToWire(
          CustomTabsPostMessageResultType.SUCCESS,
        ),
        0,
      );
      expect(
        customTabsPostMessageResultTypeToWire(
          CustomTabsPostMessageResultType.FAILURE_DISALLOWED,
        ),
        -1,
      );
      expect(
        customTabsPostMessageResultTypeToWire(
          CustomTabsPostMessageResultType.FAILURE_REMOTE_ERROR,
        ),
        -2,
      );
      expect(
        customTabsPostMessageResultTypeToWire(
          CustomTabsPostMessageResultType.FAILURE_MESSAGING_ERROR,
        ),
        -3,
      );
      expect(
        customTabsPostMessageResultTypeFromWire(-2),
        CustomTabsPostMessageResultType.FAILURE_REMOTE_ERROR,
      );
      expect(customTabsPostMessageResultTypeFromWire(1), isNull);
    });

    test('CustomTabsRelationType wire [1,2]', () {
      expect(
        customTabsRelationTypeToWire(CustomTabsRelationType.USE_AS_ORIGIN),
        1,
      );
      expect(
        customTabsRelationTypeToWire(CustomTabsRelationType.HANDLE_ALL_URLS),
        2,
      );
      expect(
        customTabsRelationTypeFromWire(2),
        CustomTabsRelationType.HANDLE_ALL_URLS,
      );
      expect(customTabsRelationTypeFromWire(0), isNull);
    });
  });
}
