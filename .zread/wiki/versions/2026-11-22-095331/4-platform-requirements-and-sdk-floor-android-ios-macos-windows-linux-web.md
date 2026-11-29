Before writing a single line of Flutter code against `zikzak_inappwebview`, you need to know the **minimum viable ground** the plugin stands on. Because this repository is a **federated plugin** split across six operating systems, "the SDK floor" is not one number — it is a matrix of Dart and Flutter constraints, native API levels, Swift Package Manager (SPM) platforms, CMake versions, C++ standards, and external runtime dependencies such as Microsoft Edge WebView2 and WPE WebKit. Understanding these requirements upfront prevents frustrating build-time errors like `MissingPluginException`, Swift compiler override failures, CMake configuration aborts, or Pub dependency solver conflicts. This guide walks you through the exact verified platform floors and toolchain requirements for Flutter, Android, iOS, macOS, Windows, Linux, and Web, and shows how the repository's CI pipeline enforces them so that what works on your machine also works for your users.

Sources: [README.md](README.md#L61-L71), [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L1-L43)

## Architectural Map of SDK Floors Across the Monorepo

Every supported platform draws its minimum version from a specific native or build configuration file inside its dedicated implementation package rather than from a central configuration variable. The root `zikzak_inappwebview` package establishes the universal **Dart SDK** and **Flutter SDK** floor across all subpackages, while each platform package enforces its own native constraints. The diagram below illustrates how Flutter's federated plugin registration connects the root package to each platform implementation and where each platform's native SDK floor is declared.

```mermaid
graph TD
    App["Consumer Flutter App<br/>(Flutter >= 3.50.0, Dart >= 3.13.0)"]
    Root["zikzak_inappwebview<br/>(Umbrella Package v6.5.0)"]
    Plat["zikzak_inappwebview_platform_interface<br/>(Dart >= 3.13.0 / Flutter >= 3.50.0)"]
    Android["zikzak_inappwebview_android<br/>(Android API 24+, compileSdk 36, Java 17)"]
    IOS["zikzak_inappwebview_ios<br/>(iOS 15.0+, Swift Tools 5.9)"]
    MacOS["zikzak_inappwebview_macos<br/>(macOS 12.0+, Swift Tools 5.9)"]
    Win["zikzak_inappwebview_windows<br/>(Win 10 1809+, C++20, WebView2 1.0.1210.39)"]
    WinFork["zikzak_webview_windows<br/>(Fork v0.5.0, Dart >= 3.8.0)"]
    Linux["zikzak_inappwebview_linux<br/>(WPE WebKit >= 2.50, CMake >= 3.12, C++17)"]
    Web["zikzak_inappwebview_web<br/>(Flutter Web / package:web ^1.1.1)"]

    App -->|"depends on ^6.5.0"| Root
    Root -->|"depends on ^6.5.0"| Plat
    Root -->|"default_package"| Android
    Root -->|"default_package"| IOS
    Root -->|"default_package"| MacOS
    Root -->|"default_package"| Win
    Root -->|"default_package"| Linux
    Root -->|"default_package"| Web
    Win -->|"depends on ^0.5.0"| WinFork
    Android --> Plat
    IOS --> Plat
    MacOS --> Plat
    Win --> Plat
    Linux --> Plat
    Web --> Plat
```

As illustrated above, `zikzak_inappwebview` acts purely as an umbrella package that delegates to platform implementations. When you run `flutter pub get`, Pub resolves the Dart and Flutter version constraints across all packages in the dependency graph simultaneously. Consequently, even if you only target iOS or Android, the **transitive Dart/Flutter floor** applies across the entire graph because `zikzak_inappwebview` lists all six platform packages as dependencies.

Sources: [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L14-L29), [zikzak_inappwebview_android/pubspec.yaml](zikzak_inappwebview_android/pubspec.yaml#L14-L20), [zikzak_inappwebview_ios/pubspec.yaml](zikzak_inappwebview_ios/pubspec.yaml#L14-L20), [zikzak_inappwebview_macos/pubspec.yaml](zikzak_inappwebview_macos/pubspec.yaml#L14-L20), [zikzak_inappwebview_windows/pubspec.yaml](zikzak_inappwebview_windows/pubspec.yaml#L6-L26), [zikzak_inappwebview_linux/pubspec.yaml](zikzak_inappwebview_linux/pubspec.yaml#L14-L22), [zikzak_inappwebview_web/pubspec.yaml](zikzak_inappwebview_web/pubspec.yaml#L6-L26)

## Summary Comparison Table of Minimum Requirements

Before diving into platform-specific nuances, the table below provides a complete, verified reference of the minimum software, SDK, and runtime versions required by `zikzak_inappwebview` (version `6.5.0` as of the current release line).

| Platform / Component | Minimum Required Version | Native Build / Compile Target | Key Build Tools & Dependencies | Verification Source |
| :--- | :--- | :--- | :--- | :--- |
| **Flutter Framework** | **3.50.0+** (ships Dart 3.14.0) | Required for iOS platform-view rendering fix (#331) & `meta ^1.19.0` pin (#393) | `flutter-action@v2` in CI; `resolve-floor` job validates minimal consumer resolution | `pubspec.yaml`, `ci.yml` |
| **Dart SDK (All Packages)** | **3.13.0+** (`>=3.13.0 <4.0.0`) | Universal across all federated packages | Dart 3.13.0+ runtime | All `pubspec.yaml` files |
| **Android** | **API 24+** (Android 7.0 Nougat) | `compileSdkVersion 36`, `minSdkVersion 24`, Java 17 | Android Gradle Plugin (AGP) **8.13.1**, `androidx.webkit:webkit:1.15.0` | `android/build.gradle`, `app/build.gradle.kts` |
| **iOS** | **iOS 15.0+** | Swift Package Manager `.iOS("15.0")` (App example: `16.4`) | `swift-tools-version: 5.9`, `OrderedSet` (`6.0.3+`), `PrivacyInfo.xcprivacy` | `Package.swift` (iOS) |
| **macOS** | **macOS 12.0+** | Swift Package Manager `.macOS("12.0")` (App example: `13.5`) | `swift-tools-version: 5.9`, `ZikzakExceptionCatcher` ObjC target | `Package.swift` (macOS) |
| **Windows** | **Windows 10 (1809+)** | C++20 (`cxx_std_20`), MSVC `/await` | Visual Studio 2019+, Windows 11 SDK (`10.0.22000.194+`), **WebView2 Runtime** (`1.0.1210.39`), WIL (`1.0.220914.1`) | `CMakeLists.txt` (Windows), `README.md` |
| **Linux** | **WPE WebKit 2.50+** | C++17 (`CMAKE_CXX_STANDARD 17`), CMake **3.12+** (Plugin), CMake **3.13+** (Runner) | `wpe-webkit-2.0`, `wpe-platform-2.0`, `wpe-platform-headless-2.0`, `wpe-1.0`, `epoxy`, `gtk+-3.0` | `CMakeLists.txt` (Linux), `README.md` |
| **Web** | **Any modern browser** | Dart-to-JS / Wasm (`package:web: ^1.1.1`) | Flutter Web SDK, `flutter_web_plugins` | `zikzak_inappwebview_web/pubspec.yaml` |

Sources: [README.md](README.md#L61-L71), [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L14-L16), [zikzak_inappwebview_android/android/build.gradle](zikzak_inappwebview_android/android/build.gradle#L10-L65), [zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Package.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Package.swift#L1-L34), [zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Package.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Package.swift#L1-L30), [zikzak_webview_windows/windows/CMakeLists.txt](zikzak_webview_windows/windows/CMakeLists.txt#L1-L93), [zikzak_inappwebview_linux/linux/CMakeLists.txt](zikzak_inappwebview_linux/linux/CMakeLists.txt#L1-L65), [zikzak_inappwebview_web/pubspec.yaml](zikzak_inappwebview_web/pubspec.yaml#L6-L26)

## The Cross-Cutting Baseline: Dart and Flutter SDK Constraints

Every package inside this monorepo—from the platform interface (`zikzak_inappwebview_platform_interface`) and the six platform implementations to the umbrella package (`zikzak_inappwebview`) and the unpublised intelligence module (`zikzak_inappwebview_module`)—declares an identical Dart and Flutter constraint in its `pubspec.yaml`:

```yaml
environment:
  sdk: ">=3.13.0 <4.0.0"
  flutter: ">=3.50.0"
```

While the Dart language constraint is `>=3.13.0 <4.0.0`, Flutter **3.50.0** is the strict minimum Flutter SDK required to build any application using this plugin (Flutter 3.50.0 bundles Dart 3.14.0). Two primary architectural forces set this elevated Flutter floor of `3.50.0`. First, the iOS implementation relies on Flutter's modern **Swift Package Manager (SPM)** integration and platform-view rendering pipeline; issue `#331` (upstream `flutter/flutter#193363`) introduced a platform-view "rendering layer confusion" regression on iOS that was only resolved starting in Flutter `3.50.0`. Attempting to run on Flutter versions prior to `3.50.0` triggers platform view rendering issues on iOS. Second, transitive dependencies in the intelligence tier—specifically the `zuraffa_session: ^7.5.0` family used for portable sessions and passkeys—pin `meta: ^1.19.0`, which itself requires a newer Flutter SDK than older LTS releases provide.

Furthermore, CI enforces this baseline through a dedicated **`resolve-floor`** job in `.github/workflows/ci.yml`. This job spins up a clean environment with `flutter-version: 3.50.0`, generates a minimal consumer probe app depending on `zikzak_inappwebview` via path override and `equatable: ^3.0.0`, runs `flutter pub get`, and asserts that the dependency graph resolves cleanly to path packages and `zuraffa 7.x`. If you ever lower or raise the `flutter:` constraint in `pubspec.yaml`, you must move the `flutter-version` pin in the `resolve-floor` CI job in lockstep.

Sources: [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L14-L43), [zikzak_inappwebview_platform_interface/pubspec.yaml](zikzak_inappwebview_platform_interface/pubspec.yaml#L14-L20), [zikzak_inappwebview_module/pubspec.yaml](zikzak_inappwebview_module/pubspec.yaml#L11-L14), [CHANGELOG.md](CHANGELOG.md#L1-L15), [.github/workflows/ci.yml](.github/workflows/ci.yml#L161-L180)

## Android: API 24 Floor, `compileSdk 36`, and AGP 8.13.1

On Android, `zikzak_inappwebview_android` wraps Android's native `android.webkit.WebView` and `androidx.webkit` APIs. The native library module defines its compilation and compatibility parameters in `zikzak_inappwebview_android/android/build.gradle`. **Every consuming Android app must set `minSdkVersion` (or `minSdk`) to at least `24` (Android 7.0 Nougat)**. The plugin compiles against **`compileSdkVersion 36`**, targets **Java 17** bytecode (`sourceCompatibility` and `targetCompatibility` set to `JavaVersion.VERSION_17`), and uses **Android Gradle Plugin (AGP) 8.13.1** along with AndroidX libraries including `androidx.webkit:webkit:1.15.0`, `androidx.browser:browser:1.8.0`, `androidx.appcompat:appcompat:1.7.0`, and `androidx.swiperefreshlayout:swiperefreshlayout:1.1.0`.

Why is `minSdk 24` required rather than the `21` default of older Flutter templates? Modern Android WebView features—such as `WebViewAssetLoader` handling for custom schemes, safe browsing verification, modern TLS defaults, and `androidx.webkit` 1.15.0 behaviors (including **16 KB memory page size alignment** support required by Android 15+ devices, which depends on `AGP >= 8.5.1`)—assume API 24+ capabilities and security patches. Additionally, because the plugin ships `consumerProguardFiles 'proguard-rules.pro'` and enables `minifyEnabled true` on release builds at the library level, R8/ProGuard rules are automatically merged into your app's release build without requiring manual rule copying.

To configure your Android app in `android/app/build.gradle.kts`, inherit Flutter's `compileSdk` and `ndkVersion`, explicitly set `minSdk = 24`, and align your Java/Kotlin compatibility with Java 17:

```kotlin
android {
    compileSdk = 36
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        minSdk = 24 // Required minimum for zikzak_inappwebview (Android 7.0+)
        targetSdk = flutter.targetSdkVersion
    }
}
```

Sources: [zikzak_inappwebview_android/android/build.gradle](zikzak_inappwebview_android/android/build.gradle#L1-L67), [zikzak_inappwebview/example/android/app/build.gradle.kts](zikzak_inappwebview/example/android/app/build.gradle.kts#L7-L41)

## Apple Platforms: Swift 5.9 SPM Packages and iOS 15.0 / macOS 12.0 Floors

In version `6.x`, the iOS and macOS implementations migrated to **Swift Package Manager (SPM)** rather than relying on legacy CocoaPods pods. Each package ships a native SPM manifest (`Package.swift`) declared with `swift-tools-version: 5.9`. Because Flutter's SPM integration generates a shared `FlutterFramework` package inside the consuming app's `.xcodeproj`, **any iOS or macOS app consuming this plugin must use an Xcode version that supports SPM plugins (Xcode 15 / Swift 5.9 or newer)**. In CI, iOS and macOS apps are compiled on `macos-15` runners (Xcode 16, Swift 6 toolchain) via `flutter build ios --release --no-codesign` and `flutter build macos --debug`.

On **iOS**, the SPM manifest explicitly sets `.iOS("15.0")`. Every API introduced after iOS 15.0—such as passkey / WebAuthn support (iOS 17.4+), specific `WKWebView` or `UIScene` interfaces (iOS 15.4+, 16+, 16.4+)—is guarded at the Swift source level with `@available` or `#if` availability checks so that apps targeting iOS 15.0 can safely compile and link the library without crashing at startup. Note that the bundled example app in `zikzak_inappwebview/example/ios/Runner.xcodeproj/project.pbxproj` sets `IPHONEOS_DEPLOYMENT_TARGET = 16.4;` specifically to exercise newer APIs without unconditional guards during local QA, whereas your own application only needs to meet the **iOS 15.0+** floor. Similarly, on **macOS**, the SPM manifest declares `.macOS("12.0")`, and the bundled example app sets `MACOSX_DEPLOYMENT_TARGET = 13.5;`. The macOS package also includes a custom C/ObjC target named `ZikzakExceptionCatcher` alongside `zikzak_inappwebview_macos` to safely catch Objective-C `NSException` throws from WebKit deserialization and bridge them back to Dart as typed string errors. Both iOS and macOS manifests also link against `FlutterFramework` via `.package(name: "FlutterFramework", path: "../FlutterFramework")`, which Flutter's build system injects automatically when `flutter pub get` and `flutter build` run.

Sources: [zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Package.swift](zikzak_inappwebview_ios/ios/zikzak_inappwebview_ios/Package.swift#L1-L35), [zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Package.swift](zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Package.swift#L1-L31), [.github/workflows/ci.yml](.github/workflows/ci.yml#L289-L403)

## Windows: Windows 10 1809+, WebView2 Runtime, and the `zikzak_webview_windows` Fork

Windows support in `zikzak_inappwebview` is delivered through two cooperating packages: the Dart-to-Windows adapter `zikzak_inappwebview_windows` and the native C++ WebView2 plugin `zikzak_webview_windows` (`^0.5.0`), which is this repository's maintained fork of Niklas Schulze's `webview_windows` 0.4.0 carrying PR #334 (the WebView2 DevTools protocol API). Unlike the Google-Android/Apple-OS SDKs which are bundled with the OS, Microsoft Edge **WebView2 is a runtime component** that must be present on the target machine. Therefore, **Windows 10 version 1809 (October 2018 Update) or newer is required at runtime**, along with the **Microsoft Edge WebView2 Runtime** installed on the user's machine (at build time, NuGet pulls `Microsoft.Web.WebView2` version `1.0.1210.39` and `Microsoft.Windows.ImplementationLibrary` version `1.0.220914.1`).

On the development/build side, compiling the Windows C++ layer requires **Visual Studio 2019 or newer** with C++20 support (`target_compile_features(${PLUGIN_NAME} PUBLIC cxx_std_20)` and MSVC coroutine flag `/await`) and the **Windows 11 SDK (`10.0.22000.194` or higher)**. CMake (`cmake_minimum_required(VERSION 3.15)`) automatically locates or downloads `nuget.exe` to restore native dependencies into `${CMAKE_BINARY_DIR}/packages`. Before initializing a webview on a Windows device, it is best practice to call `InAppWebViewController.getWebViewVersion()` (or the underlying `zikzak_webview_windows` extension); if it returns `null`, the WebView2 Runtime is missing and the user should be directed to the WebView2 installation page. One historical packaging detail worth noting: `zikzak_webview_windows` widened its Dart SDK constraint to `>=3.8.0 <4.0.0` and declared `flutter: >=3.50.0` so that it remains compatible with modern Dart 3 consumers while satisfying the overall monorepo Flutter floor.

Sources: [zikzak_webview_windows/README.md](zikzak_webview_windows/README.md#L1-L39), [zikzak_webview_windows/windows/CMakeLists.txt](zikzak_webview_windows/windows/CMakeLists.txt#L1-L93), [zikzak_webview_windows/pubspec.yaml](zikzak_webview_windows/pubspec.yaml#L1-L25), [zikzak_inappwebview_windows/pubspec.yaml](zikzak_inappwebview_windows/pubspec.yaml#L1-L38)

## Linux: WPE WebKit 2.50+ and the Headless `WPEPlatform` Backend

As of version `6.4.0`, the Linux implementation (`zikzak_inappwebview_linux`) was re-based off WebKitGTK and onto **WPE WebKit** (`wpewebkit.org`), rendering off-screen through the headless `WPEPlatform` backend and compositing frames into Flutter as GPU textures (with zero-copy EGL image import and automatic pixel-fallback). Consequently, running or building for Linux requires specific native libraries installed on the host system. The minimum runtime/build requirement is **WPE WebKit 2.50 or newer** along with the WPEPlatform libraries, verified at CMake configuration time via `pkg-config`:

- **`wpe-webkit-2.0`** (>= 2.50) — WPE WebKit core API
- **`wpe-platform-2.0`** — WPEPlatform compositor API (with `webkit_web_view_get_wpe_view` verified via `check_cxx_source_compiles`; falls back to `wpebackend-fdo-1.0` only if `WPEPlatform` is unavailable)
- **`wpe-platform-headless-2.0`** — Headless off-screen WPEPlatform backend
- **`wpe-1.0`** — `libwpe` protocol library
- **`epoxy`**, **`gtk+-3.0`** (for GDK display/event handling), and **`libsecret-1-dev`** (for secure credential storage)

The plugin's `CMakeLists.txt` requires **CMake 3.12 or newer** (while Flutter's Linux runner template requires CMake 3.13+), uses **C++17** (`CMAKE_CXX_STANDARD 17`), and bundles `nlohmann/json` `3.11.3`. If you are running **Ubuntu 24.04**, note that Ubuntu 24.04's official apt repositories do not package WPE WebKit 2.50+ or the headless WPEPlatform backend; you must either run Debian 13 / Fedora / Arch Linux (where distribution packages are available) or build `libwpe` and `wpewebkit` from source into a user prefix (such as `$HOME/.local/opt/wpe`) and export `PKG_CONFIG_PATH=$HOME/.local/opt/wpe/lib/pkgconfig` before invoking `flutter run` or `flutter build linux`. Additionally, under CMake 4 environments, exporting `CMAKE_POLICY_VERSION_MINIMUM=3.5` is needed when compiling the example's googletest dependency, and CI asserts `pkg-config --atleast-version=2.50 wpe-webkit-2.0` inside its Debian `sid` container across both `ubuntu-24.04` and `ubuntu-24.04-arm` architectures.

Sources: [zikzak_inappwebview_linux/README.md](zikzak_inappwebview_linux/README.md#L7-L104), [zikzak_inappwebview_linux/linux/CMakeLists.txt](zikzak_inappwebview_linux/linux/CMakeLists.txt#L1-L128), [.github/workflows/ci.yml](.github/workflows/ci.yml#L15-L90)

## Web: Dart-to-JS Baseline and `package:web` 1.1.1+

The Web implementation (`zikzak_inappwebview_web`) provides a Dart-first wrapper over standard browser DOM APIs using `package:web: ^1.1.1` and `flutter_web_plugins`. Rather than embedding a native browser engine inside a canvas or iframe (which modern browser security policies restrict), `zikzak_inappwebview_web` interacts directly with the host browser's DOM context. Because it is compiled by Dart's `dart2js` or `dart2wasm` compiler through Flutter Web, its requirements align directly with the **Flutter 3.50.0+ / Dart 3.13.0+** baseline. In CI, `zikzak_inappwebview_web` runs its unit tests directly in headless Chrome via `flutter test --platform chrome`. It is also worth noting that the `zuraffa_session: ^7.5.0` dependency (shipped as part of the portable sessions and passkey tier) was specifically patched in `zuraffa 7.2.0` to replace raw 64-bit integer literals with a `BigInt` digest helper so that Flutter Web `dart2js` compilation succeeds without numeric overflow errors.

Sources: [zikzak_inappwebview_web/pubspec.yaml](zikzak_inappwebview_web/pubspec.yaml#L1-L36), [zikzak_inappwebview/pubspec.yaml](zikzak_inappwebview/pubspec.yaml#L30-L42), [.github/workflows/ci.yml](.github/workflows/ci.yml#L146-L159)

## How Requirements Are Enforced: CI Jobs and Verification Guards

The repository does not merely document these platform floors in prose—it actively verifies them on every pull request and merge to `master` through `.github/workflows/ci.yml`. The table below summarizes the CI jobs responsible for guarding platform floors and native build requirements:

| CI Job Name | Runner / Environment | What It Verifies |
| :--- | :--- | :--- |
| `resolve-floor` | `ubuntu-latest` (`flutter-version: 3.50.0`) | Creates a minimal consumer app depending on `zikzak_inappwebview`, `flutter`, and `equatable ^3.0.0`, then asserts `flutter pub get` succeeds on the declared Flutter 3.50.0 / Dart 3.14.0 floor and resolves `zuraffa 7.x`. |
| `analyze` & `test` | `ubuntu-latest` (`channel: stable`) | Runs `flutter pub get`, `flutter analyze --no-fatal-infos`, and `flutter test` across `platform_interface`, `webview_windows`, `web`, `macos`, `windows`, `linux`, `ios`, and umbrella packages. |
| `test-web` | `ubuntu-latest` (`channel: stable`) | Runs `flutter test --platform chrome` inside `zikzak_inappwebview_web` to verify Web DOM bridge contracts. |
| `build-linux` | `debian:sid` container (`ubuntu-24.04` & `ubuntu-24.04-arm`) | Installs native WPE/GTK/Epoxy dev packages, asserts `pkg-config --atleast-version=2.50 wpe-webkit-2.0`, bootstraps Flutter `3.50.0` from source for ARM64/x64, and runs native integration + `ctest`. |
| `build-ios` | `macos-15` (Xcode 16 / Swift 6) | Asserts the Swift 6 toolchain is active, overlays `zikzak_inappwebview_ios` and `zikzak_inappwebview_platform_interface` via `pubspec_overrides.yaml`, and runs `flutter build ios --release --no-codesign`. |
| `build-macos` | `macos-15` (Xcode 16 / Swift 6) | Overlays `zikzak_inappwebview_macos` and `zikzak_inappwebview_platform_interface` via `pubspec_overrides.yaml`, asserts that the lockfile resolves both from `path` rather than pub.dev, and runs `flutter build macos --debug`. |

A critical detail in `build-ios` and `build-macos` is how CI verifies that the native Swift code compiles against the local checkout rather than silently falling back to an older cached pub.dev release. By writing `pubspec_overrides.yaml` with local `path:` entries and checking `pubspec.lock` for `source: path`, CI guarantees that changes to Swift availability guards (such as the two-arm `#if compiler(>=6.0)` / `#else` override in `InAppWebView.swift`) are compiled against the target SDK.

Sources: [.github/workflows/ci.yml](.github/workflows/ci.yml#L91-L160), [.github/workflows/ci.yml](.github/workflows/ci.yml#L161-L255), [.github/workflows/ci.yml](.github/workflows/ci.yml#L256-L403), [scripts/local_ci.sh](scripts/local_ci.sh#L1-L60)

## Next Steps in the Wiki

Now that you understand the exact SDK floors, native toolchains, and system libraries required across all six platforms, continue through the **Get Started** track in sequence:

- **Continue to**: [Bootstrapping a Local Dev Checkout with dependency_overrides](5-bootstrapping-a-local-dev-checkout-with-dependency_overrides) — Learn how the monorepo's local `dependency_overrides` map connects the umbrella package to sibling platform packages on disk and how to avoid mixed-source resolution errors.
- **Then proceed to**: [Running the Example App Across Desktop and Mobile Targets](6-running-the-example-app-across-desktop-and-mobile-targets) — Put these SDK floors into practice by compiling and running `zikzak_inappwebview/example` on Android, iOS, macOS, Windows, Linux, and Web.
- **Related architecture context**: [Monorepo Layout: Ten Packages, One Federated Plugin](3-monorepo-layout-ten-packages-one-federated-plugin) and [Federated Plugin Wiring: default_package, pluginClass, and dartPluginClass](10-federated-plugin-wiring-default_package-pluginclass-and-dartpluginclass).