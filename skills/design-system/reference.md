# Reference — design-system

The project's UI preferences. This file is the single source of truth for style; a rule stated anywhere else — a comment, a component, a chat answer — is restated here or corrected there.

## The rules

1. **One font for the whole project.** No second family unless the user specifies the mix. Weight and size carry hierarchy; family does not.
2. **No gradients.** Text renders solid, one color. Backgrounds are flat fills: no gradient washes, radial glows, blurred translucent surfaces, or a gradient pressed into service as a border.
3. **Borders faint and rare.** Separate elements by spacing first; a boundary is drawn only where space cannot carry it. A drawn boundary is a hairline — `0.5px` where the renderer honors it, `1px` otherwise — in a low-contrast neutral, roughly 8–12% ink over the surface (e.g. `rgb(0 0 0 / 0.08)`). Never pure `#000`, never 2px or heavier, never a shadow doing a border's job. Tone carries the restraint, not width, so the `1px` fallback on non-Retina screens still reads quiet. Form controls and focus indicators are the one exception: their boundary stays perceivable (about 3:1 against the adjacent surface), because that is an accessibility floor rather than decoration.
4. **80–20–10 color.** 80% neutral, 20% secondary, 10% accent — measured per view. The accent is small and deliberate; if every button is accent, the balance is broken and the view is re-ordered.
5. **No all-caps text** unless the user specifies. Emphasis comes from weight and tone, not capitals.
6. **Responsive for mobile.** Every surface is built to a mobile width first and grows outward, not the reverse.
7. **Never pure black on pure white — as a default.** The pairing flares; soften one side so the contrast sits easy on the eye. An explicit request for a pure white ground or pure `#000` overrides this; the override is applied on purpose and named, never drifted into.
8. **Text is neither pure black nor pure white.** Off-extremes only (e.g. `#111`–`#1a1a1a` rather than `#000`). A requested "grayish-black" sits in this band already, so it needs no exception.
9. **One icon set, always the same one.** Detect what the project already uses and reuse that pack; a new icon migrates into the existing set, never a second set in.
10. **No AI-slop left-border highlight.** No colored left border as a decorative card style or a fake "featured" marker. An aside or callout may carry an accent left rule when that accent is the same token the view uses for interaction — the rule then marks a semantic aside, not ornament.
11. **Rounding minimal, 4px to start.** Radius starts at `4px` and grows only when the user names a reason; large radii are per-feature decisions, not defaults.

## Adapting to what exists

Rules 1, 9 and 11 settle against the codebase: if the project already carries a different rounding, icon pack or font, the existing choice wins and these rules hold the line against drift — the preference is consistency with the settled value, and the settled value is re-used, not re-litigated.

## Rule order in a conflict

An explicit user instruction beats this list. Between two rules of this list, the more specific beats the more general, and the conflict is named to the user so the list can be corrected here — this file, not the component.

These rules settle *defaults*. Where they stop at what a page may do, [ui-taste](../ui-taste/SKILL.md) decides whether what it does is deliberate: this file forbids slop patterns one by one, that skill names the whole set and the direction that replaces it.
