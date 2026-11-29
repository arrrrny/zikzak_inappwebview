`zikzak_inappwebview` is an **app-facing federated plugin**: it exposes one Dart API while Flutter selects a platform-specific implementation package for Android, iOS, macOS, Linux, Windows, or Web. The wiring is declarative in each package’s `pubspec.yaml`, but it produces two distinct runtime concerns: native plugin registration and assignment of the Dart `InAppWebViewPlatform.instance`. Understanding that distinction explains why a web view can build successfully yet fail when a platform implementation has not been registered.

Sources: [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L18-L28), [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L55-L70)

## The Three Directives

The federation is expressed through three Flutter plugin metadata fields, each with a different responsibility:

| Field | Declared by | Responsibility | Present in this repository |
|---|---|---|---|
| `default_package` | App-facing package | Selects the endorsed implementation package for a platform when the app does not explicitly choose one | Android, iOS, macOS, Web, Windows, Linux |
| `pluginClass` | Platform implementation package | Names the native entry point that Flutter’s generated registrant invokes | Android, iOS, macOS, Linux, Web |
| `dartPluginClass` | Platform implementation package | Names the Dart class whose `registerWith()` assigns the selected platform interface instance | Android, iOS, macOS, Linux, Windows |

Every implementation package declares `implements: zikzak_inappwebview`. This identifies the app-facing plugin whose platform contract it satisfies, rather than creating another independent plugin identity. Android, iOS, macOS, and Linux declare both a native `pluginClass` and a Dart `dartPluginClass`; Web is Dart-only; Windows delegates native registration to the separately declared `zikzak_webview_windows` package.

Sources: [pubspec.yaml](zikzak_inappwebview_android/pubspec.yaml#L32-L50), [pubspec.yaml](zikzak_inappwebview_ios/pubspec.yaml#L32-L49), [pubspec.yaml](zikzak_inappwebview_macos/pubspec.yaml#L29-L36), [pubspec.yaml](zikzak_inappwebview_linux/pubspec.yaml#L29-L35), [pubspec.yaml](zikzak_inappwebview_web/pubspec.yaml#L10-L16), [pubspec.yaml](zikzak_inappwebview_windows/pubspec.yaml#L10-L16)

## Endorsement and Dart Registration Flow

The umbrella package supplies a normal hosted dependency for every endorsed implementation and names that implementation as the default for each supported target. Flutter resolves those declarations during plugin registration; generated native registrants handle the native side, while the Dart-side `dartPluginClass` registration supplies the object used by the platform-interface factories.

```mermaid
flowchart TD
    A["Application depends on zikzak_inappwebview"] --> B{"Target platform"}
    B -->|Android| C["zikzak_inappwebview_android"]
    B -->|iOS| D["zikzak_inappwebview_ios"]
    B -->|macOS| E["zikzak_inappwebview_macos"]
    B -->|Linux| F["zikzak_inappwebview_linux"]
    B -->|Windows| G["zikzak_inappwebview_windows"]
    B -->|Web| H["zikzak_inappwebview_web"]

    C --> I["AndroidInAppWebViewPlatform.registerWith()"]
    D --> J["IOSInAppWebViewPlatform.registerWith()"]
    E --> K["MacOSInAppWebViewPlatform.registerWith()"]
    F --> L["LinuxInAppWebViewPlatform.registerWith()"]
    G --> M["ZikzakInAppWebViewWindows.registerWith()"]
    H --> N["ZikzakInAppWebViewWeb.registerWith(registrar)"]

    I --> O["InAppWebViewPlatform.instance"]
    J --> O
    K --> O
    L --> O
    M --> O
    N --> O
```

The following table records the exact registration names used by the repository:

| Platform | `default_package` | `dartPluginClass` | `pluginClass` |
|---|---|---|---|
| Android | `zikzak_inappwebview_android` | `AndroidInAppWebViewPlatform` | `InAppWebViewFlutterPlugin` |
| iOS | `zikzak_inappwebview_ios` | `IOSInAppWebViewPlatform` | `InAppWebViewFlutterPlugin` |
| macOS | `zikzak_inappwebview_macos` | `MacOSInAppWebViewPlatform` | `InAppWebViewFlutterPlugin` |
| Linux | `zikzak_inappwebview_linux` | `LinuxInAppWebViewPlatform` | `InAppWebViewFlutterPlugin` |
| Windows | `zikzak_inappwebview_windows` | `ZikzakInAppWebViewWindows` | None in this package |
| Web | `zikzak_inappwebview_web` | None | `ZikzakInAppWebViewWeb` |

Sources: [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L55-L70), [pubspec.yaml](zikzak_inappwebview_android/pubspec.yaml#L44-L50), [pubspec.yaml](zikzak_inappwebview_ios/pubspec.yaml#L44-L49), [pubspec.yaml](zikzak_inappwebview_macos/pubspec.yaml#L30-L36), [pubspec.yaml](zikzak_inappwebview_linux/pubspec.yaml#L29-L35), [pubspec.yaml](zikzak_inappwebview_windows/pubspec.yaml#L10-L16), [pubspec.yaml](zikzak_inappwebview_web/pubspec.yaml#L10-L16)

## Native Registration Versus Dart Registration

Native registration and Dart registration do **not** have the same implementation type. On Android, for example, Flutter instantiates `InAppWebViewFlutterPlugin` and calls its engine-attachment lifecycle; the native class then creates the platform-view factory and native managers. Dart registration is a separate step performed by `AndroidInAppWebViewPlatform.registerWith()`, which assigns an `AndroidInAppWebViewPlatform` to the shared platform-interface singleton.

```mermaid
flowchart LR
    subgraph Native["Native registration"]
        A["Generated registrant"] --> B["pluginClass instance or register call"]
        B --> C["Native managers"]
        C --> D["Platform view factory"]
        C --> E["Method / event channels"]
    end

    subgraph Dart["Dart registration"]
        F["dartPluginClass.registerWith()"] --> G["InAppWebViewPlatform.instance"]
        G --> H["Platform object factories"]
    end

    D --> I["Flutter platform view"]
    H --> I
    E --> H
```

On Android, the generated registrant directly adds `InAppWebViewFlutterPlugin` to the engine. Its `onAttachedToEngine` initializes managers and registers `FlutterWebViewFactory` for platform views. The Dart class is exported separately and registers an `AndroidInAppWebViewPlatform` factory object; it does not subclass the Java native plugin class.

Sources: [GeneratedPluginRegistrant.java](zikzak_inappwebview/example/android/app/src/main/java/io/flutter/plugins/GeneratedPluginRegistrant.java#L14-L42), [InAppWebViewFlutterPlugin.java](zikzak_inappwebview_android/android/src/main/java/wtf/zikzak/zikzak_inappwebview_android/InAppWebViewFlutterPlugin.java#L75-L117), [inappwebview_platform.dart](zikzak_inappwebview_android/lib/src/inappwebview_platform.dart#L20-L25)

On Apple platforms, the native `pluginClass` is an Objective-C/Swift registration facade. iOS declares `InAppWebViewFlutterPlugin`, whose `register(with:)` delegates to `SwiftFlutterPlugin`; the latter registers the platform-view factory and constructs native managers. macOS similarly registers its method channel and `InAppWebViewFactory`. In both cases, `IOSInAppWebViewPlatform` or `MacOSInAppWebViewPlatform` remains the separate Dart-side registration class.

Sources: [InAppWebViewFlutterPlugin.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/InAppWebViewFlutterPlugin.swift#L3-L7), [SwiftFlutterPlugin.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Sources/zikzak_inappwebview_ios/SwiftFlutterPlugin.swift#L42-L70), [inappwebview_platform.dart](zikzak_inappwebview_ios/lib/src/inappwebview_platform.dart#L16-L20), [InAppWebViewFlutterPlugin.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebViewFlutterPlugin.swift#L4-L23), [inappwebview_platform.dart](zikzak_inappwebview_macos/lib/src/inappwebview_platform.dart#L12-L16)

Linux follows the same separation through its exported C registration symbol, `in_app_web_view_flutter_plugin_register_with_registrar`. The native implementation creates Linux manager objects and transfers ownership of the plugin object as needed. The Dart declaration names `LinuxInAppWebViewPlatform`, whose `registerWith()` installs the Linux platform interface implementation.

Sources: [in_app_web_view_flutter_plugin.h](zikzak_inappwebview_linux/linux/include/zikzak_inappwebview_linux/in_app_web_view_flutter_plugin.h#L12-L17), [zikzak_inappwebview_linux_plugin.cc](zikzak_inappwebview_linux/linux/zikzak_inappwebview_linux_plugin.cc#L78-L124), [inappwebview_platform.dart](zikzak_inappwebview_linux/lib/src/inappwebview_platform.dart#L17-L21)

## The Platform Interface Registration Seam

`InAppWebViewPlatform` is the Dart singleton that connects the app-facing API to a platform implementation. Its setter rejects `null` and calls `PlatformInterface.verify(instance, _token)` before assigning the singleton. Every implementation package therefore calls the same assignment operation, but supplies its own subtype.

```mermaid
classDiagram
    class PlatformInterface {
        <<plugin_platform_interface>>
    }

    class InAppWebViewPlatform {
        +static InAppWebViewPlatform? instance
        +createPlatformInAppWebViewController(params)
        +createPlatformInAppWebViewWidget(params)
        +createPlatformCookieManager(params)
    }

    class AndroidInAppWebViewPlatform
    class IOSInAppWebViewPlatform
    class MacOSInAppWebViewPlatform
    class LinuxInAppWebViewPlatform
    class ZikzakInAppWebViewWindows
    class ZikzakInAppWebViewWebPlatform

    PlatformInterface <|-- InAppWebViewPlatform
    InAppWebViewPlatform <|-- AndroidInAppWebViewPlatform
    InAppWebViewPlatform <|-- IOSInAppWebViewPlatform
    InAppWebViewPlatform <|-- MacOSInAppWebViewPlatform
    InAppWebViewPlatform <|-- LinuxInAppWebViewPlatform
    InAppWebViewPlatform <|-- ZikzakInAppWebViewWindows
    InAppWebViewPlatform <|-- ZikzakInAppWebViewWebPlatform
```

The token is private to `InAppWebViewPlatform`, and its constructor supplies that token to `PlatformInterface`. This prevents an unrelated class from becoming the singleton merely by implementing the same method surface. The factories exposed by the interface default to `UnimplementedError`; an implementation package overrides only the factories it supports, which is why capability differences are visible at the platform boundary.

Sources: [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L29-L52), [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L54-L98)

When a public controller factory is called, the platform interface first asserts that the singleton exists, invokes the selected implementation’s factory, and then verifies the returned controller’s platform-interface token. If registration has not happened, the assertion message identifies the missing `InAppWebViewPlatform.instance`; if registration happened but the returned object is invalid, token verification fails instead of crossing the seam.

Sources: [platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L68-L100), [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L41-L51)

## Windows and Web Exceptions

Windows does not declare a native `pluginClass` in `zikzak_inappwebview_windows`; it declares `dartPluginClass: ZikzakInAppWebViewWindows` and a custom Dart file name. Its controller uses `zikzak_webview_windows`, which in turn declares the native `ZikzakWebviewWindowsPlugin`. The generated Windows registrant therefore invokes the companion package’s native entry point, not an entry point owned by `zikzak_inappwebview_windows`.

```mermaid
flowchart TD
    A["Umbrella default_package"] --> B["zikzak_inappwebview_windows"]
    B --> C["Dart: ZikzakInAppWebViewWindows.registerWith()"]
    B --> D["Hosted dependency: zikzak_webview_windows"]
    D --> E["Native: ZikzakWebviewWindowsPlugin"]
    E --> F["WebView2 / companion plugin channel"]
    C --> G["InAppWebViewPlatform.instance"]
    G --> H["Windows controller and environment factories"]
    F --> H
```

The native companion registers the `io.jns.webview.win` method channel. The Windows Dart layer wraps the WebView2 environment and maps loading state changes into platform-interface callbacks. Because the native side belongs to the companion package, changing or debugging the Windows native plugin means tracing across package boundaries rather than looking only at `zikzak_inappwebview_windows`.

Sources: [pubspec.yaml](zikzak_inappwebview_windows/pubspec.yaml#L10-L25), [zikzak_webview_windows_plugin.cc](zikzak_webview_windows/windows/zikzak_webview_windows_plugin.cc#L76-L92), [in_app_webview_windows_platform.dart](zikzak_inappwebview_windows/lib/src/in_app_webview_windows_platform.dart#L18-L57)

Web is the inverse case: it has no native implementation and no `dartPluginClass`. Instead, its `pluginClass` names the Dart registrar type `ZikzakInAppWebViewWeb`, with `fileName` pointing to the library that exports it. The registrar receives Flutter’s web `Registrar` and installs `ZikzakInAppWebViewWebPlatform`, which supplies web widget, find-interaction, and headless factories. This is why `pluginClass` on Web does not imply a native binary.

Sources: [pubspec.yaml](zikzak_inappwebview_web/pubspec.yaml#L10-L24), [zikzak_inappwebview_web.dart](zikzak_inappwebview_web/lib/zikzak_inappwebview_web.dart#L6-L12), [in_app_webview_web_platform.dart](zikzak_inappwebview_web/lib/src/in_app_webview_web_platform.dart#L8-L35)

## Explicit Registration and Testability

The public `registerWith()` methods are intentionally callable from user code. The Linux example calls `LinuxInAppWebViewPlatform.registerWith()` during application startup, and Windows tests call `ZikzakInAppWebViewWindows.registerWith()` before constructing environment and cookie objects. This is useful when an app bypasses normal generated registration, runs integration tests, or supplies a custom implementation in unit tests. The platform-interface contract explicitly documents that unit tests may replace the instance with their own test implementation.

Explicit registration is not a replacement for native registration on platforms that require native managers. It only assigns the Dart singleton. Conversely, native registration alone does not guarantee that a Dart platform object has been installed: the declared `dartPluginClass` still has to perform its assignment.

Sources: [main.dart](zikzak_inappwebview_linux/example/lib/main.dart#L5-L9), [windows_cookie_profile_test.dart](zikzak_inappwebview_windows/test/windows_cookie_profile_test.dart#L109-L120), [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L41-L51), [lifecycle_test.dart](zikzak_inappwebview/example/integration_test/lifecycle_test.dart#L110-L120)

## Wiring Troubleshooting

| Symptom | Likely wiring issue | What to verify |
|---|---|---|
| Dart assertion says `InAppWebViewPlatform.instance` is null | Dart registration did not run, or an explicit `registerWith()` is missing in a custom host | Confirm the target’s `dartPluginClass` and call its public registration method when appropriate |
| Native plugin class is not found | Native metadata and generated registrant disagree | Compare `pluginClass` with the class/exported symbol and regenerate platform files after metadata changes |
| Web build cannot find the Dart registrar | Wrong `fileName` or wrong class name under `flutter.plugin.platforms.web` | Keep `pluginClass` equal to the exported registrar class and `fileName` relative to the package `lib` directory |
| Windows web view never reaches native code | The native plugin belongs to the companion package, not the Windows Dart wrapper | Verify the hosted dependency on `zikzak_webview_windows` and its native registrant |
| A custom platform implementation is rejected | Its type was not constructed with the private `InAppWebViewPlatform` token | Extend `InAppWebViewPlatform`; do not merely mimic its public methods |

Sources: [pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L55-L70), [inappwebview_platform.dart](zikzak_inappwebview_platform_interface/lib/src/inappwebview_platform.dart#L29-L52), [platform_inappwebview_controller.dart](zikzak_inappwebview_platform_interface/lib/src/in_app_webview/platform_inappwebview_controller.dart#L68-L100), [zikzak_webview_windows_plugin.cc](zikzak_webview_windows/windows/zikzak_webview_windows_plugin.cc#L76-L92)

## Where to Go Next

For the contracts that make this wiring possible, read [The Platform Interface as the Seam: Facades, Method Channels, and Platform Registration](11-the-platform-interface-as-the-seam-facades-method-channels-and-platform-registration). For the boundary between the thin umbrella plugin and the higher-level intelligence package, continue with [Two-Tier Split: Core Plugin vs. Module Intelligence Layer](12-two-tier-split-core-plugin-vs-module-intelligence-layer). To understand how the per-package dependencies and local development overrides are managed, see [Package Dependency Graph and Local Version Management](14-package-dependency-graph-and-local-version-management).