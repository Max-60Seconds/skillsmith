#!/usr/bin/env bash
# Checks every skill has a name, description, version and a changelog entry for that version,
# then rebuilds skills/VERSIONS.json. Run before every commit; CI runs it too.
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0; rows=()
for f in skills/*/SKILL.md; do
  dir=$(dirname "$f"); name=$(basename "$dir")
  [ "$name" = "_template" ] && continue
  get () { sed -n "s/^ *$1: *//p" "$f" | head -1 | tr -d '"'; }
  v=$(get version); n=$(get name); d=$(get description); u=$(get updated)
  [ -z "$n" ] && { echo "✗ $name: missing name"; fail=1; }
  [ -z "$d" ] && { echo "✗ $name: missing description"; fail=1; }
  [ "$n" = "$name" ] || { echo "✗ $name: name '$n' must match the folder name"; fail=1; }
  echo "$n" | grep -Eq '^[a-z0-9-]{1,64}$' || { echo "✗ $name: name must be lowercase letters, numbers and dashes"; fail=1; }
  bad=$(awk '/^---$/{n++; next} n==1 && /^[a-z_-]+:/{sub(/:.*/,""); print}' "$f" | grep -vxE 'name|description|license|allowed-tools|metadata|compatibility' || true)
  [ -z "$bad" ] || { echo "✗ $name: non-standard top-level field(s): $bad (put them under metadata:)"; fail=1; }
  echo "$v" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' || { echo "✗ $name: version '$v' is not x.y.z"; fail=1; }
  grep -q "^## $v " "$dir/CHANGELOG.md" 2>/dev/null || { echo "✗ $name: CHANGELOG.md has no '## $v' entry"; fail=1; }
  rows+=("    {\"name\": \"$n\", \"version\": \"$v\", \"updated\": \"$u\"}")
done
{ echo '{'; echo "  \"kit\": \"$(cat VERSION)\","; echo '  "skills": ['
  (IFS=$'\n'; echo "${rows[*]-}") | sed '$!s/$/,/'; echo '  ]'; echo '}'; } > skills/VERSIONS.json
[ "$(cat VERSION)" = "$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' .claude-plugin/plugin.json)" ] \
  || { echo "✗ VERSION and plugin.json version differ"; fail=1; }
[ $fail -eq 0 ] && echo "✓ all skills valid · VERSIONS.json updated"; exit $fail
