## 6.8.2

- Version-aligned with the 6.8.2 lockstep release of the `zikzak_inappwebview` monorepo; the platform-interface
  dependency moves to `^6.8.2`.

## 6.8.1

- Version-aligned with the 6.8.1 lockstep release of the `zikzak_inappwebview` monorepo; the platform-interface
  dependency moves to `^6.8.1`.

## 6.8.0

- Version-aligned with the 6.8.0 lockstep release of the `zikzak_inappwebview` monorepo; the platform-interface
  dependency moves to `^6.8.0`.

## 6.7.1

- Version-aligned with the 6.7.1 lockstep release of the `zikzak_inappwebview` monorepo; the platform-interface
  dependency moves to `^6.7.1`.
- ArkWeb is initialized and mounted before the first navigation (#499), removing an early-navigation race.
- The declared Flutter floor is `3.47.0` again (#498), which is what makes this package resolvable on OH Flutter.

## 6.7.0

- Version-aligned with the 6.7.0 lockstep release of the `zikzak_inappwebview` monorepo. No code changes since 0.1.0; the platform-interface dependency is widened to `^6.7.0`.

## 0.1.0

- Add an OpenHarmony federated platform backed directly by ArkWeb.
- Support inline navigation, JavaScript handlers and document scripts, native
  cookie storage, runtime settings and media/geolocation permission callbacks.
- Document ArkWeb navigation interception and unsupported platform APIs.
