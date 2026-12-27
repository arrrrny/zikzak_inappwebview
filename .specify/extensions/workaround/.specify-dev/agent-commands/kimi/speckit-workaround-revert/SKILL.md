---
name: speckit-workaround-revert
description: Remove a tracked workaround and land the proper implementation (TDD-driven when tdd_enabled is true), optionally on an isolated workaround/<slug> branch
compatibility: Requires spec-kit project structure with .specify/ directory
metadata:
  author: arrrrny
  source: workaround:commands/speckit.workaround.revert.md
  version: 1.0.0
---

# Revert Workaround & Land Proper Implementation

Remove the temporary workaround recorded in `.workarounds/<slug>/workaround.md` and land the proper implementation scoped in `.workarounds/<slug>/assessment.md`. By default (`tdd_enabled: true`), this drives the removal and proper implementation through the TDD extension's red-green-refactor loop.

## User Input

```text
$ARGUMENTS
```

Accept any of:

- `slug=<slug>`, `--slug <slug>`, bare slug, or `.workarounds/<slug>/`.
- `branch` / `--branch` (creates `<branch_prefix>/<slug>`, default `workaround/<slug>`) or `worktree` / `--worktree`. Mutually exclusive.
- `force` / `--force` (proceed even if `assessment.md` verdict was `blocked`, only when explicitly requested).

## Slug Resolution

1. Explicit user input.
2. Conversation context (most recent `workaround.*` slug).
3. Single `assessment.md` candidate under `<workarounds_dir>/*/`.
4. Otherwise list candidates and stop/ask.

Set `WORKAROUND_SLUG` and `WORKAROUND_DIR = <workarounds_dir>/<WORKAROUND_SLUG>`.

## Prerequisites

- `WORKAROUND_DIR/workaround.md` and `WORKAROUND_DIR/assessment.md` MUST exist.
- If `assessment.md` verdict is `invalid` or `already-removed`, stop and report.
- If verdict is `blocked` and `--force` was not passed, stop and report.
- Read `.specify/extensions/workaround/workaround-config.yml` for `branch_prefix` (default `workaround`) and `tdd_enabled` (default `true`).

## Branch Isolation (Optional)

- For `--branch`: `git checkout -b <branch_prefix>/<WORKAROUND_SLUG>` (stop and ask if branch already exists).
- For `--worktree`: `git worktree add ../<repo>-<WORKAROUND_SLUG> -b <branch_prefix>/<WORKAROUND_SLUG>`.

## TDD Mode (when `tdd_enabled: true`)

Mirror `bug.fix` and `spec-whole` — treat `WORKAROUND_DIR` as the active TDD feature:

1. **Save `.specify/feature.json`** (if present) so it can be restored when done.
2. **Ensure TDD stack profile exists**: if `.specify/memory/tdd-profile.md` is missing, run `/skill:speckit-tdd-setup`.
3. **Synthesize `WORKAROUND_DIR/spec.md`** from `workaround.md` + `assessment.md`:
   - Required proper behavior and **Exit Criteria** become acceptance criteria.
   - Removal of every temporary shim / skipped test / fallback in **What** becomes explicit requirements.
4. **Pin `WORKAROUND_DIR`** in `.specify/feature.json`:
   ```bash
   jq -cn --arg fd "$WORKAROUND_DIR" '{feature_directory:$fd}' > .specify/feature.json
   ```
5. **Plan tests**: run `/skill:speckit-tdd-plan` (use `outer-only` if no `plan.md` exists).
6. **Drive the loop**: run `/skill:speckit-tdd-run all` (writes failing test proving the proper behavior without the workaround, proves RED, removes the workaround and lands the proper implementation, proves GREEN, refactors, logs evidence in `WORKAROUND_DIR/tdd/cycle-log.md`).
7. **Non-behavior tasks**: run `/skill:speckit-implement` for any remaining cleanup/config/wiring tasks.
8. **Restore `.specify/feature.json`** to its saved value (or delete if it did not exist before).

## Classic Mode (when `tdd_enabled: false`)

1. Remove every workaround shim, skip, override, and fallback documented in **What**.
2. Implement the proper behavior documented in **Proper Implementation Plan**.
3. Add/unskip regression tests and run local test + lint/analyze checks.

## Finalize Record

1. **Confirm zero markers remain**: run `git grep -n "WORKAROUND(<WORKAROUND_SLUG>)"` (or `rg`). If any marker remains in code, status MUST be `partial` (not `applied`).
2. **Update `WORKAROUND_DIR/workaround.md` frontmatter** ONLY when status is `applied`:
   - `status: reverted`
   - `reverted_at: "<YYYY-MM-DD>"`
   - Tick verified checkboxes in `## Exit Criteria` (leave TDD verification box for `/skill:speckit-workaround-verify`).
3. **Write `WORKAROUND_DIR/revert.md`**:

   ```markdown
   # Workaround Revert: <short title>

   - **Slug**: <WORKAROUND_SLUG>
   - **Reverted**: <ISO 8601 date>
   - **Workaround Record**: ./workaround.md
   - **Assessment**: ./assessment.md
   - **Status**: applied | partial | not-applied
   - **Branch**: <branch name or "current branch">
   - **TDD artifacts**: ./tdd/test-list.md, ./tdd/cycle-log.md (when TDD mode)

   ## Summary

   <What workaround was removed and what proper implementation replaced it.>

   ## Changes

   | File | Change | Notes |
   | --- | --- | --- |
   | `path/to/file` | modified/removed | <note> |

   ## Marker Removal Check

   - Remaining `WORKAROUND(<WORKAROUND_SLUG>)` matches: `<count>`

   ## Verification

   - `<command>` → <result>

   ## Deviations from Assessment

   <Empty if none.>
   ```

4. **Report back** with `Slug`, `Status`, `Branch`, `WORKAROUND_DIR/revert.md`, and next step (`/skill:speckit-workaround-verify slug=<WORKAROUND_SLUG>`).

## Guardrails

- Always restore `.specify/feature.json` even if a TDD step stops early.
- Never silently delete unrelated `WORKAROUND(...)` markers belonging to other slugs.
- Never fabricate test results or mark `status: reverted` while markers remain.