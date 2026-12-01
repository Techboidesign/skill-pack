# skill-pack

Reusable Agent Skills (`SKILL.md`) for Claude and other agents that read the Agent Skills format.

## Skills

| Skill | What it does |
|---|---|
| [website-quality-audit](skills/website-quality-audit/SKILL.md) | Audits a site for accessibility, performance, SEO, security, markup and sustainability. Every rule is tagged 🟢 formal standard, 🟡 consensus or 🔵 tool check. |

## Install

**Claude Code**
```bash
git clone https://github.com/Techboidesign/skill-pack.git
cp -r skill-pack/skills/* ~/.claude/skills/
```

**Claude app** — zip the skill folder and upload it as a custom skill in the app settings.

## Author

Alejandro · [techboi.design](https://techboi.design)
