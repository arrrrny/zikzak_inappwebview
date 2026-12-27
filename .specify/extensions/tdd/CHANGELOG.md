# Changelog

## [2.0.2] (2026-12-27)

### Features

* **verify:** run `zfa tdd verify` deterministically on Dart/Flutter repos when `zfa` is available (fail closed unless waived via `.zfa/tdd-waiver.txt`). `setup`, `plan`, `run`, and `templates/*` remain pure upstream `d0whc3r/spec-kit-tdd` v2.0.1.

## [2.0.1](https://github.com/d0whc3r/spec-kit-tdd/compare/v2.0.0...v2.0.1) (2026-10-24)


### Bug Fixes

* **plan:** reuse an open behavior for a converge task and document converge ([546dcf5](https://github.com/d0whc3r/spec-kit-tdd/commit/546dcf5bde964cd9de918870717faab8a91bd0b6)), closes [#15](https://github.com/d0whc3r/spec-kit-tdd/issues/15)

# [2.0.0](https://github.com/d0whc3r/spec-kit-tdd/compare/v1.1.2...v2.0.0) (2026-10-24)


### Features

* require Spec Kit 0.12.17, add an after_converge hook and per-agent command names ([e0fc5ae](https://github.com/d0whc3r/spec-kit-tdd/commit/e0fc5ae35c7edbc4b2b710d773ebf720fb697b88))


### BREAKING CHANGES

* the extension now requires Spec Kit 0.12.17 or later.

## [1.1.2](https://github.com/d0whc3r/spec-kit-tdd/compare/v1.1.1...v1.1.2) (2026-08-03)


### Bug Fixes

* add quality and harness ([419e526](https://github.com/d0whc3r/spec-kit-tdd/commit/419e526d41a67cefff7a67310975b13237c383cc))

## [1.1.1](https://github.com/d0whc3r/spec-kit-tdd/compare/v1.1.0...v1.1.1) (2026-08-03)


### Bug Fixes

* reviewed ([48a041d](https://github.com/d0whc3r/spec-kit-tdd/commit/48a041d54e30f0a01d90e94fac6821659cee0e96))

# [1.1.0](https://github.com/d0whc3r/spec-kit-tdd/compare/v1.0.0...v1.1.0) (2026-08-03)


### Bug Fixes

* **commands:** resolve the feature through spec-kit's own resolver ([a98ad7c](https://github.com/d0whc3r/spec-kit-tdd/commit/a98ad7c5122b7502cc11bc304ee1fc6c4f30ce51))


### Features

* offer the loop before /speckit.implement writes code ([004e07a](https://github.com/d0whc3r/spec-kit-tdd/commit/004e07a29b4a4e516294be4af1d1cc3b93b1d823))

# 1.0.0 (2026-08-03)


### Features

* add TDD extension commands and templates ([98963ef](https://github.com/d0whc3r/spec-kit-tdd/commit/98963ef576c86e4e045b3bac14da2990cec8b65e))
* **web:** add documentation site ([521059d](https://github.com/d0whc3r/spec-kit-tdd/commit/521059d54b6be9b4a2253b0e59bc356e22008923))
