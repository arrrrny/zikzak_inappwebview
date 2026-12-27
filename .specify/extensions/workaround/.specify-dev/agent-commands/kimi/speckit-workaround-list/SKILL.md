---
name: speckit-workaround-list
description: List tracked workarounds under .workarounds/, check upstream issue state to surface READY TO REVERT items, and audit code for untracked or stale WORKAROUND(...) markers
compatibility: Requires spec-kit project structure with .specify/ directory
metadata:
  author: arrrrny
  source: workaround:commands/speckit.workaround.list.md
  version: 1.0.0
---

# List & Audit Workarounds

Inventory every tracked workaround in `.workarounds/*/workaround.md`, check upstream GitHub issue states (offline-safe) to surface workarounds that are ready to revert, and scan the codebase for untracked or stale `WORKAROUND(...)` markers.

## User Input

```text
$ARGUMENTS
```

Optional filters:

- `--ready`: show only workarounds whose tracking issue is `CLOSED` (ready to revert).
- `--active`: show only `status: active` or `status: ready` workarounds.
- `--all`: include `reverted` and `obsolete` workarounds.
- `--offline`: skip `gh issue view` network checks.

## Execution

1. **Discover records**
   - Read `.specify/extensions/workaround/workaround-config.yml` for `workarounds_dir` (default `.workarounds`).
   - Glob `<workarounds_dir>/*/workaround.md`. Parse YAML frontmatter (`slug`, `status`, `created`, `reverted_at`, `severity`, `owner_repo`, `issue_url`, `issue_number`, `files`, `markers`).

2. **Check upstream issue state** (unless `--offline`)
   - If `gh` is available and authenticated, check each active record's issue via:
     ```bash
     gh issue view <issue_number> -R <owner_repo> --json state,closedAt --jq '[.state, (.closedAt // "")] | @tsv'
     ```
   - On network/auth failure, record `unknown (offline)` and continue without erroring.
   - Any record with `status: active` whose upstream issue state is `CLOSED` is surfaced as **`READY TO REVERT`**.

3. **Audit inline markers across the repository**
   - Search tracked source/test files (excluding `.workarounds/`, `.specify/`, `.git/`) for `WORKAROUND(` using `git grep -n "WORKAROUND("` (or `rg -n "WORKAROUND\("`).
   - Classify each hit:
     - **Tracked**: matches an active/ready slug in `<workarounds_dir>/<slug>/workaround.md`.
     - **Stale**: matches a slug marked `status: reverted` or `status: obsolete` — report loudly!
     - **Untracked**: no matching `<workarounds_dir>/<slug>/workaround.md` — report loudly so it gets recorded!

4. **Output report**
   - Render a clean table:
     `| Slug | Status | Severity | Issue | Issue State | Markers | Action |`
   - Highlight sections for:
     - **READY TO REVERT** (issue closed — suggest `/skill:workaround-whole <slug>`)
     - **UNTRACKED `WORKAROUND(...)` markers** (suggest `/skill:speckit-workaround-record`)
     - **STALE markers for reverted/obsolete workarounds** (must be cleaned up)
   - If no workarounds exist and no markers are found, report `No active workarounds tracked.`

## Guardrails

- Read-only command: never modify source code, `workaround.md`, or GitHub issues.
- Never error out solely because `gh` or network is unavailable.