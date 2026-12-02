# Changelog

The kit's version lives in `VERSION` and `.claude-plugin/plugin.json`. Each skill also has its own
version and `CHANGELOG.md`. Bump the kit at least as much as the biggest skill change in a release.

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
