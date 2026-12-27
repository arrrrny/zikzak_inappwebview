---
name: speckit-workaround-pr
description: Open a pull request for a reverted workaround, linking the same-repo or cross-repo tracking issue
compatibility: Requires spec-kit project structure with .specify/ directory
metadata:
  author: arrrrny
  source: workaround:commands/speckit.workaround.pr.md
  version: 1.0.0
---

# Open Workaround Revert Pull Request

Open a GitHub pull request from the `workaround/<slug>` branch for the reverted workaround recorded in `.workarounds/<slug>/`. Reads `workaround.md`, `revert.md`, and `verify.md`.

## User Input

```text
$ARGUMENTS
```

Accept:

- `slug=<slug>`, `--slug <slug>`, bare slug, or `.workarounds/<slug>/`.
- `base=<branch>` to override the PR target branch (defaults to repository default).

## Slug Resolution

1. Explicit user input.
2. Conversation context (most recent `workaround.*` slug).
3. Single `revert.md` candidate under `<workarounds_dir>/*/`.
4. Otherwise list candidates and stop/ask.

Set `WORKAROUND_SLUG` and `WORKAROUND_DIR = <workarounds_dir>/<WORKAROUND_SLUG>`.

## Prerequisites

- `WORKAROUND_DIR/workaround.md` and `WORKAROUND_DIR/revert.md` MUST exist.
- Verify the current branch is the workaround branch (not `main`/`master` with uncommitted edits).
- Detect GitHub remote (`origin`), `gh` availability, and `gh auth status`. If unavailable, write `WORKAROUND_DIR/pr-draft.md` instead of failing.

## Execution

1. **Read records**: `workaround.md`, `revert.md`, and `verify.md` (if present).
2. **Determine issue linkage**:
   - Parse `owner_repo` and `issue_number` from `workaround.md` frontmatter.
   - If `owner_repo` matches this repository's `origin` `owner/repo`: append `Closes #<issue_number>`.
   - If `owner_repo` is a **different** repository (cross-repo workaround, e.g. `arrrrny/zuraffa`): append `Resolves workaround for <owner_repo>#<issue_number>`.
3. **Write `WORKAROUND_DIR/pr-body.md`**:
   - Imperative title: `Revert workaround <WORKAROUND_SLUG>: <short summary>` (or `chore(workaround): ...`).
   - Body includes: **Summary**, **Workaround Removed** (from `workaround.md` **What**), **Changes** table, **Verification** (marker check + `verify.md` verdict + TDD / `zfa tdd verify` output if applicable), link to `.workarounds/<WORKAROUND_SLUG>/workaround.md`, and issue linkage line.
4. **Push & open PR** (live path; do NOT use `--json` on `gh pr create`):
   ```bash
   git push -u origin <current-branch>
   gh pr create --base <base> --title "<title>" --body-file <WORKAROUND_DIR>/pr-body.md
   ```
   Capture the PR URL and number from stdout.
5. **Record `WORKAROUND_DIR/pr.md`**:

   ```markdown
   # Workaround Revert PR: <short title>

   - **Slug**: <WORKAROUND_SLUG>
   - **Opened**: <ISO 8601 date>
   - **PR**: <number>
   - **URL**: <url>
   - **Branch**: <current-branch>
   - **Issue**: <issue_url>

   <One-line summary.>
   ```

6. **Report back** with `Slug`, PR URL (or `pr-draft.md`), and branch.

## Guardrails

- Never merge the PR by hand (the forklift pool owns PR review → fixes → merge).
- Never force-push or rewrite history.
- Never claim a cross-repo issue will auto-close (`Closes #N` is only for same-repo issues).