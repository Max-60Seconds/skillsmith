# Changelog

The kit's version lives in `VERSION` and `.claude-plugin/plugin.json`. Each skill also has its own
version and `CHANGELOG.md`. Bump the kit at least as much as the biggest skill change in a release.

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
