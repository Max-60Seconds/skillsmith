#!/usr/bin/env bash
# Turns skills into the format each AI tool reads. Output goes to dist/<tool>/.
#   ./scripts/export.sh                 export every skill for every tool
#   ./scripts/export.sh ~/my-skills     export skills from another folder (each in <name>/SKILL.md)
#   PREFIX=acme ./scripts/export.sh     name files acme-<skill> for tools without /prefix:skill names
set -euo pipefail
cd "$(dirname "$0")/.."
SRC="${1:-skills}"; OUT=dist; PFX="${PREFIX:+$PREFIX-}"
rm -rf "$OUT"; mkdir -p "$OUT"/{claude,codex,cursor,copilot,chat}
field () { sed -n "s/^$1: *//p" "$2" | head -1 | sed 's/^"//; s/"$//'; }
body () { awk 'BEGIN{n=0} /^---$/{n++; next} n>=2' "$1"; }
for f in "$SRC"/*/SKILL.md; do
  dir=$(dirname "$f"); name=$(basename "$dir")
  case "$name" in _template|setup|new-skill|health-check|update-kit|export) continue;; esac
  desc=$(field description "$f")
  cp -R "$dir" "$OUT/claude/$name"; cp -R "$dir" "$OUT/codex/$name"
  { echo '---'; echo "description: \"${desc//\"/\\\"}\""; echo 'alwaysApply: false'; echo '---'; body "$f"; } > "$OUT/cursor/$PFX$name.mdc"
  { echo '---'; echo 'applyTo: "**"'; echo '---'; body "$f"; } > "$OUT/copilot/$PFX$name.instructions.md"
  { echo "=== Paste into a ChatGPT Project / custom GPT, a Gemini Gem, or any AI's instructions ==="
    echo "When I ask for this: $desc"; echo; body "$f"; } > "$OUT/chat/$PFX$name.txt"
done
{ echo "=== Paste into your AI's custom instructions (ChatGPT: Settings → Personalization; Gemini: Saved info) ==="
  cat rules/core.md; } > "$OUT/chat/_rules.txt"
cat > "$OUT/README.txt" <<'TXT'
Where each folder goes (see docs/any-ai.md for detail):
  claude/   → ~/.claude/skills/
  codex/    → ~/.codex/skills/
  cursor/   → .cursor/rules/            (in your project)
  copilot/  → .github/instructions/     (in your repo)
  chat/     → paste into ChatGPT, Gemini or any chat app (start with _rules.txt)
TXT
echo "✓ exported $(ls "$OUT/chat" | grep -vc '^_') skills to $OUT/"
