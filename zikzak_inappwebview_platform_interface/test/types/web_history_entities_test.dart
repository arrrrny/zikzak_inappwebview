// Public-API regression tests for the web history valueObjects (Zorphy
// entities). Pins the consumer-visible contract:
//   - JSON wire format (WebUri as toString; nested item lists)
//   - null/missing-key tolerance of fromJson (WebHistoryItem.url required)
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

void main() {
  group('WebHistoryItem', () {
    test('toJson emits the wire format', () {
      final item = WebHistoryItem.fromTrusted(
        originalUrlWire:  WebUri('https://flutter.dev/original').toString(),
        title: 'Flutter',
        urlWire:  WebUri('https://flutter.dev/').toString(),
        index: 0,
        offset: 1,
        entryId: 7,
      );
      expect(item.toJson(), {
        'originalUrl': 'https://flutter.dev/original',
        'title': 'Flutter',
        'url': 'https://flutter.dev/',
        'index': 0,
        'offset': 1,
        'entryId': 7,
      });
    });

    test('null/missing keys tolerated everywhere (url too)', () {
      final item = WebHistoryItem.fromWire({}).getOrThrow();
      expect(item.originalUrl, isNull);
      expect(item.url, isNull);
      expect(item.title, isNull);
      expect(item.index, isNull);
      expect(item.offset, isNull);
      expect(item.entryId, isNull);
    });

    test('round-trip + copyWith', () {
      final item = WebHistoryItem.fromTrusted(
        originalUrlWire:  WebUri('https://a.dev').toString(),
        urlWire:  WebUri('https://b.dev').toString(),
        index: 3,
      );
      final back = WebHistoryItem.fromWire(item.toJson()).getOrThrow();
      expect(back.originalUrl?.toString(), 'https://a.dev');
      expect(back.url.toString(), 'https://b.dev');
      expect(back.index, 3);
      expect(item.copyWith(index: 4).index, 4);
    });
  });

  group('WebHistory', () {
    test('toJson nests item maps + currentIndex', () {
      final h = WebHistory.fromTrusted(
        list: [
          WebHistoryItem.fromTrusted(urlWire:  WebUri('https://a.dev').toString(), index: 0),
          WebHistoryItem.fromTrusted(urlWire:  WebUri('https://b.dev').toString(), index: 1),
        ],
        currentIndex: 1,
      );
      expect(h.toJson(), {
        'list': [
          {
            'originalUrl': null,
            'title': null,
            'url': 'https://a.dev',
            'index': 0,
            'offset': null,
            'entryId': null,
          },
          {
            'originalUrl': null,
            'title': null,
            'url': 'https://b.dev',
            'index': 1,
            'offset': null,
            'entryId': null,
          },
        ],
        'currentIndex': 1,
      });
    });

    test('fromJson is null/missing-key tolerant + round-trip', () {
      final h = WebHistory.fromWire({}).getOrThrow();
      expect(h.list, isNull);
      expect(h.currentIndex, isNull);

      final full = WebHistory.fromTrusted(
        list: [WebHistoryItem.fromTrusted(urlWire:  WebUri('https://c.dev').toString())],
        currentIndex: 0,
      );
      final back = WebHistory.fromWire(full.toJson()).getOrThrow();
      expect(back.list, hasLength(1));
      expect(back.list!.first.url.toString(), 'https://c.dev');
      expect(back.currentIndex, 0);
      expect(full.copyWith(currentIndex: 5).currentIndex, 5);
    });
  });
}
