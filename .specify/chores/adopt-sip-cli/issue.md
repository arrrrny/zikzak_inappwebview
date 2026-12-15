# Chore Issue: adopt-sip-cli

- **Number**: 511
- **URL**: https://github.com/arrrrny/zikzak_inappwebview/issues/511
- **Repository**: arrrrny/zikzak_inappwebview
- **Title**: chore: adopt sip_cli for monorepo task management
- **Labels**: chore
- **Created**: 2026-12-15

## Body

```markdown
## Summary

Adopt `sip_cli` as the task runner for this 10-package federated monorepo by committing a root `scripts.yaml`, so `pub get` / `analyze` / `test` / publish commands are declared once instead of copied from `AGENTS.md`.

## Version check (2026-12-15)

- `sip_cli`: quoted `^0.20.1`; latest on pub.dev is `0.20.1` — current.
- `hooksman`: quoted `^3.3.1`; latest on pub.dev is `3.3.1` — current.
- Neither appears in this repo, and neither is installed on the development machine.

## Scope

- Add root `scripts.yaml` with: recursive `pub get`, per-package `analyze` and `test` (web on `--platform chrome`, all test commands capped at `--concurrency=2`), `format`, `grep_gate`, local CI, publish helpers, and iOS/macOS example builds.
- Document `dart pub global activate sip_cli ^0.20.1` and `sip list` / `sip run` / `sip validate` in `AGENTS.md`.
- No changes to any `pubspec.yaml`, `lib/`, native code, or CI workflow.

## Not in scope: hooksman

`hooksman` is a git-hook manager that must be a dev dependency of a project `pubspec.yaml`. This monorepo deliberately has no root pubspec (each package is its own pub root), so adopting it would require adding a root pub root first. Left out pending a decision.

## Verification

- `sip validate`
- `sip list`
- `sip run <script> --print`
- `sip run grep_gate`
```
