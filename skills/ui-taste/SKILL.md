---
name: ui-taste
description: Anti-slop UI craft - name the stock moves a screen is making, pick a direction, spend the accent once, then kill the tells. Fire when designing or redesigning a page, or when a UI is called generic, sloppy, or AI-made.
---

# UI Taste

One run takes a screen from generically competent to deliberately designed. Competent is the trap: an agent can produce a page with correct spacing, sound contrast and no runtime errors that still reads as machine-made, because every choice on it is the first choice. Taste is a set of decisions, and unexamined ones leave traces. The traces are catalogued in [reference.md](reference.md) — read it before judging the first screen.

## Steps

1. **Name the slop out loud.** Before writing or defending any UI, list the specific stock moves the current or planned screen is making. Name them from the catalogue, not as a mood.
   Done-when: the list cites at least one named tell per section of the screen, and none of them is "it feels generic".

2. **Pick a direction and let it rule something out.** One sentence of intent, one reference, one constraint that forces decisions. A direction that forbids nothing is a mood board.
   Done-when: the direction excludes at least one layout, palette move, or component the brief would otherwise have allowed.

3. **Build hierarchy before surface.** Set the type scale, the measure, and the single focal point before touching color, icon, or border. Hierarchy is what the eye hits first; surface is how it is dressed.
   Done-when: the largest thing on screen is the thing the user came for, and you can name the second and third things.

4. **Spend the accent once per view.** The accent goes to one job — the primary action, the active state, or the link color, not all three. Everything else earns its place with weight, space, or a faint rule.
   Done-when: you can point to the one place the accent appears and say what job it does.

5. **Kill the tell.** Render the screen and run the catalogue against it. Fix in one batch rather than one tell at a time, because slop arrives as a set.
   Done-when: no catalogue item survives except those the brief explicitly asked for, and each exception is named in the handoff.

6. **Verify at two widths against the direction, then stop.** Desktop and mobile, compared with what step 2 promised — not with the absence of errors.
   Done-when: captures were inspected, and any tell that survived is reported rather than smoothed over.

## Reference

- [reference.md](reference.md) — the slop catalogue (the named tells, with the fix for each), the craft rules that replace them, and the accent-seat table. Read it before step 1, and again before step 5.
- The project's own `design-system` skill still governs fonts, spacing and color proportions. This skill governs the choices that survive after those rules are obeyed; when they conflict, the user's explicit instruction wins and the conflict is reported so the rules can be corrected.
