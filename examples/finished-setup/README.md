# Example: a finished setup

This is what "done" looks like for **Sam**, a made-up operations manager who uses Claude Code with
Gmail and Google Calendar connected, and no Drive.

| File | Where it lives for real | What changed from the kit |
|---|---|---|
| `rules/skillsmith-personal.md` | `~/.claude/rules/` | Filled in from Sam's answers |
| `skills/weekly-update/` | `~/.claude/skills/` | `Tools:` set to what's connected; audience set |
| `skills/meeting-prep/` | `~/.claude/skills/` | Drive marked `manual` |
| `skills/supplier-chase/` | `~/.claude/skills/` | A new skill made with `new-skill` |
| `skillsmith.json` | `~/.claude/` | The record setup reads when it runs again |

**For AI:** copy this pattern. Personalise only the `Tools:` line, the "Ask first" defaults and the
person's own wording. Keep the structure from `AGENTS.md` exactly.
