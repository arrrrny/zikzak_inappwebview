// Public-API regression tests for misc Zorphy valueObjects not covered by the
// other type tests: loaded_resource, in_app_webview_hit_test_result,
// in_app_webview_initial_data, screenshot_configuration, find_session,
// request_focus_node_href_result, request_image_ref_result, prewarming_token,
// webview_package_info, window_features, url_response, download_start_request,
// custom_scheme_response, website_data_record.
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

void main() {
  group('LoadedResource', () {
    test('wire + round-trip', () {
      final r = LoadedResource.fromTrusted(
        initiatorType: 'script',
        urlWire:  WebUri('https://a.dev/app.js').toString(),
        startTime: 1.5,
        duration: 2.25,
      );
      expect(r.toJson(), {
        'initiatorType': 'script',
        'url': 'https://a.dev/app.js',
        'startTime': 1.5,
        'duration': 2.25,
      });
      final back = LoadedResource.fromWire(r.toJson()).getOrThrow();
      expect(back.url?.toString(), 'https://a.dev/app.js');
      expect(back.duration, 2.25);
      expect(LoadedResource.fromWire({}).getOrThrow().url, isNull);
    });
  });

  group('InAppWebViewHitTestResult', () {
    test('wire: type as int native value + extra', () {
      final r = InAppWebViewHitTestResult.fromTrusted(
        typeWire:  inAppWebViewHitTestResultTypeToWire(InAppWebViewHitTestResultType.IMAGE_TYPE),
        extra: 'https://a.dev/i.png',
      );
      expect(r.toJson(), {'type': 5, 'extra': 'https://a.dev/i.png'});
      final back = InAppWebViewHitTestResult.fromWire({
        'type': 8,
        'extra': 'x',
      }).getOrThrow();
      expect(back.type, InAppWebViewHitTestResultType.SRC_IMAGE_ANCHOR_TYPE);
      expect(back.extra, 'x');
    });

    test('unknown wire ints fall back safely', () {
      final r = InAppWebViewHitTestResult.fromWire({'type': 99}).getOrThrow();
      expect(r.type, isNull);
    });
  });

  group('InAppWebViewInitialData', () {
    test('wire + round-trip', () {
      final d = InAppWebViewInitialData.fromTrusted(
        data: '<html></html>',
        mimeType: 'text/html',
        encoding: 'utf-8',
        baseUrlWire:  WebUri('https://base.dev/').toString(),
        historyUrlWire:  WebUri('https://history.dev/').toString(),
      );
      expect(d.toJson(), {
        'data': '<html></html>',
        'mimeType': 'text/html',
        'encoding': 'utf-8',
        'baseUrl': 'https://base.dev/',
        'historyUrl': 'https://history.dev/',
      });
      final back = InAppWebViewInitialData.fromWire(d.toJson()).getOrThrow();
      expect(back.baseUrl?.toString(), 'https://base.dev/');
      expect(back.historyUrl?.toString(), 'https://history.dev/');
      // data is required.
      expect(() => InAppWebViewInitialData.fromWire({}).getOrThrow(), throwsA(anything));
    });
  });

  group('ScreenshotConfiguration', () {
    test('wire: compressFormat by name + nested rect', () {
      final c = ScreenshotConfiguration.fromTrusted(
        rect: InAppWebViewRect.fromTrusted(x: 0, y: 0, width: 100, height: 50),
        snapshotWidth: 100,
        compressFormat: CompressFormat.JPEG,
        quality: 90,
        afterScreenUpdates: true,
      );
      final map = c.toJson();
      expect(map['rect'], {'x': 0.0, 'y': 0.0, 'width': 100.0, 'height': 50.0});
      expect(map['snapshotWidth'], 100);
      expect(map['compressFormat'], 'JPEG');
      expect(map['quality'], 90);
      expect(map['afterScreenUpdates'], true);
      final back = ScreenshotConfiguration.fromWire(c.toJson()).getOrThrow();
      expect(back.rect?.width, 100.0);
      expect(back.compressFormat, CompressFormat.JPEG);
    });
  });

  group('FindSession', () {
    test('wire: display style by name', () {
      final f = FindSession.fromTrusted(
        resultCount: 3,
        highlightedResultIndex: 1,
        searchResultDisplayStyle: SearchResultDisplayStyle.TOTAL,
      );
      expect(f.toJson(), {
        'resultCount': 3,
        'highlightedResultIndex': 1,
        'searchResultDisplayStyle': 'TOTAL',
      });
      final back = FindSession.fromWire(f.toJson()).getOrThrow();
      expect(back.resultCount, 3);
      expect(back.searchResultDisplayStyle, SearchResultDisplayStyle.TOTAL);
    });
  });

  group('RequestFocusNodeHrefResult + RequestImageRefResult', () {
    test('wire + round-trip', () {
      final f = RequestFocusNodeHrefResult.fromTrusted(
        urlWire:  WebUri('https://a.dev/').toString(),
        title: 't',
        src: 'https://a.dev/i.png',
      );
      expect(f.toJson(), {
        'url': 'https://a.dev/',
        'title': 't',
        'src': 'https://a.dev/i.png',
      });
      final back = RequestFocusNodeHrefResult.fromWire(f.toJson()).getOrThrow();
      expect(back.url?.toString(), 'https://a.dev/');
      expect(back.src, 'https://a.dev/i.png');

      final img = RequestImageRefResult.fromTrusted(urlWire:  WebUri('https://a.dev/i.png').toString());
      expect(img.toJson(), {'url': 'https://a.dev/i.png'});
      expect(
        RequestImageRefResult.fromWire(img.toJson()).getOrThrow().url?.toString(),
        'https://a.dev/i.png',
      );
    });
  });

  group('PrewarmingToken', () {
    test('wire + round-trip', () {
      final t = PrewarmingToken.fromTrusted(id: 'token-1');
      expect(t.toJson(), {'id': 'token-1'});
      final back = PrewarmingToken.fromWire(t.toJson()).getOrThrow();
      expect(back.id, 'token-1');
    });
  });

  group('WebViewPackageInfo', () {
    test('wire + round-trip', () {
      final p = WebViewPackageInfo.fromTrusted(versionName: '1.2.3', packageName: 'com.x');
      expect(p.toJson(), {'versionName': '1.2.3', 'packageName': 'com.x'});
      final back = WebViewPackageInfo.fromWire(p.toJson()).getOrThrow();
      expect(back.versionName, '1.2.3');
      expect(back.packageName, 'com.x');
    });
  });

  group('WindowFeatures', () {
    test('wire + defaults', () {
      final w = WindowFeatures.fromTrusted(
        allowsResizing: true,
        height: 100,
        menuBarVisibility: true,
        statusBarVisibility: false,
        toolbarsVisibility: true,
        width: 200,
        x: 1,
        y: 2,
      );
      expect(w.toJson(), {
        'allowsResizing': true,
        'height': 100,
        'menuBarVisibility': true,
        'statusBarVisibility': false,
        'toolbarsVisibility': true,
        'width': 200,
        'x': 1,
        'y': 2,
      });
      final back = WindowFeatures.fromWire(w.toJson()).getOrThrow();
      expect(back.width, 200);
      expect(back.x, 1);
    });
  });

  group('URLResponse', () {
    test('wire + round-trip', () {
      final r = URLResponse.fromTrusted(
        urlWire:  WebUri('https://a.dev/r').toString(),
        expectedContentLength: 100,
        mimeType: 'text/html',
        suggestedFilename: 'r.html',
        textEncodingName: 'utf-8',
        headersWire:  {'x-a': 'b'},
        statusCode: 200,
      );
      expect(r.toJson(), {
        'url': 'https://a.dev/r',
        'expectedContentLength': 100,
        'mimeType': 'text/html',
        'suggestedFilename': 'r.html',
        'textEncodingName': 'utf-8',
        'headers': {'x-a': 'b'},
        'statusCode': 200,
      });
      final back = URLResponse.fromWire(r.toJson()).getOrThrow();
      expect(back.url.toString(), 'https://a.dev/r');
      expect(back.statusCode, 200);
      expect(back.headers, {'x-a': 'b'});
    });
  });

  group('DownloadStartRequest', () {
    test('wire + round-trip', () {
      final d = DownloadStartRequest.fromTrusted(
        urlWire:  WebUri('https://a.dev/file.zip').toString(),
        userAgent: 'ua',
        contentDisposition: 'attachment',
        mimeType: 'application/zip',
        contentLength: 100,
        suggestedFilename: 'file.zip',
        textEncodingName: null,
      );
      expect(d.toJson(), {
        'url': 'https://a.dev/file.zip',
        'userAgent': 'ua',
        'contentDisposition': 'attachment',
        'mimeType': 'application/zip',
        'contentLength': 100,
        'suggestedFilename': 'file.zip',
      });
      final back = DownloadStartRequest.fromWire(d.toJson()).getOrThrow();
      expect(back.url.toString(), 'https://a.dev/file.zip');
      expect(back.contentLength, 100);
    });
  });

  group('CustomSchemeResponse', () {
    test('wire: data as Uint8List pass-through', () {
      final r = CustomSchemeResponse.fromTrusted(
        dataWire:  Uint8List.fromList([1, 2, 3]),
        contentType: 'application/octet-stream',
        contentEncoding: 'utf-8',
      );
      expect(r.toJson()['data'], Uint8List.fromList([1, 2, 3]));
      expect(r.toJson()['contentType'], 'application/octet-stream');
      final back = CustomSchemeResponse.fromWire(r.toJson()).getOrThrow();
      expect(back.data, Uint8List.fromList([1, 2, 3]));
      // accepts List<int> too
      final viaList = CustomSchemeResponse.fromWire({
        'data': [4, 5],
        'contentType': 'text/plain',
        'contentEncoding': 'utf-8',
      }).getOrThrow();
      expect(viaList.data, Uint8List.fromList([4, 5]));
      // data is required (v3 enforces it lazily in the getter)
      expect(
        () => CustomSchemeResponse.fromWire({
          'contentType': 'x',
          'contentEncoding': 'y',
        }).getOrThrow().data,
        throwsA(anything),
      );
    });
  });

  group('WebsiteDataRecord', () {
    test('wire: dataTypes as WKWebsiteDataType strings', () {
      final r = WebsiteDataRecord.fromTrusted(
        displayName: 'flutter.dev',
        dataTypesWire:  {
          WebsiteDataType.WKWebsiteDataTypeCookies,
          WebsiteDataType.WKWebsiteDataTypeSessionStorage,
        }.map((e) => websiteDataTypeToWire(e)).toList(),
      );
      final map = r.toJson();
      expect(map['displayName'], 'flutter.dev');
      expect(map['dataTypes'], {
        'WKWebsiteDataTypeCookies',
        'WKWebsiteDataTypeSessionStorage',
      });
      final back = WebsiteDataRecord.fromWire(r.toJson()).getOrThrow();
      expect(back.displayName, 'flutter.dev');
      expect(back.dataTypes, {
        WebsiteDataType.WKWebsiteDataTypeCookies,
        WebsiteDataType.WKWebsiteDataTypeSessionStorage,
      });
    });
  });
}
