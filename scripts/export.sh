#!/usr/bin/env bash
# Turns your skills and rules into what each AI tool reads. Output goes to dist/<tool>/.
#   ./scripts/export.sh                  every starter skill, for every tool
#   ./scripts/export.sh ~/acme-toolkit/skills   your own skills (rules come from ../rules/ next to them)
#   TOOL=cursor ./scripts/export.sh      one tool only: claude, codex, cursor, copilot or chat
#   PREFIX=acme ./scripts/export.sh      name skills acme-<skill>, to keep them together
set -euo pipefail
KIT="$(cd "$(dirname "$0")/.." && pwd)"; cd "$KIT"
SRC="${1:-skills}"; OUT="$KIT/dist"; PFX="${PREFIX:+$PREFIX-}"
TOOLS="${TOOL:-claude codex cursor copilot chat}"
for t in $TOOLS; do case "$t" in claude|codex|cursor|copilot|chat) ;; *) echo "✗ unknown TOOL '$t'"; exit 1;; esac; done
[ -d "$SRC" ] || { echo "✗ no skills folder at $SRC"; exit 1; }
rm -rf "$OUT"; mkdir -p "$OUT"

# Rules: core habits, plus personal rules if they sit next to the skills folder.
RULES_DIR="$(cd "$SRC/.." && pwd)/rules"; [ -f "$RULES_DIR/core.md" ] || RULES_DIR="$KIT/rules"
rules () { cat "$RULES_DIR/core.md"
  for p in personal.md skillsmith-personal.md; do
    [ -f "$RULES_DIR/$p" ] && { echo; sed '/^<!--/,/-->$/d' "$RULES_DIR/$p"; }; done; return 0; }
field () { sed -n "s/^$1: *//p" "$2" | head -1 | sed 's/^"//; s/"$//'; }
body () { awk '/^---$/{n++; next} n>=2' "$1" | sed 's/^Follows: core habits ([^)]*)/Follows: core habits/'; }

n=0
for f in "$SRC"/*/SKILL.md; do
  [ -e "$f" ] || continue
  dir=$(dirname "$f"); name=$(basename "$dir")
  case "$name" in _template|setup|new-skill|health-check|update-kit|export) continue;; esac
  new="$PFX$name"; desc=$(field description "$f"); n=$((n+1))
  for t in $TOOLS; do
    if [ "$t" = chat ]; then
      mkdir -p "$OUT/chat"
      { echo "When I ask for this, follow the steps below: $desc"; echo; body "$f"; } > "$OUT/chat/$new.txt"
    else
      d="$OUT/$t/skills/$new"; mkdir -p "$d"
      { awk '/^---$/{n++} n<2' "$f" | sed "s/^name: .*/name: $new/"; echo '---'; body "$f"; } > "$d/SKILL.md"
      [ -f "$dir/CHANGELOG.md" ] && cp "$dir/CHANGELOG.md" "$d/"
      [ -d "$dir/references" ] && cp -R "$dir/references" "$d/"
    fi
  done
done

for t in $TOOLS; do case "$t" in
  claude)  mkdir -p "$OUT/claude/rules"; cp "$RULES_DIR/core.md" "$OUT/claude/rules/skillsmith-core.md"
           for p in personal.md skillsmith-personal.md; do
             [ -f "$RULES_DIR/$p" ] && cp "$RULES_DIR/$p" "$OUT/claude/rules/skillsmith-personal.md"; done; true ;;
  codex)   rules > "$OUT/codex/AGENTS.md" ;;
  cursor)  mkdir -p "$OUT/cursor/rules"
           { printf -- '---\ndescription: "My core habits and rules"\nalwaysApply: true\n---\n\n'; rules; } > "$OUT/cursor/rules/skillsmith.mdc" ;;
  copilot) rules > "$OUT/copilot/copilot-instructions.md" ;;
  chat)    mkdir -p "$OUT/chat"; rules | sed '/^$/d' > "$OUT/chat/_rules.txt"
           c=$(wc -m < "$OUT/chat/_rules.txt" | tr -d ' ')
           [ "$c" -le 1500 ] || echo "! chat/_rules.txt is $c characters: ChatGPT's free plan allows 1,500 per box" ;;
esac; done

cat > "$OUT/README.txt" <<'TXT'
Where each part goes (full detail in docs/any-ai.md). Add rules to the end of any file that exists.
  claude/skills/*   → ~/.claude/skills/        claude/rules/*  → ~/.claude/rules/
  codex/skills/*    → ~/.agents/skills/        codex/AGENTS.md → end of ~/.codex/AGENTS.md
  cursor/skills/*   → ~/.cursor/skills/        cursor/rules/*  → .cursor/rules/ in your project
  copilot/skills/*  → ~/.copilot/skills/       copilot/copilot-instructions.md → .github/ in your repo
  chat/             → paste into ChatGPT, Gemini or Claude.ai: _rules.txt first, then one per skill
TXT
echo "✓ exported $n skills for: $TOOLS → dist/"
