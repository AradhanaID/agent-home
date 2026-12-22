# Reference — develop

Supporting templates, mode rules, and checklists for [SKILL.md](SKILL.md). Read each section right before the step that needs it.

## Scope plan template

Read before Step 1. Resolve open questions via `AskQuestion` before calling `CreatePlan`, then pass this structure as the plan body with the to-dos below so Cursor's **Build** confirmation carries Steps 3–6:

```markdown
## Scope Plan

- **Goal**: <one sentence describing the requested behavior>
- **Mode**: <feature | bug fix | refactor>
- **Data shape**: <core types, state owner, module boundary; sketch 2 alternatives and pick 1 when crossing a boundary; `n/a` for single-function edits>
- **Files to touch**: <paths verified in the repo>
- **Out of scope**: <adjacent work intentionally left untouched>
- **Proof surface**: <exact real surface to verify on — CLI command, running UI flow, HTTP response, DB readback>

## To-dos

1. Satisfy task-mode precondition (bug-fix repro or refactor baseline pin; omit for features) and implement the **minimum diff** for the confirmed **scope plan** and **data shape**.
2. Add and run **behavioral tests** (or ask before scaffolding a new test suite).
3. Run 1 fresh **evidence-gated review** subagent and fix proven findings, deslop issues, and rule violations.
4. Run build, type-check, and tests, then verify the **proof surface** live.
```

## Task-mode rules

Read before Step 1 when the request is a bug fix or refactor (and follow the precondition in Step 3):

- **Feature** (default): settle the **data shape** before writing logic.
- **Bug fix**: reproduce the failure on the **proof surface** (or with a failing test) before editing production code. Every shipped line must trace to the observed root cause — drop speculative "might help" guards.
- **Refactor**: pin current observable behavior (existing tests or captured command/UI output) before moving code, then prove zero behavior change on the same check after.

## Detecting a test suite

Read before Step 4. A project has a test suite if any of these exist:

- A test script in `package.json` (`test`, `test:unit`, `vitest`, `jest`), `Makefile`, `pyproject.toml`, `Cargo.toml`, `go.mod`, or build config (`pom.xml`, `build.gradle*`) that runs real tests (not a placeholder `echo "Error: no test specified" && exit 1`).
- A test runner config (`vitest.config.*`, `jest.config.*`, `playwright.config.*`, `pytest.ini`, `phpunit.xml`, etc.).
- Existing test files (`*.test.*`, `*.spec.*`, `*_test.go`, `test_*.py`, `src/test/**`).

If none are present, do not install a runner or scaffold config — ask the user first whether they want a test suite created.

When writing **behavioral tests**, assert observable behavior (inputs/outputs, rendered UI, HTTP responses, stored state) so tests catch real regressions without breaking on internal refactors. Avoid mocking internals when the real unit or boundary is cheap to run.

## Subagent review checklist

Read before Step 5. Pass the confirmed **scope plan** (including mode and **data shape**) and the current `git diff` to 1 fresh subagent and ask it to check:

1. **Scope fidelity**: Does every hunk serve the confirmed **scope plan**, with no unrelated edits or churn?
2. **Proven defects**: Any reported bug, regression, or edge-case failure must include concrete evidence — a failing test, repro command, or exact `file:line` execution trace showing how an input breaks the goal. Drop speculative risks and style/preference nits.
3. **Deslop**: Flag unsupported defensive guards, dead compatibility shims, redundant validators, or one-caller wrappers that add weight without earning their place.
4. **Rule compliance**: Does the diff obey active workspace and global rules?
5. **Behavioral tests**: If tests were added, do they verify observable behavior for the requested change without locking onto private implementation details or testing unrelated code?

Triage each reported item: ignore unverified nits, fix proven defects, deslop issues, and rule violations immediately, then re-verify in Step 6.
