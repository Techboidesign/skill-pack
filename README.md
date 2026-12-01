# skill-pack

Reusable Agent Skills (`SKILL.md`) by **Alejandro Alvarez** ([techboi.design](https://techboi.design)), for Claude and any agent that reads the [Agent Skills](https://agentskills.io/specification) format.

## Skills

| Skill | What it does |
|---|---|
| [techboi-website-quality-audit](skills/techboi-website-quality-audit/SKILL.md) | Audits a live site for accessibility, performance, SEO, security, markup and sustainability. Every rule is tagged 🟢 formal standard, 🟡 consensus or 🔵 tool check. |
| [techboi-web-rules](skills/techboi-web-rules/SKILL.md) | House rules for building sites in plain HTML/CSS: mobile first, BEM classes, cascade layers, tokens, grid, CSS-first interaction, accessibility. |
| [techboi-web-validation](skills/techboi-web-validation/SKILL.md) | Pre-hand-in checks: `check.sh` (HTML validation, fragile selectors, desktop-first queries, missing alt, inline JS), W3C validators, manual browser checks. |

Every skill file is named `SKILL.md` — the Agent Skills format requires it. The skill's name is its folder name.

## Install

**Claude Code**
```bash
git clone https://github.com/Techboidesign/skill-pack.git
cp -r skill-pack/skills/* ~/.claude/skills/
```

**Claude app** — zip one skill folder and upload it as a custom skill in the app settings.

## Author

Alejandro Alvarez · [techboi.design](https://techboi.design) · [GitHub](https://github.com/Techboidesign)
