# Reference — ui-taste

The catalogue of tells, the rules that replace them, and the accent-seat table. This file is the single source of truth for what counts as slop here; a tell named anywhere else — a comment, a review, a chat answer — is corrected against this list.

## How the tells arrive

Slop is not one bad decision. It is fifteen safe decisions stacked, each defensible, each the first thing a model reaches for. The tells below are grouped by where they appear, because the fix is almost always to remove the *set*, not to soften each member.

A screen carrying five or more of these reads as machine-made regardless of its execution quality. A screen carrying one, deliberately, can be a style.

## Layout tells

| Tell | What it looks like | The fix |
|---|---|---|
| **Numbered feature grid** | A three-across grid of cards, each stamped `01` `02` `03`, usually six of them | Delete the numbers. If the list is real, it is a list; give it varied weight, or let one item lead |
| **Metric strip** | A row of four equal boxes, `0` / `12` / `5` / `0px`, each with a micro-label | One figure earns display size; the rest become a sentence or vanish. Four equal numbers means nothing was prioritized |
| **Card wall** | Every item in an identical bordered card, three or four across | Vary the rhythm: a lead item at full width, then a ruled list. Uniform cells are a table pretending not to be one |
| **Everything a card** | Page sections, nav, and content all in rounded containers with shadows | Use the page edge. Reach for a container only when the content is genuinely detachable |
| **Shadow as depth** | Every surface lifted with a blurred `0 4px 12px` shadow | One elevation, hard-edged, and only for things that actually float above the page |
| **Black frame** | Sections, cards and inputs outlined in a hard `1px solid #000`, or near-black, so the page reads as a wireframe | Delete the frame; separate with space and let tone carry the rest. A boundary that must survive becomes a low-contrast hairline — spec in rule 3 of [design-system](../design-system/reference.md) |
| **Symmetric hero** | Centered headline, centered subhead, two centered buttons, centered everything | Pick an axis. Left-aligned content against a real second column gives the eye somewhere to travel |
| **Equal-radius everywhere** | Every corner `8px`, or worse `12px`, on buttons, cards, inputs, avatars alike | Radius is a decision per element class, not a global setting. Or make the corners square and mean it |

## Typography tells

| Tell | What it looks like | The fix |
|---|---|---|
| **All-caps as hierarchy** | `01` `FEATURES` `WHY US` in tracked uppercase, doing the work that size should do | Use size and weight. Uppercase micro-labels are a garnish, not a structure |
| **Headline triplet** | "Faster. Simpler. Better." — three abstract adjectives in a row | One concrete claim with a number or a noun in it |
| **Em-dash cadence** | Every paragraph lands on "— it just works" | Delete the dash. Write the sentence without the flourish |
| **Two fonts, no reason** | A display serif for headings and a geometric sans for body, neither explained | One family. Hierarchy from weight and size |
| **Text as texture** | Long centered paragraphs at 60ch with no measure discipline | Left-align body copy and cap the measure |

## Chrome and interaction tells

| Tell | What it looks like | The fix |
|---|---|---|
| **Accent everywhere** | Links, buttons, badges, icons, focus rings, and the logo all in the brand color | One accent seat per view. See the table below |
| **Icon-as-decoration** | A 24px icon at the start of every heading and list item | Icons mark actions or categories that recur. Not emphasis |
| **Pill everything** | Every badge, tag, and status in a fully rounded capsule | Square or lightly rounded, matching the rest of the geometry |
| **Hover on things that do nothing** | Cards lift on hover but are not links | Hover signals affordance. If it does not act, it does not react |
| **Gradient text** | `background-clip: text` on the headline | Solid color. Gradient text is a 2021 tell |
| **Glassmorphism** | `backdrop-filter: blur()` headers | An opaque surface with a rule |

## Copy tells

| Tell | What it looks like | The fix |
|---|---|---|
| **Lorem-grade specificity** | "Powerful, flexible, and secure" | Name the mechanism: what it does, in what unit, for whom |
| **Feature without a state** | Every screenshot shows the happy path | Show empty, loading, error, or disabled. Real products have states |
| **Audience-free voice** | Written for "teams" and "developers" generically | Write for the one person doing the task |
| **The triple promise** | Three cards, each with a bold title and one sentence | Most products have one real differentiator. Say it at length |

## The craft rules

The positive constraints. Each one replaces a family of tells above.

1. **One focal point.** Before styling anything, decide what the eye hits first, second, third. If everything is emphasized, nothing is. A hero with a headline, a subhead, two buttons, a badge, a stat strip, and a logo has seven candidates and no focal point.

2. **Asymmetry over symmetry.** A symmetric grid is the default because it requires no judgment. Break it where the content justifies it: a lead item, a two-thirds/one-third split, a single wide band among ruled rows.

3. **Space before containers.** Space first, a faint hairline second, a container last. A box is added when the content can genuinely move somewhere else. A page of nested boxes reads as a wireframe.

4. **Two type sizes do most of the work.** Most pages need a display size for the one focal line, a body size, and a small size for labels. Four sizes is a system; seven is a shrug.

5. **Real content, real units.** Numbers in the copy should be measurable and true. "12 components" beats "comprehensive", and "0 dependencies" beats "lightweight" — but only if it is actually zero.

6. **One accent seat.** The accent appears in one role per view. Everything else is ink, rule, and ground.

7. **States are part of the design.** A component library's own documentation that never shows a disabled, loading, empty, or error state is describing a demo, not a product.

8. **Motion explains, never decorates.** A transition earns its place by showing where a thing came from or went. Looping animation, parallax on scroll, and staggered reveals are decoration with a latency cost.

9. **Verify against the direction, not against the errors.** A page that renders without console errors has proved it compiles. It has not proved it looks designed.

## The accent-seat table

Choose one row per view. If two rows describe the same screen, the screen has two focal points and needs splitting.

| Seat | Accent appears on | Everything else |
|---|---|---|
| **Primary action** | The one filled button | Secondary buttons are ink-on-surface with a rule |
| **Active state** | The current nav item and the active tab marker | Hover is a fill, not a color |
| **Link** | Inline links in prose | Buttons are ink |
| **Focus** | The focus ring only, with no other accent on the page | A restrained, form-dense screen where the ring must be unmissable |

A screen may use accent for a *token* (the same green on the focus ring and a link), but it names which seat is the intended one. An accent that shows up on links, buttons, badges, and icons at once is not an accent — it is the brand color doing every job, which is the `accent everywhere` tell.

## Reporting

Step 5 of [SKILL.md](SKILL.md) ends with a short list, not a celebration:

- Which tells were found and which were fixed.
- Which tells survive, and why the brief requires them.
- What was inspected and at which widths.
- What could not be verified, stated plainly rather than implied.

A run that fixes nothing is a valid outcome if the screen was already deliberate. A run that reports "polished" with no list is not.
