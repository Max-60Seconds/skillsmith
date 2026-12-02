#!/usr/bin/env bash
# Creates your own versioned toolkit, so your skills show up as /<prefix>:<skill-name>.
#   ./scripts/new-toolkit.sh <prefix> [folder]      e.g. ./scripts/new-toolkit.sh acme ~/acme-toolkit
# The prefix is short, lowercase, letters/numbers/dashes: your name, team or company.
set -euo pipefail
KIT="$(cd "$(dirname "$0")/.." && pwd)"
P="${1:?usage: new-toolkit.sh <prefix> [folder]}"
echo "$P" | grep -Eq '^[a-z0-9][a-z0-9-]{0,23}$' || { echo "✗ prefix must be lowercase letters, numbers or dashes (max 24)"; exit 1; }
DEST="${2:-$HOME/$P-toolkit}"
[ -e "$DEST" ] && { echo "✗ $DEST already exists — pick another folder"; exit 1; }
mkdir -p "$DEST"/{.claude-plugin,skills,rules,scripts,.github/workflows}
for f in AGENTS.md CLAUDE.md; do cp "$KIT/$f" "$DEST/"; done
cp "$KIT/rules/core.md" "$DEST/rules/"
cp -R "$KIT/skills/_template" "$DEST/skills/"
cp "$KIT/scripts/check.sh" "$KIT/scripts/export.sh" "$DEST/scripts/"
cp "$KIT/.github/workflows/check.yml" "$DEST/.github/workflows/"
cp -R "$KIT/docs" "$DEST/docs"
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

- Add a skill: say "make me a skill" (it saves to \`skills/<name>/\`).
- Check everything: \`./scripts/check.sh\`
- Use them in another AI: \`./scripts/export.sh\`

Standards: [AGENTS.md](AGENTS.md).
MD
(cd "$DEST" && git init -q -b main && ./scripts/check.sh >/dev/null && git add -A && git commit -qm "Create $P toolkit")
echo "✓ Created $DEST"
echo "  Claude Code: /plugin marketplace add $DEST   then   /plugin install $P@$P"
echo "  Your skills will appear as /$P:<skill-name>"
