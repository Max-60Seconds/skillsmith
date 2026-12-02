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

A folder of your own (for example `~/acme-toolkit`) that holds your skills and rules, keeps every
version, and can be shared. Your AI looks after what's inside it.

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

Your skills now appear as `/acme:<skill-name>`. To add one, say "make me a skill"; to change one,
just say what to change. Then run `/plugin marketplace update acme` to pick it up.

## Other AIs

Only Claude Code shows the `prefix:` part. Elsewhere, say "export my skills" and your AI keeps the
prefix in their names, like `acme-weekly-update`, so they stay grouped.

## Share it with a team

Push the folder to a GitHub repo. Teammates run
`/plugin marketplace add <your-github-name>/acme-toolkit` and get the same `/acme:` skills, with
updates whenever you release a new version.

## Picking a prefix

- Short and lowercase: `sam`, `acme`, `ops`. Letters, numbers and dashes only.
- One per toolkit. A team toolkit and a personal one can sit side by side: `/acme:` and `/sam:`.
