// Public-API regression tests for the user_script + meta_tag valueObjects
// (Zorphy entities). Pins the consumer-visible contract:
//   - constructor shapes + fork defaults (allowedOriginRules {'*'},
//     forMainFrameOnly true, contentWorld PAGE on missing)
//   - JSON wire format (sets as lists; contentWorld as {'name': ...};
//     injectionTime as index int; nested MetaTagAttribute maps)
//   - null/missing-key tolerance of fromJson (source required; injectionTime
//     requires an int)
import 'package:flutter_test/flutter_test.dart';
import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

void main() {
  group('UserScript', () {
    test('default constructor keeps the fork defaults', () {
      final s = UserScript.fromTrusted(allowedOriginRules: const {'*'}, forMainFrameOnly: true, 
        source: 'console.log(1)',
        injectionTimeWire:  UserScriptInjectionTime.AT_DOCUMENT_START.index,
      );
      expect(s.source, 'console.log(1)');
      expect(s.allowedOriginRules, {'*'});
      expect(s.forMainFrameOnly, true);
      expect(s.groupName, isNull);
      expect(s.injectionTime, UserScriptInjectionTime.AT_DOCUMENT_START);
      expect(s.contentWorld, ContentWorld.PAGE); // legacy default
    });

    test('toJson emits the wire format', () {
      final s = UserScript.fromTrusted(
        source: 'js',
        allowedOriginRules: {'https://a.dev', 'https://b.dev'},
        contentWorldWire:  ContentWorld.world(name: 'custom').toMap(),
        forMainFrameOnly: false,
        groupName: 'g',
        injectionTimeWire:  UserScriptInjectionTime.AT_DOCUMENT_END.index,
      );
      final map = s.toJson();
      expect(map['source'], 'js');
      expect(map['allowedOriginRules'], ['https://a.dev', 'https://b.dev']);
      expect(map['contentWorld'], {'name': 'custom'});
      expect(map['forMainFrameOnly'], false);
      expect(map['groupName'], 'g');
      expect(map['injectionTime'], 1);
    });

    test('fromJson applies fork defaults on missing keys', () {
      final s = UserScript.fromWire({'source': 'x', 'injectionTime': 0}).getOrThrow();
      expect(s.source, 'x');
      expect(s.allowedOriginRules, {'*'});
      expect(s.forMainFrameOnly, true);
      expect(s.injectionTime, UserScriptInjectionTime.AT_DOCUMENT_START);
      expect(s.contentWorld, ContentWorld.PAGE); // default on missing
      expect(s.groupName, isNull);

      // source is a required non-nullable wire field: a missing source is a
      // boundary violation under zorphy v3 (the v2 decoder returned null).
      expect(
        () => UserScript.fromWire({'injectionTime': 0}).getOrThrow(),
        throwsA(anything),
      );
      // injectionTime requires an int (v3 enforces it lazily in the getter).
      expect(
        () => UserScript.fromWire({'source': 'x', 'injectionTime': 'end'}).getOrThrow().injectionTime,
        throwsA(anything),
      );
    });

    test('round-trip (custom content world + rules) + copyWith', () {
      final s = UserScript.fromTrusted(forMainFrameOnly: true, 
        source: 'js',
        allowedOriginRules: {'https://only.dev'},
        contentWorldWire:  ContentWorld.world(name: 'mine').toMap(),
        injectionTimeWire:  UserScriptInjectionTime.AT_DOCUMENT_END.index,
      );
      final back = UserScript.fromWire(s.toJson()).getOrThrow();
      expect(back.allowedOriginRules, {'https://only.dev'});
      expect(back.contentWorld?.name, 'mine');
      expect(back.injectionTime, UserScriptInjectionTime.AT_DOCUMENT_END);
      expect(s.copyWith(groupName: 'g2').groupName, 'g2');
    });
  });

  group('UserScriptInjectionTime wire', () {
    test('serializes as index int', () {
      expect(UserScriptInjectionTime.AT_DOCUMENT_START.index, 0);
      expect(UserScriptInjectionTime.AT_DOCUMENT_END.index, 1);
    });
  });

  group('MetaTag', () {
    test('toJson nests MetaTagAttribute maps', () {
      final t = MetaTag.fromTrusted(
        name: 'viewport',
        content: 'width=device-width',
        attrs: [MetaTagAttribute.fromTrusted(name: 'data-x', value: '1')],
      );
      expect(t.toJson(), {
        'name': 'viewport',
        'content': 'width=device-width',
        'attrs': [
          {'name': 'data-x', 'value': '1'},
        ],
      });
    });

    test('fromJson is null/missing-key tolerant + round-trip', () {
      final t = MetaTag.fromWire({}).getOrThrow();
      expect(t.name, isNull);
      expect(t.content, isNull);
      expect(t.attrs, isNull);

      final full = MetaTag.fromTrusted(
        name: 'n',
        content: 'c',
        attrs: [MetaTagAttribute.fromTrusted(name: 'a', value: 'b')],
      );
      final back = MetaTag.fromWire(full.toJson()).getOrThrow();
      expect(back.name, 'n');
      expect(back.attrs, hasLength(1));
      expect(back.attrs!.first.name, 'a');
      expect(back.attrs!.first.value, 'b');
      expect(full.copyWith(content: 'c2').content, 'c2');
    });
  });
}
