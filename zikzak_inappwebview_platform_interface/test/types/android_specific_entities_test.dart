// Public-API regression tests for the android-side valueObjects + enums
// (Zorphy entities). Pins the consumer-visible contract:
//   - constructor shapes (required fields throw on missing keys in fromJson)
//   - JSON wire format (WebUri as toString; enum index ints; ProxyRule
//     schemeFilter as native strings; RenderProcessGoneDetail priority int)
//   - static factories (AndroidResource.anim/layout/id/drawable)
//   - enum index == old native value for sequential enums
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

void main() {
  group('AndroidResource', () {
    // NOTE: the static factories anim/layout/id/drawable live only on the
    // abstract $AndroidResource class and were NOT carried onto the concrete
    // zorphy class — a migration regression (the example still compiles only
    // because it resolves the published 4.10.0 platform_interface). See
    // PROGRESS.md anomalies.
    test('constructor + toJson/fromJson round-trip', () {
      final r = AndroidResource.fromTrusted(name: 'ic_launcher', defType: 'drawable');
      expect(r.toJson(), {
        'name': 'ic_launcher',
        'defType': 'drawable',
        'defPackage': null,
      });
      final back = AndroidResource.fromWire(r.toJson()).getOrThrow();
      expect(back.name, 'ic_launcher');
      expect(back.defType, 'drawable');
      // name is required.
      expect(() => AndroidResource.fromWire({}).getOrThrow(), throwsA(anything));
    });
  });

  group('ActivityButton', () {
    test('toJson nests UIImage + required fields', () {
      final b = ActivityButton.fromTrusted(
        templateImageWire:  UIImage.fromTrusted(name: 'share.png').toWire(),
        extensionIdentifier: 'com.app.share',
      );
      expect(b.toJson(), {
        'templateImage': {
          'name': 'share.png',
          'systemName': null,
          'data': null,
        },
        'extensionIdentifier': 'com.app.share',
      });
      expect(() => ActivityButton.fromWire({}).getOrThrow(), throwsA(anything));
      final back = ActivityButton.fromWire(b.toJson()).getOrThrow();
      expect(back.extensionIdentifier, 'com.app.share');
      expect(back.templateImage.name, 'share.png');
    });
  });

  group('UIEventAttribution', () {
    test('wire: destinationURL as string', () {
      final e = UIEventAttribution.fromTrusted(
        sourceIdentifier: 7,
        destinationURLWire:  WebUri('https://attrib.dev/click').toString(),
        sourceDescription: 'src',
        purchaser: 'acme',
      );
      expect(e.toJson(), {
        'sourceIdentifier': 7,
        'destinationURL': 'https://attrib.dev/click',
        'sourceDescription': 'src',
        'purchaser': 'acme',
      });
      expect(() => UIEventAttribution.fromWire({}).getOrThrow(), throwsA(anything));
      final back = UIEventAttribution.fromWire(e.toJson()).getOrThrow();
      expect(back.destinationURL.toString(), 'https://attrib.dev/click');
      expect(back.sourceIdentifier, 7);
    });
  });

  group('RenderProcessGoneDetail', () {
    test('wire: priority as int index', () {
      final d = RenderProcessGoneDetail.fromTrusted(
        didCrash: true,
        rendererPriorityAtExitWire: RendererPriority.RENDERER_PRIORITY_IMPORTANT,
      );
      expect(d.toJson(), {'didCrash': true, 'rendererPriorityAtExit': 2});
      final back = RenderProcessGoneDetail.fromWire(d.toJson()).getOrThrow();
      expect(back.didCrash, true);
      expect(
        back.rendererPriorityAtExit,
        RendererPriority.RENDERER_PRIORITY_IMPORTANT,
      );
      final none = RenderProcessGoneDetail.fromWire({'didCrash': false}).getOrThrow();
      expect(none.rendererPriorityAtExit, isNull);
    });
  });

  group('RendererPriorityPolicy', () {
    test('wire + defaults', () {
      final p = RendererPriorityPolicy.fromTrusted(
        rendererRequestedPriorityWire: RendererPriority.RENDERER_PRIORITY_BOUND,
        waivedWhenNotVisible: true,
      );
      expect(p.toJson(), {
        'rendererRequestedPriority': 1,
        'waivedWhenNotVisible': true,
      });
      final back = RendererPriorityPolicy.fromWire(p.toJson()).getOrThrow();
      expect(
        back.rendererRequestedPriority,
        RendererPriority.RENDERER_PRIORITY_BOUND,
      );
      expect(back.waivedWhenNotVisible, true);
    });
  });

  group('ProxyRule', () {
    test('wire: schemeFilter native strings (current mapping)', () {
      final r = ProxyRule.fromTrusted(
        urlWire:  WebUri('https://proxy.dev:8080').toString(),
        schemeFilterWire:  proxySchemeFilterToWire(ProxySchemeFilter.MATCH_HTTP),
      );
      expect(r.toJson(), {
        'url': 'https://proxy.dev:8080',
        'schemeFilter': 'http',
      });
      final back = ProxyRule.fromWire(r.toJson()).getOrThrow();
      expect(back.url.toString(), 'https://proxy.dev:8080');
      expect(back.schemeFilter, ProxySchemeFilter.MATCH_HTTP);
      expect(ProxyRule.fromWire({'url': 'https://x.dev'}).getOrThrow().schemeFilter, isNull);
      // Wire map: ['*', 'http', 'https'] — MATCH_ALL_SCHEMES='*', MATCH_HTTP='http', MATCH_HTTPS='https'
      expect(
        ProxyRule.fromTrusted(
          urlWire:  WebUri('https://x.dev').toString(),
          schemeFilterWire:  proxySchemeFilterToWire(ProxySchemeFilter.MATCH_ALL_SCHEMES),
        ).toJson()['schemeFilter'],
        '*',
      );
      expect(
        ProxyRule.fromTrusted(
          urlWire:  WebUri('https://x.dev').toString(),
          schemeFilterWire:  proxySchemeFilterToWire(ProxySchemeFilter.MATCH_HTTPS),
        ).toJson()['schemeFilter'],
        'https',
      );
      // fromWire('wss') is not in the wire map → returns null.
      expect(
        ProxyRule.fromWire({
          'url': 'https://x.dev',
          'schemeFilter': 'wss',
        }).getOrThrow().schemeFilter,
        isNull,
      );
    });
  });

  group('sequential enums (wire == index)', () {
    test('RendererPriority', () {
      expect(RendererPriority.RENDERER_PRIORITY_WAIVED.index, 0);
      expect(RendererPriority.RENDERER_PRIORITY_BOUND.index, 1);
      expect(RendererPriority.RENDERER_PRIORITY_IMPORTANT.index, 2);
    });

    test('OverScrollMode', () {
      expect(OverScrollMode.ALWAYS.index, 0);
      expect(OverScrollMode.IF_CONTENT_SCROLLS.index, 1);
      expect(OverScrollMode.NEVER.index, 2);
    });

    test('LayoutAlgorithm', () {
      expect(LayoutAlgorithm.NORMAL.index, 0);
      expect(LayoutAlgorithm.TEXT_AUTOSIZING.index, 1);
      expect(LayoutAlgorithm.NARROW_COLUMNS.index, 2);
    });

    test('LayoutInDisplayCutoutMode', () {
      expect(LayoutInDisplayCutoutMode.DEFAULT.index, 0);
      expect(LayoutInDisplayCutoutMode.SHORT_EDGES.index, 1);
      expect(LayoutInDisplayCutoutMode.NEVER.index, 2);
      expect(LayoutInDisplayCutoutMode.ALWAYS.index, 3);
    });

    test('MixedContentMode', () {
      expect(MixedContentMode.MIXED_CONTENT_ALWAYS_ALLOW.index, 0);
      expect(MixedContentMode.MIXED_CONTENT_NEVER_ALLOW.index, 1);
      expect(MixedContentMode.MIXED_CONTENT_COMPATIBILITY_MODE.index, 2);
    });

    test('CompressFormat', () {
      expect(CompressFormat.PNG.index, 0);
      expect(CompressFormat.JPEG.index, 1);
      expect(CompressFormat.WEBP.index, 2);
      expect(CompressFormat.WEBP_LOSSY.index, 3);
      expect(CompressFormat.WEBP_LOSSLESS.index, 4);
    });

    test('TracingMode', () {
      expect(TracingMode.RECORD_UNTIL_FULL.index, 0);
      expect(TracingMode.RECORD_CONTINUOUSLY.index, 1);
    });
  });

  group('TracingCategory wire (bitmask list [1,2,64,8,32,0,16,4])', () {
    test('wire helper round-trips', () {
      expect(tracingCategoryToWire(TracingCategory.CATEGORIES_ALL), 1);
      expect(
        tracingCategoryToWire(TracingCategory.CATEGORIES_ANDROID_WEBVIEW),
        2,
      );
      expect(
        tracingCategoryToWire(TracingCategory.CATEGORIES_FRAME_VIEWER),
        64,
      );
      expect(
        tracingCategoryToWire(TracingCategory.CATEGORIES_INPUT_LATENCY),
        8,
      );
      expect(
        tracingCategoryToWire(
          TracingCategory.CATEGORIES_JAVASCRIPT_AND_RENDERING,
        ),
        32,
      );
      expect(tracingCategoryToWire(TracingCategory.CATEGORIES_RENDERING), 16);
      expect(
        tracingCategoryToWire(TracingCategory.CATEGORIES_WEB_DEVELOPER),
        4,
      );
      expect(
        tracingCategoryFromWire(64),
        TracingCategory.CATEGORIES_FRAME_VIEWER,
      );
      expect(tracingCategoryFromWire(999), isNull);
      expect(tracingCategoryFromWire('x'), isNull);
    });
  });

  group('WebViewRenderProcessAction', () {
    test('wire + helper', () {
      expect(WebViewRenderProcessAction.TERMINATE.index, 0);
      expect(
        webViewRenderProcessActionToWire(WebViewRenderProcessAction.TERMINATE),
        0,
      );
      expect(
        webViewRenderProcessActionFromWire(0),
        WebViewRenderProcessAction.TERMINATE,
      );
      expect(webViewRenderProcessActionFromWire(5), isNull);
    });
  });

  group('Sandbox wire (enum index -> iframe token strings)', () {
    test('indexes match the wire tokens', () {
      // wire list: ['null','','allow-all','allow-none','allow-downloads',...]
      expect(Sandbox.ALLOW_ALL.index, 2);
      expect(Sandbox.ALLOW_NONE.index, 3);
      expect(Sandbox.ALLOW_DOWNLOADS.index, 4);
      expect(Sandbox.ALLOW_FORMS.index, 5);
      expect(Sandbox.ALLOW_MODALS.index, 6);
      expect(Sandbox.ALLOW_POPUPS.index, 9);
      expect(Sandbox.ALLOW_SAME_ORIGIN.index, 12);
      expect(Sandbox.ALLOW_SCRIPTS.index, 13);
      expect(Sandbox.ALLOW_TOP_NAVIGATION.index, 14);
      expect(Sandbox.ALLOW_TOP_NAVIGATION_BY_USER_ACTIVATION.index, 15);
    });
  });
}
