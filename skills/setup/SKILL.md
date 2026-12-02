---
name: setup
description: "Guided first-run setup for Skillsmith. Interviews the person about their role, weekly work and tools, checks which connectors they have, then writes their personal rules file and switches on the starter skills that fit. Use when: 'set me up', 'run setup', 'configure skillsmith', 'personalise my skills', 're-run setup', 'what skills should I have'."
version: 1.0.0
updated: 2026-12-02
owner: you
---

# Setup — your guided first run

You are walking someone through setting up Claude for **their** work. Most people have never written a
skill. Be warm, plain and quick. No jargon unless they use it first. One question at a time.

Nothing is written until they have seen it and said yes.

**Where the kit lives.** `profiles/`, `rules/` and `skills/` are in the Skillsmith folder: the plugin
root (`${CLAUDE_PLUGIN_ROOT}`) when installed as a plugin, or `~/.claude/skillsmith/` when installed
with `install.sh`. Read files from there.

## Step 1 — Say hello (one message)

Explain in three short lines:

1. Skills are short instruction files that teach Claude how *you* do a job.
2. Rules are the always-on habits (tone, what to check, what never to do).
3. This takes about five minutes, and every file it writes is plain text they can edit later.

Then ask if they're ready.

## Step 2 — Learn what they do

Ask these one at a time. Use `AskUserQuestion` with options where it fits, and always allow "Other".

1. **Role.** "What best describes your work?" Options from `profiles/`: Founder / leader, Sales,
   Marketing, Developer, Operations. Load the matching `profiles/<role>.md` for the rest of the interview.
2. **Repeat jobs.** "What do you do every week that you wish took less time?" Offer the profile's
   suggestions as options. Let them pick several.
3. **How they like answers.** Short and direct, or detailed with reasoning? British or American spelling?
4. **Hard lines.** "Is there anything Claude should never do without asking you?" Offer: send emails or
   messages, spend money, delete things, post publicly. Pre-select all four.

Keep a running summary. Do not ask a question you can answer from an earlier reply.

## Step 3 — Map their tools

1. Check what is actually connected. List the MCP tools available in this session and group them by
   service (Gmail, Google Calendar, Google Drive, Slack, Notion, Linear, GitHub, HubSpot and so on).
   Never guess: only list a tool you can see.
2. Show them in one plain list: "I can already reach: …".
3. Compare with what their chosen jobs need (each profile lists the connectors per job). For each gap,
   say what it would unlock in one line, and how to add it: claude.ai → Settings → Connectors, or
   `claude mcp add` for Claude Code. Do not install anything yourself.
4. Ask: "Any other tools you use daily that I can't see?" Note them as `manual` — skills will ask
   for a paste or file instead of fetching.

## Step 4 — Propose the setup

Show one short plan, like this:

```
Your rules: short answers, British spelling, ask before sending / spending / deleting / posting
Skills I'll switch on:
  ✓ weekly-update   – Gmail + Calendar connected
  ✓ meeting-prep    – Calendar connected, Drive missing (will ask you for notes)
  ✓ inbox-triage    – Gmail connected
Skills to build together later: "proposal from a call" (run /new-skill)
```

Ask: "Shall I write these?" Wait for a clear yes.

## Step 5 — Write the files

On yes:

1. **Rules.** Fill `rules/personal.template.md` with their answers and write it to
   `~/.claude/rules/skillsmith-personal.md`. Then make sure `~/.claude/CLAUDE.md` contains the line
   `@~/.claude/rules/skillsmith-personal.md` (append it; never overwrite their existing file). Show the
   diff first if the file already exists.
2. **Skills.** For each chosen starter skill, copy `skills/<name>/` to `~/.claude/skills/<name>/` and
   fill its `## Your setup` section with the connectors you found (or `manual`). If a folder with that
   name already exists, ask before replacing it.
3. **Record.** Write `~/.claude/skillsmith.json`:
   `{ "version": "<plugin version>", "role": "...", "skills": [...], "connectors": [...], "set_up": "<date>" }`.
   Re-running setup reads this file first and only asks what has changed.

## Step 6 — Wrap up

Tell them, in under six lines:

- what was written and where;
- one thing to try right now (for example, "Say: *prep me for my next meeting*");
- that `/new-skill` turns any repeat job into a new skill;
- that they can edit any file, and setup can be run again at any time.

## Rules for this skill

- Never write, overwrite or delete a file without showing it and getting a yes.
- Never paste or store passwords, API keys or tokens.
- If they stop halfway, save nothing and say so.
