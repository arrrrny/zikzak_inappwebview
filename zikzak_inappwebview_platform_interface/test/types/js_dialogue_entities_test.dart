// Public-API regression tests for the JS dialogue model family, migrated from
// @ExchangeableObject codegen to Zorphy entities (see PROGRESS.md, Phase 1).
//
// These tests pin the CONSUMER-VISIBLE contract that the migration must
// preserve:
//   - constructor call shapes (incl. default values)
//   - JSON wire format (map keys + int enum values + WebUri as toString)
//   - null/missing-key tolerance of fromJson
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

void main() {
  group('JsAlertResponse', () {
    test('default constructor keeps the fork defaults', () {
      final r = JsAlertResponse.fromTrusted();
      expect(r.message, '');
      expect(r.confirmButtonTitle, '');
      expect(r.handledByClient, false);
      expect(r.action, JsAlertResponseAction.CONFIRM);
    });

    test('toJson emits the fork wire format (int action)', () {
      final r = JsAlertResponse.fromTrusted(confirmButtonTitleWire: '', messageWire: 'hello', handledByClientWire: true, actionWire: 0);
      expect(r.toJson(), {
        'message': 'hello',
        'confirmButtonTitle': '',
        'handledByClient': true,
        'action': 0,
      });
    });

    test('fromJson is null/missing-key tolerant (same as old fromMap)', () {
      final r = JsAlertResponse.fromWire({
        'message': null,
        'confirmButtonTitle': null,
        'handledByClient': null,
        'action': null,
      }).getOrThrow();
      expect(r.message, '');
      expect(r.confirmButtonTitle, '');
      expect(r.handledByClient, false);
      expect(r.action, JsAlertResponseAction.CONFIRM);
    });

    test('fromJson(toJson) round-trips', () {
      final r = JsAlertResponse.fromTrusted(
        messageWire: 'm',
        confirmButtonTitleWire: 'OK',
        handledByClientWire: true,
        actionWire: JsAlertResponseAction.CONFIRM.index,
      );
      expect(JsAlertResponse.fromWire(r.toJson()).getOrThrow(), r);
    });

    test('copyWith is available (zorphy addition)', () {
      final r = JsAlertResponse.fromTrusted(confirmButtonTitleWire: '', handledByClientWire: false, messageWire: 'a');
      expect(r.copyWith(messageWire: 'b').message, 'b');
      expect(r.copyWith().message, 'a');
    });
  });

  group('JsAlertRequest', () {
    test('WebUri round-trips through toJson/fromJson via toString', () {
      final r = JsAlertRequest.fromTrusted(
        urlWire:  WebUri('https://flutter.dev').toString(),
        message: 'm',
        isMainFrame: true,
      );
      final map = r.toJson();
      expect(map['url'], 'https://flutter.dev');
      expect(map['message'], 'm');
      expect(map['isMainFrame'], true);
      final back = JsAlertRequest.fromWire(map).getOrThrow();
      expect(back.url?.toString(), 'https://flutter.dev');
      expect(back.message, 'm');
      expect(back.isMainFrame, true);
    });

    test('null url and missing keys stay null', () {
      final r = JsAlertRequest.fromWire({'message': 'only'}).getOrThrow();
      expect(r.url, isNull);
      expect(r.isMainFrame, isNull);
      expect(r.message, 'only');
    });
  });

  group('JsConfirmResponse / JsPromptResponse / JsBeforeUnloadResponse', () {
    test('default actions match the fork', () {
      expect(JsConfirmResponse.fromTrusted(cancelButtonTitle: '', confirmButtonTitle: '', handledByClient: false, message: '', ).action, JsConfirmResponseAction.CANCEL);
      expect(JsPromptResponse.fromTrusted(cancelButtonTitle: '', confirmButtonTitle: '', defaultValue: '', handledByClient: false, message: '', ).action, JsPromptResponseAction.CANCEL);
      expect(
        JsBeforeUnloadResponse.fromTrusted(cancelButtonTitle: '', confirmButtonTitle: '', handledByClient: false, message: '', ).action,
        JsBeforeUnloadResponseAction.CONFIRM,
      );
    });

    test('action enums serialize as ints on the wire', () {
      expect(JsConfirmResponseAction.CONFIRM.index, 0);
      expect(JsConfirmResponseAction.CANCEL.index, 1);
      final r = JsConfirmResponse.fromTrusted(cancelButtonTitle: '', confirmButtonTitle: '', handledByClient: false, message: '', actionWire: JsConfirmResponseAction.CANCEL.index);
      expect(r.toJson()['action'], 1);
      expect(
        JsConfirmResponse.fromWire({'action': 1}).getOrThrow().action,
        JsConfirmResponseAction.CANCEL,
      );
    });

    test('prompt value field is nullable and round-trips', () {
      final r = JsPromptResponse.fromTrusted(cancelButtonTitle: '', confirmButtonTitle: '', defaultValue: '', handledByClient: false, message: '', value: 'typed');
      expect(r.toJson()['value'], 'typed');
      expect(JsPromptResponse.fromWire({'value': 'typed'}).getOrThrow().value, 'typed');
    });
  });
}
