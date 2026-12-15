// Migrated from @ExchangeableObject codegen by zorphy_migrator — hand-written
// entity (the migrator flagged the custom @ExchangeableObjectConstructor as
// manual): fork default (type = STRING) preserved via @JsonKey defaultValue,
// the constructor assert (dev-time validation only) is dropped.

import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../../../web_message/platform_web_message_port.dart';

part 'web_message.zorphy.dart';

///The Dart representation of the HTML5 PostMessage event.
///See https://html.spec.whatwg.org/multipage/comms.html#the-messageevent-interfaces for definition of a MessageEvent in HTML5.
abstract interface class _$WebMessageRich {
  List<IWebMessagePort>? get ports;
  WebMessageType get type;
  dynamic get data;
}


@ZorphyValue()
abstract class $WebMessage implements _$WebMessageRich {
  ///The data of the message.
  @ZorphyField(wireName: 'data')
  Object? get dataWire;

  @override
  dynamic get data => dataWire;

  ///The payload type of the message.
  @ZorphyField(wireName: 'type')
  Object? get typeWire;

  @override
  WebMessageType get type => typeWire == null ? WebMessageType.STRING : _typeFromJson(typeWire);

  ///The ports that are sent with the message.
  @ZorphyField(wireName: 'ports')
  Object? get portsWire;

  @override
  List<IWebMessagePort>? get ports => _portsFromJson(portsWire);
}

WebMessageType _typeFromJson(Object? value) {
  if (value is! int) return WebMessageType.STRING;
  return value >= 0 && value < WebMessageType.values.length
      ? WebMessageType.values[value]
      : WebMessageType.STRING;
}

List<IWebMessagePort>? _portsFromJson(Object? value) =>
    value is List ? List<IWebMessagePort>.from(value.map((e) => e)) : null;

///The type corresponding to the [WebMessage].
enum WebMessageType {
  ///Indicates the payload of WebMessageCompat is String.
  STRING,

  ///Indicates the payload of WebMessageCompat is JavaScript ArrayBuffer.
  ///
  ///**NOTE**: available only if [WebViewFeature.WEB_MESSAGE_ARRAY_BUFFER] feature is supported.
  ARRAY_BUFFER,
}
