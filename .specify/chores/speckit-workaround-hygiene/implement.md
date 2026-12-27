# Chore Implementation: Spec Kit, Extension & Workaround Hygiene

- **Slug**: speckit-workaround-hygiene
- **Implemented**: 2026-12-27
- **Assessment**: ./assessment.md
- **Status**: applied

## Summary

Ran `spec-hygiene` to sync Spec Kit (`specify 1.5.2.dev0`), enforce the canonical 4-extension set (`bug`, `chore`, `tdd`, `workaround`), add `.workarounds/README.md`, and update `AGENTS.md` to track misfire workarounds rigidly.

## Changes

| File / Area | Change | Notes |
| --- | --- | --- |
| `.specify/extensions/` | pruned & refreshed | Kept/installed `bug`, `chore`, `tdd`, `workaround`; removed: `agent-context`, `gh-triage`, `git`, `gym`, `spec-stats` |
| `.specify/scripts/bash/` | refreshed & pruned | Synced upstream scripts; retired: (none) |
| `.kimi-code/skills/speckit-*` | regenerated | Rebuilt cleanly for core + 4 canonical extensions |
| Legacy `speckit-*` skill dirs | pruned | Cleaned duplicate entries under `.agents/`, `.kimi/`, `.claude/`, `.github/prompts/` |
| `.workarounds/README.md` | added | Git-tracked workaround registry README |
| `AGENTS.md` | updated | Canonical `misfire-rule` now requires `.workarounds/<slug>/workaround.md` and `WORKAROUND(<slug>)` comments |

Total staged path changes: 387

## Verification

- `spec-hygiene` self-verification: `==> spec-hygiene verified OK (extensions: bug chore tdd workaround).`
- Base branch: `master`

## Deviations from Assessment

None.
