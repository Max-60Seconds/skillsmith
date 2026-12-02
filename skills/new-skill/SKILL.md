---
name: new-skill
description: "Turns a job you repeat into a new skill for any AI assistant: interviews you about how you do it, then writes a versioned skill from the template. Use when: 'make me a skill', 'new skill', 'turn this into a skill', 'teach my AI how I do this', 'I do this every week'."
metadata:
  version: "1.3.1"
  updated: "2026-12-02"
  owner: "you"
---

# New skill

Follows: core habits (`rules/core.md`) · Tools: files (or `manual`: hand over paste-ready blocks)

## Inputs
Ask one at a time; skip anything already said.
1. **The job**, in one sentence. Push for one job, not a department.
2. **The triggers**: 3–5 things they'd say to start it.
3. **The steps**: "Walk me through the last time you did it."
4. **The tools** each step uses. Mark any you can't reach as `manual`.
5. **Good looks like**: what makes the result good, and what would make them redo it.

## Steps
1. Read `examples/good-vs-bad.md`, then copy `skills/_template/` (including `evals/`).
2. Fill it in: triggers go after `Use when:`; answer 5 becomes the Output and Check; hard
   lines go in Never. Leave out anything the core habits already cover.
3. Run it through `docs/skill-checklist.md` and fix what fails.
4. Describe the skill in plain words (when it starts, what it asks, what you get) and wait for a
   yes; show the file only if they ask. Save it in their toolkit's `skills/` folder if they have
   one, otherwise where their AI reads skills (`docs/any-ai.md`). In a chat app, hand over one
   paste-ready block headed with where it goes.
5. Add the skill to their `skillsmith.json`, if they have one.

## Output
```text
skills/<name>/SKILL.md       version 1.0.0 · today's date · owner: their first name
skills/<name>/CHANGELOG.md   "## 1.0.0 — <date>" then "- First version."
skills/<name>/evals/evals.json   their triggers, 2 near-misses, and answer 5 as traits
Try it now: say "<one of their trigger phrases>"
```

## Check
- [ ] All ten points in `docs/skill-checklist.md` pass.
- [ ] Every step comes from what they told you, not a generic version.
- [ ] Under 30 lines below the frontmatter.

## Never
- Save, overwrite or install anything without describing it and getting a yes.
- Put passwords, keys or personal details in a skill.
