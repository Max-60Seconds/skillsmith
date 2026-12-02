---
name: update-kit
description: "Checks for a newer Skillsmith release and brings its improvements into your skills without losing your own edits. Use when: 'update skillsmith', 'update my kit', 'is there a new version', 'get the latest skills'."
metadata:
  version: "1.1.0"
  updated: "2026-12-02"
  owner: "you"
---

# Update kit

Follows: core habits (`rules/core.md`) · Tools: web access to github.com (or `manual`: upload the new zip)

## Inputs
- **Their installed version and skills**: from `skillsmith.json`, or ask.
- **The latest release**: https://github.com/Max-60Seconds/skillsmith/releases/latest

## Steps
1. Read the new release's `CHANGELOG.md` and `skills/VERSIONS.json`.
2. For each of their skills with a newer kit version, merge: the kit's changes plus their own
   `Tools:` line, wording and extra steps.
3. Skip skills they wrote themselves. Note new kit skills they might want.

## Output
```text
Skillsmith <their version> → <latest version>
<skill>: <what changed in the kit, one line>
   <the merged SKILL.md, for a yes>
New skills you might want: <name> · <one line>
```

## Check
- [ ] Every personal edit is still there after the merge.
- [ ] Each updated skill has its version bumped and a changelog line.

## Never
- Overwrite a skill without showing the merged version and getting a yes for it.
