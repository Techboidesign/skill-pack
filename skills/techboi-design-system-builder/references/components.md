# Components

Product-first inventory. Each row: what it is, the shadcn building block (if any), and the rule that matters most. Anything without a shadcn block is a composite you build in `components/` from primitives.

Before building anything: `pnpm dlx shadcn@latest search <term>` and check the shadcn skill / docs. Also check registry blocks (`sidebar-07`, `dashboard-01`, `login-03`, …) with `shadcn view`.

## Actions

| Component | shadcn | Rules |
|---|---|---|
| Button | `button` | Variants: default (primary), secondary, outline, ghost, link, destructive. Sizes: sm, default, lg, icon, icon-sm. One primary per region. Loading = spinner + disabled + keep width. |
| Icon button | `button size="icon"` | Required `aria-label` + `Tooltip`. |
| Button group | `button-group` | Joined related actions; one radius on the outer ends. |
| Split button | `button-group` + `dropdown-menu` | Main action + menu of alternatives. |
| Toggle / toggle group | `toggle`, `toggle-group` | View switches (list/grid), text formatting. Uses `aria-pressed`. |
| Copy button | composite | Icon swaps to check for 2s, announces "Copied" via live region/toast. |
| Keyboard shortcut | `kbd` | Shown in menus, tooltips and command palette. |

## Status & labels

| Component | shadcn | Rules |
|---|---|---|
| Badge | `badge` | Variants: default, secondary, outline, destructive + success, warning, info. Short nouns, not sentences. |
| Status indicator | composite (dot + label) | Never color alone; label always present (can be visually hidden only with an icon). |
| Tag / chip (removable) | composite on `badge` | Remove button has `aria-label="Remove <tag>"`. |
| Avatar / avatar group | `avatar` | Initials fallback; group shows max N + "+3". |

## Navigation

| Component | shadcn | Rules |
|---|---|---|
| App sidebar | `sidebar` | See layouts.md. Collapsible to icon rail (`collapsible="icon"`), sheet on mobile, `SidebarRail`, persisted state cookie, `⌘B` toggle. |
| Sidebar sections | `SidebarGroup`, `SidebarMenu`, `SidebarMenuSub` | Max 2 levels deep. Active item `isActive` → `aria-current="page"`. |
| Team / workspace switcher | `sidebar` + `dropdown-menu` | Top of sidebar; logo-mark when collapsed. |
| User menu | `dropdown-menu` + `avatar` | Bottom of sidebar: profile, settings, theme, sign out. |
| Top bar | composite | `SidebarTrigger`, breadcrumbs, search/command trigger, actions, notifications. |
| Breadcrumbs | `breadcrumb` | Collapse middle items to an ellipsis menu on small screens. |
| Tabs | `tabs` | In-page views of the same object. Not for primary navigation between objects. |
| Segmented control | `toggle-group type="single"` | 2–5 options that filter or switch views. |
| Pagination | `pagination` | Tables use page-size select + "1–20 of 340" + prev/next. |
| Command palette | `command` in `dialog` | `⌘K`. Groups: navigation, actions, recent. Every nav destination is reachable here. |
| Stepper | composite | Onboarding/wizards; shows step N of M, completed steps clickable. |
| Table of contents | composite | Long detail/docs pages, right rail, scroll-spy. |

## Forms

| Component | shadcn | Rules |
|---|---|---|
| Field | `field` / `form` + `label` | Every input wrapped: label, control, description, error. Error text replaces description, linked via `aria-describedby`. |
| Input | `input` | Sizes follow density. Prefix/suffix (icon, unit) via input group. |
| Input group | `input-group` | Search with icon, URL prefix, currency suffix, inline button. |
| Textarea | `textarea` | Auto-grow up to a max; char count if limited. |
| Select | `select` | ≤ ~10 options. More → combobox. |
| Combobox | `popover` + `command` | Searchable select, async options, multi-select with chips. |
| Checkbox | `checkbox` | Supports indeterminate (select-all in tables). |
| Radio group | `radio-group` | 2–5 options visible at once; cards variant for plans/options. |
| Switch | `switch` | Immediate effect settings only. If it needs "Save", use a checkbox. |
| Slider | `slider` | Show value; pair with input for precise entry. |
| Date / range picker | `calendar` + `popover` | Locale-aware; presets ("Last 7 days") for analytics. |
| OTP input | `input-otp` | Auth flows. |
| File upload / dropzone | composite | Dashed border, drag state, progress per file, error per file. |
| Form layout | composite | Settings-style rows: label column + control column at `md+`, stacked on mobile. Save bar sticks to bottom when dirty. |

## Data display

| Component | shadcn | Rules |
|---|---|---|
| Table | `table` | Sticky header, `tabular-nums` numeric columns right-aligned, row hover, selected row state. |
| Data table | `table` + TanStack Table | Sorting, filtering, column visibility, row selection, pagination, density, empty/loading/error rows. Toolbar: search, filters, view options, bulk actions when rows selected. |
| Card | `card` | `CardHeader` (title, description, `CardAction`), `CardContent`, `CardFooter`. No cards inside cards. |
| Stat / KPI tile | composite on `card` | Label, value (`tabular-nums`, large), delta with direction icon + sign (not color only), optional sparkline. |
| Chart | `chart` (Recharts) | Colors from `chart-1..5` via `ChartConfig`. Tooltip, legend, accessible summary. Empty/loading states. |
| Description list | composite | Key/value pairs on detail pages; label `text-muted-foreground`. |
| List / item | `item` (if available) or composite | Avatar/icon + title + meta + trailing action. |
| Kanban board | composite | Columns by status, cards draggable with keyboard alternative. |
| Timeline / activity feed | composite | Vertical line, icon per event type, relative time with absolute in tooltip. |
| Code block / inline code | composite | `font-mono`, copy button, line numbers optional, theme tokens for syntax. |
| Empty state | `empty` | Icon, title, one sentence, primary action. Different copy for "no data yet" vs "no results for filter". |

## Feedback

| Component | shadcn | Rules |
|---|---|---|
| Alert | `alert` | Inline, persistent, in context. Variants: default, info, success, warning, destructive. |
| Banner | composite on `alert` | Full-width, top of app/page, dismissible, for system-wide notices. |
| Toast | `sonner` | Transient confirmation. Includes undo for destructive-but-reversible actions. Never the only place an error appears. |
| Progress | `progress` | Determinate only; indeterminate → spinner. |
| Spinner | `spinner` | Inline/button loading. |
| Skeleton | `skeleton` | Mirror the real layout's shape; for content loads > ~300ms. |

## Overlays

| Component | shadcn | Rules |
|---|---|---|
| Dialog (modal) | `dialog` | Short focused tasks. Title required. Max 1 level; never stack dialogs. |
| Alert dialog | `alert-dialog` | Confirm destructive/irreversible actions. Focus lands on Cancel. |
| Sheet | `sheet` | Side panel for create/edit forms and details without leaving the list. |
| Drawer | `drawer` | Bottom sheet on mobile (use responsive dialog → drawer pattern). |
| Popover | `popover` | Small interactive content anchored to a trigger. |
| Hover card | `hover-card` | Previews (user, link). Never the only way to reach info. |
| Tooltip | `tooltip` | Short label, no interactive content, appears on hover and focus. |
| Dropdown menu | `dropdown-menu` | Actions on an object. Destructive item last, separated, `variant="destructive"`. |
| Context menu | `context-menu` | Right-click mirror of the row's dropdown; never the only path. |

## Structure

| Component | shadcn | Rules |
|---|---|---|
| Separator | `separator` | Uses `border-subtle`. |
| Scroll area | `scroll-area` | For panels; page body uses native scroll. |
| Resizable panels | `resizable` | List/detail splits, editors. Persist sizes. |
| Accordion / collapsible | `accordion`, `collapsible` | FAQs, advanced settings, sidebar groups. |
| Aspect ratio | `aspect-ratio` | Thumbnails, previews. |

## Component file contract

Every component in `components/ui/` and `components/`:
- Variants via `cva`; types exported (`VariantProps`).
- Forwards `className` (merged last with `cn`) and native props; uses `data-slot="<name>"` like shadcn v4.
- States styled with data/aria attributes (`data-[state=open]`, `aria-invalid`, `aria-selected`, `data-disabled`), not extra props.
- No hardcoded strings that need translation inside primitives; accept them as props/children.
- Documented with: purpose, variants, props table, a11y notes, do/don't, and an "AI usage" line (see documentation.md).
