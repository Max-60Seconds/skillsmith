---
name: update-kit
description: "Checks for a newer Skillsmith release and brings its improvements into your skills without losing your own edits. Use when: 'update skillsmith', 'update my kit', 'is there a new version', 'get the latest skills'."
metadata:
  version: "1.0.1"
  updated: "2026-12-02"
  owner: "you"
---

# Update kit

Follows: `rules/core.md` · Tools: web access to github.com <!-- or "manual": upload the new zip -->

## Ask first
- Nothing, unless you can't find their installed version in `skillsmith.json`. Then ask.

## Steps
1. Compare their version with the latest at https://github.com/Max-60Seconds/skillsmith/releases.
   Read `CHANGELOG.md` and `skills/VERSIONS.json` from the new release.
2. For each of their skills with a newer kit version, show what changed in the kit's changelog,
   then the merged result: the kit's changes plus their own `Tools:`, wording and extra steps.
3. Skip any skill they wrote themselves. List new kit skills they might want, in one line each.

## Check
- [ ] Every personal edit is still there after the merge.
- [ ] Each updated skill has its version and changelog updated.

## Never
- Overwrite a skill without showing the merged version and getting a yes for it.
