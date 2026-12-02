#!/usr/bin/env bash
# Manual install (if you'd rather not use the plugin): keeps the kit in ~/.claude/skillsmith
# and links its five helper skills into ~/.claude/skills. Safe to re-run.
set -euo pipefail
KIT="$HOME/.claude/skillsmith"
if [ -d "$KIT/.git" ]; then git -C "$KIT" pull --ff-only
else git clone https://github.com/Max-60Seconds/skillsmith.git "$KIT"; fi
mkdir -p "$HOME/.claude/skills"
for s in setup new-skill health-check update-kit export; do
  if [ -e "$HOME/.claude/skills/$s" ] && [ ! -L "$HOME/.claude/skills/$s" ]; then
    echo "! ~/.claude/skills/$s already exists — left it alone"; continue; fi
  ln -sfn "$KIT/skills/$s" "$HOME/.claude/skills/$s"
done
echo "✓ Skillsmith $(cat "$KIT/VERSION") installed. Open Claude Code and type: /setup"
