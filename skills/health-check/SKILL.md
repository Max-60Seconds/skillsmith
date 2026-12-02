---
name: health-check
description: "Reviews all your installed skills and rules and reports what's broken, overlapping or out of date, with fixes to approve. Use when: 'check my skills', 'health check', 'are my skills ok', 'tidy my skills'."
metadata:
  version: "1.1.0"
  updated: "2026-12-02"
  owner: "you"
---

# Health check

Follows: core habits (`rules/core.md`) · Tools: your skills and rules folders (or `manual`: paste them in)

## Inputs
- **Where your skills and rules live**: from `skillsmith.json` or `docs/any-ai.md`, or ask.

## Steps
1. List every skill and rules file. Run each skill through `docs/skill-checklist.md`.
2. Look across them for: two skills doing the same job, rules that only matter to one skill,
   tools marked connected that you can't reach, skills not changed in 6 months.
3. If you can run commands, also run `./scripts/check.sh` in their toolkit.

## Output
```text
<skill> · OK | Fix | Merge | Retire · <the file and line or field> · <the fix>
Summary: <n> OK, <n> to fix. Say which fixes to apply.
```

## Check
- [ ] Every problem names the file and the exact line or field.
- [ ] Every skill appears once, with one status.
- [ ] Fixes are proposed, not applied.

## Never
- Edit, merge or delete a skill without a yes for that specific change.
