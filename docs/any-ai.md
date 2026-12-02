# Use Skillsmith with any AI

Skills and rules are plain text, so they work everywhere. What changes is where you put them. The
`setup` skill asks which AI you use and does this for you; this page is the map.

A skill is a folder with a `SKILL.md` (the open Agent Skills format). Claude, Codex, Cursor and
Copilot read that folder as it is. Chat apps get the same text as a paste-ready block.

## AI that can edit files

| Your AI | Rules (always on) go in… | Skill folders go in… | Setup's record |
|---|---|---|---|
| **Claude Code / Claude desktop** | `~/.claude/rules/skillsmith-core.md` and `skillsmith-personal.md` (loaded automatically) | `~/.claude/skills/<name>/` | `~/.claude/skillsmith.json` |
| **OpenAI Codex** | `~/.codex/AGENTS.md` (add to the end) | `~/.agents/skills/<name>/` | `~/.codex/skillsmith.json` |
| **Cursor** | `.cursor/rules/skillsmith.mdc` with `alwaysApply: true` | `~/.cursor/skills/<name>/` (or `.cursor/skills/` in one project) | `~/.cursor/skillsmith.json` |
| **GitHub Copilot (VS Code)** | `.github/copilot-instructions.md` in your repo (add to the end) | `~/.copilot/skills/<name>/` (or `.github/skills/` in one repo) | `~/.copilot/skillsmith.json` |

Setup shows each file before writing it, adds to files that already exist, and asks before
replacing anything.

## Chat apps

Setup can't reach your settings, so it gives you paste-ready blocks, each labelled with where it
goes. Keep the rules block under 1,500 characters (ChatGPT's limit on the free plan).

| Your AI | Rules go in… | Each skill goes in… |
|---|---|---|
| **Claude.ai** | Settings → Instructions (your personal preferences), or a Project's instructions | Customize → Skills: upload the skill folder as a zip |
| **ChatGPT** | Settings → Personalization → Custom instructions | A Project's instructions (one Project per job), or a custom GPT |
| **Gemini** | Settings → Saved info | A Gem per skill: paste the skill into the Gem's instructions |
| **Anything else** | Wherever it keeps "custom instructions" or a system prompt | Paste the skill in when you need it |

Setup's record (`skillsmith.json`) is shown to you instead: keep it somewhere and paste it back
when you run setup again.

## Moving tools?

Say "export my skills", or run `./scripts/export.sh` to get every skill and the rules in each
tool's format, in `dist/`.

Menus move over time. If a setting has moved, ask your AI: "where do I put custom instructions?"
