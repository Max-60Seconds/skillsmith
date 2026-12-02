# Skillsmith — the full guide

The README is the short version. This is everything: for people who want the detail, and for AI
assistants working in this repo (alongside [AGENTS.md](../AGENTS.md), which holds the standards).

## Contents

1. [What skills and rules are](#1-what-skills-and-rules-are)
2. [Install](#2-install)
3. [What setup does](#3-what-setup-does)
4. [What's in the kit](#4-whats-in-the-kit)
5. [Anatomy of a skill](#5-anatomy-of-a-skill)
6. [Writing your own skill](#6-writing-your-own-skill)
7. [Versions and changelogs](#7-versions-and-changelogs)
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

Both are plain text. You can read them, edit them and keep them in git like any other document.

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

The [`setup`](../skills/setup/SKILL.md) skill is a five-minute interview:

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

```
skillsmith/
├── README.md             ← the short version
├── START-HERE.md         ← step-by-step setup script for any AI
├── AGENTS.md             ← layout and standards, for any AI working here
├── CLAUDE.md             ← points Claude at AGENTS.md
├── docs/
│   ├── GUIDE.md          ← this file
│   ├── any-ai.md         ← where files go in each AI tool
│   ├── your-toolkit.md   ← your own prefix:skill-name toolkit
│   ├── skill-checklist.md← 10 checks every skill passes
│   └── faq.md            ← glossary and FAQ
├── skills/               ← helper and starter skills, each with evals/ (below)
├── rules/                ← core habits + your personal rules
├── profiles/             ← jobs and tools for 10 roles
├── examples/             ← a finished setup, and a good vs bad skill
├── scripts/              ← check.sh, evals.py, export.sh, new-toolkit.sh
├── install.sh            ← Claude Code install without the plugin
└── assets/               ← artwork
```

**Your own toolkit:** see [your-toolkit.md](your-toolkit.md) for `prefix:skill-name` naming.

**Helper skills:** `setup`, `new-skill`, `health-check` ("check my skills"), `update-kit`
("update my kit"), `export` ("export my skills").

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

## 5. Anatomy of a skill

![Anatomy of a skill](../assets/anatomy.svg)

```markdown
---
name: meeting-prep
description: "Gets you ready for your next meeting… Use when: 'prep me for my next meeting', …"
metadata:
  version: "1.0.0"
  updated: "2026-12-02"
  owner: "you"
---

# Meeting prep
Follows: core habits (rules/core.md) · Tools: calendar, gmail, drive
## Inputs       ← what it needs, with defaults
## Steps        ← how you do the job
## Output       ← one fixed shape for the result
## Check        ← yes/no tests of "good"
## Never        ← hard lines
```

Every skill follows the core habits in [rules/core.md](../rules/core.md): ask up to three
clarifying questions instead of guessing, state the plan in one line, back every fact with a source
(or say "unknown"), use the skill's output format and run its checks, and keep answers short. Because
they're shared, each skill stays around 30 lines.

Four things make a skill precise:

1. **A description with real trigger phrases.** That's how the AI knows when to use it.
2. **Your steps, not generic ones.** Walk through the last time you did the job.
3. **One output shape.** A short template, so every run looks the same and is easy to check.
4. **Yes/no checks and hard lines.** What "good" means, and what it must never do.

## 6. Writing your own skill

Say "make me a skill" and the [`new-skill`](../skills/new-skill/SKILL.md) skill asks five questions:
the job, the trigger phrases, the steps, the tools, and what good looks like. It writes the skill and
its evals from the [template](../skills/_template/SKILL.md) and shows them to you before saving.

By hand: copy `skills/_template/`, rename the folder, fill in the frontmatter, sections and
`evals/evals.json`, keep it around 30 lines, and run `./scripts/check.sh`.

### Testing a skill

Each skill's `evals/evals.json` holds three prompts that should start it, two near-misses that
shouldn't, and an example request with the traits a good answer has.

- `./scripts/check.sh` checks every evals file is complete.
- `python3 scripts/evals.py --run` asks an AI which skill each prompt belongs to and scores it. It
  uses the `claude` command if you have it, or `EVAL_CMD` for any other AI.
- No command line? `python3 scripts/evals.py --prompt` prints the test: paste it into any AI, save
  its answer as `answer.json`, then run `python3 scripts/evals.py --score answer.json`.
- For the example requests, run each prompt with the skill and check the answer against its
  `assertions`, one yes/no at a time.

## 7. Versions and changelogs

Every skill has a `version` and its own `CHANGELOG.md`, newest first.

| Change | Bump | Example |
|---|---|---|
| Wording or a fix | patch | 1.0.0 → 1.0.1 |
| A new step, input or output | minor | 1.0.0 → 1.1.0 |
| Something removed or behaving differently | major | 1.0.0 → 2.0.0 |

The kit has its own version (`VERSION`, `.claude-plugin/plugin.json`, root `CHANGELOG.md`), bumped at
least as much as the biggest skill change in a release.

`./scripts/check.sh` checks every skill against the standards (frontmatter, the five sections,
yes/no checks, length, a changelog entry for its version, complete evals), then rebuilds
`skills/VERSIONS.json`. GitHub runs it on every push.

Keep your own skills in a git repo and you get a full history of how your way of working changed.

## 8. Rules vs skills

|  | Rules | Skills |
|---|---|---|
| **When** | Always on | Only when the job comes up |
| **Example** | "Short answers. Ask before sending email." | "How I prep for a sales call" |
| **Size** | Under 1,500 characters in all | About 30 lines each |

If it only matters for one job, it belongs in that job's skill.

## 9. Using it with any AI

See [any-ai.md](any-ai.md) for exactly where rules and skills go in Claude, ChatGPT, Gemini, Codex,
Cursor, Copilot and others.

## 10. Safety

- Setup never writes, overwrites or deletes a file without showing you first.
- Starter skills draft; they never send, post, spend or delete.
- Nothing asks for or stores passwords or keys.
- Every file is plain text you can read.

## 11. Contributing

New starter skills and role profiles are welcome:

1. Copy `skills/_template/` and follow the standards in [AGENTS.md](../AGENTS.md).
2. Run `./scripts/check.sh`.
3. Open a pull request. One job per skill, around 30 lines, with its evals.
