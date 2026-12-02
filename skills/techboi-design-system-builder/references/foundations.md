# Foundations

Tokens only. Each foundation lists what to define, the default this template ships with, and the rules. Values marked *brand* are expected to change per project; everything else is structural and should rarely change.

Token tiers (Material 3 / Atlassian model):
1. **Primitive** (`--blue-600`, `--space-4`): raw values. Only the theme file references them.
2. **Semantic** (`--primary`, `--muted-foreground`, `--border`): what components use. This is the white-label surface.
3. **Component** (`--sidebar-*`, `--chart-*`, `--input`): only where a component genuinely needs its own knob.

Product code uses tier 2 and 3 only.

---

## 1. Color

**Semantic set (shadcn naming, keep these names so shadcn components work unchanged):**

| Token | Role |
|---|---|
| `background` / `foreground` | App canvas and default text |
| `card` / `card-foreground` | Raised surfaces: cards, panels |
| `popover` / `popover-foreground` | Menus, popovers, command palette, tooltips |
| `primary` / `primary-foreground` | Main action, selected state, brand moments *brand* |
| `secondary` / `secondary-foreground` | Secondary buttons, quiet fills |
| `muted` / `muted-foreground` | Subtle fills (table header, code bg); secondary text |
| `accent` / `accent-foreground` | Hover/active fill for menu items, ghost buttons |
| `destructive` / `destructive-foreground` | Delete, errors |
| `border` | Default stroke |
| `input` | Form control border |
| `ring` | Focus ring *brand* |
| `chart-1` … `chart-5` | Categorical data series *brand* |
| `sidebar`, `sidebar-foreground`, `sidebar-primary`, `sidebar-primary-foreground`, `sidebar-accent`, `sidebar-accent-foreground`, `sidebar-border`, `sidebar-ring` | App shell sidebar |

**Add for product UI (not in shadcn by default):**

| Token | Role |
|---|---|
| `success` / `success-foreground` | Completed, healthy, saved |
| `warning` / `warning-foreground` | Degraded, needs attention |
| `info` / `info-foreground` | Neutral notices, in-progress |
| `surface-sunken` | Wells, inset areas, table zebra |
| `surface-raised` | Hover on cards, active rows |
| `border-strong` | Hover strokes, dividers that must read |
| `border-subtle` | Structural grid strokes (see Grid strokes) |
| `overlay` | Modal/sheet scrim |
| `selection` | `::selection` background |
| `link` | Inline links (often = primary, but not always) |

**Rules**
- Write values in **OKLCH** (Tailwind v4 / shadcn default). Lightness steps stay even across hues, so a rebrand keeps contrast.
- Every token has a light and dark value. Dark is not "inverted light": lower chroma on large surfaces, raise lightness of accents ~5–10%.
- Neutrals carry a slight tint of the brand hue (chroma 0.005–0.02) so the UI doesn't look grey-on-grey.
- Status colors are fixed hues (green/amber/blue/red) and do **not** change with the brand, so meaning survives rebrands. Only adjust lightness for contrast.
- Data viz: `chart-1..5` must be distinguishable for common color-vision deficiencies and must keep ≥ 3:1 against `card`. Sequential/diverging scales are extra tokens if the product needs heatmaps.
- Check contrast for each pair in both themes: text ≥ 4.5:1, large text & UI strokes ≥ 3:1. Consider APCA as a second opinion for dark UI.

## 2. Typography

| Token | Default |
|---|---|
| `--font-sans` | Geist / Inter / system-ui *brand* |
| `--font-heading` | = sans unless the brand has a display face *brand* |
| `--font-mono` | Geist Mono / JetBrains Mono / ui-monospace |

**Scale (product, dense):** Tailwind's defaults, used as roles:

| Role | Class | Size / line |
|---|---|---|
| Display (rare in product) | `text-3xl font-semibold tracking-tight` | 30/36 |
| Page title (H1) | `text-2xl font-semibold tracking-tight` | 24/32 |
| Section title (H2) | `text-lg font-semibold` | 18/28 |
| Card/panel title (H3) | `text-base font-medium` | 16/24 |
| Body | `text-sm` | 14/20 |
| Body large (reading views) | `text-base` | 16/24 |
| Label | `text-sm font-medium` | 14/20 |
| Caption / meta | `text-xs text-muted-foreground` | 12/16 |
| Overline | `text-xs font-medium uppercase tracking-wide text-muted-foreground` | 12/16 |
| Code / data | `font-mono text-sm tabular-nums` (or add a `--text-code: 0.8125rem` token for 13px) | 14/20 |

**Rules**
- Max 2 families (sans + mono), 3 weights (400, 500, 600).
- One H1 per page. Headings use `text-balance`; paragraphs `text-pretty`.
- Reading width max ~65–75ch (`max-w-prose`) in any long-text view.
- Numbers in tables, stats and timers: `tabular-nums`.
- Load fonts with `font-display: swap`, subset, and self-host (woff2).

## 3. Spacing

- Base unit **4px**. Tailwind's `--spacing: 0.25rem` scale: 0, 0.5 (2), 1 (4), 1.5 (6), 2 (8), 3 (12), 4 (16), 5 (20), 6 (24), 8 (32), 10 (40), 12 (48), 16 (64), 20 (80), 24 (96).
- Roles:

| Role | Value |
|---|---|
| Inside a control (icon ↔ label) | 1.5–2 |
| Between related controls | 2 |
| Inside a card / panel | 4 (dense) / 6 (comfortable) |
| Between cards in a grid | 4 |
| Between page sections | 8 |
| Page gutter | 4 (mobile) / 6 (tablet) / 8 (desktop) |

- Proximity = relationship (Refactoring UI): more space between groups than within them.
- Use `gap` on flex/grid parents; avoid `space-*` and child margins.

## 4. Layout

| Token | Default | Use |
|---|---|---|
| `--container-content` | 1280px | Main content max width in app pages |
| `--container-narrow` | 768px | Forms, settings, detail reading |
| `--container-prose` | 65ch | Long text |
| `--sidebar-width` | 16rem (256px) | Expanded sidebar |
| `--sidebar-width-icon` | 3rem (48px) | Collapsed (icon) sidebar |
| `--sidebar-width-mobile` | 18rem | Sidebar in a sheet |
| `--header-height` | 3.5rem (56px) | App top bar |
| `--inspector-width` | 20rem–24rem | Right detail panel |

- Layout primitives (Every Layout): Stack (vertical gap), Cluster (wrapping row), Sidebar (fixed + fluid), Switcher, Grid (`repeat(auto-fill, minmax(…))`), Center (max-width + auto margins). Build pages from these, not ad-hoc flex.
- Use CSS grid for page structure, flex for one-dimensional rows.
- Use container queries (`@container`) for components that live in different widths (cards, tiles, panels). Breakpoints are for page structure only.
- Scroll ownership: only the main region scrolls; header and sidebar stay fixed. Tables scroll inside their own container.

## 5. Breakpoints

Tailwind v4 defaults:

| Name | Min width | Product meaning |
|---|---|---|
| (base) | 0 | Phone: sidebar in a sheet, single column, tables become cards or scroll |
| `sm` | 640 | Large phone / small tablet |
| `md` | 768 | Tablet: sidebar can show as icon rail |
| `lg` | 1024 | Laptop: full sidebar, 2-col layouts |
| `xl` | 1280 | Desktop: inspector panels, 3–4 col dashboards |
| `2xl` | 1536 | Wide: cap content width, don't stretch |

- Mobile-first: unprefixed classes are phone, add up.
- Test at 375, 768, 1024, 1280, 1536. No horizontal page scroll at any width.
- Add custom breakpoints only as tokens (`--breakpoint-3xl`) and only with a reason.

## 6. Grid strokes

The structural lines that divide an app into regions (Linear/Vercel style), separate from component borders.

- `border-subtle` for region dividers (sidebar edge, header bottom, panel splits, table row lines).
- `border` for component edges (cards, inputs via `input`).
- `border-strong` for hover/active strokes and dividers that must be seen.
- Always 1px. Use `divide-*` on grids/lists so strokes never double up.
- Collapse borders between adjacent cells (grid with `gap-px bg-border` trick or `divide-x/y`), never two 1px lines side by side.
- Optional page grid: 12 columns, gutter 4 (16px) / 6 (24px) at lg+. Dashboards snap tiles to it (span 3/4/6/12).

## 7. Radius

| Token | Default | Use |
|---|---|---|
| `--radius` | 0.5rem *brand* | Base; everything derives from it |
| `radius-sm` | `calc(var(--radius) - 4px)` | Badges, checkboxes, small chips |
| `radius-md` | `calc(var(--radius) - 2px)` | Buttons, inputs, menu items |
| `radius-lg` | `var(--radius)` | Cards, popovers, dropdowns |
| `radius-xl` | `calc(var(--radius) + 4px)` | Dialogs, sheets, large panels |
| `radius-full` | 9999px | Avatars, pills, switches |

- Nested radius: inner = outer − padding (a card with radius 12 and padding 4 holds an item with radius 8).
- A rebrand changes only `--radius` (0 for sharp brands, 0.75rem+ for soft ones).

## 8. Borders

- Width: 1px default, 2px only for focus/selected emphasis. Never 3px+.
- Style: solid. Dashed only for drop zones and "add new" placeholders.
- Inputs use `border-input`; cards `border-border`; regions `border-subtle`.
- Invalid: `aria-invalid:border-destructive aria-invalid:ring-destructive/20`.

## 9. Shadows & elevation

| Level | Token | Use |
|---|---|---|
| 0 | none | Flat surfaces, cards in dense UI (rely on border) |
| 1 | `shadow-xs` | Buttons, inputs (subtle lift) |
| 2 | `shadow-sm` | Cards that float, hover lift |
| 3 | `shadow-md` | Dropdowns, popovers, tooltips |
| 4 | `shadow-lg` | Sheets, drawers |
| 5 | `shadow-xl` | Dialogs, command palette |

- In dark mode shadows barely read: pair elevation with a lighter surface (`popover` lighter than `card` lighter than `background`) and a border.
- Shadow color derives from the neutral hue, low alpha. No colored glows in product UI unless the brand calls for one on a single primary moment.

## 10. Z-index

| Token | Value | Layer |
|---|---|---|
| `z-base` | 0 | Content |
| `z-sticky` | 10 | Sticky table headers, toolbars |
| `z-header` | 20 | App header |
| `z-sidebar` | 30 | Sidebar |
| `z-dropdown` | 40 | Menus, popovers, select |
| `z-overlay` | 50 | Dialog/sheet scrim and content |
| `z-toast` | 60 | Toasts |
| `z-tooltip` | 70 | Tooltips |

Prefer the native top layer (`<dialog>`, popover API) which sidesteps z-index; use the scale for everything else. Never write `z-[999]`.

## 11. Motion

| Token | Value | Use |
|---|---|---|
| `--duration-instant` | 75ms | Hover color, press |
| `--duration-fast` | 150ms | Tooltips, small toggles, menu open |
| `--duration-base` | 200ms | Popovers, accordions, tabs |
| `--duration-slow` | 300ms | Sheets, dialogs, page-level transitions |
| `--ease-out` | `cubic-bezier(0.16, 1, 0.3, 1)` | Entering |
| `--ease-in` | `cubic-bezier(0.7, 0, 0.84, 0)` | Exiting |
| `--ease-in-out` | `cubic-bezier(0.65, 0, 0.35, 1)` | Moving on screen |

Principles:
- Motion explains, it doesn't decorate: show where something came from and went.
- Exits are faster than entrances (~75% of the duration).
- Animate `transform` and `opacity` only. No layout properties.
- Nothing in a product UI loops forever except loading indicators.
- `prefers-reduced-motion: reduce` → replace movement with opacity or nothing. Keep spinners but slow them.
- Feedback within 100ms of input; show a loading state if work exceeds ~400ms; skeletons over spinners for content.

## 12. Iconography

- **Default: Lucide** (shadcn's default, ISC licence, 1,500+ icons, 24px grid, 2px stroke). Set it in `components.json` → `iconLibrary`.
- Alternatives, all open source: **Heroicons** (MIT, by Tailwind Labs; outline 24, solid 20/16), **Tabler** (MIT, 5,000+), **Phosphor** (MIT, 6 weights). Pick **one** set per product. Switch with `shadcn migrate icons`.
- Linear's own icons are not open source; for that look use Lucide or Tabler at `strokeWidth={1.5}`.
- Sizes: 16 (`size-4`, default in controls and menus), 20 (`size-5`, nav, toolbars), 24 (`size-6`, empty states), 12–14 inside badges.
- Icons inherit `currentColor`. Never color an icon independently of its label except status icons.
- Decorative icons: `aria-hidden="true"`. Meaningful standalone icons: an accessible name on the button, not on the svg.
- Stroke width stays consistent across the product (1.5 or 2, not both).

## 13. Imagery & logo

- Logo slots, all *brand*: `logo-full` (wordmark + mark), `logo-mark` (square, for the collapsed sidebar, favicon, avatars), each in light and dark versions. Ship as SVG with `currentColor` where the logo allows.
- Favicon set: `favicon.ico`, `icon.svg`, `apple-touch-icon.png` (180), manifest icons 192/512.
- Clear space = height of the mark's x; minimum size defined per logo.
- Never recolor, stretch, rotate or add effects to the logo.
- Product imagery: avatars (initials fallback with deterministic color from `chart-*`), empty-state illustrations (one style, monochrome using `muted-foreground` + one accent), screenshots in a frame. All images: explicit `width`/`height`, `loading="lazy"` below the fold, meaningful `alt` or `alt=""` if decorative.
- Illustrations use tokens (`currentColor`, CSS vars) so they recolor with the brand.

## 14. Focus & states

- Focus ring: `focus-visible:ring-[3px] ring-ring/50 border-ring` (shadcn v4 style) or 2px solid `ring` with 2px offset. One style for the whole product.
- State layer for hover/press on neutral items: `hover:bg-accent`, `active:bg-accent/80`. Selected: `bg-accent text-accent-foreground` + `aria-current`/`aria-selected`.
- Disabled: `disabled:opacity-50 disabled:pointer-events-none`; also `aria-disabled` for focusable-but-inactive.

## 15. Density

Two modes as a data attribute on a surface, not per component:
- `data-density="compact"` (default product): controls h-8, table rows h-9, text-sm.
- `data-density="comfortable"`: controls h-10, table rows h-12.
Drive with CSS vars (`--control-h`, `--row-h`) so components don't branch.
