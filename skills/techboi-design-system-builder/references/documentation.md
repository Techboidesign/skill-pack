# Documenting the system

If the project wants its own gallery/docs site (like a component library page), structure it like this.

## Information architecture

1. **Foundations**: Colors, Typography, Spacing, Layout, Breakpoints, Grid & strokes, Radius, Borders, Shadows & elevation, Z-index, Motion, Iconography, Imagery & logo, Focus & states, Density.
2. **Components**: grouped as in `components.md` (Actions, Status & labels, Navigation, Forms, Data display, Feedback, Overlays, Structure).
3. **Layouts**: App shell, Page header, Dashboard, List/detail, Settings, Auth & onboarding, System pages.
4. **Theming**: brands, dark mode, how to rebrand.
5. **AI guide**: one Markdown file agents can read (see below).

## Every component page

- One-line purpose and when **not** to use it.
- Live preview with a state matrix (default/hover/focus/active/disabled/loading/invalid), forced via data attributes so states show without a pointer.
- Responsive previews at 375 / 768 / 1280.
- Tabs: Preview · Code · Props · Accessibility · AI prompt.
- Props table: name, type, default, description.
- Do / don't pairs with images.
- "Copy for AI" button that copies the page as Markdown (name, description, usage rule, code).
- Light/dark toggle and brand switcher on every preview.

## AI guide (`AI_GUIDE.md`) template

```md
# <Product> Design System: AI Guide

Stack: <framework> + shadcn/ui (<base>) + Tailwind v4. Import UI from `@/components/ui`, composites from `@/components`.
After any change, run `pnpm lint` and fix all errors.

## 1. Token cheat sheet
| Use | Class | Light | Dark |
|---|---|---|---|
| Canvas | `bg-background` | … | … |
| Text | `text-foreground` / `text-muted-foreground` | … | … |
| Primary action | `bg-primary text-primary-foreground` | … | … |
| Strokes | `border-border` / `border-subtle` | … | … |
| Focus | `ring-ring` | … | … |
| Status | `text-success` / `text-warning` / `text-destructive` | … | … |

## 2. Components
| Component | Import | Use it for |
|---|---|---|

## 3. Layout rules
## 4. Do / don't
## 5. Example prompts
```
