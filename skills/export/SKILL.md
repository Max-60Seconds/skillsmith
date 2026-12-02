---
name: export
description: "Converts your skills into the format another AI tool reads (ChatGPT, Gemini, Cursor, Copilot, Codex, Claude). Use when: 'export my skills', 'use my skills in ChatGPT', 'move my skills to Cursor', 'convert my skills'."
metadata:
  version: "1.0.1"
  updated: "2026-12-02"
  owner: "you"
---

# Export

Follows: `rules/core.md` · Tools: files, or `scripts/export.sh` if you can run commands

## Ask first
- Which AI are you moving to? All skills, or which ones?

## Steps
1. If you can run commands: `./scripts/export.sh <their skills folder>` and use `dist/<tool>/`.
   If not: convert by hand using the formats in `docs/any-ai.md`.
2. Hand over only the chosen skills, each labelled with exactly where it goes in that tool.
3. For chat apps, start with the rules block (`_rules.txt`), then one block per skill.

## Check
- [ ] Each exported skill keeps its steps, checks and never-list word for word.

## Never
- Paste skills into an account or tool for them. Hand over; they place it.
