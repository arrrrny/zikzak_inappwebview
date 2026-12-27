# Chore Assessment: Spec Kit, Extension & Workaround Hygiene

- **Slug**: speckit-workaround-hygiene
- **Created**: 2026-12-27
- **Source**: fleet hygiene rollout (`spec-hygiene`)
- **Verdict**: in scope
- **Size**: small

## Summary

Converge this repository onto the lean canonical 4-extension Spec Kit setup (`bug`, `chore`, `tdd`, `workaround`), retire unused extensions and obsolete scripts/skills, add git-tracked `.workarounds/README.md`, and update `AGENTS.md` so every misfire workaround is rigidly tracked and revertible via `/skill:workaround-whole`.

## Constitution Check

Maintenance chore strictly confined to `.specify/`, `.workarounds/`, agent skill directories, and `AGENTS.md` (no runtime behavior changes). Honors test-first discipline by keeping `tdd` (upstream v2.0.1 + `zfa tdd verify` gate).

## Affected Paths

- Extensions kept/installed: `bug`, `chore`, `tdd`, `workaround` (previously present: `bug`, `chore`, `tdd`)
- Extensions removed: `agent-context`, `gh-triage`, `git`, `gym`, `spec-stats`
- Retired `.specify/scripts/bash/` entries: (none)
- `.workarounds/README.md` — tracked workaround schema and commands
- `AGENTS.md` — update `misfire-rule` block to require `.workarounds/<slug>/workaround.md` and `WORKAROUND(<slug>)` inline markers
- `.kimi-code/skills/speckit-*` (regenerated) and legacy `.agents/.kimi/.claude/.github` `speckit-*` skills (pruned)

## Proposed Approach

**Preferred**: Run `spec-hygiene` to prune retired extensions/skills/scripts, re-run lean `spec-init` against upstream Spec Kit (`1.5.2.dev0`) and `arrrrny/speckit-extensions`, ensure `.workarounds/README.md` and `.gitignore` negations exist, update `AGENTS.md`, and self-verify.

**Verification to run**:
- `spec-hygiene` built-in self-verification (exact 4 extensions, zero retired references in `.specify/extensions.yml`, `.workarounds/README.md` present)
- Base branch target: `master`

## Risks & Considerations

- Removing `git` / `gym` / `gh-triage` / `spec-stats` changes available slash commands; canonical fleet workflows now use `bug`, `chore`, `tdd`, `workaround`, and `workaround-whole`.
