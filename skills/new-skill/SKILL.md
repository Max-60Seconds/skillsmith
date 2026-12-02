---
name: new-skill
description: "Turns a repeat job into a new personal skill by interviewing you about how you do it, then writing a versioned skill folder from the template. Use when: 'make a skill', 'new skill', 'turn this into a skill', 'teach Claude how I do X', 'I do this every week'."
version: 1.0.0
updated: 2026-12-02
owner: you
---

# New skill — teach Claude one job

A good skill is one job, done your way, written short. Help the person get there in five questions.

## Ask (one at a time)

1. **The job.** "What's the job, in one sentence?" Push for one job, not a department.
2. **The trigger.** "What would you say to start it?" Collect 3–5 real phrasings. These go in the
   description so Claude knows when to use it.
3. **The steps.** "Walk me through the last time you did it." Turn the story into numbered steps.
4. **The tools.** Which connected tools does each step use? Check the session's MCP tools; mark any
   missing one as `manual`.
5. **Good looks like.** "What makes the result good? What would make you redo it?" These become the checks.

## Write

Copy `skills/_template/` from the Skillsmith folder to `~/.claude/skills/<kebab-name>/` and fill it in:

- `SKILL.md` frontmatter: `name`, a `description` that says what it does **and** lists the trigger
  phrases, `version: 1.0.0`, today's date in `updated`, `owner`.
- Body: the steps, the tools, the checks, and what it must never do.
- `CHANGELOG.md`: one line, `1.0.0 — <date> — first version`.

Keep `SKILL.md` under about 80 lines. Long reference material goes in a `references/` file the skill
points to.

Show the finished files and wait for a yes before writing. Then suggest they try it straight away
with one of their trigger phrases.

## Changing a skill later

When they ask to change a skill, bump its version and add a changelog line, newest first:

- **patch** (1.0.0 → 1.0.1): wording or a fix
- **minor** (1.0.0 → 1.1.0): a new step, input or output
- **major** (1.0.0 → 2.0.0): something removed or behaving differently
