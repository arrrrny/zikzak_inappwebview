# Chore Implementation: Adopt sip_cli for monorepo task management

- **Slug**: adopt-sip-cli
- **Implemented**: 2026-12-15
- **Assessment**: ./assessment.md
- **Status**: applied

## Summary

Added a root `scripts.yaml` that declares this monorepo's commands for
`sip_cli`, and documented activation and usage in `AGENTS.md`. `sip_cli` is a
globally activated CLI (`dart pub global activate sip_cli ^0.20.1`), not a
package dependency, so no `pubspec.yaml` changed. `hooksman` was checked at
its latest version (`3.3.1`) but not adopted: it needs a root `pubspec.yaml`
dev dependency and this monorepo has no root pub root.

## Changes

| File | Change | Notes |
|------|--------|-------|
| `scripts.yaml` | added | 30+ scripts: `pub get`, per-package `analyze`/`test` (+ `all`), `format` (+ `check`), `grep_gate`, `ci`, `codegen`, `build`, `publish`, `docs` |
| `AGENTS.md` | modified | New `<!-- sip:begin -->` section after the local-CI block: activation, invocation, concurrency/web caveats, hooksman decision |
| `.specify/chores/adopt-sip-cli/assessment.md` | added | Scope + version check |
| `.specify/chores/adopt-sip-cli/issue.md` | added | GitHub issue #511 |
| `.specify/chores/adopt-sip-cli/implement.md` | added | This report |

## Diff Highlights

```yaml
test:
  umbrella: cd zikzak_inappwebview && flutter test --concurrency=2
  web: cd zikzak_inappwebview_web && flutter test --platform chrome --concurrency=2
  all:
    (command):
      - ${{ test.umbrella }}
      - ${{ test.web }}
```

## Verification

- `dart pub global activate sip_cli '^0.20.1'` → activated `sip_cli 0.20.1` (machine setup, not repo state).
- `sip validate` → `✓ scripts.yaml has no problems` (exit 0).
- `sip list` → all groups/subscripts enumerated.
- `sip run test web --print` → `cd zikzak_inappwebview_web && flutter test --platform chrome --concurrency=2`.
- `sip run analyze all --print` → resolves to the ten per-package analyze commands.
- `sip run grep_gate` → executed the real gate: `PASS: no intelligence-layer code in plugin core.` (exit 0).
- `sip run format --print` → `find … -exec dart format {} +` over hand-written Dart (generated `*.g.dart`/`*.zorphy.dart` excluded).
- `sip run format check` → runs the same set with `--output=none --set-exit-if-changed`; the tree is currently NOT format-clean (102 of 692 files would change), so the script is declared for touched paths / future cleanup, and the whole-tree rewrite was deliberately not performed in this chore.
- `sip run ci plan` → printed the local CI plan for `.github/workflows/ci.yml`.

No `pub get` was run, so no tracked lockfile changed.

## Deviations from Assessment

None in scope. Two implementation notes:

- The first `scripts.yaml` draft used a bare YAML list next to `(description)`
  inside a script map, which is invalid YAML; list commands now live under
  `(command):`.
- Nested scripts are invoked space-separated (`sip run test web`); dotted
  paths (`test.web`) are only for `${{ }}` references. Documented in
  `AGENTS.md`.

## Follow-ups

- Decide the `hooksman` question: leave it out, or add a minimal root
  `pubspec.yaml` for dev tooling (see the assessment's open question).
- Optionally wire `sip run grep_gate` (or `sip run ci`) into the pre-push
  workflow once the hooksman decision is made.
