# Reference — develop

Supporting templates and checklists for [SKILL.md](SKILL.md). Read each section right before the step that needs it.

## Scope plan template

Read before Step 1:

```markdown
## Scope Plan

- **Goal**: <one sentence describing the requested behavior>
- **Files to touch**: <paths verified in the repo>
- **Out of scope**: <adjacent work intentionally left untouched>
- **Questions**: <anything unclear or ambiguous; omit if none>
```

## Detecting a test suite

Read before Step 4. A project has a test suite if any of these exist:

- A test script in `package.json` (`test`, `test:unit`, `vitest`, `jest`), `Makefile`, `pyproject.toml`, `Cargo.toml`, `go.mod`, or build config (`pom.xml`, `build.gradle*`) that runs real tests (not a placeholder `echo "Error: no test specified" && exit 1`).
- A test runner config (`vitest.config.*`, `jest.config.*`, `playwright.config.*`, `pytest.ini`, `phpunit.xml`, etc.).
- Existing test files (`*.test.*`, `*.spec.*`, `*_test.go`, `test_*.py`, `src/test/**`).

If none are present, do not install a runner or scaffold config — ask the user first whether they want a test suite created.

## Subagent review checklist

Read before Step 5. Pass the confirmed scope plan and the current diff (or file list) to 1 fresh subagent and ask it to check:

1. **Scope fidelity**: Does every hunk serve the confirmed scope plan, with no unrelated edits or churn?
2. **Correctness and edge cases**: Are boundary inputs, error paths, and types handled cleanly?
3. **Rule compliance**: Does the diff obey active rules (including no added comments and no `useEffect`)?
4. **Tests**: If tests were added, do they meaningfully verify the requested feature without testing unrelated code?

Triage each reported item: fix real bugs and rule violations immediately, then re-run tests and build in Step 6.
