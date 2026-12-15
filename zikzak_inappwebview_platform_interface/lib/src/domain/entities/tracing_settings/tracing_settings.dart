import 'package:zorphy_annotation/zorphy_annotation.dart';

import '../enums/tracing_mode.dart';
import '../enums/tracing_category.dart';

part 'tracing_settings.zorphy.dart';

///Class that represents the settings used to configure the [PlatformTracingController].
///
///**Officially Supported Platforms/Implementations**:
///- Android native WebView ([Official API - TracingConfig](https://developer.android.com/reference/androidx/webkit/TracingConfig))
abstract interface class _$TracingSettingsRich {
  List<dynamic> get categories;
  TracingMode? get tracingMode;
}

@ZorphyValue()
abstract class $TracingSettings implements _$TracingSettingsRich {
  ///Adds predefined [TracingCategory] and/or custom [String] sets of categories to be included in the trace output.
  ///
  ///Note that the categories are defined by the currently-in-use version of WebView.
  ///They live in chromium code and are not part of the Android API.
  ///See [chromium documentation on tracing](https://www.chromium.org/developers/how-tos/trace-event-profiling-tool)
  ///for more details.
  ///
  ///A category pattern can contain wildcards, e.g. `"blink*"` or full category name e.g. `"renderer.scheduler"`.
  @ZorphyField(wireName: 'categories')
  Object? get categoriesWire;

  @override
  List<dynamic> get categories =>
      _deserializeCategories(categoriesWire as List<dynamic>);

  ///The tracing mode for this configuration.
  ///When tracingMode is not set explicitly, the default is [TracingMode.RECORD_CONTINUOUSLY].
  @ZorphyField(wireName: 'tracingMode')
  Object? get tracingModeWire;

  @override
  TracingMode? get tracingMode => _tracingModeFromJson(tracingModeWire);
}

List<dynamic> _deserializeCategories(List<dynamic> categories) {
  List<dynamic> deserializedCategories = [];
  for (dynamic category in categories) {
    if (category is String) {
      deserializedCategories.add(category);
    } else if (category is int) {
      final mode = tracingCategoryFromWire(category);
      if (mode != null) {
        deserializedCategories.add(mode);
      }
    }
  }
  return deserializedCategories;
}

TracingMode? _tracingModeFromJson(Object? value) => tracingModeFromWire(value);

