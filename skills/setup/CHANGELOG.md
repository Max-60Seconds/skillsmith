# Changelog — setup

## 1.4.1 — 2026-12-02
- Says what each file is and where it goes instead of showing its text, unless asked.

## 1.4.0 — 2026-12-02
- Rewritten from end-to-end testing: same shape as every skill and half the length; one question per message (answer style is one question with four options); hard lines start from the role's defaults; Claude Code rules go in ~/.claude/rules/ with no extra lines; chat apps get rules under 1,500 characters and keep their skillsmith.json to paste back.

## 1.3.2 — 2026-12-02
- Version details moved under `metadata:` to follow the Agent Skills standard.

## 1.3.1 — 2026-12-02
- Connecting tools is left to the AI app's own settings; removed the connector cards.

## 1.3.0 — 2026-12-02
- Offers a personal toolkit so skills show up as `prefix:skill-name`.

## 1.2.0 — 2026-12-02
- Five more roles: recruiter, consultant, teacher, designer, support.

## 1.1.2 — 2026-12-02
- Points to `connectors/` cards for missing tools.

## 1.1.1 — 2026-12-02
- Runs every skill through `docs/skill-checklist.md` before saving.

## 1.1.0 — 2026-12-02
- Works with any AI: asks which assistant you use, writes files where that tool reads them, or gives paste-ready blocks for chat apps.
- Installs `rules/core.md` alongside personal rules.

## 1.0.0 — 2026-12-02
- First version.
