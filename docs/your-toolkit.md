# Your own toolkit: `prefix:skill-name`

Once you have a few skills, give them a home of your own. Pick a short **prefix** (your name, team
or company) and your skills get tidy, grouped names:

```
/acme:weekly-update
/acme:meeting-prep
/acme:supplier-chase
```

The prefix keeps your skills together, stops them clashing with anyone else's, and makes it obvious
whose they are. A team can share one toolkit, and each person can have their own alongside it.

## What you get

A folder (for example `~/acme-toolkit`) that is its own versioned toolkit:

```
acme-toolkit/
├── .claude-plugin/   ← name "acme": this is what makes the prefix
├── skills/           ← your skills, one folder each
├── rules/            ← core habits (+ your personal rules)
├── scripts/          ← check.sh and export.sh
├── AGENTS.md         ← the same standards as Skillsmith
├── VERSION, CHANGELOG.md
└── git history       ← every change, kept
```

## Set it up

Say **"set up my own toolkit"** during setup (or any time), or run:

```bash
./scripts/new-toolkit.sh acme
```

Then, in Claude Code:

```bash
/plugin marketplace add ~/acme-toolkit
```

```bash
/plugin install acme@acme
```

Your skills now appear as `/acme:<skill-name>`. After adding or changing a skill, run
`/plugin marketplace update acme` to pick it up.

## Other AIs

Only Claude Code shows the `prefix:` part. Elsewhere, export with the prefix in the file names so
they stay grouped:

```bash
PREFIX=acme ./scripts/export.sh ~/acme-toolkit/skills
```

That gives `acme-weekly-update.mdc` for Cursor, `acme-weekly-update.instructions.md` for Copilot, and
so on.

## Share it with a team

Push the folder to a GitHub repo. Teammates run
`/plugin marketplace add <your-github-name>/acme-toolkit` and get the same `/acme:` skills, with
updates whenever you release a new version.

## Picking a prefix

- Short and lowercase: `sam`, `acme`, `ops`. Letters, numbers and dashes only.
- One per toolkit. A team toolkit and a personal one can sit side by side: `/acme:` and `/sam:`.
