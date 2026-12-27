---
name: speckit-workaround-record
description: Rigidly record an applied workaround in .workarounds/<slug>/workaround.md with why, what, files/markers, opened GitHub issue link, proper implementation plan, and exit criteria
compatibility: Requires spec-kit project structure with .specify/ directory
metadata:
  author: arrrrny
  source: workaround:commands/speckit.workaround.record.md
  version: 1.0.0
---

# Record Workaround

Record an applied misfire workaround in the git-tracked `.workarounds/<slug>/workaround.md` directory so it can be tracked rigidly and cleanly reverted later with `/skill:speckit-workaround-revert` (or `/skill:workaround-whole <slug>`).

## User Input

```text
$ARGUMENTS
```

Accept and parse any of:

- `slug=<slug>` or `--slug <slug>` (lowercase kebab-case; auto-generate a unique 2–5 word kebab-case slug in automated mode if omitted).
- `issue=<url|owner/repo#n|#n>` or `--issue <...>`.
- Description of **why** (misfire, command, root cause), **what** (exact files/lines/symbols/skips), and **proper implementation plan**.
- `severity=low|medium|high|critical` (default `medium`).

## Configuration

Read `.specify/extensions/workaround/workaround-config.yml` if present:

- `workarounds_dir` (default `.workarounds`)
- `require_inline_marker` (default `true`)
- `require_issue_url` (default `true`)

## Prerequisites

1. Verify `workarounds_dir` is NOT gitignored (`git check-ignore -q .workarounds/`). If ignored, warn loudly so the record is not silently lost.
2. When `require_issue_url` is `true`, require a real GitHub issue URL (`https://github.com/<owner>/<repo>/issues/<number>`). Resolve `#n` or `owner/repo#n` against `origin` if needed. If no issue has been opened yet, STOP and remind the caller to file the misfire issue first (per the AGENTS.md misfire rule) before recording.
3. Resolve the template through spec-kit's template stack, first match wins:
   - `.specify/templates/overrides/workaround-template.md`
   - `.specify/presets/<preset-id>/templates/workaround-template.md`
   - `.specify/extensions/workaround/templates/workaround-template.md`

## Execution

1. **Resolve slug and directory**
   - Normalize slug to lowercase kebab-case (`[a-z0-9-]+`).
   - Set `WORKAROUND_DIR = <workarounds_dir>/<slug>`.
   - Create `WORKAROUND_DIR` if absent.
   - If `WORKAROUND_DIR/workaround.md` already exists, ask before overwriting (interactive) or choose a unique suffix `-2`, `-3`, … (automated).

2. **Verify inline code markers**
   - For every file listed in **What**, inspect the file on disk and verify the required inline marker exists at every workaround site:
     ```text
     WORKAROUND(<slug>): <issue-url> — .workarounds/<slug>/workaround.md
     ```
   - When `require_inline_marker` is `true` and a site is missing its marker, report the exact `file:line` and stop (or add the comment if the caller explicitly asked to record and mark in one pass — never alter runtime behavior).

3. **Write `WORKAROUND_DIR/workaround.md`**
   - Follow the resolved `workaround-template.md` schema verbatim.
   - Populate every YAML frontmatter key (`slug`, `status: active`, `created` ISO date, `reverted_at: ""`, `severity`, `owner_repo`, `issue_url`, `issue_number`, `files`, `markers`).
   - Populate every required section with concrete, evidence-backed content:
     - `## Why` (misfire symptom, failed command, root cause, why blocked now)
     - `## What` (exact `file:line`, symbol, skipped test, override, or fallback)
     - `## Upstream / Tracking Issue` (link, owner repo, unblock condition)
     - `## Proper Implementation Plan` (numbered target steps)
     - `## Exit Criteria` (checkbox list)

4. **Ensure `.workarounds/README.md` exists**
   - If `<workarounds_dir>/README.md` does not exist, note it in the output (do not fail).

5. **Report back**
   - `Slug: <slug>`
   - Path: `<workarounds_dir>/<slug>/workaround.md`
   - Issue link & owner repo
   - Verified inline markers (`file:line` list)
   - Next step when resolved: `/skill:workaround-whole <slug>`

## Guardrails

- Never fabricate an issue URL, root cause, or file path.
- Never omit `## Why`, `## What`, `## Upstream / Tracking Issue`, `## Proper Implementation Plan`, or `## Exit Criteria`.
- Never silently swallow a missing inline marker when `require_inline_marker: true`.