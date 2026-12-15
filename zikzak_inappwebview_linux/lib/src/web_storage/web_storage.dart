import 'dart:convert';

import 'package:zikzak_inappwebview_platform_interface/zikzak_inappwebview_platform_interface.dart';

import '../in_app_webview/in_app_webview_controller.dart';

/// Object specifying creation parameters for creating a [LinuxWebStorage].
///
/// When adding additional fields make sure they can be null or have a default
/// value to avoid breaking changes. See [PlatformWebStorageCreationParams] for
/// more information.
class LinuxWebStorageCreationParams extends PlatformWebStorageCreationParams {
  /// Creates a new [LinuxWebStorageCreationParams] instance.
  const LinuxWebStorageCreationParams({
    required super.localStorage,
    required super.sessionStorage,
  });

  /// Creates a [LinuxWebStorageCreationParams] instance based on [PlatformWebStorageCreationParams].
  factory LinuxWebStorageCreationParams.fromPlatformWebStorageCreationParams(
    // Recommended placeholder to prevent being broken by platform interface.
    // ignore: avoid_unused_constructor_parameters
    PlatformWebStorageCreationParams params,
  ) {
    return LinuxWebStorageCreationParams(
      localStorage: params.localStorage,
      sessionStorage: params.sessionStorage,
    );
  }
}

///{@macro zikzak_inappwebview_platform_interface.PlatformWebStorage}
class LinuxWebStorage extends PlatformWebStorage {
  /// Constructs a [LinuxWebStorage].
  LinuxWebStorage(PlatformWebStorageCreationParams params)
    : super.implementation(
        params is LinuxWebStorageCreationParams
            ? params
            : LinuxWebStorageCreationParams.fromPlatformWebStorageCreationParams(
                params,
              ),
      );

  @override
  PlatformLocalStorage get localStorage => params.localStorage;

  @override
  PlatformSessionStorage get sessionStorage => params.sessionStorage;

  @override
  void dispose({bool isKeepAlive = false}) {
    localStorage.dispose();
    sessionStorage.dispose();
  }
}

/// Object specifying creation parameters for creating a [LinuxStorage].
///
/// When adding additional fields make sure they can be null or have a default
/// value to avoid breaking changes. See [PlatformStorageCreationParams] for
/// more information.
class LinuxStorageCreationParams extends PlatformStorageCreationParams {
  /// Creates a new [LinuxStorageCreationParams] instance.
  const LinuxStorageCreationParams({
    required super.controller,
    required super.webStorageType,
  });

  /// Creates a [LinuxStorageCreationParams] instance based on [PlatformStorageCreationParams].
  factory LinuxStorageCreationParams.fromPlatformStorageCreationParams(
    // Recommended placeholder to prevent being broken by platform interface.
    // ignore: avoid_unused_constructor_parameters
    PlatformStorageCreationParams params,
  ) {
    return LinuxStorageCreationParams(
      controller: params.controller,
      webStorageType: params.webStorageType,
    );
  }
}

///{@macro zikzak_inappwebview_platform_interface.PlatformStorage}
abstract mixin class LinuxStorage implements PlatformStorage {
  @override
  LinuxInAppWebViewController? controller;

  @override
  Future<int?> length() async {
    var result = await controller?.evaluateJavascript(
      source:
          """
    window.$webStorageType.length;
    """,
    );
    // evaluateJavascript already JSON-decodes the result, so a length arrives
    // as int (a String would only appear from a legacy native build).
    return result is int
        ? result
        : (result is String ? int.tryParse(result) : null);
  }

  @override
  Future<void> setItem({required String key, required dynamic value}) async {
    var encodedValue = json.encode(value);
    await controller?.evaluateJavascript(
      source:
          """
    window.$webStorageType.setItem(${json.encode(key)}, ${value is String ? encodedValue : "JSON.stringify($encodedValue)"});
    """,
    );
  }

  @override
  Future<dynamic> getItem({required String key}) async {
    var itemValue = await controller?.evaluateJavascript(
      source:
          """
    window.$webStorageType.getItem(${json.encode(key)});
    """,
    );

    if (itemValue == null) {
      return null;
    }

    try {
      return json.decode(itemValue);
    } on FormatException {
      // Not JSON: return the stored string as is.
    }

    return itemValue;
  }

  @override
  Future<void> removeItem({required String key}) async {
    await controller?.evaluateJavascript(
      source:
          """
    window.$webStorageType.removeItem(${json.encode(key)});
    """,
    );
  }

  @override
  Future<List<WebStorageItem>> getItems() async {
    var webStorageItems = <WebStorageItem>[];

    List<Map<dynamic, dynamic>>? items = (await controller?.evaluateJavascript(
      source:
          """
(function() {
  var webStorageItems = [];
  for(var i = 0; i < window.$webStorageType.length; i++){
    var key = window.$webStorageType.key(i);
    webStorageItems.push(
      {
        key: key,
        value: window.$webStorageType.getItem(key)
      }
    );
  }
  return webStorageItems;
})();
    """,
    ))?.cast<Map<dynamic, dynamic>>();

    if (items == null) {
      return webStorageItems;
    }

    for (var item in items) {
      webStorageItems.add(
        WebStorageItem.fromTrusted(key: item["key"], valueWire: item["value"]),
      );
    }

    return webStorageItems;
  }

  @override
  Future<void> clear() async {
    await controller?.evaluateJavascript(
      source:
          """
    window.$webStorageType.clear();
    """,
    );
  }

  @override
  Future<String> key({required int index}) async {
    var result = await controller?.evaluateJavascript(
      source:
          """
    window.$webStorageType.key($index);
    """,
    );
    // evaluateJavascript already JSON-decodes the result; a null/missing
    // result means no key exists at [index] (the platform interface promises
    // a non-null String, so there is nothing valid to return).
    if (result is String) {
      return result;
    }
    throw StateError('No key found at index $index in $webStorageType');
  }

  @override
  void dispose({bool isKeepAlive = false}) {
    controller = null;
  }
}

/// Object specifying creation parameters for creating a [LinuxLocalStorage].
///
/// When adding additional fields make sure they can be null or have a default
/// value to avoid breaking changes. See [PlatformLocalStorageCreationParams] for
/// more information.
class LinuxLocalStorageCreationParams
    extends PlatformLocalStorageCreationParams {
  /// Creates a new [LinuxLocalStorageCreationParams] instance.
  LinuxLocalStorageCreationParams(super.params);

  /// Creates a [LinuxLocalStorageCreationParams] instance based on [PlatformLocalStorageCreationParams].
  factory LinuxLocalStorageCreationParams.fromPlatformLocalStorageCreationParams(
    // Recommended placeholder to prevent being broken by platform interface.
    // ignore: avoid_unused_constructor_parameters
    PlatformLocalStorageCreationParams params,
  ) {
    return LinuxLocalStorageCreationParams(params);
  }
}

///{@macro zikzak_inappwebview_platform_interface.PlatformLocalStorage}
class LinuxLocalStorage extends PlatformLocalStorage with LinuxStorage {
  /// Constructs a [LinuxLocalStorage].
  LinuxLocalStorage(PlatformLocalStorageCreationParams params)
    : super.implementation(
        params is LinuxLocalStorageCreationParams
            ? params
            : LinuxLocalStorageCreationParams.fromPlatformLocalStorageCreationParams(
                params,
              ),
      ) {
    // Store the back-reference in the mixin field so LinuxStorage.dispose()
    // can actually release it (reads must not go through params.controller).
    controller = this.params.controller as LinuxInAppWebViewController?;
  }

  /// Default storage
  factory LinuxLocalStorage.defaultStorage({
    required PlatformInAppWebViewController? controller,
  }) {
    return LinuxLocalStorage(
      LinuxLocalStorageCreationParams(
        PlatformLocalStorageCreationParams(
          PlatformStorageCreationParams(
            controller: controller,
            webStorageType: WebStorageType.LOCAL_STORAGE,
          ),
        ),
      ),
    );
  }
}

/// Object specifying creation parameters for creating a [LinuxSessionStorage].
///
/// When adding additional fields make sure they can be null or have a default
/// value to avoid breaking changes. See [PlatformSessionStorageCreationParams] for
/// more information.
class LinuxSessionStorageCreationParams
    extends PlatformSessionStorageCreationParams {
  /// Creates a new [LinuxSessionStorageCreationParams] instance.
  LinuxSessionStorageCreationParams(super.params);

  /// Creates a [LinuxSessionStorageCreationParams] instance based on [PlatformSessionStorageCreationParams].
  factory LinuxSessionStorageCreationParams.fromPlatformSessionStorageCreationParams(
    // Recommended placeholder to prevent being broken by platform interface.
    // ignore: avoid_unused_constructor_parameters
    PlatformSessionStorageCreationParams params,
  ) {
    return LinuxSessionStorageCreationParams(params);
  }
}

///{@macro zikzak_inappwebview_platform_interface.PlatformSessionStorage}
class LinuxSessionStorage extends PlatformSessionStorage with LinuxStorage {
  /// Constructs a [LinuxSessionStorage].
  LinuxSessionStorage(PlatformSessionStorageCreationParams params)
    : super.implementation(
        params is LinuxSessionStorageCreationParams
            ? params
            : LinuxSessionStorageCreationParams.fromPlatformSessionStorageCreationParams(
                params,
              ),
      ) {
    // Store the back-reference in the mixin field so LinuxStorage.dispose()
    // can actually release it (reads must not go through params.controller).
    controller = this.params.controller as LinuxInAppWebViewController?;
  }

  /// Default storage
  factory LinuxSessionStorage.defaultStorage({
    required PlatformInAppWebViewController? controller,
  }) {
    return LinuxSessionStorage(
      LinuxSessionStorageCreationParams(
        PlatformSessionStorageCreationParams(
          PlatformStorageCreationParams(
            controller: controller,
            webStorageType: WebStorageType.SESSION_STORAGE,
          ),
        ),
      ),
    );
  }
}
