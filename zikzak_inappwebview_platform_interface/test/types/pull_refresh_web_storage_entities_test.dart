// Public-API regression tests for the pull_to_refresh + web_storage families,
// migrated from @ExchangeableObject/@ExchangeableEnum codegen to Zorphy
// entities (see PROGRESS.md, Phase 3a).
//
// Pins the CONSUMER-VISIBLE contract:
//   - constructor call shapes (incl. the fork's defaults)
//   - JSON wire format (map keys; PullToRefreshSize as its NON-sequential
//     wire ints DEFAULT=1 / LARGE=0; Color_ as hex string; AttributedString
//     as nested map; WebStorageType as its 'localStorage'/'sessionStorage'
//     strings)
//   - null/missing-key tolerance of fromJson
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

void main() {
  group('PullToRefreshSettings', () {
    test('enabled defaults to true', () {
      final settings = PullToRefreshSettings.fromTrusted();
      expect(settings.enabled, isTrue);
    });

    test('size wire is NON-sequential (DEFAULT=1, LARGE=0)', () {
      expect(pullToRefreshSizeToWire(PullToRefreshSize.DEFAULT), 1);
      expect(pullToRefreshSizeToWire(PullToRefreshSize.LARGE), 0);

      final settings = PullToRefreshSettings.fromTrusted(sizeWire:  pullToRefreshSizeToWire(PullToRefreshSize.LARGE));
      expect(settings.toJson()['size'], 0);

      final restored = PullToRefreshSettings.fromWire({'size': 1}).getOrThrow();
      expect(restored.size, PullToRefreshSize.DEFAULT);
    });

    test('color round-trips as hex string', () {
      final settings = PullToRefreshSettings.fromTrusted(
        colorWire:  Color_(0xFF112233).toHex(),
        backgroundColorWire:  Color_(0xFF445566).toHex(),
      );
      final map = settings.toJson();
      expect(map['color'], '#ff112233');
      expect(map['backgroundColor'], '#ff445566');

      final restored = PullToRefreshSettings.fromWire(map).getOrThrow();
      expect(restored.color, isNotNull);
      expect(restored.color!.value, 0xFF112233);
      expect(restored.backgroundColor!.value, 0xFF445566);
    });

    test('attributedTitle round-trips as nested map', () {
      final settings = PullToRefreshSettings.fromTrusted(
        attributedTitleWire:  AttributedString.fromTrusted(string: 'Pull to refresh').toWire(),
      );
      final map = settings.toJson();
      expect((map['attributedTitle'] as Map)['string'], 'Pull to refresh');

      final restored = PullToRefreshSettings.fromWire(map).getOrThrow();
      expect(restored.attributedTitle!.string, 'Pull to refresh');
    });
  });

  group('WebStorageItem', () {
    test('key/value round-trip (dynamic value)', () {
      final item = WebStorageItem.fromTrusted(key: 'k', valueWire: 'v');
      final map = item.toJson();
      expect(map['key'], 'k');
      expect(map['value'], 'v');

      final restored = WebStorageItem.fromWire(map).getOrThrow();
      expect(restored.key, 'k');
      expect(restored.value, 'v');
    });
  });

  group('WebStorageOrigin', () {
    test('origin/quota/usage round-trip', () {
      final origin = WebStorageOrigin.fromTrusted(
        origin: 'https://example.com',
        quota: 100,
        usage: 42,
      );
      final map = origin.toJson();
      expect(map['origin'], 'https://example.com');
      expect(map['quota'], 100);
      expect(map['usage'], 42);

      final restored = WebStorageOrigin.fromWire(map).getOrThrow();
      expect(restored.usage, 42);
    });
  });

  group('WebStorageType', () {
    test('wire strings are the JS storage names', () {
      expect(
        webStorageTypeToWire(WebStorageType.LOCAL_STORAGE),
        'localStorage',
      );
      expect(
        webStorageTypeToWire(WebStorageType.SESSION_STORAGE),
        'sessionStorage',
      );
    });
  });
}
