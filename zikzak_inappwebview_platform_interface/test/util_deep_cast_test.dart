// Unit tests for deepCastMap (#505): a method-channel result is a map of
// Map<Object?, Object?> with nested maps/lists of the same dynamic shape.
// A shallow cast leaves those nested values dynamic, so the helper must
// normalize the whole payload while leaving scalars and typed data intact.
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

void main() {
  group('deepCastMap', () {
    test('normalizes nested maps to Map<String, dynamic>', () {
      final Map<Object?, Object?> source = <Object?, Object?>{
        'policy': <Object?, Object?>{
          'priority': 2,
          'details': <Object?, Object?>{'waived': true},
        },
      };

      final result = deepCastMap(source);

      expect(result, isA<Map<String, dynamic>>());
      final policy = result['policy'] as Map<String, dynamic>;
      expect(policy['priority'], 2);
      expect(policy['details'], isA<Map<String, dynamic>>());
      expect((policy['details'] as Map<String, dynamic>)['waived'], isTrue);
    });

    test('normalizes maps nested inside lists', () {
      final Map<Object?, Object?> source = <Object?, Object?>{
        'blockers': <Object?>[
          <Object?, Object?>{'action': 0},
          'plain',
        ],
      };

      final result = deepCastMap(source);
      final blockers = result['blockers'] as List<dynamic>;

      expect(blockers, hasLength(2));
      expect(blockers[0], isA<Map<String, dynamic>>());
      expect((blockers[0] as Map<String, dynamic>)['action'], 0);
      expect(blockers[1], 'plain');
    });

    test('stringifies non-string keys', () {
      final result = deepCastMap(<Object?, Object?>{1: 'one'});
      expect(result, <String, dynamic>{'1': 'one'});
    });

    test('preserves scalars and typed data', () {
      final bytes = Uint8List.fromList([1, 2, 3]);
      final result = deepCastMap(<Object?, Object?>{
        'null': null,
        'num': 1.5,
        'bytes': bytes,
      });

      expect(result['null'], isNull);
      expect(result['num'], 1.5);
      expect(result['bytes'], same(bytes));
    });
  });
}
