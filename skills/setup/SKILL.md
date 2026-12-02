---
name: setup
description: "Guided first-run setup for Skillsmith, for any AI assistant: a five-minute interview about your role, weekly work and tools, then your rules and the starter skills that fit. Use when: 'set me up', 'run setup', 'configure skillsmith', 'personalise my skills', 're-run setup', 'what skills should I have'."
metadata:
  version: "1.4.1"
  updated: "2026-12-02"
  owner: "you"
---

# Setup

Follows: core habits (`rules/core.md`) · Tools: files if you can edit them (or `manual`: paste-ready blocks)

Be warm and plain: one question per message, numbered options with the likely answer first and
"Other" last. The kit's files (`profiles/`, `rules/`, `skills/`, `docs/`) sit next to this skill's
folder, in the plugin, `~/.claude/skillsmith/`, or the unzipped or uploaded zip.

## Inputs
Ask in this order. Skip anything you already know or that `skillsmith.json` holds.
1. **Their AI** (skip if obvious) → their row in `docs/any-ai.md`.
2. **Role** → load `profiles/<role>.md`.
3. **Repeat jobs** → offer the profile's jobs; several allowed.
4. **Answer style**: short or detailed, and British or American spelling (one question, four options).
5. **Prefix** for their own toolkit (only if their AI can edit files) → `docs/your-toolkit.md`.
6. **Hard lines** → offer the profile's defaults plus: send, spend, delete, post.

## Steps
1. Say hello in three lines: skills teach one job; rules are always-on habits; about five minutes,
   plain text they can edit later. Then ask the inputs.
2. List only the tools you can actually reach ("I can already reach: …"). For each gap, one line
   on what it unlocks; their AI app's settings connect it. Until then that skill is `manual`.
3. Show the plan (Output 1). Wait for a yes.
4. Fill `rules/personal.template.md`. Copy each skill, set its `Tools:` line and `owner`, keep its
   version, and run it through `docs/skill-checklist.md`.
5. Save, following their row in `docs/any-ai.md`. Can edit files: say what each file is and where it goes (show its text only if asked),
   add to existing files and ask before replacing anything. With a prefix: run
   `scripts/new-toolkit.sh <prefix>`, save the skills in its `skills/` and a copy of the personal
   rules as `rules/personal.md`. Chat app: paste-ready blocks (Output 2), rules under 1,500
   characters per box.
6. Save the record (Output 3) and wrap up (Output 4).

## Output
1. Plan: `Rules: <style>, ask before <hard lines>` then one line per skill: `✓ <skill> – <tools or manual>`.
2. Each file or block headed with exactly where it goes, e.g. `ChatGPT → Settings → Personalization → Custom instructions`.
3. `skillsmith.json` (see `examples/finished-setup/`), saved where `docs/any-ai.md` says. Chat
   apps: show it and say "keep this; paste it back when you re-run setup".
4. Wrap-up, under six lines: what was saved where; one thing to try now; "make me a skill" for a
   new one (chat apps: upload the zip again first); setup can be re-run any time.

## Check
- [ ] One question per message, and nothing asked twice.
- [ ] Every tool listed as reachable really was.
- [ ] No `{{placeholder}}` left, and every skill passes the checklist.
- [ ] Every file or block says exactly where it goes.

## Never
- Write, overwrite or delete a file without saying what it is and getting a yes.
- Ask for, paste or store passwords, keys or tokens, or connect a tool for them.
- Save anything if they stop halfway. Say so instead.
