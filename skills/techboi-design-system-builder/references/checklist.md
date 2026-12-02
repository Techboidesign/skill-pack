# Component & page checklist

Run per new component or page. Every box must pass or carry a written reason.

## Tokens & code
- [ ] `pnpm lint` passes (no raw colors, arbitrary values, inline styles, restyles, dynamic classes)
- [ ] Only semantic tokens; every surface uses its paired `-foreground`
- [ ] Variants via `cva`, not ad-hoc conditionals; `className` merged with `cn` last
- [ ] Checked shadcn (`search`/`docs`/blocks) before building something new

## States
- [ ] Default, hover, focus-visible, active, disabled
- [ ] Loading (async), selected/checked, invalid, read-only where relevant
- [ ] Empty, loading (skeleton) and error (with retry) for lists, tables, charts, tiles
- [ ] Long content: truncation with tooltip or wrapping; 1 item vs 1,000 items

## Accessibility
- [ ] Contrast: text 4.5:1, large text / UI strokes / focus 3:1, both themes
- [ ] Keyboard: reachable, operable, visible focus, logical order, Esc closes overlays, focus returns
- [ ] Names: icon buttons labelled, inputs have labels, images have alt
- [ ] Status not by color alone
- [ ] Hit target ≥ 24px (32+ preferred)
- [ ] `prefers-reduced-motion` respected
- [ ] Screen reader: correct roles, `aria-current`/`aria-selected`/`aria-expanded`, live region for async results

## Responsive
- [ ] 375, 768, 1024, 1280, 1536 px; no horizontal page scroll
- [ ] Touch: no hover-only functionality
- [ ] Container queries for components that live in variable widths

## White-label
- [ ] Looks right with the default brand and `[data-brand="demo"]` (different hue, radius 0, different font)
- [ ] No brand name, logo or color hardcoded in the component

## Docs
- [ ] Purpose, variants, props, a11y notes, do/don't, AI usage line
