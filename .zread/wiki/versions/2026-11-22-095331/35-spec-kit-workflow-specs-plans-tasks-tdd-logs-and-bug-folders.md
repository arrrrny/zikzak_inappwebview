Spec-Kit turns repository changes into an auditable sequence of Markdown artifacts. Its core feature path moves from a user-visible specification to an implementation plan, then to executable tasks; the TDD extension connects those tasks to an outside-in test plan, append-only red/green evidence, and an independent verification report. Bug and chore extensions reuse the same directory-as-state model outside the numbered feature catalog. A key design rule is **the active feature directory is data, not a guess from the current Git branch**: commands resolve `SPECIFY_FEATURE_DIRECTORY` or `.specify/feature.json`, which allows a bug folder such as `.specify/bugs/<slug>/` to enter the ordinary TDD lifecycle without changing feature-layout assumptions.

Sources: [speckit-specify/SKILL.md](.agents/skills/speckit-specify/SKILL.md#L78-L104), [tdd-test-list-template.md](.specify/extensions/tdd/templates/tdd-test-list-template.md#L12-L40)

## The Workflow Control Plane

The central flow is intentionally narrow: **specify → clarify → plan → tasks → implementation**, with quality gates around rather than inside implementation. `/speckit.specify` creates a feature directory and quality checklist; `/speckit.clarify` encodes up to five high-impact answers directly in the spec; `/speckit.plan` performs Constitution checks and creates Phase 0/1 design artifacts; `/speckit.tasks` produces dependency-ordered user-story tasks. The installed TDD extension adds `after_tasks → tdd.plan`, mandatory `before_implement → tdd.run`, and optional `after_implement → tdd.verify`. Git hooks provide optional commit boundaries, but the artifacts—not commit messages—remain the durable handoff between stages.

```mermaid
flowchart LR
  A[Feature description] --> B[spec.md + requirements checklist]
  B --> C[Clarifications in spec.md]
  C --> D[plan.md]
  D --> E[research / data model / contracts / quickstart]
  E --> F[tasks.md]
  F --> G[tdd/test-list.md]
  G --> H[tdd/run: one red-green cycle]
  H --> I[cycle-log.md + ticked tasks]
  I --> J[tdd/verify: verification.md]
```

The hook model distinguishes optional prompts from mandatory gates. In particular, `tdd.run` is deliberately non-optional before implementation: an optional prompt can be bypassed when an agent writes an entire feature in one run. The extension is nevertheless controlled by `.specify/extensions.yml`; disabling it there is the explicit project-level opt-out. Generic commands also inspect hooks before and after their primary work, translating names such as `speckit.git.commit` into agent slash commands while treating malformed or conditional hook configuration conservatively.

Sources: [extensions.yml](.specify/extensions.yml#L1-L55), [tdd/extension.yml](.specify/extensions/tdd/extension.yml#L20-L54), [speckit-plan/SKILL.md](.agents/skills/speckit-plan/SKILL.md#L54-L105)

## Specs: Intent Before Design

The spec template enforces a technology-agnostic contract: prioritized, independently testable user stories; Given/When/Then acceptance scenarios; functional requirements; measurable outcomes; assumptions and edge cases. Its role is to describe **observable value**, not the classes or platform channels that will provide it. `/speckit.specify` also generates `checklists/requirements.md` and iterates against it, preventing an incomplete or ambiguous specification from silently becoming implementation scope. Clarifications are appended under a dated `## Clarifications` section and integrated into the affected requirement, scenario, data model, or success criterion, keeping the decision and its consequence together.

The repository’s screenshot/PDF feature demonstrates the intended traceability chain. Its specification defines five user stories and testable outcomes such as “on macOS, JPEG quality 80 returns a valid JPEG” and “Android A4 PDF output includes content across pages.” Those statements are later transformed into `A*` acceptance behaviors, rather than copied into native implementation instructions. This is why the TDD extension insists behaviors be derived from `spec.md` and `plan.md` first: a test list derived from existing source would validate the current implementation, not the requested change.

Sources: [spec-template.md](.specify/templates/spec-template.md#L11-L118), [speckit-specify/SKILL.md](.agents/skills/speckit-specify/SKILL.md#L140-L195), [speckit-clarify/SKILL.md](.agents/skills/speckit-clarify/SKILL.md#L54-L71), [001 spec.md](specs/001-screenshot-pdf-export/spec.md#L21-L86)

## Plans: Architecture, Gates, and Design Artifacts

A plan translates the spec into an implementation route while preserving the boundary between requirements and architecture. The template requires a technical context, a **Constitution Check** before and after design, a concrete source tree, and a complexity-tracking table for justified gate violations. `/speckit.plan` then creates `research.md`, `data-model.md`, `contracts/`, and `quickstart.md`. The setup script copies the plan template and resolves the active feature from the same directory resolver as downstream commands. `/speckit.tasks` requires both a plan and spec; it conditionally consumes research, model, contracts, and quickstart artifacts, then organizes work into Setup, Foundational, per-user-story, and Polish phases.

Task format is intentionally machine-recognizable: `- [ ] T### [P?] [US#?] action in exact/path`. A story label is required only for user-story-phase work; `[P]` means independent files and no dependency on incomplete work. This yields two kinds of parallelism: foundational infrastructure can fan out only after prerequisites exist, and independent stories can proceed once the foundational checkpoint passes. The repository’s plan shows why a **Structure Decision** matters in a federated plugin: the work spans Dart facades, platform interface types, native Android/macOS/Linux code, and per-package test suites, so task paths must identify the owning package instead of assuming a single `src/` tree.

Sources: [plan-template.md](.specify/templates/plan-template.md#L39-L57), [plan-template.md](.specify/templates/plan-template.md#L103-L114), [setup-plan.sh](.specify/scripts/bash/setup-plan.sh#L30-L52), [setup-tasks.sh](.specify/scripts/bash/setup-tasks.sh#L36-L63), [speckit-tasks/SKILL.md](.agents/skills/speckit-tasks/SKILL.md#L136-L197), [001 plan.md](specs/001-screenshot-pdf-export/plan.md#L51-L91)

## Tasks and TDD Logs: From Plan to Evidence

The TDD extension’s key abstraction is **test list as plan; cycle log as evidence**. `/speckit.tdd.plan` creates `tdd/test-list.md` with stable `A#` acceptance behaviors and `U#` unit behaviors, each traced to a criterion or requirement. Acceptance behaviors must cross a real feature entry point; unit behaviors are grouped by the owning component from the plan. States progress from `PENDING` through `RED` and `GREEN` to `DONE`; `BASELINE`, `BLOCKED`, and `DROPPED` explicitly preserve characterization tests, environment constraints, and scope decisions. Behaviors discovered during a cycle are appended rather than silently widening the current step.

`/speckit.tdd.run` is the only TDD command allowed to write tests and production source. Its enforced sequence is **one behavior → one test → a valid observed red → smallest green change → refactor → append cycle-log entry → tick mapped task**. The behavior-to-task mapping is the `[U3]` or `[A1]` marker in `tasks.md`; a task with no marker is not considered the loop’s work. A green-on-first-run test is not accepted uncritically: the operator must perform a deliberate mutant, prove the test fails, restore the code, and record that mutant evidence. A red baseline, a test that fails for setup reasons, or an unavailable platform runtime blocks honest cycling rather than becoming manufactured evidence.

| Artifact | Owner | Mutability and role |
|---|---|---|
| `spec.md` | `speckit.specify` / `speckit.clarify` | Defines observable intent and acceptance criteria |
| `plan.md` and design files | `speckit.plan` | Defines technical approach, boundaries, and contracts |
| `tasks.md` | `speckit.tasks` / `tdd.plan` | Dependency-ordered work; behavior markers connect to TDD |
| `tdd/test-list.md` | `tdd.plan` / `tdd.run` | Rewritten as scope evolves; states show each behavior’s status |
| `tdd/cycle-log.md` | `tdd.run` | **Append-only** red/green/refactor evidence |
| `tdd/verification.md` | `tdd.verify` | Cold-context audit, verdict, traceability, remediation |

The sample feature confirms these roles. Its cycle log records real Android red failures and fixes for PDF/screenshot capture, while several existing behaviors are `DONE` only after a recorded deliberate mutant. Its verification report distinguishes proven behaviors, unimplemented platform rows, and an environment-blocked iOS 13 runtime; it reports `PASS_WITH_GAPS`, not a universal pass. This preserves a crucial epistemic boundary: **a green test proves the exercised behavior, not every unrun host, native path, or unmeasured property.**

Sources: [tdd-test-list-template.md](.specify/extensions/tdd/templates/tdd-test-list-template.md#L3-L10), [tdd-test-list-template.md](.specify/extensions/tdd/templates/tdd-test-list-template.md#L67-L95), [speckit.tdd.plan.md](.specify/extensions/tdd/commands/speckit.tdd.plan.md#L41-L63), [speckit.tdd.run.md](.specify/extensions/tdd/commands/speckit.tdd.run.md#L53-L87), [001 cycle-log.md](specs/001-screenshot-pdf-export/tdd/cycle-log.md#L135-L172), [001 verification.md](specs/001-screenshot-pdf-export/tdd/verification.md#L141-L165)

## TDD Setup and Independent Verification

The profile at `.specify/memory/tdd-profile.md` is the executable context for all TDD commands. `/speckit.tdd.setup` must detect and run commands rather than guessing an ecosystem; it records the working directory, full suite, single-test invocation, acceptance runner, coverage, available mutation/property tools, exemplars, and constraints. A command that exits successfully when a test-name filter matches nothing is unacceptable because it turns every red into a false green. In this repository, the verified default stack is Flutter under `zikzak_inappwebview`, using `flutter test`, `--plain-name`, and inline fakes instead of a shared mocking framework. The profile explicitly records unavailable mutation tooling and platform limitations, so `/speckit.tdd.verify` knows when to use deliberate mutants and when a claim must remain unmeasured.

Verification is deliberately not self-grading. `/speckit.tdd.verify` rereads the test list, cycle log, Git history, current tests, and source; classifies behaviors as `PROVEN`, `LIKELY`, `TEST_AFTER`, `NO_TEST`, etc.; detects weakened existing assertions; maps acceptance criteria to behaviors; and appends remediation tasks rather than fixing code. The resulting report can be `PASS`, `PASS_WITH_GAPS`, or a blocking outcome. Its audit scope must name host constraints and whether mutation strength was numeric, deliberate-mutant-only, or unmeasured.

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L1-L26), [tdd-profile.md](.specify/memory/tdd-profile.md#L31-L92), [tdd-profile.md](.specify/memory/tdd-profile.md#L141-L170), [speckit.tdd.verify.md](.specify/extensions/tdd/commands/speckit.tdd.verify.md#L40-L67), [speckit.tdd.verify.md](.specify/extensions/tdd/commands/speckit.tdd.verify.md#L123-L188)

## Bug and Chore Folders: State by Stage

Bug work uses a per-bug directory under `.specify/bugs/<slug>/`. Its reports separate **assessment** (local triage and suspected paths), **issue** (optional GitHub load/create), **fix** (source changes and deviations), **PR**, and **test** (verification). The extension’s `tdd_enabled` default connects a bug to TDD: `bug.fix` synthesizes `spec.md` from the assessment, pins `.specify/feature.json` to that bug directory, and drives the TDD loop; `bug.test` verifies the same directory. This is why numbered bug directories can contain `spec.md`, `tasks.md`, and `tdd/` alongside their triage reports. The active pin is a real repository state, not documentation theory: the current `.specify/feature.json` points at a macOS bug directory.

The bug workflow separates diagnosis, external action, and source mutation. Assessment and test never edit source; issue and PR are opt-in external actions; fix is the only source-editing stage. A fix remains within assessed paths unless evidence forces expansion, which must be logged as a deviation. Chore directories follow the same pattern—`assessment.md`, optional issue/PR records, `implement.md`, and explicit deviations—but classify maintenance that is neither a new feature nor broken behavior. The chore assessment is constitution-aware and records the affected paths, approach, rejected alternatives, verification, and risks before implementation.

```mermaid
flowchart TB
  B[Bug report or issue] --> BA[.specify/bugs/slug/assessment.md]
  BA --> BI[Optional issue.md]
  BA --> BS[Synthesized spec.md in TDD mode]
  BS --> BT[tdd/test-list.md and cycle-log.md]
  BT --> BF[fix.md + source change]
  BT --> BV[tdd/verification.md]
  BF --> BP[Optional pr.md]
  C[Maintenance request] --> CA[.specify/chores/slug/assessment.md]
  CA --> CI[Optional issue.md]
  CA --> CM[implement.md + scoped change]
  CM --> CP[Optional pr.md]
```

Sources: [bug README](.specify/extensions/bug/README.md#L7-L29), [bug README](.specify/extensions/bug/README.md#L101-L152), [chore README](.specify/extensions/chore/README.md#L7-L60), [feature.json](.specify/feature.json#L1-L4), [309 assessment.md](.specify/bugs/309-macos-domexception-crash/assessment.md#L31-L68), [393 implement.md](.specify/chores/393-flutter-floor-bump/implement.md#L21-L74)

## Practical Reading and Working Rules

Read a feature in dependency order: **spec → clarifications → plan/design → tasks → test list → latest cycle-log entries → verification**. Do not start with the code: the spec says what must be observable, the plan says where the change belongs, tasks say what can be done independently, and the test list says which behavior is currently being proven. When a result disagrees, treat source and current tests as evidence of current behavior, but treat `spec.md` as the authority for requested behavior. If the TDD profile is absent, run setup; if the test list is absent, run `tdd.plan`; if the baseline is red, stop and resolve it before attributing any new failure to the change.

For contributors, the next useful page is [Contributing a Change: PR Flow, Conventions, and What Review Looks Like](9-contributing-a-change-pr-flow-conventions-and-what-review-looks-like). To connect generated tasks to the package/code structure, read [Monorepo Layout: Ten Packages, One Federated Plugin](3-monorepo-layout-ten-packages-one-federated-plugin). To understand the testing conventions that the TDD profile codifies, continue with [Testing Strategy: Behavioral Tests, Hand-Written Fakes, and Concurrency Caps](32-testing-strategy-behavioral-tests-hand-written-fakes-and-concurrency-caps); for institutional memory and cross-feature reporting, see [Project Memory: Insights, Upstream Issue Triage, and Migration Logs](36-project-memory-insights-upstream-issue-triage-and-migration-logs).