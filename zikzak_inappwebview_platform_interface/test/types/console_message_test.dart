// Public-API regression tests for ConsoleMessage, migrated from
// @ExchangeableObject codegen to a Zorphy entity (see PROGRESS.md, Phase 2c).
// Ported from the upstream fromMap-based test to the fromJson API; the
// null/missing-key behaviors it pinned are preserved.
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

void main() {
  group('ConsoleMessage.fromJson', () {
    test('with null message returns empty string', () {
      final result = ConsoleMessage.fromWire({
        'message': null,
        'messageLevel': 1,
      }).getOrThrow();
      expect(result.message, '');
      expect(result.messageLevel, ConsoleMessageLevel.LOG);
    });

    test('with null messageLevel defaults to LOG', () {
      final result = ConsoleMessage.fromWire({
        'message': 'test message',
        'messageLevel': null,
      }).getOrThrow();
      expect(result.message, 'test message');
      expect(result.messageLevel, ConsoleMessageLevel.LOG);
    });

    test('with both null returns safe defaults', () {
      final result = ConsoleMessage.fromWire({
        'message': null,
        'messageLevel': null,
      }).getOrThrow();
      expect(result.message, '');
      expect(result.messageLevel, ConsoleMessageLevel.LOG);
    });

    test('with empty map returns safe defaults', () {
      final result = ConsoleMessage.fromWire(<String, dynamic>{}).getOrThrow();
      expect(result.message, '');
      expect(result.messageLevel, ConsoleMessageLevel.LOG);
    });

    test('with valid values works correctly', () {
      final result = ConsoleMessage.fromWire({
        'message': 'Hello World',
        'messageLevel': 2,
      }).getOrThrow();
      expect(result.message, 'Hello World');
      expect(result.messageLevel, ConsoleMessageLevel.WARNING);
    });

    test('with ERROR level works correctly', () {
      final result = ConsoleMessage.fromWire({
        'message': 'An error occurred',
        'messageLevel': 3,
      }).getOrThrow();
      expect(result.message, 'An error occurred');
      expect(result.messageLevel, ConsoleMessageLevel.ERROR);
    });

    test('with DEBUG level works correctly', () {
      final result = ConsoleMessage.fromWire({
        'message': 'debug info',
        'messageLevel': 4,
      }).getOrThrow();
      expect(result.message, 'debug info');
      expect(result.messageLevel, ConsoleMessageLevel.DEBUG);
    });
  });
}
