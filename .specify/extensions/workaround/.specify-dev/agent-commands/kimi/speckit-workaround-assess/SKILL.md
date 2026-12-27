---
name: speckit-workaround-assess
description: Assess whether a tracked workaround is ready to be removed and replaced with proper implementation, writing .workarounds/<slug>/assessment.md
compatibility: Requires spec-kit project structure with .specify/ directory
metadata:
  author: arrrrny
  source: workaround:commands/speckit.workaround.assess.md
  version: 1.0.0
---

# Assess Workaround Revert Readiness

Inspect a tracked workaround in `.workarounds/<slug>/workaround.md`, check whether its blocking upstream issue is resolved, verify the workaround sites still exist in the codebase, check `.specify/constitution.md`, and write `.workarounds/<slug>/assessment.md`.

## User Input

```text
$ARGUMENTS
```

Accept any of:

- `slug=<slug>`, `--slug <slug>`, bare slug, or `.workarounds/<slug>/`.
- `force` / `--force` (note override when assessing a workaround whose upstream issue is still open).
- Nothing — fall back to context or single active record.

## Slug Resolution

1. Explicit user input.
2. Conversation context (most recent `workaround.record`, `workaround.list`, or `workaround.assess` slug).
3. Single active record on disk in `<workarounds_dir>/*/workaround.md`.
4. Otherwise list candidates and stop/ask (never guess).

Set `WORKAROUND_SLUG` and `WORKAROUND_DIR = <workarounds_dir>/<WORKAROUND_SLUG>`.

## Prerequisites

- `WORKAROUND_DIR/workaround.md` MUST exist. If missing, stop and direct the caller to `/skill:speckit-workaround-record` or `/skill:speckit-workaround-list`.

## Execution

1. **Read `WORKAROUND_DIR/workaround.md` in full** (frontmatter + Why, What, Upstream / Tracking Issue, Proper Implementation Plan, Exit Criteria).
2. **Check upstream issue state**
   - Run `gh issue view <issue_number> -R <owner_repo> --json state,title,closedAt,url` if `gh` is available.
   - If unavailable, record `unknown (offline)` and continue carefully.
   - If the issue is `OPEN` and `--force` was not passed, verdict is `blocked` (unless the user explicitly confirms the fix is available locally or via dependency bump).
3. **Locate current workaround sites**
   - Search for `WORKAROUND(<WORKAROUND_SLUG>)` and every path listed in `files` / **What**.
   - If zero markers and none of the workaround code remain, verdict is `already-removed` (note that `workaround.md` status should be reconciled).
4. **Consult `.specify/constitution.md`** (if present)
   - Confirm the proper implementation plan honors all project constitution principles.
5. **Determine verdict**
   - `ready` — upstream issue is closed (or unblock condition verified / `--force` set), workaround code is present, proper implementation plan is clear and constitution-compliant.
   - `blocked` — upstream issue is still open or required release is not yet available.
   - `already-removed` — workaround is no longer in the codebase.
   - `invalid` — record is malformed or contradicts the codebase.
6. **Write `WORKAROUND_DIR/assessment.md`**:

   ```markdown
   # Workaround Revert Assessment: <short title>

   - **Slug**: <WORKAROUND_SLUG>
   - **Assessed**: <ISO 8601 date>
   - **Workaround Record**: ./workaround.md
   - **Issue**: <issue_url> (`OPEN` | `CLOSED` | `unknown`)
   - **Verdict**: ready | blocked | already-removed | invalid

   ## Current State

   - Markers found: `<count>` (`file:line` list)
   - Files inspected: <list>

   ## Upstream / Unblock Check

   <Issue state, release availability, or why still blocked.>

   ## Constitution Check

   <Applicable principles and compliance note.>

   ## Revert & Proper Implementation Plan

   <Concrete ordered steps derived from workaround.md and current code.>

   ## Risks & Exit Criteria

   <Key regression risks and exit criteria checklist.>
   ```

7. **Report back** with `Slug: <WORKAROUND_SLUG>`, `Verdict`, `WORKAROUND_DIR/assessment.md`, and next step (`/skill:speckit-workaround-revert slug=<WORKAROUND_SLUG> --branch` when `ready`).

## Guardrails

- Never edit source code or `workaround.md` during assessment.
- Never fabricate issue state when offline; record `unknown (offline)`.