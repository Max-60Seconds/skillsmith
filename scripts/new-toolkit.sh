#!/usr/bin/env bash
# Creates your own versioned toolkit, so your skills show up as /<prefix>:<skill-name>.
#   ./scripts/new-toolkit.sh <prefix> [folder]      e.g. ./scripts/new-toolkit.sh acme ~/acme-toolkit
# The prefix is short and lowercase (letters, numbers, dashes): your name or your team.
set -euo pipefail
KIT="$(cd "$(dirname "$0")/.." && pwd)"
P="${1:?usage: new-toolkit.sh <prefix> [folder]}"
echo "$P" | grep -Eq '^[a-z0-9][a-z0-9-]{0,23}$' || { echo "✗ prefix must be lowercase letters, numbers or dashes (max 24)"; exit 1; }
DEST="${2:-$HOME/$P-toolkit}"
[ -e "$DEST" ] && { echo "✗ $DEST already exists — pick another folder"; exit 1; }
trap 'echo "✗ stopped: removing the half-made $DEST"; rm -rf "$DEST"' ERR
mkdir -p "$DEST"/{.claude-plugin,skills,rules,scripts,docs,.github/workflows}
cp "$KIT/rules/core.md" "$DEST/rules/"
cp -R "$KIT/skills/_template" "$DEST/skills/"
cp "$KIT/scripts/check.sh" "$KIT/scripts/export.sh" "$KIT/scripts/evals.py" "$DEST/scripts/"
cp "$KIT/.github/workflows/check.yml" "$DEST/.github/workflows/"
cp "$KIT/docs/skill-checklist.md" "$KIT/docs/any-ai.md" "$DEST/docs/"
cp "$KIT/examples/good-vs-bad.md" "$DEST/docs/"
cp "$KIT/CLAUDE.md" "$DEST/"
{ printf '# %s toolkit — guide for AI assistants\n\n' "$P"
  printf 'This folder holds %s'"'"'s own skills and rules, made with Skillsmith. Skills live in\n' "$P"
  printf '`skills/<name>/`; always-on rules in `rules/` (`core.md`, and `personal.md` if setup wrote one).\n'
  printf 'To add a skill, copy `skills/_template/` and check it against `docs/skill-checklist.md`.\n\n'
  awk '/^## Standards for every skill/{p=1} /^## Rules vs skills/{p=0} p' "$KIT/AGENTS.md"
  printf '## Rules vs skills\n\nRules are always on and short. Anything that only matters for one job belongs in that job'"'"'s skill.\n'
} > "$DEST/AGENTS.md"
printf 'dist/\n.DS_Store\n' > "$DEST/.gitignore"
echo 1.0.0 > "$DEST/VERSION"
cat > "$DEST/.claude-plugin/plugin.json" <<JSON
{
  "name": "$P",
  "version": "1.0.0",
  "description": "$P's skills and rules, built with Skillsmith.",
  "license": "MIT"
}
JSON
cat > "$DEST/.claude-plugin/marketplace.json" <<JSON
{
  "name": "$P",
  "owner": { "name": "$P" },
  "metadata": { "description": "$P's skills and rules, built with Skillsmith." },
  "plugins": [ { "name": "$P", "source": "./", "description": "$P's skills and rules." } ]
}
JSON
cat > "$DEST/CHANGELOG.md" <<MD
# Changelog — $P toolkit

## 1.0.0 — $(date +%F)
- Created with Skillsmith.
MD
cat > "$DEST/README.md" <<MD
# $P toolkit

My skills and rules. In Claude Code they show up as \`/$P:<skill-name>\`.

- Add a skill: say "make me a skill" (it saves to \`skills/<name>/\`), then commit.
- Check everything: \`./scripts/check.sh\` (and \`python3 scripts/evals.py --run\` to test triggers)
- Use them in another AI: \`./scripts/export.sh\`
- After a change, bump \`VERSION\`, \`.claude-plugin/plugin.json\` and \`CHANGELOG.md\`, then in
  Claude Code run \`/plugin marketplace update $P\`.

Standards: [AGENTS.md](AGENTS.md).
MD
(cd "$DEST" && ./scripts/check.sh >/dev/null && git init -q -b main && git add -A)
trap - ERR
if git -C "$DEST" config user.email >/dev/null; then git -C "$DEST" commit -qm "Create $P toolkit"
else echo "! git doesn't know your name yet, so nothing was committed. Run:"
     echo "  git config --global user.name \"Your Name\" && git config --global user.email you@example.com"
     echo "  then: cd $DEST && git commit -m \"Create $P toolkit\""; fi
echo "✓ Created $DEST"
echo "  Claude Code: /plugin marketplace add \"$DEST\"   then   /plugin install $P@$P"
echo "  Your skills will appear as /$P:<skill-name>"
