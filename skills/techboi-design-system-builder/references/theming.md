# Theming & white-label

## How it works

`templates/theme.css` has three layers:
1. `:root` and `.dark`: the **default neutral brand** (semantic tokens in OKLCH).
2. `[data-brand="…"]` blocks: per-brand overrides. They only override the tokens marked *brand* in foundations.md (primary, ring, chart-*, sidebar-primary, radius, fonts) plus anything the brand truly needs.
3. `@theme inline`: maps CSS vars to Tailwind utilities (`bg-primary`, `rounded-lg`, `font-sans`…). Never edit utilities directly.

Apply a brand with an attribute on `<html>`: `<html data-brand="acme" class="dark">`. Multi-tenant apps set it server-side from the tenant record, so there's no flash.

## Rebrand procedure (new project)

1. Pick the brand primary in OKLCH. Check `primary-foreground` on it ≥ 4.5:1 in both themes (flip to dark text for light primaries like lime/yellow).
2. Set `--ring` = primary (or primary at lower lightness if primary is very light).
3. Set `--radius` (0 sharp, 0.375 crisp, 0.5 default, 0.75 soft, 1rem round).
4. Tint neutrals: put the brand hue in the neutral scale at chroma ~0.005–0.015.
5. Pick `chart-1..5`: start from primary, then spread hues ~60–70° apart, equal lightness; test for color-blindness.
6. Fonts: set `--font-sans` (and `--font-heading` if any). Self-host.
7. Logos into `/public/brand/`, update `config/brand.ts`.
8. Run the checklist: contrast pairs in both themes, `pnpm lint`, screenshots at 375/1280 of shell, dashboard, a form, a dialog.

Tools: shadcn's theme editor/presets (`shadcn init --preset`, `shadcn apply`), tweakcn, Radix Colors for scales, OKLCH pickers (oklch.com), the APCA/WCAG contrast checker.

## Dark mode

- Class strategy (`.dark` on `<html>`) via `next-themes` or equivalent; default from `prefers-color-scheme`, user override persisted.
- Use `@custom-variant dark (&:is(.dark *));` (shadcn default).
- Elevation in dark goes lighter: background < card < popover.
- Re-check every brand color in dark; most need +5–10% lightness and less chroma.

## Token formats & export

- Source of truth: `theme.css` (CSS vars). If design tools need tokens, export to the W3C DTCG JSON format (`tokens.json`) with Style Dictionary or a small script, and import into Figma variables (Tokens Studio or Figma's native variables). Keep one direction of flow: code → Figma, or Figma → code, never both by hand.
- Name parity: Figma variable `color/primary` ↔ CSS `--primary` ↔ Tailwind `bg-primary`.

## Adding a token

1. Add it to `:root` and `.dark` (and brands if needed).
2. Map it in `@theme inline`.
3. Document it in the foundations page with its role, both values and contrast.
4. If it replaced an arbitrary value somewhere, remove the lint disable there.
