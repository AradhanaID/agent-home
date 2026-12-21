# agent-home

The home for AI coding-agent skills and rules, maintained against [Matt Pocock](https://github.com/mattpocock/skills)'s skill-checklist framework — trigger, structure, steering, pruning.

Two kinds of content live here:

- **`skills/`** — procedures the agent runs. Each is a `SKILL.md` with steps and explicit done-conditions, plus a `reference.md` for material only some passes need.
- **`rules/`** — standing constraints that load automatically. Each is an `.mdc` file with `description` / `alwaysApply` (or `globs`) frontmatter, applied without manual invocation.

## Skills

| Skill | Invoked | For |
|---|---|---|
| [`develop`](skills/develop/SKILL.md) | user (`/develop`) | Develop a feature end-to-end: plan scope, confirm, minimal diff, feature tests, subagent review, build |
| [`plan`](skills/plan/SKILL.md) | user (`/plan`) | Plan frontend work before code: outcome, vertical slices, seams, acceptance checks |
| [`ship`](skills/ship/SKILL.md) | user (`/ship`) | Commit finished work on a branch and open a PR against dev: verify, why-first message, honest gaps |
| [`remove-dead-code`](skills/remove-dead-code/SKILL.md) | user (`/remove-dead-code`) | Prove frontend code unused, delete whole units in slices, verify per slice |
| [`structure`](skills/structure/SKILL.md) | **model** (auto) | File placement and naming — fires when creating or moving frontend files |
| [`design-system`](skills/design-system/SKILL.md) | **model** (auto) | Enforces UI preferences while styling: one font, spacing over faint borders, no black frames, 80-20-10 color |
| [`ui-taste`](skills/ui-taste/SKILL.md) | **model** (auto) | Anti-slop craft — name the stock moves, pick a direction, spend the accent once, kill the tells |
| [`write-a-skill`](skills/write-a-skill/SKILL.md) | user (`/write-a-skill`) | Author or rework a skill: trigger, steps, leading words, the no-op test |

## Rules

| Rule | Applies to | For |
|---|---|---|
| [`comments`](rules/comments.mdc) | always (`alwaysApply: true`) | Strictly ban comments in code; express intent in code and ask first if a tool directive is unavoidable |
| [`no-use-effect`](rules/no-use-effect.mdc) | always (`alwaysApply: true`) | Ban `useEffect` in React components and hooks; use direct alternatives or ask first if unavoidable |

Rules with `alwaysApply: true` load in every session; file-scoped rules attach automatically when a matching file is in context. Copy or link `rules/*.mdc` into a project's `.cursor/rules/` to use them per-project.

## Installing globally

`scripts/install-global.sh` makes both kinds available to every project on the machine, and is idempotent — re-run it after adding a skill or rule.

- **Skills** are symlinked: `~/.cursor/skills` points at this repo's `skills/`, so edits take effect with no re-install.
- **Rules** are copied as real files into two locations:
  - `~/.cursor/rules/` — inherited automatically by every project under `$HOME` via Cursor's parent-directory `.cursor/rules/` walk (works even on Enterprise accounts where local plugin imports are disabled).
  - `~/.cursor/plugins/local/agent-home/rules/` — local plugin copy for setups where local plugin imports are enabled and for workspaces outside `$HOME`.

```bash
./scripts/install-global.sh
```

Reload the Cursor window afterwards to pick up rule changes.

## Why the invocation split

- `develop`, `plan`, `ship` and `remove-dead-code` are user-invoked (`disable-model-invocation: true`): zero always-on context load, the description is a human-facing one-liner (<100 chars). `/develop` and `/plan` are run on purpose before work starts — never as a side effect. `ship` pushes to a remote and opens a PR, which is never a side effect worth risking.
- `structure`, `design-system` and `ui-taste` are model-invoked: their descriptions are the always-loaded context pointers that let the agent fire them autonomously at the moment placement, styling, or taste knowledge pays. `ui-taste` in particular cannot wait to be asked — slop is produced *while building*, one safe default at a time, so waiting for a taste review is waiting until after the page is already generic. `design-system` holds the standing rules; `ui-taste` supplies the direction and the catalogue those rules do not cover.
- `comments` and `no-use-effect` are `alwaysApply: true` rules, not skills: the mistakes they prevent happen inline while code is being written or created, before any trigger could fire. Always-on rules load in every session with no steps and no invocation decision.

## Framework

- **Structure** — `SKILL.md` holds steps with explicit done-conditions only. All supporting material (templates, hiding-place lists, convention rules) sits in the skill's `reference.md` behind a pointer stating *when* to read it.
- **Steering** — dense leading words anchor behavior: *whole units*, *tracer bullet*, *fog of war*, *seam*, *shake the tree*, *kind decides placement*, *one home per file*, *the why*, *narration*, *no-op test*.
- **Pruning** — one meaning, one place (structure's `reference.md` owns placement rules; skill bodies point, never restate). No-op test sentence by sentence; placeholders are for replacement, not sediment.
