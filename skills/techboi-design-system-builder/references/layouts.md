# Layouts (white-label)

Every layout uses only semantic tokens and slots. A brand changes the logo, colors, radius and fonts; the layouts never change.

Start from shadcn blocks where one fits: `pnpm dlx shadcn@latest add sidebar-07 dashboard-01 login-03` (check names with `shadcn view` / the blocks page), then bring them under these rules.

## 1. App shell

```
┌──────────┬───────────────────────────────────────────┐
│ Switcher │ [≡] Breadcrumbs            ⌘K  🔔  Actions │  header  h=--header-height, border-b border-subtle
│──────────│───────────────────────────────────────────│
│ Nav      │                                           │
│  group   │  Page header: title · description · CTA   │
│  items   │                                           │
│          │  Content (only this region scrolls)       │
│ Nav      │                                           │
│  group   │                                           │
│──────────│                                           │
│ User     │                                           │
└──────────┴───────────────────────────────────────────┘
 sidebar w=--sidebar-width, border-r border-subtle
```

```tsx
// app/(app)/layout.tsx
import { SidebarProvider, SidebarInset, SidebarTrigger } from "@/components/ui/sidebar";
import { AppSidebar } from "@/components/app-sidebar";
import { Separator } from "@/components/ui/separator";

export default function AppLayout({ children }: { children: React.ReactNode }) {
  return (
    <SidebarProvider>
      <AppSidebar />
      <SidebarInset>
        <header className="sticky top-0 z-20 flex h-(--header-height) shrink-0 items-center gap-2 border-b border-subtle bg-background px-4">
          <SidebarTrigger className="-ml-1" />
          <Separator orientation="vertical" className="h-4" />
          {/* <AppBreadcrumbs /> */}
          <div className="ml-auto flex items-center gap-2">{/* <CommandTrigger /> <Notifications /> */}</div>
        </header>
        <main id="main" className="flex-1">{children}</main>
      </SidebarInset>
    </SidebarProvider>
  );
}
```

```tsx
// components/app-sidebar.tsx
import { Sidebar, SidebarContent, SidebarFooter, SidebarGroup, SidebarGroupLabel,
  SidebarHeader, SidebarMenu, SidebarMenuButton, SidebarMenuItem, SidebarRail } from "@/components/ui/sidebar";
import { nav } from "@/config/nav"; // [{ label, items: [{ title, href, icon }] }]

export function AppSidebar(props: React.ComponentProps<typeof Sidebar>) {
  return (
    <Sidebar collapsible="icon" {...props}>
      <SidebarHeader>{/* <WorkspaceSwitcher /> uses logo-mark when collapsed */}</SidebarHeader>
      <SidebarContent>
        {nav.map((group) => (
          <SidebarGroup key={group.label}>
            <SidebarGroupLabel>{group.label}</SidebarGroupLabel>
            <SidebarMenu>
              {group.items.map((item) => (
                <SidebarMenuItem key={item.href}>
                  <SidebarMenuButton asChild tooltip={item.title} isActive={/* pathname match */ false}>
                    <a href={item.href}><item.icon /><span>{item.title}</span></a>
                  </SidebarMenuButton>
                </SidebarMenuItem>
              ))}
            </SidebarMenu>
          </SidebarGroup>
        ))}
      </SidebarContent>
      <SidebarFooter>{/* <UserMenu /> */}</SidebarFooter>
      <SidebarRail />
    </Sidebar>
  );
}
```

Rules
- Navigation is **data** (`config/nav.ts`), not markup. White-label products can show/hide sections per tenant or plan from that config.
- Sidebar: expanded at `lg+`, icon rail at `md`, sheet below `md`. Collapsed items show tooltips. State persists (shadcn cookie).
- Skip link to `#main` as the first focusable element.
- Variants to support from the same shell: `sidebar` (default), `inset` (content in a rounded card), `floating`. Pick per brand, not per page.
- Optional secondary sidebar (`side="right"`) for inspectors/AI chat; never two left sidebars.

## 2. Page header (every page)

```tsx
<div className="flex flex-col gap-4 border-b border-subtle px-4 py-6 md:flex-row md:items-center md:justify-between md:px-8">
  <div className="flex flex-col gap-1">
    <h1 className="text-2xl font-semibold tracking-tight text-balance">Projects</h1>
    <p className="text-sm text-muted-foreground">Everything your team is building.</p>
  </div>
  <div className="flex items-center gap-2">
    <Button variant="outline">Import</Button>
    <Button>Create project</Button>
  </div>
</div>
```
Content area below: `mx-auto w-full max-w-(--container-content) px-4 py-6 md:px-8`.

## 3. Dashboard

```
Page header (title, date range picker, primary action)
┌────────┬────────┬────────┬────────┐  KPI tiles: grid gap-4, 1 → 2 (sm) → 4 (xl) cols
└────────┴────────┴────────┴────────┘
┌─────────────────────┬─────────────┐  Main chart (span 8) + breakdown (span 4) at xl
└─────────────────────┴─────────────┘
┌───────────────────────────────────┐  Recent activity / data table (span 12)
└───────────────────────────────────┘
```
- Grid: `grid gap-4 md:grid-cols-2 xl:grid-cols-12`; tiles use `xl:col-span-3/4/6/8/12`.
- Tiles use container queries so a tile looks right at any span.
- Every tile: title, optional description and action (`CardAction`), loading skeleton, empty state, error state with retry.
- A single global filter (date range, environment) at the page header drives all tiles.

## 4. List → detail

- **List page**: page header + data table (toolbar: search, filters, view options; bulk actions bar when selected).
- **Detail**: either a full page (`/projects/[id]`) with tabs, or a sheet over the list for quick view/edit. Prefer the sheet for edit forms under ~8 fields.
- Detail page layout: header (title, status badge, actions menu) → tabs (Overview, Activity, Settings) → content; optional right inspector (`--inspector-width`) at `xl+` with metadata.
- Split view (mail/issue tracker style): `resizable` panels, list left, detail right, stacked on mobile.

## 5. Settings

- Left sub-nav (vertical tabs or `SidebarMenu`) at `md+`, select/accordion on mobile.
- Content `max-w-(--container-narrow)`.
- Sections as cards: title, description, fields, footer with the save button aligned right. Or row layout: label + help in left column, control in right.
- Danger zone last: `border-destructive/50` card, actions use `AlertDialog` with typed confirmation for irreversible deletes.
- Autosave for switches; explicit save for text forms (sticky save bar when dirty, warn on leave).

## 6. Auth & onboarding

- Centered card `max-w-sm`, logo-full above, or split (form left, brand panel right at `lg+`). The brand panel is a slot (image, testimonial, color) so tenants can customize.
- Onboarding: stepper + one question per step, skip where possible, progress saved.

## 7. System pages

- 404 / 403 / 500 / maintenance: same shell when signed in, centered empty state otherwise. Explain, give one way out.
- Global loading: header + sidebar render instantly; content shows skeletons.

## 8. White-label slots

Everything a tenant/brand may change, and nothing else:

| Slot | Where |
|---|---|
| `logo-full`, `logo-mark` (light/dark) | Sidebar header, auth, emails, favicon |
| Theme tokens (colors, radius, fonts) | `[data-brand="<id>"]` block |
| Product name | `config/brand.ts` → title template, meta, emails |
| Nav visibility | `config/nav.ts` flags |
| Auth side panel | slot component |
| Sidebar variant (`sidebar` / `inset` / `floating`) | `config/brand.ts` |
| Default theme (light/dark/system) | `config/brand.ts` |

```ts
// config/brand.ts
export const brand = {
  id: "default",
  name: "Acme",
  logo: { full: "/brand/logo-full.svg", mark: "/brand/logo-mark.svg" },
  sidebarVariant: "sidebar" as const,
  defaultTheme: "system" as const,
};
```
