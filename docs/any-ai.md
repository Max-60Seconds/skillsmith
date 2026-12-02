# Use Skillsmith with any AI

Skills and rules are plain text, so they work everywhere. What changes is where you put them.
The `setup` skill asks which AI you use and does this for you; this page is the map.

| Your AI | Rules (always on) go… | Skills go… | Setup runs by… |
|---|---|---|---|
| **Claude Code / Claude desktop** | `~/.claude/CLAUDE.md` (setup adds one line) | `~/.claude/skills/<name>/` | Opening the folder and saying "set me up" |
| **Claude.ai (web)** | Settings → Profile → personal preferences, or a Project's instructions | Settings → Capabilities → Skills (upload the skill folder as a zip) | Uploading the zip to a chat |
| **ChatGPT** | Settings → Personalization → Custom instructions | A Project or custom GPT: paste the skill into its instructions, or upload `SKILL.md` as a file | Uploading the zip to a chat |
| **Gemini** | Settings → Saved info | A Gem per skill: paste the skill into the Gem's instructions | Uploading the zip to a chat |
| **OpenAI Codex** | `~/.codex/AGENTS.md` | `~/.codex/skills/<name>/` | Opening the folder and saying "set me up" |
| **Cursor** | `.cursor/rules/skillsmith.mdc` in your project | `.cursor/rules/<name>.mdc` (one per skill) | Opening the folder in Cursor's chat |
| **GitHub Copilot** | `.github/copilot-instructions.md` in your repo | `.github/instructions/<name>.instructions.md` | Opening the folder in Copilot Chat |
| **Anything else** | Wherever it keeps "custom instructions" or a system prompt | Paste the skill in when you need it | Uploading the zip or pasting `skills/setup/SKILL.md` |

## Moving tools?

Run `./scripts/export.sh` (or say "export my skills") to convert every skill into the right
format for each tool, in `dist/`.

## Two kinds of AI

- **AI that can edit files** (Claude Code, Codex, Cursor, Copilot): setup writes the files for you,
  after showing you each one.
- **Chat apps** (claude.ai, ChatGPT, Gemini): setup can't reach your settings, so it gives you
  ready-to-paste blocks and tells you exactly where each one goes.

## Why one format works everywhere

A skill is a folder with a `SKILL.md`: a short header (name, description, version) and plain-English
steps. Tools that support the open Agent Skills format read it directly. Every other AI understands it
as instructions, because that's all it is.

Menus move over time. If a setting has moved, ask your AI: "where do I put custom instructions?"
