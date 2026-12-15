# Chore Assessment: Adopt sip_cli for monorepo task management

- **Slug**: adopt-sip-cli
- **Created**: 2026-12-15
- **Source**: pasted text (user message)
- **Verdict**: in scope
- **Size**: medium

## Report (verbatim)

> check the hooksman: ^3.3.1 and sip_cli: ^0.20.1 and probably adopy the
> sip_cli for this monorepo management. /skill:speckit-chore-assess this and
> implement via /skill:chore-whole and open a PR

No URL was supplied, so no fetch was attempted.

### Version check (measured 2026-12-15)

| Package | Quoted constraint | Latest on pub.dev | Status |
| --- | --- | --- | --- |
| `hooksman` | `^3.3.1` | `3.3.1` | constraint is current |
| `sip_cli` | `^0.20.1` | `0.20.1` | constraint is current |

Neither package appears anywhere in this repository (`grep` over the whole
tree, including lockfiles), and neither is installed on this machine
(`dart pub global list` has no `sip_cli`/`hooksman`, and `sip`/`hooksman` are
not on `PATH`). The constraints came from the user, not from a pubspec here.

## Summary

Adopt `sip_cli` as the single task runner for this 10-package federated
monorepo by committing a root `scripts.yaml` and documenting its activation,
so per-package `pub get` / `analyze` / `test` / publish commands stop being
copied by hand from `AGENTS.md`. This is a chore (tooling/config), not a bug
or a feature: no runtime code, no user-facing capability, no WebView behavior
changes.

`hooksman` is a git-hook manager that must be added as a dev dependency to a
project's `pubspec.yaml`. This monorepo deliberately has **no root
`pubspec.yaml`** (every package is its own pub root), so hooksman cannot be
adopted without first creating a root pub root — a structural change that is
out of scope here. It is recorded as an open question instead.

## Constitution Check

`.specify/memory/constitution.md` only fills in principle III (TDD,
NON-NEGOTIABLE); the rest is template. This chore:

- Changes no `lib/` behavior, so no red-green cycle is required; the TDD gate
  applies to behavior changes, and the verification for tooling is `sip
  validate` plus actually running the declared scripts.
- Honors the existing architecture: no root `pubspec.yaml` is introduced, and
  no package's dependency graph changes.
- Adds no runtime dependency to any published package (`sip_cli` is a global
  CLI, not a package dependency).

No constitution principle is violated.

## Affected Paths

- `scripts.yaml` (new, repo root) — declares the monorepo scripts.
- `AGENTS.md` — documents activation, usage and the hooksman decision for
  agents.
- `.specify/chores/adopt-sip-cli/` — this assessment, `implement.md`, and the
  issue record.
- No changes to any `pubspec.yaml`, `lib/`, native code, or CI workflow.

## Proposed Approach

**Preferred**: keep `sip_cli` as a globally activated CLI and commit a root
`scripts.yaml` that wraps the commands already documented in `AGENTS.md`:
recursive `pub get`, per-package `analyze` and `test` (with the web package on
`--platform chrome` and every test command capped at `--concurrency=2` per the
fleet concurrency guard), `format`, the core/module `grep_gate`, the local CI
simulator, publish helpers, and the iOS/macOS example builds. Sip always runs
from the directory containing `scripts.yaml`, so each entry `cd`s into the
owning package explicitly.

Activation (documented, not committed as a dependency):

```bash
dart pub global activate sip_cli ^0.20.1
sip list
```

**Alternatives**:
- Add a root `pubspec.yaml` with `dev_dependencies: sip_cli, hooksman` and run
  the tools with `dart run`. Rejected: it turns the repo root into a pub root,
  contradicting the documented per-package architecture and risking confusion
  in `flutter analyze`/CI tooling; the CLI needs no project dependency.
- Use `melos` (already in the local pub cache) as the monorepo manager.
  Trade-off: melos is heavier, needs a root workspace/pubspec, and does not
  natively model this repo's per-package `flutter test --platform chrome` and
  `--concurrency` requirements any better than sip scripts.

**Paths likely to change**:
- `scripts.yaml`
- `AGENTS.md`

**Verification to run**:
- `sip validate` (scripts.yaml parses, no unknown references).
- `sip list` / `sip list --json` (every script is addressable).
- `sip run <script> --print` for a representative script (resolves to the
  intended commands without executing).
- `sip run grep_gate` (cheap real execution that exercises sip's runner).

## Risks & Considerations

- The scripts duplicate the command table in `AGENTS.md`; if one changes,
  both must be updated. Mitigation: `scripts.yaml` becomes the canonical
  source and `AGENTS.md` points at it.
- `sip pub get --recursive` touches tracked lockfiles in the seven packages
  that commit them; it is declared but not run during this chore.
- `sip` is a global tool: a machine without `dart pub global activate`
  cannot use the scripts. Documented in `AGENTS.md`.
- The web test package requires Chrome; the script encodes that.
- The fleet test-concurrency guard is respected by every `test` script.

## Open Questions

- [NEEDS CLARIFICATION: hooksman] `hooksman: ^3.3.1` is the latest version,
  but adopting it needs a root `pubspec.yaml` for the dev dependency (this
  monorepo has none). Decide whether to (a) leave it out, (b) add a minimal
  root pubspec just for dev tooling, or (c) configure hooksman only later if a
  root pub root is ever introduced.
