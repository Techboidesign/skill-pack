# Web Rules

Base rules for every project. Read this first, then build. The look changes from project to project. The way we build stays the same.


---

## 1. Principles

- **Minimal code.** Write the fewest lines that fully work. Every line should have a reason.
- **Classes on every block and component.** Never select by position (`:first-child`, `:nth-child`) or by element chains (`body > header > a`). Those break as soon as an element is moved or added. See §8.
- **Mobile first.** Base CSS is the phone layout, and `min-width` queries add tablet and desktop. See §9.
- **Motion is calm and optional.** Durations and curves are tokens, hovers live in `@media (hover: hover)`, and reduced motion stops all movement. See §10.
- **CSS first, JavaScript when it's worth it.** If CSS can do it with reasonable code (`:hover`, `:has()`, `:checked`, `:target`, `<details>`, scroll-driven animations, view transitions), use CSS. Reach for JavaScript when CSS can't do it, or would need far more code or a hack. Using it is not a problem. See §11.
- **Semantic HTML first.** Use `header`, `nav`, `main`, `section`, `footer`, `h1–h4`, `ul/ol`, `figure`. A `div` is only for grouping that has no meaning of its own.
- **Grid is the layout.** Every section sits on the same column grid. Nothing is placed by eye.
- **Tokens, not magic numbers.** Colours, gap and type sizes live in `:root`. Spacing is a multiple of `--gap`.
- **No cards inside cards.** Don't nest boxes that each have a border and padding. Put text over imagery, or separate items with a single rule (`border-top`).
- **Comments explain why, not what.** One line, at the end of the selector: `.figure { /* reset caps images at 100%, breaks the mobile scale-up */`.

---

## 2. File structure

```
project/
├── index.html
├── styles/
│   ├── styles.css    ← entry point: imports, tokens, global, sections, responsive
│   ├── reset.css
│   └── fonts.css     ← @font-face only
├── scripts/          ← only if a page needs JavaScript: one small file per behaviour (menu.js)
└── assets/
    ├── fonts/        ← .woff2 only
    └── img/
```

`styles.css` imports the other two at the top, then declares the **cascade layers**:

```css
@import url("fonts.css");
@import url("reset.css") layer(reset);

@layer reset, base, components, utilities;   /* later wins a clash, whatever the specificity */

@layer base { /* tokens (:root) and bare elements: a, h1, small… no classes */ }
@layer components { /* every named block, each with its own breakpoints */ }
@layer utilities { /* one-job helpers that must always win: .link, .icon-text */ }
```

- Every rule lives in a layer. A rule outside any layer beats all of them, so never leave one out.
- To make something win, put it in the right layer. Never lengthen the selector or use `!important`.
- Inside `components`, follow this order: **shared components → header → sections (top to bottom of the page) → breakpoints (tablet, then desktop).** Each block gets a `/* Title */` comment.

---

## 3. Reset (copy as is)

```css
*, *::before, *::after { box-sizing: border-box; }
*:not(dialog) { margin: 0; }

@media (prefers-reduced-motion: no-preference) {
  html { interpolate-size: allow-keywords; }
}

body {
  line-height: 1.5;
  -webkit-font-smoothing: antialiased;
}

img, picture, video, canvas, svg { display: block; max-width: 100%; }
input, button, textarea, select { font: inherit; }
p, h1, h2, h3, h4, h5, h6 { overflow-wrap: break-word; }
p { text-wrap: pretty; }
h1, h2, h3, h4, h5, h6 { text-wrap: balance; }
```

---

## 4. Root tokens

Use the same token names in every project and change only the values.

```css
:root {
    /* colors */
    --bg: #f2f1ed;
    --fg: #121212;
    --accent: #f9d71c;
    --rule: color-mix(in oklab, var(--fg) 20%, transparent);

    /* grid */
    --cols: 6;
    --gap: 1.5rem;

    /* font sizes */
    --text-xs: 0.75rem;
    --text-sm: 0.875rem;
    --text-base: 1rem;
    --text-lg: 1.25rem;
    --text-xl: 1.5rem;
    --text-2xl: 2rem;

    /* motion: every duration and curve */
    --dur-fast: 120ms;
    --dur: 200ms;
    --dur-slow: 300ms;   /* hard cap */
    --curve: ease;
    --curve-out: cubic-bezier(0.23, 1, 0.32, 1);
    --stagger: 40ms;
    --rise: 0px;         /* motion distances: set only under prefers-reduced-motion: no-preference */
    --shift: 0px;
}
```

- Derive tints with `color-mix()` instead of adding new hex values.
- Every `transition` and `animation` uses the motion tokens, as in `transition: opacity var(--dur) var(--curve);`. Never hardcode `0.3s ease`.
- The values in `:root` are the mobile values. Larger screens change them in their `min-width` block (see §9).

---

## 5. Global styles

```css
html {
    font-synthesis: none;      /* never fake bold/italic */
}

@media (prefers-reduced-motion: no-preference) {
    html { scroll-behavior: smooth; }
}

::selection {
    background-color: var(--accent);
    color: var(--fg);
}

body {
    min-height: 100dvh;
    background-color: var(--bg);
    color: var(--fg);
    font-family: "Font", sans-serif;
    line-height: 1.4;
}

a { color: inherit; text-decoration: none; }
ul, ol { padding: 0; list-style: none; }
```

- Don't set `html { font-size: 16px }`. Leaving it alone keeps the user's browser zoom and font-size settings working, and `rem` already starts from 16px by default.
- `::selection` always uses the brand accent. It is a small detail, but every project gets it.
- Use `dvh` instead of `vh` so mobile browser bars don't break full-height sections.
- **The footer always ends at the bottom of the screen.** On a short page it sits at the bottom edge of the window; on a long page it simply comes at the end. It is never sticky or fixed. Every project gets this:

```css
body { display: flex; flex-direction: column; min-height: 100dvh; }
main { flex: 1; }   /* takes the spare height, pushing the footer down */
```

---

## 6. Typography

**Fonts**
- Self-host `.woff2` only, with one `@font-face` per weight, all under the same family name and each with `font-display: swap`.
- Load only the weights the page actually uses.
- Use `font-variation-settings: "wght" N` only when the font is a variable font. With static files, `font-weight` is enough.

**Scale**
- Body and UI text use the `--text-*` tokens.
- Display type (hero, section titles) is fluid and uses `clamp()`. It is the only place viewport units drive font size:

```css
.display {
    font-size: clamp(3rem, 11vw, 11rem);
    line-height: 0.85;
    letter-spacing: -0.03em;
}
```

**Rhythm rules**
| Use | Weight | Tracking | Line-height |
|---|---|---|---|
| Display / hero | heaviest (800–900) | `-0.03em` | `0.8–0.9` |
| Lead / large text | regular | `-0.02em` | default |
| Body | regular | `0` | `1.4–1.5` |
| Labels, nav, meta (small caps-style) | light or regular, `--text-xs` | `+0.04em` | default |

- Big type gets tighter tracking and small type gets looser tracking.
- Limit line length on running text: `max-width: 36ch` for the lead and about `65ch` for body.
- Hover states change **weight** or add an underline (`text-underline-offset: 0.1em`). Colour changes only if the brief needs them.

---

## 7. Grid

Every `.section` is the grid. Children choose their columns, and the parent never contains a hard-coded layout.

```css
.section {
    display: grid;
    grid-template-columns: repeat(var(--cols), minmax(0, 1fr)); /* minmax(0) so a long word can never widen the page */
    gap: var(--gap);
    align-content: start;
    padding: var(--space-xl) var(--gap);
}
```

- Place children with `grid-column: 1 / -1`, `span 2`, `4 / -1`, and so on.
- Use `subgrid` when a nested block has to line up with the page columns.
- `nav` uses the same `repeat(var(--cols), 1fr)` so the links line up with the content below.
- A full-bleed element is `grid-column: 1 / -1`. Don't create a second container for it.
- Use `display: contents` to flatten a wrapper on mobile instead of writing two versions of the markup.
- Separate items with `border-top: 1px solid var(--rule)`, not with boxes.
- Never stack two dividers. When a section already draws its line above, the first item inside it (an accordion, a list) has no top border of its own: draw lines only between items: `.accordion + .accordion { border-top: 1px solid var(--rule); }`.
- Don't make a layout depend on how many children there are (`grid-template-rows: repeat(11, auto)`, `grid-row: 2 / -1`). Wrap the column in its own block instead (`.product__info`), so adding a section can't break it.

---

## 8. Classes and selectors

Every block and every component gets a class. The CSS selects classes, never positions.

**Naming: block, element, modifier (BEM, kept short)**

```html
<article class="plan plan--featured">
  <h3 class="plan__name">Twenty</h3>
  <p class="plan__price">…</p>
  <p class="plan__cta"><a class="button" href="#contact">Get the card</a></p>
</article>
```

- **Block:** a standalone piece, named for what it is: `.site-header`, `.section`, `.product-card`, `.accordion`, `.form`.
- **Element:** a part that only makes sense inside its block, written with two underscores: `.product-card__title`, `.field__label`.
- **Modifier:** a variant, written with two dashes: `.plan--featured`, `.oval--static`, `.spec--photo`. The modifier goes next to the base class, never alone.
- **Shared components** used across pages get their own block: `.button`, `.link`, `.pills`, `.price-list`, `.note`, `.icon-text`.
- Lowercase and hyphens, in English, named for the role (`.plan__cta`), not the look (`.blue-box`).

**Selectors**

| Do | Don't |
|---|---|
| `.site-header__logo` | `body > header > a:first-child` |
| `.plan--featured` | `#plans article:nth-child(2)` |
| `.site-nav__link--menu` | `nav li:nth-child(1)` |
| `.gallery__img--main` | `#about img:first-child` |
| `.section + .section` | `main > * + *` |

- Keep specificity flat: one class, or one class plus a state (`.accordion[open]`, `.product-card:hover`, `.field__input:user-invalid`).
- Elements are styled directly only in Global styles (`a`, `h1`, `em`, `small`, `img`) and inside a component (`.price-list dt`).
- Use ids only as link anchors (`#menu`) and to connect `label for` / `aria-describedby`, never in CSS.
- Sibling combinators are fine, because they describe a relationship, not a position: `.price-list dt ~ dt` (every row but the first), `.section__head + .accordion`.
- `:first-child`, `:last-child` and `:nth-child` are only for rhythm inside one component, and must carry an `allowed:` comment (see the `techboi-web-validation` skill).

---

## 9. Responsive: mobile first

- **Base CSS is the phone.** Then `min-width` queries add the larger layouts. Never use `max-width`.

```css
:root { --cols: 2; --gap: 1rem; }                /* mobile, the default */

@media (min-width: 48rem) {                       /* tablet, 768px */
    :root { --cols: 4; --gap: 1.5rem; }
}

@media (min-width: 64rem) {                       /* desktop, 1024px */
    .section__head { grid-column: 1 / 3; }
}
```

- **Three layouts:** mobile (base), tablet (`48rem`) and desktop (`64rem`). Design the tablet on purpose. Don't let the phone layout stretch to 1023px or the desktop layout squeeze down to 768px.
- Change the tokens first, then the placement. Components stay the same.
- Write each breakpoint block in this order: tokens, header, then sections from top to bottom.
- **One exception:** a mobile-only state that must never leak into a wider screen (a `:target` menu panel) may use `@media (width < 48rem)`, with a comment that says why.
- Grid columns use `minmax(0, 1fr)`, so long content can't push the page wider. A label that must stay on one line (a link inside an oval) gets `white-space: nowrap`. Test that nothing scrolls sideways at 320, 375, 768, 1024 and 1440px.
- Hover vs touch: wrap hover interactions in `@media (hover: hover)`. A state that must also work on touch (an open accordion keeping its tint) goes outside the hover query.

---

## 10. Interaction and motion (CSS first)

Durations, curves, caps, page transitions, menus and reveals: follow the **`techboi-motion`** skill. This section covers the CSS-first interaction patterns.

**Selectors: radio + `:checked`**

Any choice in the design (product options, a monthly/yearly switch, a gallery, form topics) is built with real radio inputs and CSS. No script.

```html
<div class="choices" role="radiogroup" aria-labelledby="weight-label">
  <input class="choices__input" type="radio" id="weight-250g" name="weight" value="250g" checked>
  <label class="choices__pill" for="weight-250g">250 g</label>
  <input class="choices__input" type="radio" id="weight-1kg" name="weight" value="1kg">
  <label class="choices__pill" for="weight-1kg">1 kg</label>
</div>
```

```css
.choices__input:checked + .choices__pill { background-color: var(--fill); }            /* the pill */
.product:has(.choices__input[value="1kg"]:checked) [data-weight="1kg"] { … }          /* anything else on the page */
```

- One `name` per group: Tab enters the group, the arrow keys change the choice, and one option is `checked` by default.
- Hide the input with `opacity: 0` and `position: absolute`, never with `display: none`, so it stays focusable. Its label shows the focus ring: `.choices__input:focus-visible + .choices__pill`.
- A `<select>` works the same way through `option:checked`: `.form:has(option[value="beans"]:checked) .form__topic--beans`.

**Other CSS tools**

| Need | CSS tool |
|---|---|
| Hover one thing, change another | `.parent:has(.trigger:hover) .target` |
| Open a panel (mobile menu) | `<a href="#id">` + `:target` |
| Accordion / FAQ | `<details name="group">`, animated with `::details-content` + `interpolate-size` |
| Active nav link while scrolling | `view-timeline-name` on sections + `timeline-scope` on body + `animation-timeline` on links |
| Transition between pages | `@view-transition { navigation: auto; }`, plus the same `view-transition-name` on an image on both pages so it morphs |
| Text readable over any image | `color: #fff; mix-blend-mode: difference;`, plus a dark gradient behind it over video or bright photos |

**Hovers**

- Everything clickable reacts to the mouse: links, buttons, pills, cards, accordion titles, the logo, the menu icon, checkboxes and inputs.
- Every `:hover` rule sits inside `@media (hover: hover)`, so touch screens never get a hover that sticks.
- **Everything clickable shows the hand cursor.** Set it once in `base`, and add it on any custom click area (a card that flips, a stretched link):

```css
a, button, summary, select, [type="checkbox"], [type="radio"], [type="checkbox"] + label, [type="radio"] + label { cursor: pointer; }
```

- Text fields keep the text cursor. Something that only highlights on hover but can't be clicked (a price row) keeps the normal arrow.
- A state that must also show on touch (an open accordion keeping its tint) goes outside the hover query.

**Reduced motion**

With "reduce motion" switched on, nothing grows or moves.

- Write movement (`translate`, `scale`, size animations, slide-ins, smooth scroll, page transitions) inside `@media (prefers-reduced-motion: no-preference) { … }`. The base rule is the still version.
- Hovers that only change colour or opacity can stay.
- An autoplaying video is swapped for its still poster:

```css
@media (prefers-reduced-motion: reduce) {
    .hero { background: url("poster.webp") center / cover content-box; }
    .hero__video { display: none; }
}
```

- A drawn or animated element (an oval, a counter) shows its final state, already finished.

**Final details**

Pick **one** detail that suits the site and do it well, rather than four for the sake of it. For example an animated accordion, elements that appear on scroll, a transition between pages, or an animated entrance for the menu. It always uses the motion tokens and is switched off with reduced motion.

---

## 11. JavaScript

CSS stays the default. JavaScript is welcome for what CSS can't do well, for example:
- scrolling to an element while the layout above it changes (opening an accordion that closes another);
- reading or remembering state between pages;
- anything that needs real measurements or timing.

**How**

- One small external file per behaviour in `scripts/`, loaded in the `<head>` with `defer`: `<script src="scripts/menu.js" defer></script>`. Only on the pages that use it.
- Plain JavaScript, no libraries, no build step. Select elements by their classes (`.menu__item`), never by position.
- No inline JS: no `onclick=""`, no `javascript:` links, no `<script>` blocks inside the HTML.
- **Progressive enhancement:** the page still works and reads without the script. The script only makes it smoother.
- **Respect reduced motion:** check `matchMedia("(prefers-reduced-motion: reduce)")` and jump instead of animating.
- Read sizes and timings from the CSS (`scroll-margin-top`, the motion tokens) instead of repeating numbers in the script.
- The visitor stays in control: stop any scripted scroll or animation as soon as they scroll, touch or press a key.
- Start the file with a short comment saying what it does and why CSS wasn't enough.

---

## 12. Accessibility

- **Focus always shows.** Set it once in `base` and never remove it:

```css
:focus-visible { outline: 2px solid currentColor; outline-offset: 3px; }
```

- **Tab through every page.** You reach every link, button and field, in reading order, and the ring is always visible, even on blue boxes and over images.
- **Contrast at least 4.5:1** for text, 3:1 for large text (24px and up). Secondary "soft" colours are the usual failures, so check them on paper and on blue.
- **Blend tricks.** WAVE and axe can't calculate `mix-blend-mode`, so they report white-on-paper. Where there is no video or image under the header, give it its real colour instead of the blend. Keep the blend only where it's needed (the homepage hero), and check that one by eye.
- **Labels.** Every input has a `<label>`, every radio group has a name (`aria-labelledby`), every error hint is linked with `aria-describedby`, and decorative SVGs get `aria-hidden="true"`.
- Unique ids on each page. A form field must never reuse a section's id.

---

## 13. Optimization

- `.woff2` fonts with `font-display: swap`, and only the weights in use.
- Compress images before adding them (WebP/AVIF, at most around 2× their display size). Always set `alt`, and use `alt=""` for decorative images.
- Use `object-fit: cover` and `aspect-ratio` instead of cropping in markup.
- Embed video with `youtube-nocookie.com` and add `loading="lazy"` when it is below the fold.
- Use `clamp()`, `min()` and `max()` instead of extra breakpoints, for example `width: min(400px, 38vh)`.
- Write no CSS the page doesn't use. Delete dead selectors before handing in.
- Use one stylesheet `<link>` in the `<head>`, plus a favicon.

---

## 14. Icons

- Use **[Phosphor Icons](https://phosphoricons.com)** for every icon. They are open source (MIT) and share one consistent drawing style.
- Use the **Regular** weight unless the design calls for another, and keep one weight across the whole site.
- Paste the SVG inline instead of loading an icon font or a script. Copy it from phosphoricons.com, or from `https://unpkg.com/@phosphor-icons/core/assets/regular/<name>.svg`.
- Keep `viewBox="0 0 256 256"` and `fill="currentColor"`, so the icon takes the text colour.
- Size icons in `em` so they scale with the text beside them, and centre them with flex:

```css
.icon-text { display: flex; align-items: center; gap: var(--space-sm); line-height: 1; }
.icon-text svg { width: 1.25em; height: 1.25em; }
```

- A decorative icon gets `aria-hidden="true"`. An icon that stands in for a word (©, for example) gets `role="img"` and an `aria-label`.

---

## 15. HTML head (template)

```html
<!doctype html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>Project</title>
        <link rel="stylesheet" href="styles/styles.css" />
        <link rel="icon" href="assets/img/favicon.png" type="image/png" />
    </head>
```

Separate the sections in `index.html` with `<!-- SECTION NAME -->` comments.

---

## 16. Checklist before handing in

Run the `techboi-web-validation` skill: `check.sh`, then its manual checks.

- [ ] `sh scripts/check.sh .` (from techboi-web-validation) passes: valid HTML, no fragile selectors, no `max-width`, every image has `alt`, no inline JS
- [ ] 0 errors and 0 warnings in the W3C validator (validator.w3.org/nu) on every page
- [ ] Every block and component has a class, and the CSS never selects by position or id
- [ ] Mobile first: works at 375, 768 and 1440px and every width in between, with no horizontal scroll
- [ ] Every rule sits in a cascade layer: `reset, base, components, utilities`
- [ ] Reset, tokens, `html`, `body` and `::selection` are all set
- [ ] On the shortest page, the footer touches the bottom of the window (and isn't sticky)
- [ ] Every section sits on the `--cols` grid
- [ ] Display type uses `clamp()`, and body text uses tokens
- [ ] Card titles are headings (`h3`), not `figcaption`
- [ ] Every choice (options, switch, gallery) works with radio + `:checked` / `:has(:checked)`, in CSS
- [ ] Any JavaScript is a small `defer` file in `scripts/`, the page works without it, and it respects reduced motion
- [ ] Everything clickable has a hover, inside `@media (hover: hover)`, and every duration and curve is a token
- [ ] With "reduce motion" on, nothing grows or moves (only colour changes stay), and video becomes a still
- [ ] One final detail, done well (accordion, scroll reveal, page transition or menu entrance)
- [ ] WAVE shows no errors on each page, and Tab reaches everything with a visible focus ring
- [ ] Text over images or video has enough contrast on the brightest frame
- [ ] No unused CSS, no nested cards
- [ ] Fonts are woff2 only and images are compressed
- [ ] Every icon is an inline Phosphor SVG in one weight
- [ ] The page still reads correctly when zoomed to 200%
