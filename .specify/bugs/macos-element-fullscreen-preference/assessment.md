# Bug Assessment: macOS element fullscreen preference never applied

- **Slug**: macos-element-fullscreen-preference
- **Created**: 2026-12-09
- **Source**: https://github.com/arrrrny/zikzak_inappwebview/issues/502
- **Verdict**: valid
- **Severity**: high

## Report (verbatim or summarized)

On macOS, `InAppWebViewSettings.isElementFullscreenEnabled` is never applied to
`WKWebViewConfiguration.preferences.isElementFullscreenEnabled`. The macOS Swift
surface only reads the flag back (`getRealSettings()`), while the iOS surface
writes it at creation. Apple's default for the preference is `false`, so a
consumer requesting `true` gets a WKWebView whose Fullscreen API is disabled:
`document.fullscreenEnabled` is `undefined` and
`document.documentElement.requestFullscreen` is `undefined` in the page.

## Symptom

Requested `isElementFullscreenEnabled: true` is silently dropped on macOS; every
page-side fullscreen control is inert (no error, no rejected promise). A
consumer reading `getSettings()` back sees `false` even though it requested
`true`.

## Reproduction

1. Build any macOS consumer with `isElementFullscreenEnabled: true`.
2. `evaluateJavascript`: `typeof document.documentElement.requestFullscreen`.
3. Observed: `undefined`; expected after the fix: `function`.
4. Page-level proof in the issue: with the preference unset,
   `{"reqFs":"undefined","webkitReqFs":"undefined"}`; with it set,
   `{"fsEnabled":true,"reqFs":"function","webkitReqFs":"function"}`.

## Suspected Code Paths

- `zikzak_inappwebview_macos/macos/.../InAppWebView.swift` `init(...)` — the
  only place a `WKWebViewConfiguration` can still be mutated (before
  `super.init(frame:configuration:)`); it applies the data store and passkey
  settings but not element fullscreen.
- `zikzak_inappwebview_macos/macos/.../InAppWebView.swift` `setSettings(...)` —
  runs after `super.init`, so a write there cannot reach the live WKWebView
  configuration; it currently has no element-fullscreen handling at all.
- `zikzak_inappwebview_macos/macos/.../InAppWebViewSettings.swift` —
  `isElementFullscreenEnabled` defaults to `true` (line 65) and
  `getRealSettings()` reads the applied preference back (lines 234-235).
- `zikzak_inappwebview_ios/.../InAppWebView.swift:774` — the iOS parity
  reference that applies the preference at creation.

## Root Cause Hypothesis

High confidence: the macOS creation path never assigns
`configuration.preferences.isElementFullscreenEnabled = settings.isElementFullscreenEnabled`
(the write exists only on iOS), and the later `setSettings` path cannot apply it
because `WKWebViewConfiguration` is copied at `WKWebView` init. The read-back in
`getRealSettings()` therefore honestly reports WebKit's default `false`.

## Proposed Remediation

**Preferred**: in `InAppWebView.init`, before `super.init` and an
`#available(macOS 12.3, *)` gate, assign
`configuration.preferences.isElementFullscreenEnabled` from the requested
settings map (defaulting to the Dart-facing `true`) — outside the
`settingsMap` unwrap, so the default still applies when no map is sent. Add a creation-time-only
diagnostic in `setSettings` (the `webAuthenticationSupport` precedent) so a
runtime change is reported instead of silently dropped. Document next to the
`isInFullscreen` handler that `onEnterFullscreen` / `onExitFullscreen` have no
macOS emitter (the Dart docs' `NSWindow.didEnterFullScreenNotification` mapping
is not implemented). Pin all of it with a Swift source-contract test.

**Alternatives**:
- Wire `NSWindow.didEnterFullScreenNotification` observers and the two callbacks
  through the Dart controller as well: larger cross-language change; the issue
  explicitly allows documenting the exception instead.

**Files likely to change**:
- `zikzak_inappwebview_macos/macos/zikzak_inappwebview_macos/Sources/zikzak_inappwebview_macos/InAppWebView.swift`
- `zikzak_inappwebview_macos/test/element_fullscreen_macos_test.dart`

**Tests to add or update**:
- Source-contract test: creation path assigns the preference inside the macOS
  13.3 availability gate, before `super.init`.
- Source-contract test: `getRealSettings()` reads the applied preference back,
  so a requested `true` reports `true`.
- Source-contract test: a runtime change is reported as creation-time-only.
- Source-contract test: the fullscreen callback exception is documented.

## Risks & Considerations

- The preference is creation-only; the `setSettings` warning must not fire
  during creation (`settings == nil` guard, as `webAuthenticationSupport` does).
- `macos` source-contract tests are not a type-check; only the CI `build-macos`
  job compiles the Swift, and it is unavailable on a Linux host.
- `WKPreferences.isElementFullscreenEnabled` is macOS 12.3+ (not 13.3), while
  the package floor is macOS 12.0; the availability gate keeps the code
  compiling on 12.0-12.2, where the preference does not exist.

## Open Questions

- None: the issue specifies the expected fix and the parity source.
