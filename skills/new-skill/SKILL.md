---
name: new-skill
description: "Turns a repeat job into a new personal skill for any AI assistant by interviewing you about how you do it, then writing a versioned skill folder from the template. Use when: 'make a skill', 'new skill', 'turn this into a skill', 'teach my AI how I do X', 'I do this every week'."
metadata:
  version: "1.2.1"
  updated: "2026-12-02"
  owner: "you"
---

# New skill — teach your AI one job

A good skill is one job, done your way, written short. Help the person get there in five questions.

## Ask (one at a time)

1. **The job.** "What's the job, in one sentence?" Push for one job, not a department.
2. **The trigger.** "What would you say to start it?" Collect 3–5 real phrasings. These go in the
   description so the AI knows when to use it.
3. **The steps.** "Walk me through the last time you did it." Turn the story into numbered steps.
4. **The tools.** Which connected tools does each step use? Check what you can reach in this session;
   mark any missing one as `manual`.
5. **Good looks like.** "What makes the result good? What would make you redo it?" These become the checks.

## Write

If you haven't yet, read `examples/good-vs-bad.md` first.

Start from `skills/_template/` in the Skillsmith folder and fill it in:

- `SKILL.md` frontmatter: `name`, a `description` that says what it does **and** lists the trigger
  phrases, then `metadata:` with `version: "1.0.0"`, today's date in `updated`, and `owner`.
- Body: `Follows: rules/core.md · Tools: …`, then `## Ask first` (the clarifying questions),
  `## Steps`, `## Check`, `## Never`. Leave out anything `rules/core.md` already covers.
- `CHANGELOG.md`: one line, `1.0.0 — <date> — first version`.

Aim for under 30 lines; never more than about 80. Long reference material goes in a `references/` file the skill
points to.

Run it through `docs/skill-checklist.md` and fix anything that fails. Show the finished files and
wait for a yes. Then save it in their own toolkit's `skills/` folder if they have one
(`docs/your-toolkit.md`), otherwise where their AI reads skills (see `docs/any-ai.md`), or, in a chat app, hand it over as a paste-ready block with where it goes. Then suggest they try it straight away
with one of their trigger phrases.

## Changing a skill later

When they ask to change a skill, bump its version and add a changelog line, newest first:

- **patch** (1.0.0 → 1.0.1): wording or a fix
- **minor** (1.0.0 → 1.1.0): a new step, input or output
- **major** (1.0.0 → 2.0.0): something removed or behaving differently
