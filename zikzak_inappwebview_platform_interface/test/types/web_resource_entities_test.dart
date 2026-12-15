// Public-API regression tests for the console_message + web_resource model
// family, migrated from @ExchangeableObject/@ExchangeableEnum codegen to
// Zorphy entities (see PROGRESS.md, Phase 2c).
//
// Pins the CONSUMER-VISIBLE contract:
//   - constructor call shapes (incl. the fork's defaults: ConsoleMessage
//     message="" messageLevel=LOG; WebResourceResponse contentType=""
//     contentEncoding="utf-8")
//   - JSON wire format (map keys; WebUri as toString; ConsoleMessageLevel as
//     its index; WebResourceErrorType as its native string == enum name;
//     Uint8List data pass-through on the channel and List<int> on JSON paths)
//   - null/missing-key tolerance of fromJson
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

void main() {
  group('ConsoleMessage', () {
    test('default constructor keeps the fork defaults', () {
      final m = ConsoleMessage.fromTrusted();
      expect(m.message, '');
      expect(m.messageLevel, ConsoleMessageLevel.LOG);
    });

    test('toJson emits the fork wire format', () {
      final m = ConsoleMessage.fromTrusted(
        messageWire: 'hello',
        messageLevelWire: ConsoleMessageLevel.ERROR.index,
      );
      expect(m.toJson(), {'message': 'hello', 'messageLevel': 3});
    });

    test('fromJson is null/missing-key tolerant', () {
      final m = ConsoleMessage.fromWire({}).getOrThrow();
      expect(m.message, '');
      expect(m.messageLevel, ConsoleMessageLevel.LOG);
      expect(ConsoleMessage.fromWire({'message': 'x'}).getOrThrow().message, 'x');
      expect(
        ConsoleMessage.fromWire({'messageLevel': 4}).getOrThrow().messageLevel,
        ConsoleMessageLevel.DEBUG,
      );
    });

    test('round-trip', () {
      final m = ConsoleMessage.fromTrusted(
        messageWire: 'warn',
        messageLevelWire: ConsoleMessageLevel.WARNING.index,
      );
      final back = ConsoleMessage.fromWire(m.toJson()).getOrThrow();
      expect(back.message, 'warn');
      expect(back.messageLevel, ConsoleMessageLevel.WARNING);
    });
  });

  group('ConsoleMessageLevel', () {
    test(
      'int enums keep the old native values (index == old _nativeValue)',
      () {
        expect(ConsoleMessageLevel.TIP.index, 0);
        expect(ConsoleMessageLevel.LOG.index, 1);
        expect(ConsoleMessageLevel.WARNING.index, 2);
        expect(ConsoleMessageLevel.ERROR.index, 3);
        expect(ConsoleMessageLevel.DEBUG.index, 4);
      },
    );
  });

  group('WebResourceError', () {
    test('toJson uses the native string wire for type', () {
      final e = WebResourceError.fromTrusted(
        typeWire: 'BAD_URL',
        description: 'bad url',
      );
      expect(e.toJson(), {'type': 'BAD_URL', 'description': 'bad url'});
    });

    test('fromJson maps native strings back to enum values', () {
      final e = WebResourceError.fromWire({
        'type': 'TIMEOUT',
        'description': 't',
      }).getOrThrow();
      expect(e.type, WebResourceErrorType.TIMEOUT);
      expect(e.description, 't');
      expect(WebResourceError.fromWire({}).getOrThrow().type, isNull);
      expect(WebResourceError.fromWire({}).getOrThrow().description, isNull);
    });
  });

  group('WebResourceRequest', () {
    test('toJson emits the fork wire format', () {
      final r = WebResourceRequest.fromTrusted(
        urlWire:  WebUri('https://flutter.dev/res').toString(),
        headersWire:  {'x-a': 'b'},
        method: 'GET',
        hasGesture: true,
        isForMainFrame: true,
        isRedirect: false,
      );
      final map = r.toJson();
      expect(map['url'], 'https://flutter.dev/res');
      expect(map['headers'], {'x-a': 'b'});
      expect(map['method'], 'GET');
      expect(map['hasGesture'], true);
      expect(map['isForMainFrame'], true);
      expect(map['isRedirect'], false);
    });

    test('fromJson is null/missing-key tolerant + round-trip', () {
      final r = WebResourceRequest.fromWire({}).getOrThrow();
      expect(r.url, isNull);
      expect(r.headers, isNull);
      expect(r.method, isNull);

      final full = WebResourceRequest.fromTrusted(
        urlWire:  WebUri('https://flutter.dev/a').toString(),
        headersWire:  {'h': '1'},
        method: 'POST',
      );
      final back = WebResourceRequest.fromWire(full.toJson()).getOrThrow();
      expect(back.url?.toString(), 'https://flutter.dev/a');
      expect(back.headers, {'h': '1'});
      expect(back.method, 'POST');
    });
  });

  group('WebResourceResponse', () {
    test('default constructor keeps the fork defaults', () {
      final r = WebResourceResponse.fromTrusted();
      expect(r.contentType, '');
      expect(r.contentEncoding, 'utf-8');
      expect(r.data, isNull);
      expect(r.headers, isNull);
      expect(r.statusCode, isNull);
      expect(r.reasonPhrase, isNull);
    });

    test('toJson emits the fork wire format (Uint8List data)', () {
      final r = WebResourceResponse.fromTrusted(
        contentType: 'text/html',
        contentEncoding: 'utf-8',
        dataWire:  Uint8List.fromList([1, 2, 3]),
        headersWire:  {'h': '1'},
        statusCode: 200,
        reasonPhrase: 'OK',
      );
      final map = r.toJson();
      expect(map['contentType'], 'text/html');
      expect(map['contentEncoding'], 'utf-8');
      expect(map['data'], isA<Uint8List>());
      expect(map['headers'], {'h': '1'});
      expect(map['statusCode'], 200);
      expect(map['reasonPhrase'], 'OK');
      // jsonEncode of the map must work (data becomes a JSON int list)
      final encoded = jsonEncode(map);
      expect(encoded, contains('"data":[1,2,3]'));
    });

    test('fromJson accepts both Uint8List and List<int> data', () {
      final viaList = WebResourceResponse.fromWire({
        'data': [4, 5],
      }).getOrThrow();
      expect(viaList.data, Uint8List.fromList([4, 5]));

      final viaTyped = WebResourceResponse.fromWire({
        'data': Uint8List.fromList([6]),
      }).getOrThrow();
      expect(viaTyped.data, Uint8List.fromList([6]));

      expect(WebResourceResponse.fromWire({}).getOrThrow().data, isNull);
    });

    test('round-trip keeps defaults + data', () {
      final r = WebResourceResponse.fromTrusted(
        dataWire:  Uint8List.fromList([7, 8, 9]),
        statusCode: 404,
        reasonPhrase: 'Not Found',
      );
      final back = WebResourceResponse.fromWire(r.toJson()).getOrThrow();
      expect(back.contentType, '');
      expect(back.contentEncoding, 'utf-8');
      expect(back.data, Uint8List.fromList([7, 8, 9]));
      expect(back.statusCode, 404);
      expect(back.reasonPhrase, 'Not Found');
    });
  });

  group('WebResourceErrorType', () {
    test('native wire strings equal the enum names', () {
      expect(WebResourceErrorType.UNKNOWN.name, 'UNKNOWN');
      expect(WebResourceErrorType.HOST_LOOKUP.name, 'HOST_LOOKUP');
      expect(WebResourceErrorType.CANCELLED.name, 'CANCELLED');
      expect(WebResourceErrorType.values.length, greaterThan(50));
    });
  });
}
