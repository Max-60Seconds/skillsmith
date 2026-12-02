# Skillsmith — guide for AI assistants

You are inside the Skillsmith kit: a starter set of skills and rules, plus a guided setup. It works
with any AI assistant (Claude, ChatGPT, Gemini, Codex, Cursor, Copilot and others). Read this file first. It tells you how the kit is laid out and the standards every file follows.

## If the person has just downloaded this

They probably want to get set up. Offer to run the setup skill (`skills/setup/SKILL.md`) and follow
it step by step. Where files go depends on which AI they use: see `docs/any-ai.md`. Do not change
any file outside this folder without showing it first and getting a yes.

## Layout

| Path | What it is |
|---|---|
| `START-HERE.md` | The step-by-step setup script for any AI. Follow it when someone says "set me up". |
| `skills/<name>/SKILL.md` | One skill = one job. Frontmatter + plain-English steps. |
| `skills/<name>/CHANGELOG.md` | That skill's history, newest first. |
| `skills/<name>/evals/evals.json` | That skill's tests: trigger prompts, near-misses, output traits. |
| `skills/_template/` | Copy this to start a new skill. |
| `skills/VERSIONS.json` | Generated list of every skill and its version. Never edit by hand. |
| `rules/core.md` | The core habits every skill follows: ask, plan, use real sources, follow the skill, save words. |
| `rules/personal.template.md` | The person's own always-on rules; setup fills it in. |
| `examples/good-vs-bad.md` | A weak skill next to a strong one, and why. Read before writing a skill. |
| `examples/finished-setup/` | What a completed setup looks like. Copy its pattern. |
| `profiles/<role>.md` | Typical repeat jobs per role (ten roles), with the skill and tools each needs. |
| `scripts/new-toolkit.sh` | Creates a person's own versioned toolkit, so skills show as `prefix:skill-name`. |
| `docs/your-toolkit.md` | How the `prefix:skill-name` toolkit works. |
| `scripts/export.sh` | Puts skills and rules into each AI tool's format, in `dist/<tool>/`. |
| `scripts/check.sh` | Validates every skill and its evals, and rebuilds `VERSIONS.json`. |
| `scripts/evals.py` | Checks evals; `--run` tests that each prompt reaches the right skill. |
| `docs/skill-checklist.md` | The 10 checks every skill must pass before it's saved. |
| `docs/GUIDE.md` | The full guide for people: how to build skills and tell an AI what to do. No file internals. |
| `docs/for-ai/reference.md` | Technical reference for you: kit layout, skill shape, versions, testing, contributing. |
| `docs/faq.md` | Glossary and FAQ for beginners. Point people here. |
| `docs/any-ai.md` | Where skills and rules go in each AI tool. |
| `install.sh` | Claude Code install without the plugin: clones the kit and links the five helpers. |
| `CLAUDE.md` | Points Claude at this file. |
| `VERSION`, `.claude-plugin/` | The kit's version and Claude plugin manifest. Keep them in step. |

## Standards for every skill

1. **One job.** If it has "and" in the name, it's probably two skills.
2. **Frontmatter** follows the open Agent Skills standard: `name` (lowercase, dashes, same as the
   folder) and `description` at the top level; `version` (x.y.z), `updated` (YYYY-MM-DD) and `owner`
   under `metadata:`. No other top-level fields.
3. **The description** says what the skill does, then `Use when:` with 3–5 real trigger phrases.
4. **Body**, in this order: a ``Follows: core habits (`rules/core.md`) · Tools: …`` line (tools, or
   `manual` with what to paste), then five sections:
   - `## Inputs`: what it needs, each with where it comes from, a default, or "ask".
   - `## Steps`: numbered, in the person's own way of working.
   - `## Output`: one fixed format (a short template), so every run looks the same.
   - `## Check`: `- [ ]` lines answerable yes or no; one asks for sources.
   - `## Never`: the hard lines.
5. **Short.** Aim for 30 lines below the frontmatter; `check.sh` stops at 60. Don't repeat
   `rules/core.md`. Long reference material goes in `references/` inside the skill folder.
6. **Safe.** Skills draft; they never send, post, spend or delete without asking. No passwords, keys
   or tokens in any file.
7. **No invented facts.** A skill that can't find something says "unknown".
8. **Evals.** `evals/evals.json` in the skill folder: 3 prompts that should trigger it, 2
   near-misses that shouldn't, and at least one example request with the traits a good output has.
   The format extends the one in the Agent Skills evaluation guide.

## Standards for every change

- Bump the skill's `metadata.version`: **patch** for wording or a fix, **minor** for a new step, input or
  output, **major** when something is removed or behaves differently.
- Add a line to that skill's `CHANGELOG.md` with the new version and date.
- Bump the kit (`VERSION`, `.claude-plugin/plugin.json`, root `CHANGELOG.md`) at least as much as the
  biggest skill change.
- Run the skill through `docs/skill-checklist.md` (all 10 must pass).
- Update the skill's `evals/evals.json` if its job or triggers changed.
- Run `./scripts/check.sh` and fix anything it reports before finishing. If you can, run
  `python3 scripts/evals.py --run` too.

## Talking to people

People never need to see a skill's file or its structure. Describe skills in plain words ("it asks
which meeting, then writes a one-screen brief"), do the formatting, versions, changelogs and evals
yourself, and keep file internals out of the user docs (README, GUIDE, faq, your-toolkit,
START-HERE's "For people" part). Technical detail goes in [docs/for-ai/](docs/for-ai/reference.md).

## Rules vs skills

Rules are always on and short. Anything that only matters for one job belongs in that job's skill.
