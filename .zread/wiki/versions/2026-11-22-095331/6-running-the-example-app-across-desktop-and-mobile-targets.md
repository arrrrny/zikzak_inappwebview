This page turns the repository’s example Flutter application into a practical launch guide. The goal is to help beginner developers understand where the app lives, what target-specific setup matters, and how to move from a clean checkout to a successful `flutter run` without guessing which caveats are real. The example app is concentrated in `zikzak_inappwebview/example` and includes runner projects for Android, iOS, macOS, Linux, Web, and Windows, so the same Dart app surface is exercised across several host implementations of the federated plugin.

## What the Example App Is

The example application is a Flutter app named `zikzak_inappwebview_example`. Its Dart entrypoint is `lib/main.dart`, and it is organized around a `MyApp` shell that immediately renders `WebviewScreens`, which is the main interactive catalog of the plugin’s capabilities. The app is intentionally broader than a single hello-world screen: it demonstrates assets, sample content, integration tests, and platform-specific runtime wiring that a beginner should expect to deal with when validating the plugin on real targets.

The shared assets live under `zikzak_inappwebview/example/assets`, and the app declares them in `pubspec.yaml`. The Flutter tooling discovers each platform runner through the generated metadata files, which are present for Android, iOS, Linux, macOS, Web, and Windows. This means that the example is not just documentation scaffolding; it is the canonical Flutter application used to exercise the plugin across the repository’s target matrix.

Sources: [main.dart](zikzak_inappwebview/example/lib/main.dart#L1-L17) [pubspec.yaml](zikzak_inappwebview/example/pubspec.yaml#L1-L79) [example README](zikzak_inappwebview/example/README.md#L1-L14) [metadata](zikzak_inappwebview/example/.metadata#L1-L30)

```mermaid
flowchart TD
    A[Start from repository root] --> B[Open example Flutter app]
    B --> C[Resolve local package dependencies]
    C --> D[Choose target platform]
    D --> E[Apply target-specific setup]
    E --> F[Run flutter run on selected device]
    F --> G[Navigate WebviewScreens catalog]
    G --> H[Validate target behavior and logs]
```

## Repository Placement and Why It Matters

The example app is nested inside the main plugin package at `zikzak_inappwebview/example`, not at the repository root. This matters because Flutter commands should be launched from the example directory so that the app’s `pubspec.yaml`, `analysis_options.yaml`, local overrides, and platform folders are the ones that govern the build. The top-level repository contains many sibling packages, including the platform-interface and end-package directories, but the runnable demonstration surface is this single example app.

The app entrypoint renders `MyApp`, which sets the app title and immediately loads `WebviewScreens`. The screen catalog is defined in `lib/webview_screen.dart`, and the app is wired to local demo assets through `pubspec.yaml`. That structure makes the example a good first target for beginners because the code path is short from launch to interactive UI, while still preserving real platform behavior.

Sources: [main.dart](zikzak_inappwebview/example/lib/main.dart#L1-L17) [webview_screen.dart](zikzak_inappwebview/example/lib/webview_screen.dart#L1-L1047) [pubspec.yaml](zikzak_inappwebview/example/pubspec.yaml#L1-L79)

## Target Coverage at a Glance

The example ships with runner projects for every major Flutter desktop and mobile target supported by the monorepo. The presence of `android`, `ios`, `linux`, `macos`, `web`, and `windows` directories means the example is ready to be opened and launched per host, provided the local Flutter toolchain is installed and the platform prerequisites are satisfied. For beginners, the safest mental model is: choose one target, follow its native setup, then run from the example directory.

| Target | Runner path | Beginner expectation | Primary takeaway |
|---|---|---|---|
| Android | `example/android` | Use a connected device or emulator; local Gradle wrapper is included | This is the standard mobile target for broad plugin validation |
| iOS | `example/ios` | Use macOS with Xcode and a simulator or device | The example includes iOS-specific build caveats in its docs |
| macOS | `example/macos` | Use macOS host with Xcode toolchain | The example documents a mandatory shared-file bootstrap step |
| Linux | `example/linux` | Use a Linux host with Flutter desktop enabled | The runner is generated as a Flutter Linux app |
| Web | `example/web` | Use Chrome or another supported browser target | The app includes a browser manifest and web runner scaffold |
| Windows | `example/windows` | Use Windows host with Visual Studio toolchain | The runner is generated as a Flutter Windows app |

Sources: [android runner tree](zikzak_inappwebview/example/android) [ios runner tree](zikzak_inappwebview/example/ios) [macos runner tree](zikzak_inappwebview/example/macos) [linux runner tree](zikzak_inappwebview/example/linux) [web runner tree](zikzak_inappwebview/example/web) [windows runner tree](zikzak_inappwebview/example/windows)

## Universal Run Flow

The universal path is deliberately simple. From the example app directory, resolve dependencies, confirm that Flutter can see at least one connected device, and start the app. The canonical command set is therefore `flutter pub get`, `flutter devices`, and `flutter run`. If you need a single command that works in more constrained environments, `flutter run -d <device-id>` is the direct way to target a specific simulator, emulator, browser, or desktop window.

This is the most beginner-friendly sequence because it avoids assuming that every target is ready at once. In practice, the hardest part is usually not the Flutter command itself but the host setup: Android SDK/emulator availability, Xcode signing for iOS, Linux desktop dependencies, or the macOS shared-file bootstrap. Once the chosen target is available, the example app is intended to build and run from the same example directory.

Sources: [example README](zikzak_inappwebview/example/README.md#L1-L14) [pubspec.yaml](zikzak_inappwebview/example/pubspec.yaml#L1-L79) [main.dart](zikzak_inappwebview/example/lib/main.dart#L1-L17)

```mermaid
sequenceDiagram
    participant Dev as Developer
    participant Ex as Example app
    participant Flutter as Flutter tool
    participant Target as Selected device

    Dev->>Ex: cd zikzak_inappwebview/example
    Dev->>Flutter: flutter pub get
    Flutter-->>Dev: dependencies resolved
    Dev->>Flutter: flutter devices
    Flutter-->>Dev: list simulators, emulators, browsers, desktops
    Dev->>Flutter: flutter run -d <device-id>
    Flutter->>Ex: build and launch runner
    Ex->>Target: display MyApp and WebviewScreens
```

## What You Should See When It Starts

When the app launches, the initial screen is not a blank platform shell. `main()` configures `ZikZagOptions` and then runs `MyApp`, which sets the app title and renders `WebviewScreens`. That screen is the actual demo surface for browsing the example scenarios. The app is therefore suitable for verifying that the platform view pipeline, native plugin registration, asset loading, and sample interactions are at least minimally functional.

The main screen shows the `InAppWebView Initial Data` demo and includes a navigation drawer labeled `InAppWebView widgets`. The screen source is large because it contains many widget examples and debug affordances, but the beginner-facing path is simple: confirm that the app launches, navigate the catalog, and then exercise the specific example that matches the platform capability you are validating.

Sources: [main.dart](zikzak_inappwebview/example/lib/main.dart#L18-L52) [webview_screen.dart](zikzak_inappwebview/example/lib/webview_screen.dart#L76-L183)

## macOS-Specific Run Notes

The macOS target has a documented repository-specific caveat. The example README states that two files, `index.html` and `sample-2.html`, must be manually added to the macOS runner’s Copy Bundle Resources build phase because the macOS runner is currently broken without them. That makes macOS a special case: the Flutter runner is present, but first-time setup should be treated as a two-step process where native project configuration matters before the first successful launch.

For beginners, this means you should not be surprised if macOS needs an extra manual step that the other targets do not. The correct mental model is not “Flutter failed,” but “this target has a documented native setup prerequisite.” The rest of the example app remains the same Dart code; only the macOS bundle assembly needs the shared HTML assets to be included.

Sources: [example README](zikzak_inappwebview/example/README.md#L1-L14) [Runner.xcscheme](zikzak_inappwebview/example/macos/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme#L1-L76)

## Android Run Notes

The Android runner is a conventional Flutter Android project with Gradle wrapper files included in the example. The app’s Android manifest declares the `android.permission.INTERNET` permission, which is essential because the demo is an in-app browser surface that loads web content. For a beginner, the practical path is to start from the example directory, ensure an Android emulator or device is visible to `flutter devices`, and then launch the app.

The presence of `android/app/src/debug/AndroidManifest.xml` and `android/app/src/profile/AndroidManifest.xml` also means the example follows the standard Flutter debug/profile build setup rather than a stripped-down minimal runner. This is a positive signal: the example is intended to be run as a normal Flutter app, not only analyzed in CI.

Sources: [AndroidManifest.xml](zikzak_inappwebview/example/android/app/src/main/AndroidManifest.xml#L1-L10) [gradle-wrapper.properties](zikzak_inappwebview/example/android/gradle/wrapper/gradle-wrapper.properties#L1-L5) [AndroidManifest debug](zikzak_inappwebview/example/android/app/src/debug/AndroidManifest.xml#L1-L4)

## iOS Run Notes

The iOS runner includes explicit repository guidance in the example README. It states that for iOS you need to replace `#include` with the documented import form shown in the README. This is a small but important beginner-facing caveat because it shows that iOS is not completely free of manual adjustment in this repo even though the runner project is present.

The iOS runner also contains a `Runner.xcodeproj` and a `Runner.xcworkspace`, which is the expected Flutter structure for launching from Xcode-aware tooling. In practice, beginners should treat iOS as the target where following the repository note is mandatory before attempting the first run, especially if they are not already familiar with Xcode project mechanics.

Sources: [example README](zikzak_inappwebview/example/README.md#L1-L14) [ios README](zikzak_inappwebview/example/ios/README.md#L1-L5) [Runner.xcscheme](zikzak_inappwebview/example/ios/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme#L1-L77)

## Linux, Web, and Windows Run Notes

Linux, Web, and Windows are present as first-class runner folders. The Linux runner contains `CMakeLists.txt` and `generated_plugins.cmake`, the Web runner contains `index.html`, `manifest.json`, and favicon assets, and the Windows runner contains the usual Visual Studio-generated structure plus `Flutter` plugin metadata. These are the artifacts Flutter expects when launching those targets from the example app directory.

For beginners, the important point is that these targets do not require the same repo-specific caveats documented for macOS and iOS. That does not mean host prerequisites are absent; it means the repository does not call out extra manual file surgery for those targets in the same way. The simplest approach is still to open the example directory, verify the target is visible to Flutter, and run the app there.

Sources: [CMakeLists.txt](zikzak_inappwebview/example/linux/CMakeLists.txt#L1-L24) [generated_plugins.cmake](zikzak_inappwebview/example/linux/flutter/generated_plugins.cmake#L1-L23) [index.html](zikzak_inappwebview/example/web/index.html#L1-L32) [manifest.json](zikzak_inappwebview/example/web/manifest.json#L1-L33) [windows Flutter tree](zikzak_inappwebview/example/windows/Flutter)

## Assets, Integration Tests, and Why They Are Part of the Run Experience

The example app is not just a UI demo; it is also the main place where the repository exercises real behavior. The app bundles assets under `assets/sample-icons` and declares them in `pubspec.yaml`, and it contains `integration_test` and `test` directories. This matters because a beginner should understand that “running the example” may also mean validating that assets load, sample pages render, and integration scenarios execute correctly on the chosen target.

The sample asset list includes JavaScript files such as `mandatory_web_message_channel.js` and `web_message_channel.js`, which are loaded by the demo logic rather than treated as irrelevant static files. The practical consequence is that platform targets should be run from the example directory with its declared assets intact; moving or renaming those files can distort the example experience even if the Dart code still compiles.

Sources: [pubspec.yaml](zikzak_inappwebview/example/pubspec.yaml#L1-L79) [example integration_test tree](zikzak_inappwebview/example/integration_test) [example test tree](zikzak_inappwebview/example/test)

## Local Package Resolution and Overrides

The example app depends on the local monorepo packages through path dependencies and is checked in with `pubspec_overrides.yaml`. That file is part of the developer workflow and is used to redirect local packages during checkout-based development. For a beginner, the key consequence is simple: run Flutter commands from the example directory, because that is where the local override file and app-level dependency graph live.

This also means that the example app is designed to be runnable in a monorepo context, not as a copied standalone project. If you are following the repository’s local workflow, the example should be treated as the primary launch surface for validating the plugin across targets.

Sources: [pubspec_overrides.yaml](zikzak_inappwebview/example/pubspec_overrides.yaml#L1-L19) [pubspec.yaml](zikzak_inappwebview/example/pubspec.yaml#L1-L79) [local_ci.sh](scripts/local_ci.sh#L1-L80)

## Suggested First-Run Checklist

For a beginner, the safest route is to choose exactly one target, confirm host prerequisites, and only then start Flutter. The repository’s own example documentation says to “launch” the example directory, and the app’s code confirms that the intended first screen is the `WebviewScreens` catalog rather than a hidden test harness. The following checklist turns that guidance into a predictable first-run sequence.

| Step | Action | Why it matters |
|---|---|---|
| 1 | Open a terminal in `zikzak_inappwebview/example` | Flutter resolves the app manifest and local overrides from that directory |
| 2 | Run `flutter pub get` | Ensures the app and local package graph are resolved |
| 3 | Run `flutter devices` | Confirms which simulator, emulator, browser, or desktop target is available |
| 4 | Pick one target and apply its native setup | Prevents conflating host setup problems with app problems |
| 5 | Run `flutter run -d <device-id>` | Starts the example on the selected target |
| 6 | Navigate the `WebviewScreens` catalog | Confirms that the example app itself is running as intended |

Sources: [example README](zikzak_inappwebview/example/README.md#L1-L14) [main.dart](zikzak_inappwebview/example/lib/main.dart#L18-L52) [webview_screen.dart](zikzak_inappwebview/example/lib/webview_screen.dart#L76-L183)

## Where to Go Next

After you have launched the example once, the best next step is to understand the monorepo shape that surrounds it. The page [Monorepo Layout: Ten Packages, One Federated Plugin](3-monorepo-layout-ten-packages-one-federated-plugin) explains why the example is nested inside the main package and how the federated plugin packages fit together. If your first run is on a fresh machine, pair this guide with [Platform Requirements and SDK Floor (Android, iOS, macOS, Windows, Linux, Web)](4-platform-requirements-and-sdk-floor-android-ios-macos-windows-linux-web) and [Bootstrapping a Local Dev Checkout with dependency_overrides](5-bootstrapping-a-local-dev-checkout-with-dependency_overrides) so that the host environment is validated before you interpret runtime behavior.

If your goal is to understand what the example proves rather than only how to start it, continue to [Quick Start: Your First InAppWebView on Any Platform](2-quick-start-your-first-inappwebview-on-any-platform) and then move into the architecture pages when you are ready to connect the demo screens to the plugin internals.