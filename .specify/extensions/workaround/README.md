# Workaround Tracking & Revert Workflow Extension

Rigidly track misfire workarounds in a git-tracked `.workarounds/<slug>/workaround.md` folder and systematically remove them with proper TDD-backed implementations when their upstream/tracking issues are resolved.

## Layout

```text
.workarounds/
├── README.md                  # Schema overview and commands
└── <slug>/
    ├── workaround.md          # Canonical record (written by speckit.workaround.record)
    ├── assessment.md          # Revert readiness assessment (written by speckit.workaround.assess)
    ├── spec.md                # Synthesized TDD spec (written in TDD mode by revert)
    ├── tdd/                   # test-list.md, cycle-log.md, verification.md (TDD mode)
    ├── revert.md              # Removal & proper implementation report
    ├── verify.md              # Cold-context verification report
    └── pr.md                  # Pull request record (or pr-draft.md offline)
```

## Commands

| Command | Description | Output |
| --- | --- | --- |
| `speckit.workaround.record` | Record an applied workaround with why, what, issue link, proper plan, and exit criteria; verify inline markers. | `.workarounds/<slug>/workaround.md` |
| `speckit.workaround.list` | List tracked workarounds, check upstream issue state for `READY TO REVERT`, and audit untracked/stale markers. | Console report |
| `speckit.workaround.assess` | Check if a workaround can be reverted and replaced with the proper implementation. | `.workarounds/<slug>/assessment.md` |
| `speckit.workaround.revert` | Remove the workaround and land the proper implementation (TDD-driven by default, optional `--branch`/`--worktree`). | `.workarounds/<slug>/revert.md` |
| `speckit.workaround.verify` | Verify zero markers remain, exit criteria pass, and run `speckit.tdd.verify` (+ `zfa tdd verify` on Dart/Flutter). | `.workarounds/<slug>/verify.md` |
| `speckit.workaround.pr` | Open a PR from `workaround/<slug>`, linking same-repo (`Closes #N`) or cross-repo issues. | `.workarounds/<slug>/pr.md` |

## Full Cycle

Use the `workaround-whole` combo skill to run `assess -> revert -> verify -> pr` end-to-end:

```text
/skill:workaround-whole <slug>
```

## Configuration

`.specify/extensions/workaround/workaround-config.yml`:

- `workarounds_dir` (`".workarounds"`): tracked root directory.
- `branch_prefix` (`"workaround"`): branch prefix for `--branch` / `--worktree`.
- `default_host` (`"github"`): Git host for issue checks and PR creation.
- `tdd_enabled` (`true`): drive revert/verify through `tdd` (`setup -> plan -> run -> implement -> verify`).
- `require_inline_marker` (`true`): require `WORKAROUND(<slug>): <issue-url> — .workarounds/<slug>/workaround.md` comments in code.
- `require_issue_url` (`true`): require an opened GitHub issue link when recording.
