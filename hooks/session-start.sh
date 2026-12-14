#!/bin/bash
# unity-game-skills session start hook
# Injects using-unity-game-skills on hosts without native skill routing.
# Not required on Antigravity (which natively routes skills and loads rules/AGENTS.md).

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="$(dirname "$SCRIPT_DIR")/skills"
META_SKILL="$SKILLS_DIR/using-unity-game-skills/SKILL.md"

if ! command -v jq >/dev/null 2>&1; then
  echo '{"hookSpecificOutput": {"hookEventName": "SessionStart", "additionalContext": "unity-game-skills: jq not found on PATH. Skills remain available individually."}}'
  exit 0
fi

if [ -f "$META_SKILL" ]; then
  CONTENT=$(cat "$META_SKILL")
  jq -cn \
    --arg context "unity-game-skills loaded. Pair lifecycle skills with the official Unity plugin (using-unity).

$CONTENT" \
    '{hookSpecificOutput: {hookEventName": "SessionStart", "additionalContext": $context}}'
else
  echo '{"hookSpecificOutput": {"hookEventName": "SessionStart", "additionalContext": "unity-game-skills: using-unity-game-skills meta-skill not found."}}'
fi
