# agent-skills

Frontend skills for AI coding agents, maintained against [Matt Pocock](https://github.com/mattpocock/skills)'s skill-checklist framework — trigger, structure, steering, pruning.

## Skills

| Skill | Invoked | For |
|---|---|---|
| [`plan`](skills/plan/SKILL.md) | user (`/plan`) | Plan frontend work before code: outcome, vertical slices, seams, acceptance checks |
| [`ship`](skills/ship/SKILL.md) | user (`/ship`) | Commit finished work on a branch and open a PR against dev: verify, why-first message, honest gaps |
| [`remove-dead-code`](skills/remove-dead-code/SKILL.md) | user (`/remove-dead-code`) | Prove frontend code unused, delete whole units in slices, verify per slice |
| [`structure`](skills/structure/SKILL.md) | **model** (auto) | File placement and naming — fires when creating or moving frontend files |
| [`comments`](skills/comments/SKILL.md) | **model** (auto) | Comment rules — keep a why the code cannot show, delete what the line beneath already says; fires on new code, not just review |
| [`design-system`](skills/design-system/SKILL.md) | **model** (auto) | Enforces UI preferences while styling: one font, spacing over faint borders, no black frames, 80-20-10 color |
| [`ui-taste`](skills/ui-taste/SKILL.md) | **model** (auto) | Anti-slop craft — name the stock moves, pick a direction, spend the accent once, kill the tells |
| [`write-a-skill`](skills/write-a-skill/SKILL.md) | user (`/write-a-skill`) | Author or rework a skill: trigger, steps, leading words, the no-op test |

## Why the invocation split

- `plan`, `ship` and `remove-dead-code` are user-invoked (`disable-model-invocation: true`): zero always-on context load, the description is a human-facing one-liner (<100 chars). `/plan` in particular is run on purpose, before work starts — never as a side effect. `ship` pushes to a remote and opens a PR, which is never a side effect worth risking.
- `structure` is model-invoked: its description is the always-loaded context pointer that lets the agent fire it autonomously at the moment a file is created or moved, exactly when placement knowledge pays.
- `comments` is model-invoked for the same reason: the mistake it prevents — writing a comment that narrates the line beneath — happens while code is being typed, not when someone asks for a comment review. Its trigger therefore names the moment of creation (a new component, hook, function or file) rather than the presence of comments, because at creation time no comment exists yet for a "writing comments" trigger to match.
- `ui-taste` is model-invoked because slop is produced *while building*, one safe default at a time. Waiting for someone to ask for a taste review is waiting until after the page is already generic. `design-system` holds the standing rules; `ui-taste` supplies the direction and the catalogue those rules do not cover.

## Framework

- **Structure** — `SKILL.md` holds steps with explicit done-conditions only. All supporting material (templates, hiding-place lists, convention rules) sits in the skill's `reference.md` behind a pointer stating *when* to read it.
- **Steering** — dense leading words anchor behavior: *whole units*, *tracer bullet*, *fog of war*, *seam*, *shake the tree*, *kind decides placement*, *one home per file*, *the why*, *narration*, *no-op test*.
- **Pruning** — one meaning, one place (structure's `reference.md` owns placement rules; skill bodies point, never restate). No-op test sentence by sentence; placeholders are for replacement, not sediment.
