<div align="center">

<img src="assets/banner.svg" alt="Techboi's Skill Pack" width="404" height="187">

**Reusable Agent Skills by Alejandro Alvarez for designing, building, checking and auditing websites and product UIs.**

![Skills](https://img.shields.io/badge/skills-5-black)
![Format](https://img.shields.io/badge/format-Agent%20Skills-blue)
![License](https://img.shields.io/badge/license-MIT-green)
![Works with](https://img.shields.io/badge/works%20with-30%2B%20agents%20%26%20IDEs-555)

[Skills](#-skills) · [How they fit together](#-how-they-fit-together) · [Install](#-quick-install-any-agent) · [Use](#-use) · [Author](#-author)

</div>

---

## 📦 Skills

| | Skill | What it does | Use when |
|---|---|---|---|
| 🎨 | [**techboi-design-system-builder**](skills/techboi-design-system-builder/SKILL.md) | Product-first, white-label design system on shadcn/ui + Tailwind v4 + `@shadcn/lint`: foundations, product components, app shell and dashboard layouts, theming, rules and a checklist. | Starting, rebranding or extending an app or product UI |
| 🏗️ | [**techboi-web-rules**](skills/techboi-web-rules/SKILL.md) | House rules for plain HTML/CSS: mobile first, BEM classes, cascade layers, tokens, one grid, CSS-first interaction, calm motion, accessibility. | Building or refactoring a site |
| ✅ | [**techboi-web-validation**](skills/techboi-web-validation/SKILL.md) | `check.sh` (HTML validation, fragile selectors, desktop-first queries, missing `alt`, inline JS) + W3C validators + manual browser checks. | Before shipping or handing in |
| ⚡ | [**techboi-motion**](skills/techboi-motion/SKILL.md) | Fast, minimal motion: hovers, press, scroll reveals, page transitions, menus and overlays. Hard caps (≤ 300ms), one axis only, full reduced-motion support. | Adding or reviewing any animation |
| 🔍 | [**techboi-website-quality-audit**](skills/techboi-website-quality-audit/SKILL.md) | Audits a live site for accessibility, performance, SEO, security, markup and sustainability. Every rule tagged 🟢 standard · 🟡 consensus · 🔵 tool. | After the site is live |

```
skills/
├── techboi-design-system-builder/
│   ├── SKILL.md                 ← setup, build order, rules
│   ├── references/              ← foundations, components, layouts, theming, checklist, docs
│   └── templates/               ← theme.css, ESLint / Oxlint configs, AGENTS.md block
├── techboi-web-rules/
│   ├── SKILL.md                 ← the 10 non-negotiables
│   └── references/WEB-RULES.md  ← full rulebook
├── techboi-motion/
│   ├── SKILL.md                 ← tokens, caps, movement rules
│   ├── references/RECIPES.md    ← copy-paste CSS: hover, reveal, page transition, menu…
│   └── scripts/reveal.js        ← reveal-once on scroll
├── techboi-web-validation/
│   ├── SKILL.md                 ← checklist
│   └── scripts/check.sh         ← automatic checks
└── techboi-website-quality-audit/
    └── SKILL.md                 ← audit rules
```

> Every skill file is named `SKILL.md` — the [Agent Skills format](https://agentskills.io/specification) requires it. The folder name is the skill's name.

---

## 🔁 How they fit together

Two ways in, one way out. A **website** in plain HTML/CSS starts with the web rules; an **app or product UI** on shadcn/ui starts with the design system, which brings its own linter. From there both take the same path: motion, checks, deploy, audit.

```mermaid
flowchart LR
    S[🎨 techboi-design-system-builder<br/>app or product UI:<br/>tokens, components, layouts] --> M
    A[🏗️ techboi-web-rules<br/>website: plain HTML/CSS] --> M[⚡ techboi-motion<br/>animate]
    M --> B[✅ techboi-web-validation<br/>check before shipping]
    B --> C[🚀 Deploy]
    C --> D[🔍 techboi-website-quality-audit<br/>audit the live site]
    D -. fixes .-> A
    D -. fixes .-> S
```

| Building | Start with | Checked by |
|---|---|---|
| A website, landing page or portfolio | 🏗️ techboi-web-rules | `check.sh` (✅ techboi-web-validation) |
| An app, dashboard or product UI | 🎨 techboi-design-system-builder | `pnpm lint` (`@shadcn/lint`), then ✅ techboi-web-validation for the shipped pages |

---

## ⚡ Quick install (any agent)

The [`skills` CLI](https://github.com/vercel-labs/skills) detects your agents and copies the skills into the right folder.

```bash
# all skills, this project
npx skills add Techboidesign/skill-pack

# all skills, every project on this computer
npx skills add Techboidesign/skill-pack -g

# one skill, one agent
npx skills add Techboidesign/skill-pack --skill techboi-web-rules -a cursor

# just the design system builder
npx skills add Techboidesign/skill-pack --skill techboi-design-system-builder
```

---

## 🛠️ Manual install

```bash
git clone https://github.com/Techboidesign/skill-pack.git
cd skill-pack
DEST=~/.claude/skills            # ← your tool's folder (table below)
mkdir -p "$DEST" && cp -r skills/* "$DEST"/
```

| Tool | Global folder |
|---|---|
| Claude Code | `~/.claude/skills/` |
| Cursor | `~/.cursor/skills/` |
| VS Code · Copilot | `~/.copilot/skills/` |
| Windsurf | `~/.codeium/windsurf/skills/` |
| JetBrains · Junie | `~/.junie/skills/` |
| Gemini CLI | `~/.gemini/skills/` |
| Codex · Cline · Zed | `~/.agents/skills/` |

<sub>Other tools: see the [full list](https://github.com/vercel-labs/skills/blob/main/docs/agents.md).</sub>

<details>
<summary><b>Claude app (claude.ai, desktop)</b></summary>

1. Zip one skill folder: `cd skills && zip -r techboi-motion.zip techboi-motion`
2. **Customize → Skills → + → Upload**, pick the ZIP, toggle it on.

Needs **Settings → Capabilities → Create and edit files** turned on.
</details>

---

## ▶️ Use

Skills load on their own when a request matches. You can also name them:

| Say | Loads |
|---|---|
| "Set up a design system for this dashboard" | 🎨 techboi-design-system-builder |
| "Rebrand the app with our new colours" | 🎨 techboi-design-system-builder |
| "Build this landing page" | 🏗️ techboi-web-rules |
| "Add a page transition and hover states" | ⚡ techboi-motion |
| "Check the site before I hand it in" | ✅ techboi-web-validation |
| "Audit techboi.design" | 🔍 techboi-website-quality-audit |

Run the checks yourself:

```bash
# a website
sh skills/techboi-web-validation/scripts/check.sh path/to/project

# a design-system project (after the builder's setup)
pnpm lint
```

---

## 👤 Author

**Alejandro Alvarez** — Brand & UI Designer · [techboi.design](https://techboi.design) · [GitHub](https://github.com/Techboidesign) · [LinkedIn](https://www.linkedin.com/in/techboidesign/)

## 📄 License

[MIT](LICENSE) — free to use, change and share. Keep the copyright notice.
