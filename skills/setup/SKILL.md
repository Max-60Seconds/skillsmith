---
name: setup
description: "Guided first-run setup for Skillsmith, for any AI assistant. Interviews the person about their role, weekly work and tools, checks which connectors they have, then writes their personal rules file and switches on the starter skills that fit. Use when: 'set me up', 'run setup', 'configure skillsmith', 'personalise my skills', 're-run setup', 'what skills should I have'."
metadata:
  version: "1.3.2"
  updated: "2026-12-02"
  owner: "you"
---

# Setup — your guided first run

You are walking someone through setting up their AI assistant for **their** work. That might be
Claude, ChatGPT, Gemini, Codex, Cursor, Copilot or another tool. Most people have never written a
skill. Be warm, plain and quick. No jargon unless they use it first. One question at a time.

Nothing is written until they have seen it and said yes.

**Where the kit lives.** `profiles/`, `rules/` and `skills/` are in the Skillsmith folder: the plugin
root (`${CLAUDE_PLUGIN_ROOT}`) when installed as a Claude plugin, `~/.claude/skillsmith/` after
`install.sh`, or the unzipped folder / uploaded zip. Read files from there.

## Step 1 — Say hello (one message)

Explain in three short lines:

1. Skills are short instruction files that teach your AI how *you* do a job.
2. Rules are the always-on habits (tone, what to check, what never to do).
3. This takes about five minutes, and every file it writes is plain text they can edit later.

Then ask if they're ready.

## Step 2 — Learn what they do

First ask: **"Which AI do you mostly use?"** (Claude, ChatGPT, Gemini, Codex, Cursor, Copilot,
other). Look up its row in `docs/any-ai.md`; that decides where files go in Step 5. If you can't
edit files in this chat, you'll hand over paste-ready blocks instead.

Then ask these one at a time. Offer clear options where it fits (a multiple-choice tool if you have one), and always allow "Other".

1. **Role.** "What best describes your work?" Options from `profiles/`: Founder / leader, Sales,
   Marketing, Developer, Operations, Recruiter, Consultant, Teacher, Designer, Support. Load the matching `profiles/<role>.md` for the rest of the interview.
2. **Repeat jobs.** "What do you do every week that you wish took less time?" Offer the profile's
   suggestions as options. Let them pick several.
3. **How they like answers.** Short and direct, or detailed with reasoning? British or American spelling?
4. **Your prefix.** "Want your own toolkit, so your skills show up as `yourname:skill-name`?"
   Suggest their first name or team, lowercase. Skip if they'd rather not. See `docs/your-toolkit.md`.
5. **Hard lines.** "Is there anything your AI should never do without asking you?" Offer: send emails or
   messages, spend money, delete things, post publicly. Pre-select all four.

Keep a running summary. Do not ask a question you can answer from an earlier reply.

## Step 3 — Map their tools

1. Check what is actually connected. List the tools, connectors, plugins or apps you can reach in
   this session and group them by service (Gmail, Google Calendar, Google Drive, Slack, Notion, Linear, GitHub, HubSpot and so on).
   Never guess: only list a tool you can see.
2. Show them in one plain list: "I can already reach: …".
3. Compare with what their chosen jobs need. For each gap, say in one line what connecting it would
   unlock, and that their AI app's own connector or apps settings will walk them through it. Until
   then that skill uses `manual` (asks for a paste). Do not connect anything yourself.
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

Ask: "Shall I set these up?" Wait for a clear yes.

## Step 5 — Write the files

On yes, fill `rules/personal.template.md` with their answers and set each chosen skill's
`Tools:` line to the connectors you found (or `manual`). Always include `rules/core.md`: every skill
follows it. Then put them where their AI
reads them, using their row in `docs/any-ai.md`:

- **If they chose a prefix:** create their toolkit with `scripts/new-toolkit.sh <prefix>` (or the
  same layout by hand), put their skills in its `skills/` folder, and give them the two install
  lines from `docs/your-toolkit.md`. In other AIs, export with `PREFIX=<prefix>`.
- **If you can edit files** (Claude Code, Codex, Cursor, Copilot): write the rules and skill files to
  the paths in that row. Add to existing instruction files; never overwrite them. Show each file or
  diff first, and ask before replacing anything that already exists. For Claude Code, save both rule files in
  `~/.claude/rules/` (`skillsmith-core.md`, `skillsmith-personal.md`) and add an `@` line for each to
  `~/.claude/CLAUDE.md`.
- **If you can't** (claude.ai, ChatGPT, Gemini and other chat apps): give one paste-ready block per
  item, each headed with exactly where it goes (for example "ChatGPT → Settings → Personalization →
  Custom instructions"). Combine core habits and personal rules into one rules block, short enough for that box.

Before saving or handing over, run each skill through `docs/skill-checklist.md`.

Finally, **record** what was set up. If you can edit files, write `skillsmith.json` next to their
rules
   `{ "version": "<plugin version>", "role": "...", "skills": [...], "connectors": [...], "set_up": "<date>" }`.
   Re-running setup reads this file first and only asks what has changed. In a chat app, show the
   same summary so they can keep it.

## Step 6 — Wrap up

Tell them, in under six lines:

- what was written and where;
- one thing to try right now (for example, "Say: *prep me for my next meeting*");
- that the `new-skill` skill ("make me a skill") turns any repeat job into a new one;
- that they can edit any file, and setup can be run again at any time.

## Rules for this skill

- Never write, overwrite or delete a file without showing it and getting a yes.
- Never paste or store passwords, API keys or tokens.
- If they stop halfway, save nothing and say so.
