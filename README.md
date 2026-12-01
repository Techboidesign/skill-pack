<div align="center">

# 🧰 skill-pack

**Reusable Agent Skills by Alejandro Alvarez for building, checking and auditing websites.**

![Skills](https://img.shields.io/badge/skills-4-black)
![Format](https://img.shields.io/badge/format-Agent%20Skills-blue)
![Works with](https://img.shields.io/badge/works%20with-Claude%20·%20Cursor%20·%20Codex%20·%20Copilot%20·%20Gemini-555)

[Skills](#-skills) · [How they fit together](#-how-they-fit-together) · [Quick install](#-quick-install-any-agent) · [Install per tool](#-install-per-tool) · [Use](#-use) · [Author](#-author)

</div>

---

## 📦 Skills

| | Skill | What it does | Use when |
|---|---|---|---|
| 🏗️ | [**techboi-web-rules**](skills/techboi-web-rules/SKILL.md) | House rules for plain HTML/CSS: mobile first, BEM classes, cascade layers, tokens, one grid, CSS-first interaction, calm motion, accessibility. | Building or refactoring a site |
| ✅ | [**techboi-web-validation**](skills/techboi-web-validation/SKILL.md) | `check.sh` (HTML validation, fragile selectors, desktop-first queries, missing `alt`, inline JS) + W3C validators + manual browser checks. | Before shipping or handing in |
| ⚡ | [**techboi-motion**](skills/techboi-motion/SKILL.md) | Fast, minimal motion: hovers, press, scroll reveals, page transitions, menus and overlays. Hard caps (≤ 300ms), one axis only, full reduced-motion support. | Adding or reviewing any animation |
| 🔍 | [**techboi-website-quality-audit**](skills/techboi-website-quality-audit/SKILL.md) | Audits a live site for accessibility, performance, SEO, security, markup and sustainability. Every rule tagged 🟢 standard · 🟡 consensus · 🔵 tool. | After the site is live |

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
└── techboi-website-quality-audit/
    └── SKILL.md                 ← audit rules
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

## 🛠️ Install per tool

First get the files:

```bash
git clone https://github.com/Techboidesign/skill-pack.git
cd skill-pack
```

Then copy them where your tool looks. **Project** = only this repo. **Global** = every project.

| Tool | `-a` flag | Project folder | Global folder |
|---|---|---|---|
| Claude Code | `claude-code` | `.claude/skills/` | `~/.claude/skills/` |
| Cursor | `cursor` | `.agents/skills/` | `~/.cursor/skills/` |
| GitHub Copilot | `github-copilot` | `.agents/skills/` | `~/.copilot/skills/` |
| Codex | `codex` | `.agents/skills/` | `~/.agents/skills/` |
| Gemini CLI | `gemini-cli` | `.agents/skills/` | `~/.gemini/skills/` |
| Windsurf | `windsurf` | `.windsurf/skills/` | `~/.codeium/windsurf/skills/` |
| OpenCode | `opencode` | `.agents/skills/` | `~/.config/opencode/skills/` |
| Kiro CLI | `kiro-cli` | `.kiro/skills/` | `~/.kiro/skills/` |
| Cline · Zed · Warp | `cline` · `zed` · `warp` | `.agents/skills/` | `~/.agents/skills/` |

<sub>Folders as listed by the `skills` CLI ([docs/agents.md](https://github.com/vercel-labs/skills/blob/main/docs/agents.md)). Tools change these over time — check your tool's docs if a skill doesn't show up.</sub>

<details>
<summary><b>🟠 Claude app (claude.ai, desktop, mobile)</b></summary>

1. Turn on **Settings → Capabilities → Create and edit files** (code execution is required).
2. Zip **one skill folder** (the folder, not the files inside):
   ```bash
   cd skills
   zip -r techboi-web-rules.zip techboi-web-rules
   ```
3. Open **Customize → Skills** → **+** → create a skill → **Upload**.
4. Pick the ZIP, then toggle the skill **on**.
5. Repeat for each skill.

If the upload fails: the folder name must match the `name:` line in `SKILL.md`.
</details>

<details>
<summary><b>🟠 Claude Code</b></summary>

```bash
# global
mkdir -p ~/.claude/skills && cp -r skills/* ~/.claude/skills/

# or only this project
mkdir -p .claude/skills && cp -r skills/* .claude/skills/
```
Start a new Claude Code session to load them.
</details>

<details>
<summary><b>⚫ Cursor</b></summary>

```bash
# global
mkdir -p ~/.cursor/skills && cp -r skills/* ~/.cursor/skills/

# or only this project
mkdir -p .agents/skills && cp -r skills/* .agents/skills/
```
</details>

<details>
<summary><b>🟣 GitHub Copilot (VS Code)</b></summary>

```bash
# global
mkdir -p ~/.copilot/skills && cp -r skills/* ~/.copilot/skills/

# or only this project
mkdir -p .agents/skills && cp -r skills/* .agents/skills/
```
</details>

<details>
<summary><b>⚪ Codex · Cline · Zed · Warp</b></summary>

```bash
# global
mkdir -p ~/.agents/skills && cp -r skills/* ~/.agents/skills/

# or only this project
mkdir -p .agents/skills && cp -r skills/* .agents/skills/
```
</details>

<details>
<summary><b>🔵 Gemini CLI</b></summary>

```bash
# global
mkdir -p ~/.gemini/skills && cp -r skills/* ~/.gemini/skills/

# or only this project
mkdir -p .agents/skills && cp -r skills/* .agents/skills/
```
</details>

<details>
<summary><b>🟢 Windsurf</b></summary>

```bash
# global
mkdir -p ~/.codeium/windsurf/skills && cp -r skills/* ~/.codeium/windsurf/skills/

# or only this project
mkdir -p .windsurf/skills && cp -r skills/* .windsurf/skills/
```
</details>

<details>
<summary><b>⚪ OpenCode · Kiro CLI</b></summary>

```bash
# OpenCode, global
mkdir -p ~/.config/opencode/skills && cp -r skills/* ~/.config/opencode/skills/

# Kiro CLI, global
mkdir -p ~/.kiro/skills && cp -r skills/* ~/.kiro/skills/
```
</details>

<details>
<summary><b>📄 Any other tool</b></summary>

Paste the contents of a `SKILL.md` into the chat, or add it to your tool's rules or project instructions.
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

Run the checker yourself:

```bash
sh skills/techboi-web-validation/scripts/check.sh path/to/project
```

---

## 👤 Author

**Alejandro Alvarez** — Brand & UI Designer · [techboi.design](https://techboi.design) · [GitHub](https://github.com/Techboidesign) · [LinkedIn](https://www.linkedin.com/in/techboidesign/)
