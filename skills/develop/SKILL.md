---
name: develop
description: Develop a feature, bug fix, or refactor - shape, confirm, minimal diff, tests, review, proof.
disable-model-invocation: true
---

# Develop

One run takes one feature, bug fix, or refactor from a confirmed **scope plan** to a verified **proof surface** with a **minimum diff**. Never edit code before the user confirms the **scope plan**.

## Steps

1. **Enter Plan mode and plan scope, shape, and proof.** If not already in Plan mode, immediately call `SwitchMode` with `target_mode_id: "plan"` so Cursor's Plan mode guardrails and `CreatePlan` are active. Read every file the change will touch, classify the task mode (`feature`, `bug fix`, or `refactor` — for bug fixes or refactors, read the [task-mode rules in reference.md](reference.md#task-mode-rules) first), and draft a concise **scope plan** using the [scope plan template in reference.md](reference.md#scope-plan-template). Name the **data shape** (core types, state owner, and two alternatives when crossing a module boundary) and the **proof surface** that will verify the behavior live.
   Done-when: Plan mode was requested (or already active), every listed file was opened, **data shape** and **proof surface** are named, and out-of-scope boundaries are explicit.
2. **Clarify ambiguities and confirm via `CreatePlan`.** Ask about anything unclear or underspecified first using `AskQuestion` (when discrete options exist) and wait for answers. Once clear, call `CreatePlan` with the **scope plan** and to-dos for Steps 3–6 (per the [scope plan template in reference.md](reference.md#scope-plan-template)), then stop your turn so Cursor shows its native **Build** confirmation prompt — never call `SwitchMode` back to `agent` or edit files before approval. If `SwitchMode` was rejected or `CreatePlan` is unavailable, present the **scope plan** and require explicit build confirmation via `AskQuestion` before editing any file.
   Done-when: every open question is answered, `CreatePlan` was called (or fallback `AskQuestion` confirmation succeeded), and the user approved building the **scope plan**.
3. **Implement with a minimum diff.** Satisfy the confirmed task-mode precondition first (repro or baseline pin per [task-mode rules](reference.md#task-mode-rules)), then build only what satisfies the confirmed **scope plan** and **data shape**, matching existing repository patterns. Leave unrelated formatting, refactors, and neighboring code untouched.
   Done-when: any task-mode precondition is proven and every hunk in `git diff` is strictly required by the **scope plan** (a true **minimum diff**).
4. **Add behavioral tests.** Check whether the project already has a test suite using the [test-suite signals in reference.md](reference.md#detecting-a-test-suite).
   - Suite exists: write **behavioral tests** asserting observable behavior for the requested change in the existing framework, then run them.
   - No suite exists: ask the user whether they want a test suite created before installing or scaffolding anything.
   Done-when: **behavioral tests** pass, or the user explicitly declined creating a test suite.
5. **Run one evidence-gated review.** Spawn exactly 1 fresh subagent using the [review checklist in reference.md](reference.md#subagent-review-checklist) to audit the **minimum diff** against the **scope plan**, proven defects, defensive bloat (deslop), active rules, and **behavioral tests**. Drop speculative nits; fix every proven finding and deslop or rule violation before moving on.
   Done-when: 1 **evidence-gated review** subagent completed and all proven findings, deslop issues, and rule violations are fixed.
6. **Verify build and proof surface.** Run the project's build, type-check, and tests, then exercise the planned **proof surface** directly — `"it compiles"` alone is not proof. If two fix attempts sharing one assumption fail the same check, **attack the premise**: stop patching, state the assumption, and test it directly before editing again. Report actual command outputs and flag any unreachable surface explicitly as `inconclusive`.
   Done-when: build and tests exit 0, **proof surface** output is reported (or flagged `inconclusive`), and no repeated fix bypassed **attack the premise**.

## Reference

- [reference.md](reference.md) — scope plan template, task-mode rules, test-suite detection signals, and the evidence-gated review checklist.
