# Changelog

The kit's version lives in `VERSION` and `.claude-plugin/plugin.json`. Each skill also has its own
version and `CHANGELOG.md`. Bump the kit at least as much as the biggest skill change in a release.

## 1.5.2 — 2026-12-02
- README graphics: the setup chat uses Skillsmith's own ember-and-gold card instead of a macOS-style window.

## 1.5.1 — 2026-12-02
- The guide, README and FAQ no longer show what's inside a skill file. They cover how to build a
  skill, how to tell your AI what to do, and how to change a skill: just tell it.
- Technical detail for AI assistants moved to `docs/for-ai/reference.md`.
- Setup and new-skill describe skills in plain words and show files only if asked.

## 1.5.0 — 2026-12-02
Tested end to end (Claude Code and a chat app, both run as a new user), then tightened for precise results.
- Every skill now reads Inputs, Steps, Output, Check, Never: inputs with defaults, one fixed output
  format, yes/no checks. `check.sh` enforces the shape. Setup is half the length.
- Evals for every skill (`evals/evals.json`): 3 trigger prompts, 2 near-misses, and the traits of a
  good output. `scripts/evals.py` checks them and runs a routing test with any AI; CI checks them.
- Core habits are shorter (930 characters) and add "follow the skill": use its format, run its checks.
  Rules now fit ChatGPT's 1,500-character box.
- Current places for each AI in `docs/any-ai.md`: Claude Code loads `~/.claude/rules/` by itself;
  Codex, Cursor and Copilot read skill folders as they are.
- `export.sh` gives each tool its skill folders and rules (`TOOL=` for one tool).
- `install.sh` links all five helpers; `new-toolkit.sh` works without a git name and cleans up if it fails.
- If you made your own skills: rename `## Ask first` to `## Inputs` and add an `## Output` section
  (say "check my skills" and it will offer to).

## 1.4.0 — 2026-12-02
- Skills follow the open Agent Skills standard: only `name` and `description` at the top level;
  `version`, `updated` and `owner` move under `metadata:`. Every skill passes Anthropic's skill
  validator.
- `check.sh` now also checks that the name matches the folder, the name format, and that there are no
  non-standard top-level fields.
- Docs, template, examples and artwork updated to match. If you made your own skills, move those three
  fields under `metadata:` (say "check my skills" and it will offer to do it).

## 1.3.3 — 2026-12-02
- README: mostly text again, broken up by a few graphics, with a new animated setup-chat demo.

## 1.3.2 — 2026-12-02
- README: "What you get" is now graphics instead of tables; animated how-it-works and toolkit.

## 1.3.1 — 2026-12-02
- Removed `connectors/`: AI apps already guide people through connecting tools. Skills still fall
  back to asking for a paste.

## 1.3.0 — 2026-12-02
- Your own toolkit: `scripts/new-toolkit.sh <prefix>` creates a versioned toolkit so skills show
  up as `prefix:skill-name`; setup offers it; `docs/your-toolkit.md` explains it.
- `export.sh` takes `PREFIX=` to keep names grouped in other AIs.
- README: a fuller "What you get".
- Fix: `check.sh` works on a toolkit with no skills yet.

## 1.2.0 — 2026-12-02
- `START-HERE.md`: a step-by-step setup script any AI can follow.
- `examples/finished-setup/` and `examples/good-vs-bad.md` for AI to copy.
- `docs/skill-checklist.md`: 10 checks every skill passes before saving; issue and PR templates.
- `connectors/`: how to connect seven common tools in each AI, and the fallback.
- Five more roles, each with a ready-made skill: candidate-screen, client-recap, lesson-plan,
  design-brief, support-reply.
- New helper skills: `health-check`, `update-kit`, `export` (plus `scripts/export.sh`).
- `docs/faq.md`: glossary and FAQ for beginners.

## 1.1.0 — 2026-12-02
- Works with any AI: `AGENTS.md` for every assistant, `docs/any-ai.md` maps where files go in Claude,
  ChatGPT, Gemini, Codex, Cursor and Copilot. Setup gives paste-ready blocks to chat apps.
- Shared `rules/core.md`: ask up to three clarifying questions, one-line plan, check sources, save words.
- Simpler starter skills (about 25 lines each) with an "Ask first" section.
- Short README; the full detail moved to `docs/GUIDE.md`.

## 1.0.0 — 2026-12-02
- First release: guided `setup`, `new-skill`, three starter skills, rules template, five role profiles.
