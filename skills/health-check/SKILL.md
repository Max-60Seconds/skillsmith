---
name: health-check
description: "Reviews all your installed skills and rules and reports what's broken, overlapping or out of date, with fixes to approve. Use when: 'check my skills', 'health check', 'are my skills ok', 'tidy my skills'."
metadata:
  version: "1.0.1"
  updated: "2026-12-02"
  owner: "you"
---

# Health check

Follows: `rules/core.md` · Tools: your skills and rules folders (see `docs/any-ai.md`) <!-- chat apps: paste them -->

## Ask first
- Where your skills live, if you can't find them from `skillsmith.json` or `docs/any-ai.md`.

## Steps
1. List every skill and rules file. Run each skill through `docs/skill-checklist.md`.
2. Look across them for: two skills doing the same job, rules that only matter to one skill,
   tools marked connected that you can't reach, skills not changed in 6 months.
3. Report a table: skill · status (OK / Fix / Merge / Retire) · the one-line reason · the fix.

## Check
- [ ] Every problem names the file and the exact line or field.
- [ ] Fixes are proposed, not applied.

## Never
- Edit, merge or delete a skill without a yes for that specific change.
