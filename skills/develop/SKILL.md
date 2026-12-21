---
name: develop
description: Develop a feature end-to-end: plan scope, confirm, minimal code, tests, subagent review, build.
disable-model-invocation: true
---

# Develop

One run takes one requested feature from scope to a verified **clean build** with the smallest possible change. Never start editing code before the user confirms the **scope plan**.

## Steps

1. **Plan the scope.** Read every file the feature will touch before proposing changes, then write a concise **scope plan** using the [scope plan template in reference.md](reference.md#scope-plan-template) — behavior change, files to edit or create, and what stays out of scope.
   Done-when: every file in the **scope plan** was opened and out-of-scope boundaries are explicit.
2. **Confirm scope and clarify ambiguities.** Present the **scope plan** and ask the user about anything unclear or underspecified (use `AskQuestion` when discrete options exist). Wait for explicit confirmation before modifying any file.
   Done-when: every open question is answered and the user confirmed the **scope plan**.
3. **Implement with a minimum diff.** Build only what satisfies the confirmed **scope plan**, matching existing repository patterns. Leave unrelated formatting, refactors, and neighboring code untouched.
   Done-when: every hunk in `git diff` is strictly required by the confirmed **scope plan** (a true **minimum diff**).
4. **Add feature tests.** Check whether the project already has a test suite using the [test-suite signals in reference.md](reference.md#detecting-a-test-suite).
   - Suite exists: write **feature tests** covering only the requested feature in the existing framework, then run them.
   - No suite exists: ask the user whether they want a test suite created before installing or scaffolding anything.
   Done-when: **feature tests** pass, or the user explicitly declined creating a test suite.
5. **Run one independent review.** Spawn exactly 1 subagent with a fresh context using the [review checklist in reference.md](reference.md#subagent-review-checklist) to double-check the **minimum diff** against the confirmed **scope plan**, edge cases, **feature tests**, and active rules. Resolve every valid finding before moving on.
   Done-when: 1 **independent review** subagent completed and all confirmed findings are fixed.
6. **Verify a clean build.** Run the project's build command (plus type-check and tests where configured) to confirm zero errors. Fix any errors introduced by the change and report the actual command outputs along with anything not verified.
   Done-when: the build exits 0 and its real output is reported — a verified **clean build**.

## Reference

- [reference.md](reference.md) — scope plan template, test-suite detection signals, and the subagent review checklist.
