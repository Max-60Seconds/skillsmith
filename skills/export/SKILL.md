---
name: export
description: "Converts your skills and rules into the format another AI tool reads (ChatGPT, Gemini, Cursor, Copilot, Codex, Claude). Use when: 'export my skills', 'use my skills in ChatGPT', 'move my skills to Cursor', 'convert my skills'."
metadata:
  version: "1.1.0"
  updated: "2026-12-02"
  owner: "you"
---

# Export

Follows: core habits (`rules/core.md`) · Tools: files, and `scripts/export.sh` if you can run commands (or `manual`: convert by hand)

## Inputs
- **Which AI** they're moving to, and **which skills** (default: all of their own).
- **Where their skills live**: from `skillsmith.json` or `docs/any-ai.md`, or ask.

## Steps
1. If you can run commands: `TOOL=<tool> ./scripts/export.sh <their skills folder>` and use
   `dist/<tool>/`. If not: convert by hand using that tool's row in `docs/any-ai.md`.
2. Start with the rules, then one item per chosen skill.
3. Label each item with exactly where it goes in that tool.

## Output
```text
1. Rules → <exact place, e.g. ChatGPT → Settings → Personalization → Custom instructions>
   <the block or file>
2. <skill name> → <exact place>
   <the block or file>
```

## Check
- [ ] Each exported skill keeps its inputs, steps, output, checks and never-list word for word.
- [ ] Every item says exactly where it goes.
- [ ] Chat-app rules blocks are under 1,500 characters.

## Never
- Paste skills into an account or tool for them. Hand over; they place it.
