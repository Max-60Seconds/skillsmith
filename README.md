<p align="center">
  <img src="assets/banner.svg" alt="Skillsmith — teach Claude how you work" width="100%">
</p>

<p align="center">
  <b>A friendly starter kit for Claude skills and rules.</b><br>
  Install it, answer a few questions, and Claude sets itself up for the way <i>you</i> work.
</p>

<p align="center">
  <img alt="version" src="https://img.shields.io/github/v/tag/Max-60Seconds/skillsmith?label=version&color=FF6B35">
  <img alt="license" src="https://img.shields.io/badge/license-MIT-1B1A2E">
  <img alt="works with" src="https://img.shields.io/badge/works%20with-Claude%20Code-FFC857">
</p>

---

## Why

Claude is smart, but it doesn't know **your** job: how you prep for a meeting, what a good weekly
update looks like, what it should never do without asking.

**Skills** teach it. A skill is a short text file describing one job, done your way. **Rules** are the
always-on habits that apply to everything. Most people never write either, because a blank page is hard.

Skillsmith gives you the structure, a few ready-made skills, and a guided setup that does the writing
for you.

<p align="center">
  <img src="assets/how-it-works.svg" alt="How it works" width="100%">
</p>

## Get started

### Easiest: download the zip

1. **[Download skillsmith.zip](https://github.com/Max-60Seconds/skillsmith/releases/latest/download/skillsmith.zip)** and unzip it.
2. Open the folder in Claude (Claude Code, or the Claude desktop app's Code tab).
3. Say **"set me up"**.

Claude reads [`CLAUDE.md`](CLAUDE.md), which explains the kit's layout and standards, then walks you
through setup.

### Or install as a plugin

**1. Install** (in Claude Code):

```bash
/plugin marketplace add Max-60Seconds/skillsmith
```

```bash
/plugin install skillsmith@skillsmith
```

<details>
<summary>Prefer not to use plugins? Install by hand instead.</summary>

```bash
curl -fsSL https://raw.githubusercontent.com/Max-60Seconds/skillsmith/main/install.sh | bash
```

This clones the kit to `~/.claude/skillsmith` and adds `/setup` and `/new-skill`.
Read [`install.sh`](install.sh) first: it's 20 lines.
</details>

**2. Run setup:**

```bash
/skillsmith:setup
```

Claude will ask what you do, which jobs eat your week and what it must never do without asking.
It checks which tools you've connected (Gmail, Calendar, Slack, your CRM…), shows you a plan, and
only writes files once you say yes.

**3. Try it.** Say *"prep me for my next meeting"* or *"write my weekly update"*.

## What's inside

```
skillsmith/
├── CLAUDE.md             ← tells Claude the layout and standards
├── skills/
│   ├── setup/            ← the guided interview
│   ├── new-skill/        ← turns any repeat job into a new skill
│   ├── weekly-update/    ← starter skill
│   ├── meeting-prep/     ← starter skill
│   ├── inbox-triage/     ← starter skill
│   ├── _template/        ← copy this to write your own
│   └── VERSIONS.json     ← every skill and its version, generated
├── rules/                ← your always-on habits (filled in by setup)
├── profiles/             ← job + tool maps for founders, sales, marketing, devs, ops
└── scripts/check.sh      ← keeps versions and changelogs honest
```

| Starter skill | What it does | Best with |
|---|---|---|
| **weekly-update** | Writes your end-of-week update from real meetings and email | Calendar, Gmail |
| **meeting-prep** | One-screen brief: who's coming, what's open, what to get out of it | Calendar, Gmail, Drive |
| **inbox-triage** | Sorts unread mail and drafts the quick replies | Gmail |

No connectors yet? Every skill still works: it just asks you to paste things in.

## Anatomy of a skill

<p align="center">
  <img src="assets/anatomy.svg" alt="Anatomy of a skill" width="100%">
</p>

Three things make a skill good:

1. **A description with real trigger phrases.** That's how Claude knows when to use it.
2. **Your steps, not generic ones.** Walk through the last time you did the job.
3. **Checks and hard lines.** What "good" means, and what it must never do.

Run `/skillsmith:new-skill` and Claude will interview you and write one from the
[template](skills/_template/SKILL.md).

## Versions, so nothing breaks quietly

Every skill carries a `version` and its own `CHANGELOG.md`, the same way software does:

| Change | Bump | Example |
|---|---|---|
| Wording or a fix | patch | 1.0.0 → 1.0.1 |
| A new step, input or output | minor | 1.0.0 → 1.1.0 |
| Something removed or behaving differently | major | 1.0.0 → 2.0.0 |

`./scripts/check.sh` checks every skill has a version and a matching changelog line, then rebuilds
`skills/VERSIONS.json`. It runs on every push too. Put your own skills in a git repo and you get a full
history of how your way of working has changed.

## Rules vs skills

|  | Rules | Skills |
|---|---|---|
| **When** | Always on | Only when the job comes up |
| **Example** | "Short answers. Ask before sending email." | "How I prep for a sales call" |
| **Lives in** | `~/.claude/rules/` | `~/.claude/skills/<name>/` |

Rule of thumb: if it only matters for one job, it belongs in that job's skill.

## Safe by default

- Setup never writes, overwrites or deletes a file without showing you first.
- Starter skills draft; they never send, post, spend or delete.
- Nothing asks for or stores passwords or keys.
- Every file is plain text you can read and edit.

## Contributing

New starter skills and role profiles are welcome. Copy `skills/_template/`, run `./scripts/check.sh`,
and open a pull request. Keep each skill to one job and under about 80 lines.

## License

[MIT](LICENSE). Use it, fork it, make it yours.
