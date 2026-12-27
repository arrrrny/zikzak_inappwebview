---
name: speckit-workaround-verify
description: Cold-context verification that zero WORKAROUND(<slug>) markers remain, every exit criterion is met, and (in TDD mode) speckit.tdd.verify passes
compatibility: Requires spec-kit project structure with .specify/ directory
metadata:
  author: arrrrny
  source: workaround:commands/speckit.workaround.verify.md
  version: 1.0.0
---

# Verify Workaround Removal

Audit the reverted workaround from cold context: confirm zero `WORKAROUND(<slug>)` markers or shims remain, every exit criterion in `workaround.md` is genuinely satisfied, and (when `tdd_enabled: true`) run `/skill:speckit-tdd-verify` (which includes `zfa tdd verify` on Dart/Flutter repos).

## User Input

```text
$ARGUMENTS
```

Accept `slug=<slug>`, `--slug <slug>`, bare slug, or `.workarounds/<slug>/`.

## Slug Resolution

1. Explicit user input.
2. Conversation context (most recent `workaround.*` slug).
3. Single `revert.md` candidate under `<workarounds_dir>/*/`.
4. Otherwise list candidates and stop/ask.

Set `WORKAROUND_SLUG` and `WORKAROUND_DIR = <workarounds_dir>/<WORKAROUND_SLUG>`.

## Prerequisites

- `WORKAROUND_DIR/workaround.md` and `WORKAROUND_DIR/revert.md` MUST exist.
- Read `.specify/extensions/workaround/workaround-config.yml` for `tdd_enabled` (default `true`).

## Execution

1. **Verify zero leftover markers**
   - Run `git grep -n "WORKAROUND(<WORKAROUND_SLUG>)" -- ':!.workarounds' ':!.specify'` (or `rg`).
   - Any match outside `.workarounds/` / `.specify/` is an immediate **`FAIL`**.

2. **Check every exit criterion in `WORKAROUND_DIR/workaround.md`**
   - Re-read every changed source and test file cold.
   - Verify no temporary mock, skipped test (`skip:`), weakened assertion, or pinned override described in **What** remains.

3. **Run TDD audit** (when `tdd_enabled: true`)
   - Save current `.specify/feature.json` (if present).
   - Pin `feature_directory` to `WORKAROUND_DIR` in `.specify/feature.json`.
   - Run `/skill:speckit-tdd-verify` (which also invokes `zfa tdd verify` on Dart/Flutter repos).
   - Restore `.specify/feature.json` to its saved value (even on failure).
   - Map `PASS` / `PASS_WITH_GAPS` → eligible to pass; `FAIL` / `BLOCKED` → propagate verbatim.

4. **Run targeted verification checks** (when `tdd_enabled: false`, or to confirm full suite/analyzer health)
   - Remember fleet test concurrency cap: `flutter test --concurrency=2`, `dart test -j 2`.

5. **Write `WORKAROUND_DIR/verify.md`**:

   ```markdown
   # Workaround Verification: <short title>

   - **Slug**: <WORKAROUND_SLUG>
   - **Verified**: <ISO 8601 date>
   - **Workaround Record**: ./workaround.md
   - **Revert Report**: ./revert.md
   - **Verdict**: PASS | PASS_WITH_GAPS | FAIL | BLOCKED
   - **TDD Verification**: ./tdd/verification.md (when TDD mode)

   ## Marker & Shim Audit

   - Remaining `WORKAROUND(<WORKAROUND_SLUG>)` markers in code/tests: `<count>`
   - Temporary shims / skips removed: yes | no

   ## Exit Criteria

   | Criterion | Status | Evidence |
   | --- | --- | --- |
   | <criterion> | pass / fail | <evidence> |

   ## Checks Run

   - `<command>` → <result>

   ## Findings / Remediation

   <Empty if PASS. Otherwise ordered blocking findings.>
   ```

6. **Report back** with `Slug`, `Verdict`, `WORKAROUND_DIR/verify.md`, and next step:
   - `PASS` / `PASS_WITH_GAPS`: `/skill:speckit-workaround-pr slug=<WORKAROUND_SLUG>`
   - `FAIL`: fix blocking findings via `/skill:speckit-tdd-run` / `/skill:speckit-implement`, then re-run verify.

## Guardrails

- Auditor only: never edit source code or tests during verify.
- Always restore `.specify/feature.json` after TDD verification.
- Fail closed: leftover markers or missing evidence is `FAIL`, never `PASS`.