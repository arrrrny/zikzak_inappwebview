## Summary

Adopts `sip_cli` as the task runner for this federated monorepo by adding a root `scripts.yaml` and documenting activation/usage in `AGENTS.md`.

`sip_cli` stays a **global CLI** (`dart pub global activate sip_cli ^0.20.1`) — this monorepo has no root `pubspec.yaml` to add it to, and no package's dependency graph changes.

## Changes

| File | Change |
| --- | --- |
| `scripts.yaml` | added — `pub get`, per-package `analyze`/`test` (+ `all`), `grep_gate`, `ci`, `codegen`, `build`, `publish`, `docs` |
| `AGENTS.md` | modified — new `sip` section |
| `.specify/chores/adopt-sip-cli/` | added — assessment, implementation report, issue record |

## Version check (2026-12-15)

- `sip_cli`: quoted `^0.20.1`, latest on pub.dev is `0.20.1` — current.
- `hooksman`: quoted `^3.3.1`, latest is `3.3.1` — current, but **not adopted**: it needs a root `pubspec.yaml` dev dependency and this monorepo deliberately has no root pub root. Recorded as an open decision.

## Verification

- `sip validate` → no problems
- `sip list` → all scripts enumerated
- `sip run test web --print` → `cd zikzak_inappwebview_web && flutter test --platform chrome --concurrency=2`
- `sip run analyze all --print` → resolves to the ten per-package analyze commands
- `sip run grep_gate` → `PASS: no intelligence-layer code in plugin core.`
- `sip run ci plan` → local CI plan printed

No `pub get` was run, so no tracked lockfile changed.

## Notes

- Nested scripts are invoked space-separated (`sip run test web`); dotted paths are only for `${{ }}` references.
- Test entries keep the fleet concurrency cap (`--concurrency=2`); the web package uses `--platform chrome`.

Assessment: `.specify/chores/adopt-sip-cli/assessment.md`

Closes #511.
