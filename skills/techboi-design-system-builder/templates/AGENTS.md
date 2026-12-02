## Design system

- This project uses the design system in `components/ui` (shadcn/ui) and `components/`, themed by `app/globals.css` (tokens). Read `AI_GUIDE.md` before building UI.
- Check shadcn first (`pnpm dlx shadcn@latest search <term>` / `docs`) before writing a new component.
- Use semantic tokens only (`bg-background`, `text-muted-foreground`, `border-border`). No raw colors, arbitrary values, inline styles or dynamic class strings.
- Change a component's look by adding a variant in `components/ui/<name>.tsx`, not with `className` from outside.
- After making changes, run `pnpm lint` and fix all errors.
