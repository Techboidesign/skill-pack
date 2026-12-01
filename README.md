<div align="center">

# 🧰 skill-pack

**Reusable Agent Skills by Alejandro Alvarez for building, checking and auditing websites.**

![Skills](https://img.shields.io/badge/skills-4-black)
![Format](https://img.shields.io/badge/format-Agent%20Skills-blue)
![Works with](https://img.shields.io/badge/works%20with-30%2B%20agents%20%26%20IDEs-555)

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

Then copy them into your tool's folder. **Project** = only the repo you're in. **Global** = every project on your computer.

### 🧩 One command for any tool

Pick your tool's folder from the tables below and set it as `DEST`:

**macOS / Linux**
```bash
DEST=~/.cursor/skills          # ← change to your tool's folder
mkdir -p "$DEST" && cp -r skills/* "$DEST"/
```

**Windows (PowerShell)**
```powershell
$DEST = "$env:USERPROFILE\.cursor\skills"   # ← change to your tool's folder
New-Item -ItemType Directory -Force $DEST | Out-Null
Copy-Item -Recurse -Force skills\* $DEST
```

**Only one skill?** Copy just its folder, e.g. `cp -r skills/techboi-motion "$DEST"/`.

### 🖥️ Editors & IDEs

| Tool | `-a` flag | Project folder | Global folder |
|---|---|---|---|
| Cursor | `cursor` | `.agents/skills/` | `~/.cursor/skills/` |
| VS Code · GitHub Copilot | `github-copilot` | `.agents/skills/` | `~/.copilot/skills/` |
| Windsurf | `windsurf` | `.windsurf/skills/` | `~/.codeium/windsurf/skills/` |
| JetBrains · Junie | `junie` | `.junie/skills/` | `~/.junie/skills/` |
| Zed | `zed` | `.agents/skills/` | `~/.agents/skills/` |
| Kiro | `kiro-cli` | `.kiro/skills/` | `~/.kiro/skills/` |
| Trae | `trae` | `.trae/skills/` | `~/.trae/skills/` |
| Antigravity | `antigravity` | `.agents/skills/` | `~/.gemini/config/skills/` |
| Qoder | `qoder` | `.qoder/skills/` | `~/.qoder/skills/` |
| Firebender (Android Studio) | `firebender` | `.agents/skills/` | `~/.firebender/skills/` |

### 🧩 Editor extensions

| Tool | `-a` flag | Project folder | Global folder |
|---|---|---|---|
| Cline | `cline` | `.agents/skills/` | `~/.agents/skills/` |
| Roo Code | `roo` | `.roo/skills/` | `~/.roo/skills/` |
| Kilo Code | `kilo` | `.agents/skills/` | `~/.kilo/skills/` |
| Continue | `continue` | `.continue/skills/` | `~/.continue/skills/` |
| Augment | `augment` | `.augment/skills/` | `~/.augment/skills/` |
| Zencoder | `zencoder` | `.zencoder/skills/` | `~/.zencoder/skills/` |

### ⌨️ Terminal agents (CLI)

| Tool | `-a` flag | Project folder | Global folder |
|---|---|---|---|
| Claude Code | `claude-code` | `.claude/skills/` | `~/.claude/skills/` |
| Codex | `codex` | `.agents/skills/` | `~/.agents/skills/` |
| Gemini CLI | `gemini-cli` | `.agents/skills/` | `~/.gemini/skills/` |
| OpenCode | `opencode` | `.agents/skills/` | `~/.config/opencode/skills/` |
| Amp | `amp` | `.agents/skills/` | `~/.config/agents/skills/` |
| Goose | `goose` | `.goose/skills/` | `~/.config/goose/skills/` |
| Droid (Factory) | `droid` | `.agents/skills/` | `~/.factory/skills/` |
| Qwen Code | `qwen-code` | `.qwen/skills/` | `~/.qwen/skills/` |
| Crush | `crush` | `.crush/skills/` | `~/.config/crush/skills/` |
| Warp | `warp` | `.agents/skills/` | `~/.agents/skills/` |
| Devin for Terminal | `devin` | `.devin/skills/` | `~/.config/devin/skills/` |
| OpenHands | `openhands` | `.openhands/skills/` | `~/.openhands/skills/` |
| Mistral Vibe | `mistral-vibe` | `.vibe/skills/` | `~/.vibe/skills/` |
| Rovo Dev (Atlassian) | `rovodev` | `.rovodev/skills/` | `~/.rovodev/skills/` |
| Tabnine CLI | `tabnine-cli` | `.tabnine/agent/skills/` | `~/.tabnine/agent/skills/` |
| Grok Build | `grok` | `.grok/skills/` | `~/.grok/skills/` |

### ☁️ Online

| Tool | `-a` flag | Project folder | Global folder |
|---|---|---|---|
| Replit | `replit` | `.agents/skills/` | `~/.config/agents/skills/` |

<sub>Folders as listed by the `skills` CLI ([docs/agents.md](https://github.com/vercel-labs/skills/blob/main/docs/agents.md)), which supports 70+ agents. Tools change these over time — if a skill doesn't show up, check your tool's docs. Not every tool has been tested with this pack.</sub>

<details>
<summary><b>🟠 Claude app (claude.ai, desktop, mobile)</b></summary>

1. Turn on **Settings → Capabilities → Create and edit files** (code execution is required).
2. Zip **one skill folder** (the folder, not the files inside):
   ```bash
   cd skills
   zip -r techboi-web-rules.zip techboi-web-rules
   ```
   Windows: right-click the folder → **Compress to ZIP file**.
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
mkdir -p ~/.cursor/skills && cp -r skills/* ~/.cursor/skills/      # global
mkdir -p .agents/skills && cp -r skills/* .agents/skills/          # this project
```
</details>

<details>
<summary><b>🟣 VS Code · GitHub Copilot</b></summary>

```bash
mkdir -p ~/.copilot/skills && cp -r skills/* ~/.copilot/skills/    # global
mkdir -p .agents/skills && cp -r skills/* .agents/skills/          # this project
```
</details>

<details>
<summary><b>🟢 Windsurf</b></summary>

```bash
mkdir -p ~/.codeium/windsurf/skills && cp -r skills/* ~/.codeium/windsurf/skills/   # global
mkdir -p .windsurf/skills && cp -r skills/* .windsurf/skills/                       # this project
```
</details>

<details>
<summary><b>🟤 JetBrains (IntelliJ, WebStorm, PhpStorm…) · Junie</b></summary>

```bash
mkdir -p ~/.junie/skills && cp -r skills/* ~/.junie/skills/        # global
mkdir -p .junie/skills && cp -r skills/* .junie/skills/            # this project
```
</details>

<details>
<summary><b>🔵 Gemini CLI · Antigravity</b></summary>

```bash
mkdir -p ~/.gemini/skills && cp -r skills/* ~/.gemini/skills/                  # Gemini CLI, global
mkdir -p ~/.gemini/config/skills && cp -r skills/* ~/.gemini/config/skills/    # Antigravity, global
mkdir -p .agents/skills && cp -r skills/* .agents/skills/                      # both, this project
```
</details>

<details>
<summary><b>⚪ Codex · Cline · Zed · Warp</b></summary>

```bash
mkdir -p ~/.agents/skills && cp -r skills/* ~/.agents/skills/      # global
mkdir -p .agents/skills && cp -r skills/* .agents/skills/          # this project
```
</details>

<details>
<summary><b>🔁 Update or remove</b></summary>

```bash
# update: pull the latest and copy again
cd skill-pack && git pull && cp -r skills/* "$DEST"/

# remove one skill
rm -rf "$DEST/techboi-motion"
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
