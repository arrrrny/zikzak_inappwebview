import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../enums/website_data_type.dart';

part 'website_data_record.zorphy.dart';

///Class that represents website data, grouped by domain name using the public suffix list.
abstract interface class _$WebsiteDataRecordRich {
  Set<WebsiteDataType>? get dataTypes;
}

@ZorphyValue()
abstract class $WebsiteDataRecord implements _$WebsiteDataRecordRich {
  ///The display name for the data record. This is usually the domain name.
  String? get displayName;

  ///The various types of website data that exist for this data record.
  @ZorphyField(wireName: 'dataTypes')
  Object? get dataTypesWire;

  @override
  Set<WebsiteDataType>? get dataTypes => _dataTypesFromJson(dataTypesWire);
}

Set<WebsiteDataType>? _dataTypesFromJson(Object? value) {
  if (value is! List) return null;
  return value.map((e) => websiteDataTypeFromWire(e)!).toSet();
}

