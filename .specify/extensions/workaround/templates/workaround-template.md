---
slug: "<slug>"
status: active # active | ready | reverted | obsolete
created: "<YYYY-MM-DD>"
reverted_at: ""
severity: medium # low | medium | high | critical
owner_repo: "<owner/repo>" # repo where the root cause lives (e.g. arrrrny/zuraffa)
issue_url: "https://github.com/<owner>/<repo>/issues/<number>"
issue_number: 0
files:
  - "path/to/file.dart:123"
markers:
  - "WORKAROUND(<slug>)"
---

# Workaround: <short title>

## Why

- **Misfire symptom**: <Exact failure, test error, crash, or unexpected output.>
- **Command that failed**: `<exact command>`
- **Root cause**: <Confirmed or suspected cause in `owner_repo`.>
- **Why blocked now**: <Why the proper fix could not land immediately in this task.>

## What

Describe every temporary change applied to make the task pass:

- `path/to/file.dart:123` (`SymbolName`): <What was mocked, skipped, pinned, or bypassed.>
- Any skipped test, relaxed assertion, pinned dependency override, or fallback path.

Inline marker required at every workaround site:

```text
WORKAROUND(<slug>): https://github.com/<owner>/<repo>/issues/<number> — .workarounds/<slug>/workaround.md
```

## Upstream / Tracking Issue

- **Issue**: <https://github.com/<owner>/<repo>/issues/<number>>
- **Owner repo**: `<owner/repo>`
- **Release / condition to unblock**: <e.g., after `zuraffa` release containing fix is published and bumped here.>

## Proper Implementation Plan

Describe the exact target state once the workaround is removed:

1. <Remove the temporary shim / skip / fallback in `path/to/file.dart`.>
2. <Restore or implement the canonical behavior.>
3. <Add/unskip regression tests pinning the real behavior.>

## Exit Criteria

- [ ] Upstream/tracking issue is closed (or fix is verified available locally/published).
- [ ] Zero `WORKAROUND(<slug>)` markers remain anywhere in the repository.
- [ ] Temporary shims, skipped tests, and fallback branches described in **What** are removed.
- [ ] Proper implementation passes unit/integration tests and analyzer/linter.
- [ ] TDD verification (`speckit.tdd.verify`, plus `zfa tdd verify` on Dart/Flutter repos) passes.
