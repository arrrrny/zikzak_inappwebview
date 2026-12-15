import 'package:zorphy_annotation/zorphy_annotation.dart';

part 'web_storage_item.zorphy.dart';

///Class that represents a single web storage item of the JavaScript `window.sessionStorage` and `window.localStorage` objects.
abstract interface class _$WebStorageItemRich {
  dynamic get value;
}

@ZorphyValue()
abstract class $WebStorageItem implements _$WebStorageItemRich {
  ///Item key.
  String? get key;

  ///Item value.
  @ZorphyField(wireName: 'value')
  Object? get valueWire;

  @override
  dynamic get value => valueWire;
}
