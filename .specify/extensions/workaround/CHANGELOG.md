# Changelog

## [1.0.0] (2026-12-27)

### Features

* Initial release of the `workaround` Spec Kit extension.
* Added six commands: `record`, `list`, `assess`, `revert`, `verify`, and `pr`.
* Added canonical `.workarounds/<slug>/workaround.md` schema template and `workaround-config.yml`.
* Integrated TDD mode (`tdd_enabled: true`) to drive workaround removal and proper implementation through `speckit.tdd.*` (including `zfa tdd verify` on Dart/Flutter repos).
