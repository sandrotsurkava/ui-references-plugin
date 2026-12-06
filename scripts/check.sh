#!/bin/sh
# Release check: the versions agree, the JSON parses, and Claude Code's validator passes.
#   scripts/check.sh
set -eu
cd "$(dirname "$0")/.."

P=plugins/ui-references
skill_v=$(sed -n 's/^<!-- ui-references \([0-9][0-9.]*\) .*/\1/p' "$P/skills/ui-references/SKILL.md")
claude_v=$(sed -n 's/^ *"version": *"\([^"]*\)".*/\1/p' "$P/.claude-plugin/plugin.json")
codex_v=$(sed -n 's/^ *"version": *"\([^"]*\)".*/\1/p' "$P/.codex-plugin/plugin.json")
echo "skill $skill_v, Claude manifest $claude_v, Codex manifest $codex_v"
[ -n "$skill_v" ] && [ "$skill_v" = "$claude_v" ] && [ "$skill_v" = "$codex_v" ] \
    || { echo "FAIL: versions differ" >&2; exit 1; }

if grep -q '"version"' .claude-plugin/marketplace.json; then
    echo "FAIL: keep the version in plugin.json only, not in marketplace.json" >&2; exit 1
fi

for f in .claude-plugin/marketplace.json "$P/.claude-plugin/plugin.json" \
         "$P/.codex-plugin/plugin.json" "$P/.mcp.json"; do
    python3 -c 'import json,sys; json.load(open(sys.argv[1]))' "$f" \
        || { echo "FAIL: $f is not valid JSON" >&2; exit 1; }
done
echo "JSON ok"

if command -v claude >/dev/null 2>&1; then
    claude plugin validate .
    claude plugin validate "$P"
else
    echo "skip: claude not installed (npm i -g @anthropic-ai/claude-code), no validator run"
fi
echo "All checks passed."
