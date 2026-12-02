#!/usr/bin/env bash
# Checks every skill against the standards in AGENTS.md, then rebuilds skills/VERSIONS.json.
# Run before every commit; CI runs it too.   ./scripts/check.sh
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0; warn=0; rows=()
bad () { echo "✗ $1"; fail=1; }
for f in skills/*/SKILL.md; do
  dir=$(dirname "$f"); name=$(basename "$dir")
  [ "$name" = "_template" ] && continue
  get () { sed -n "s/^ *$1: *//p" "$f" | head -1 | sed 's/^"//; s/"$//'; }
  v=$(get version); n=$(get name); d=$(get description); u=$(get updated)
  body=$(awk '/^---$/{n++; next} n>=2' "$f")
  # Frontmatter (open Agent Skills standard)
  [ -z "$n" ] && bad "$name: missing name"
  [ -z "$d" ] && bad "$name: missing description"
  [ "$n" = "$name" ] || bad "$name: name '$n' must match the folder name"
  echo "$n" | grep -Eq '^[a-z0-9]+(-[a-z0-9]+)*$' && [ ${#n} -le 64 ] \
    || bad "$name: name must be lowercase letters, numbers and single dashes (max 64)"
  [ ${#d} -le 1024 ] || bad "$name: description is over 1,024 characters"
  case "$d" in *'<'*|*'>'*) bad "$name: description can't contain < or >";; esac
  echo "$d" | grep -q 'Use when:' || bad "$name: description needs 'Use when:' and trigger phrases"
  extra=$(awk '/^---$/{n++; next} n==1 && /^[a-z_-]+:/{sub(/:.*/,""); print}' "$f" \
    | grep -vxE 'name|description|license|allowed-tools|metadata|compatibility' || true)
  [ -z "$extra" ] || bad "$name: non-standard top-level field(s): $extra (put them under metadata:)"
  echo "$v" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' || bad "$name: metadata.version '$v' is not x.y.z"
  echo "$u" | grep -Eq '^[0-9]{4}-[0-9]{2}-[0-9]{2}$' || bad "$name: metadata.updated '$u' is not YYYY-MM-DD"
  grep -q "^## $v " "$dir/CHANGELOG.md" 2>/dev/null || bad "$name: CHANGELOG.md has no '## $v' entry"
  # Body: Follows line, then the five sections in order
  echo "$body" | grep -q '^Follows: core habits.* · Tools: ' || bad "$name: needs a 'Follows: core habits … · Tools: …' line"
  order=$(echo "$body" | sed -n 's/^## \(.*\)$/\1/p' | grep -xE 'Inputs|Steps|Output|Check|Never' | tr '\n' ' ')
  [ "$order" = "Inputs Steps Output Check Never " ] || bad "$name: sections must be Inputs, Steps, Output, Check, Never (found: ${order:-none})"
  checks=$(echo "$body" | awk '/^## Check/{c=1; next} /^## /{c=0} c && /^- \[ \] /' | wc -l | tr -d ' ')
  [ "$checks" -ge 2 ] || bad "$name: ## Check needs at least two '- [ ]' yes/no checks"
  lines=$(echo "$body" | grep -c .)
  if [ "$lines" -gt 60 ]; then bad "$name: $lines lines below the frontmatter (max 60; aim for 30)"
  elif [ "$lines" -gt 45 ]; then echo "! $name: $lines lines below the frontmatter (aim for 30)"; warn=1; fi
  rows+=("    {\"name\": \"$n\", \"version\": \"$v\", \"updated\": \"$u\"}")
done
{ echo '{'; echo "  \"kit\": \"$(cat VERSION)\","; echo '  "skills": ['
  (IFS=$'\n'; echo "${rows[*]-}") | sed '$!s/$/,/'; echo '  ]'; echo '}'; } > skills/VERSIONS.json
[ ! -f .claude-plugin/plugin.json ] || [ "$(cat VERSION)" = "$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' .claude-plugin/plugin.json)" ] \
  || bad "VERSION and .claude-plugin/plugin.json version differ"
if command -v python3 >/dev/null; then python3 scripts/evals.py --skills skills | grep -v '^✓' || true
  python3 scripts/evals.py --skills skills >/dev/null || fail=1
else echo "! python3 not found: evals not checked"; fi
grep -q "^## $(cat VERSION) " CHANGELOG.md || bad "CHANGELOG.md has no '## $(cat VERSION)' entry"
[ $fail -eq 0 ] && echo "✓ all skills valid · VERSIONS.json updated"; exit $fail
