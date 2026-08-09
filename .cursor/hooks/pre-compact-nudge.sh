#!/usr/bin/env bash
# Warn when context compaction fires (preCompact hook).
# Reports only — it must not edit tracked files, or the next commit picks up a
# change nobody in the conversation made.
set -euo pipefail

input=$(cat)

if ! command -v jq >/dev/null 2>&1; then
  exit 0
fi

pct=$(echo "$input" | jq -r '.context_usage_percent // 0')
tokens=$(echo "$input" | jq -r '.context_tokens // 0')
window=$(echo "$input" | jq -r '.context_window_size // 0')
first=$(echo "$input" | jq -r '.is_first_compaction // true')
trigger=$(echo "$input" | jq -r '.trigger // "auto"')

strength=""

if [[ "$first" == "false" ]]; then
  strength="strong"
elif awk -v p="$pct" 'BEGIN { exit !(p >= 85) }'; then
  strength="strong"
elif awk -v p="$pct" 'BEGIN { exit !(p >= 70) }'; then
  strength="normal"
else
  exit 0
fi

if [[ "$strength" == "strong" ]]; then
  msg="Context window compacted at ${pct}% (~${tokens}/${window} tokens, ${trigger}). For the next chunk of git-gud work, start a new chat — docs/agent-handover.md loads automatically. Ask the agent to update the handover first if this chat did anything worth carrying over."
else
  msg="Context window at ${pct}% — conversation was summarized. When you switch to the next repo task, start a new chat; handover is in docs/agent-handover.md."
fi

jq -n --arg msg "$msg" '{user_message: $msg}'
