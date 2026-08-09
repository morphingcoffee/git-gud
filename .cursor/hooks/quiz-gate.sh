#!/usr/bin/env bash
# Blocks git commit / push while a quiz is pending (beforeShellExecution hook).
# State file is written by the agent when it asks a quiz, deleted when answered
# or when the user says "skip quiz".
set -uo pipefail

STATE=".cursor/state/pending-quiz"

input=$(cat)

if ! command -v jq >/dev/null 2>&1; then
  printf '%s\n' '{"permission":"allow"}'
  exit 0
fi

command_line=$(printf '%s' "$input" | jq -r '.command // empty')

case "$command_line" in
  *"git commit"*|*"git push"*|*"gh pr create"*) ;;
  *)
    printf '%s\n' '{"permission":"allow"}'
    exit 0
    ;;
esac

if [[ ! -s "$STATE" ]]; then
  printf '%s\n' '{"permission":"allow"}'
  exit 0
fi

question=$(head -c 500 "$STATE")

jq -n --arg q "$question" '{
  permission: "ask",
  user_message: ("A quiz is still pending:\n\n" + $q +
    "\n\nAnswer it, or approve to commit anyway (same as \"skip quiz\")."),
  agent_message: ("Pending quiz blocks git commit/push. Restate this question and wait: " + $q +
    " Delete .cursor/state/pending-quiz once it is answered or skipped.")
}'
