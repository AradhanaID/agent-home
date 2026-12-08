# agent-home

The home for AI coding-agent skills and rules, maintained against [Matt Pocock](https://github.com/mattpocock/skills)'s skill-checklist framework — trigger, structure, steering, pruning.

Two kinds of content live here:

- **`skills/`** — procedures the agent runs. Each is a `SKILL.md` with steps and explicit done-conditions, plus a `reference.md` for material only some passes need.
- **`rules/`** — standing constraints attached to files. Each is an `.mdc` file with `description` / `globs` / `alwaysApply` frontmatter, scoped by file pattern rather than invoked.

## Skills

| Skill | Invoked | For |
|---|---|---|
| [`plan`](skills/plan/SKILL.md) | user (`/plan`) | Plan frontend work before code: outcome, vertical slices, seams, acceptance checks |
| [`ship`](skills/ship/SKILL.md) | user (`/ship`) | Commit finished work on a branch and open a PR against dev: verify, why-first message, honest gaps |
| [`remove-dead-code`](skills/remove-dead-code/SKILL.md) | user (`/remove-dead-code`) | Prove frontend code unused, delete whole units in slices, verify per slice |
| [`structure`](skills/structure/SKILL.md) | **model** (auto) | File placement and naming — fires when creating or moving frontend files |
| [`design-system`](skills/design-system/SKILL.md) | **model** (auto) | Enforces UI preferences while styling: one font, spacing over borders, 80-20-10 color |
| [`write-a-skill`](skills/write-a-skill/SKILL.md) | user (`/write-a-skill`) | Author or rework a skill: trigger, steps, leading words, the no-op test |

## Rules

| Rule | Applies to | For |
|---|---|---|
| [`comments`](rules/comments.mdc) | code files (`**/*.ts`, `**/*.tsx`, `**/*.js`, `**/*.jsx`, `**/*.py`, `**/*.go`, `**/*.java`, `**/*.rs`, `**/*.kt`, `**/*.php`, `**/*.yml`, `**/*.yaml`) | Keep a why the code cannot show, delete what the line beneath already says |

Rules are attached automatically when a matching file is in context. Copy or link `rules/*.mdc` into a project's `.cursor/rules/` to use them there.

## Why the invocation split

- `plan`, `ship` and `remove-dead-code` are user-invoked (`disable-model-invocation: true`): zero always-on context load, the description is a human-facing one-liner (<100 chars). `/plan` in particular is run on purpose, before work starts — never as a side effect. `ship` pushes to a remote and opens a PR, which is never a side effect worth risking.
- `structure` and `design-system` are model-invoked: their descriptions are the always-loaded context pointers that let the agent fire them autonomously at the moment placement or styling knowledge pays.
- `comments` is a rule, not a skill: the mistake it prevents — writing a comment that narrates the line beneath — happens while code is being typed, so it needs no steps, no invocation decision, and no context load until a code file is open.

## Framework

- **Structure** — `SKILL.md` holds steps with explicit done-conditions only. All supporting material (templates, hiding-place lists, convention rules) sits in the skill's `reference.md` behind a pointer stating *when* to read it.
- **Steering** — dense leading words anchor behavior: *whole units*, *tracer bullet*, *fog of war*, *seam*, *shake the tree*, *kind decides placement*, *one home per file*, *the why*, *narration*, *no-op test*.
- **Pruning** — one meaning, one place (structure's `reference.md` owns placement rules; skill bodies point, never restate). No-op test sentence by sentence; placeholders are for replacement, not sediment.
