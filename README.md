<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/banner-dark.svg">
  <img src="assets/banner-light.svg" alt="Techboi's Skill Pack" width="249" height="114">
</picture>

**Reusable Agent Skills by Alejandro Alvarez for building, checking and auditing websites.**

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
| 🏗️ | [**techboi-web-rules**](skills/techboi-web-rules/SKILL.md) | House rules for plain HTML/CSS: mobile first, BEM classes, cascade layers, tokens, one grid, CSS-first interaction, calm motion, accessibility. | Building or refactoring a site |
| ✅ | [**techboi-web-validation**](skills/techboi-web-validation/SKILL.md) | `check.sh` (HTML validation, fragile selectors, desktop-first queries, missing `alt`, inline JS) + W3C validators + manual browser checks. | Before shipping or handing in |
| ⚡ | [**techboi-motion**](skills/techboi-motion/SKILL.md) | Fast, minimal motion: hovers, press, scroll reveals, page transitions, menus and overlays. Hard caps (≤ 300ms), one axis only, full reduced-motion support. | Adding or reviewing any animation |
| 🔍 | [**techboi-website-quality-audit**](skills/techboi-website-quality-audit/SKILL.md) | Audits a live site for accessibility, performance, SEO, security, markup and sustainability. Every rule tagged 🟢 standard · 🟡 consensus · 🔵 tool. | After the site is live |
| 🎨 | [**techboi-design-system-builder**](skills/techboi-design-system-builder/SKILL.md) | Product-first, white-label design system on shadcn/ui + Tailwind v4 + `@shadcn/lint`: foundations, product components, app shell and dashboard layouts, theming, rules and a checklist. | Starting or extending a product UI |

```
skills/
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
├── techboi-website-quality-audit/
│   └── SKILL.md                 ← audit rules
└── techboi-design-system-builder/
    ├── SKILL.md                 ← setup, build order, rules
    ├── references/              ← foundations, components, layouts, theming, checklist, docs
    └── templates/               ← theme.css, lint configs, AGENTS.md block
```

> Every skill file is named `SKILL.md` — the [Agent Skills format](https://agentskills.io/specification) requires it. The folder name is the skill's name.

---

## 🔁 How they fit together

```mermaid
flowchart LR
    A[🏗️ techboi-web-rules<br/>build] --> M[⚡ techboi-motion<br/>animate]
    M --> B[✅ techboi-web-validation<br/>check before shipping]
    B --> C[🚀 Deploy]
    C --> D[🔍 techboi-website-quality-audit<br/>audit the live site]
    D -. fixes .-> A
```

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
| "Build this landing page" | 🏗️ techboi-web-rules |
| "Add a page transition and hover states" | ⚡ techboi-motion |
| "Check the site before I hand it in" | ✅ techboi-web-validation |
| "Audit techboi.design" | 🔍 techboi-website-quality-audit |
| "Set up a design system for this dashboard" | 🎨 techboi-design-system-builder |

Run the checker yourself:

```bash
sh skills/techboi-web-validation/scripts/check.sh path/to/project
```

---

## 👤 Author

**Alejandro Alvarez** — Brand & UI Designer · [techboi.design](https://techboi.design) · [GitHub](https://github.com/Techboidesign) · [LinkedIn](https://www.linkedin.com/in/techboidesign/)

## 📄 License

[MIT](LICENSE) — free to use, change and share. Keep the copyright notice.
