# Technical reference (for AI assistants)

People don't need this page: the user docs only say how to build a skill and how to tell an AI
what to do. This holds what you need to build, check and ship skills correctly. The standards
themselves are in [AGENTS.md](../../AGENTS.md); the per-skill checks in
[skill-checklist.md](../skill-checklist.md).

## Kit layout

```
skillsmith/
├── README.md, START-HERE.md    ← for people; START-HERE also scripts setup for any AI
├── AGENTS.md, CLAUDE.md        ← standards, for any AI working here
├── docs/                       ← GUIDE, faq, any-ai, your-toolkit (people); skill-checklist, for-ai/ (AI)
├── skills/<name>/              ← SKILL.md, CHANGELOG.md, evals/evals.json
├── skills/_template/           ← copy to start a skill
├── rules/                      ← core.md + personal.template.md
├── profiles/                   ← jobs and tools for 10 roles
├── examples/                   ← good-vs-bad.md, finished-setup/
├── scripts/                    ← check.sh, evals.py, export.sh, new-toolkit.sh
├── install.sh                  ← Claude Code install without the plugin
└── assets/                     ← README artwork
```

## Shape of a skill

Copy `skills/_template/`. Frontmatter: `name`, `description` (what it does, then `Use when:` with
3–5 trigger phrases), and `version`, `updated`, `owner` under `metadata:`. Body: a
``Follows: core habits (`rules/core.md`) · Tools: …`` line, then `## Inputs`, `## Steps`,
`## Output`, `## Check`, `## Never`. Aim for 30 lines below the frontmatter. See
`examples/good-vs-bad.md` for a weak and a strong version of the same job.

## Versions and changelogs

| Change | Bump | Example |
|---|---|---|
| Wording or a fix | patch | 1.0.0 → 1.0.1 |
| A new step, input or output | minor | 1.0.0 → 1.1.0 |
| Something removed or behaving differently | major | 1.0.0 → 2.0.0 |

Each skill has its own `CHANGELOG.md`, newest first, with a `## x.y.z — YYYY-MM-DD` entry for its
current version. The kit (`VERSION`, `.claude-plugin/plugin.json`, root `CHANGELOG.md`) is bumped at
least as much as the biggest skill change in a release. When a person asks you to change one of
their skills, do the bump and changelog line for them; they never need to.

## Testing a skill

Each skill's `evals/evals.json` holds three prompts that should start it, two near-misses that
shouldn't, and an example request with the traits a good answer has.

- `./scripts/check.sh` checks every skill against the standards (frontmatter, the five sections,
  yes/no checks, length, a changelog entry for its version, complete evals) and rebuilds
  `skills/VERSIONS.json`. CI runs it on every push.
- `python3 scripts/evals.py --run` asks an AI which skill each prompt belongs to and scores it
  (the `claude` command, `EVAL_CMD` for another AI, or `ANTHROPIC_API_KEY`).
- No command line: `python3 scripts/evals.py --prompt` prints the test to paste into any AI; save
  its answer and run `python3 scripts/evals.py --score answer.json`.
- For the example requests, run each prompt with the skill and check the answer against its
  `assertions`, one yes/no at a time.

## Contributing

1. Copy `skills/_template/` (with `evals/`) and follow [AGENTS.md](../../AGENTS.md).
2. Run `./scripts/check.sh` and, if you can, `python3 scripts/evals.py --run`.
3. Open a pull request: one job per skill, around 30 lines, with its evals.
