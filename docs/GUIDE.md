# Skillsmith — the full guide

The README is the short version. This is everything you need as a person: how to install it, build
skills and get good results. (AI assistants: your detail is in [AGENTS.md](../AGENTS.md).)

## Contents

1. [What skills and rules are](#1-what-skills-and-rules-are)
2. [Install](#2-install)
3. [What setup does](#3-what-setup-does)
4. [What's in the kit](#4-whats-in-the-kit)
5. [Build a skill](#5-build-a-skill)
6. [Tell your AI what to do](#6-tell-your-ai-what-to-do)
7. [Change a skill](#7-change-a-skill)
8. [Rules vs skills](#8-rules-vs-skills)
9. [Using it with any AI](#9-using-it-with-any-ai)
10. [Safety](#10-safety)
11. [Contributing](#11-contributing)

## 1. What skills and rules are

AI assistants are capable, but they don't know **your** job: how you prep for a meeting, what a good
weekly update looks like, what they should never do without asking.

- **A skill** is a short text file describing one job, done your way. The AI uses it only when that
  job comes up.
- **A rule** is an always-on habit: tone, spelling, what to check, what never to do.

Both are plain text, and your AI writes and changes them for you. You never need to edit them by hand.

## 2. Install

**Download the zip (any AI).** Get
[skillsmith.zip](https://github.com/Max-60Seconds/skillsmith/releases/latest/download/skillsmith.zip)
and unzip it.

- AI that can open folders (Claude Code, Claude desktop, Codex, Cursor, Copilot): open the folder and
  say "set me up".
- Chat apps (claude.ai, ChatGPT, Gemini): upload the zip to a new chat and say "set me up".

**Claude Code plugin.**

```bash
/plugin marketplace add Max-60Seconds/skillsmith
```

```bash
/plugin install skillsmith@skillsmith
```

Then run `/skillsmith:setup`.

**Install script (Claude Code, by hand).** Clones the kit to `~/.claude/skillsmith` and links the
five helper skills. Read [install.sh](../install.sh) first; it's about 20 lines.

```bash
curl -fsSL https://raw.githubusercontent.com/Max-60Seconds/skillsmith/main/install.sh | bash
```

## 3. What setup does

Setup is a five-minute chat:

1. **Which AI you use.** This decides where files go (see [any-ai.md](any-ai.md)).
2. **Your role.** One of ten: founder, sales, marketing, developer, operations, recruiter,
   consultant, teacher, designer or support. Each has a [profile](../profiles) listing typical
   repeat jobs and the tools they need.
3. **Your repeat jobs.** The work you wish took less time.
4. **How you like answers.** Short or detailed, British or American spelling.
5. **Your prefix** (optional), for your own toolkit.
6. **Hard lines.** What it must never do without asking: your role's usual ones, plus send, spend,
   delete and post.
7. **Your tools.** It checks which connectors or apps it can actually reach (Gmail, Calendar, Slack,
   a CRM…), tells you what's missing and what each would unlock.
8. **A plan.** It shows the rules and skills it will set up and waits for your yes.
9. **Writes or hands over.** AI that can edit files writes them, showing each one first. Chat apps
   get paste-ready blocks, each labelled with where it goes.

Run it again any time; it only asks what has changed.

## 4. What's in the kit

**Your own toolkit:** your skills under your own name, like `/sam:weekly-update`. See
[your-toolkit.md](your-toolkit.md).

**Helpers:** "set me up", "make me a skill", "check my skills", "update my kit" and
"export my skills".

| Starter skill | What it does | Best with |
|---|---|---|
| **weekly-update** | Writes your end-of-week update from real meetings and email | Calendar, Gmail |
| **meeting-prep** | One-screen brief: who's coming, what's open, what to get out of it | Calendar, Gmail, Drive |
| **inbox-triage** | Sorts unread mail and drafts the quick replies | Gmail |
| **candidate-screen** | Yes, maybe or no on a CV, with reasons quoted from it | Gmail, Drive |
| **client-recap** | Decisions, actions and owners from a client call | Calendar, Gmail, Drive |
| **lesson-plan** | Aims, timings, activities and a check for understanding | Drive |
| **design-brief** | A one-page brief from a messy request | Slack, Notion, Drive |
| **support-reply** | A clear, kind, correct reply from your help docs | Gmail, Slack |

No connectors? Every skill still works; it asks you to paste things in.

## 5. Build a skill

Think of a job you do every week the same way. Then:

1. **Say "make me a skill".**
2. **Answer five questions:** what the job is, what you'd say to start it, how you did it last
   time, which tools it uses, and what makes the result good.
3. **Check the plan.** Your AI shows you the skill it wrote, in plain words. Ask for changes.
4. **Say yes.** It saves the skill where your AI reads it, and tells you a phrase to try it.

Your AI does the rest: the format, the version number, the tests. You never need to see the file.

## 6. Tell your AI what to do

The same habits make skills work, and make any request work better:

- **Use the words you'd naturally say.** "Prep me for my 2pm" starts the meeting-prep skill. If a
  skill doesn't start, add your phrase to it: "also use this when I say …".
- **Give it the context.** Which meeting, which client, which week. Paste the email or notes if it
  can't reach them.
- **Say what good looks like.** "Under 150 words", "lead with the decision", "British spelling",
  "one line per person".
- **Ask it to check its work.** "Check every date against the email before you show me."
- **Say what it must never do.** "Don't send anything: draft it."

## 7. Change a skill

Just tell your AI: "change my weekly-update so it's for investors", or "my meeting brief is too
long". It updates the skill, keeps a note of what changed, and shows you before saving.

Not happy? Say "put it back". To tidy everything up, say "check my skills".

## 8. Rules vs skills

Rules are always on: "short answers", "ask before sending email". Skills only start when their job
comes up: "how I prep for a sales call". If something only matters for one job, put it in that
skill: say "add this to my meeting-prep skill".

## 9. Using it with any AI

See [any-ai.md](any-ai.md) for where rules and skills go in Claude, ChatGPT, Gemini, Codex, Cursor,
Copilot and others. Setup does this for you.

## 10. Safety

- Nothing is saved, changed or deleted without showing you first.
- Starter skills draft; they never send, post, spend or delete.
- Nothing asks for or stores passwords or keys.
- Every file is plain text, so anyone can read exactly what it says.

## 11. Contributing

New starter skills and role profiles are welcome. Open the folder in your AI and say "make me a
skill for the kit"; it follows the kit's standards. Then open a pull request. AI assistants: see
[docs/for-ai/reference.md](for-ai/reference.md).
