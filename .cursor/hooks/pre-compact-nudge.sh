#!/usr/bin/env bash
# Warn when context compaction fires (preCompact hook).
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

should_nudge=false
strength=""

if [[ "$first" == "false" ]]; then
  should_nudge=true
  strength="strong"
elif awk -v p="$pct" 'BEGIN { exit !(p >= 85) }'; then
  should_nudge=true
  strength="strong"
elif awk -v p="$pct" 'BEGIN { exit !(p >= 70) }'; then
  should_nudge=true
  strength="normal"
fi

if [[ "$should_nudge" != "true" ]]; then
  exit 0
fi

HANDOVER="docs/agent-handover.md"
note_date=$(date +%Y-%m-%d)

if [[ -f "$HANDOVER" ]] && [[ "$strength" == "strong" ]]; then
  # Light touch: set Rollover note if section exists and is empty
  if grep -q '^## Rollover note' "$HANDOVER"; then
    python3 - "$HANDOVER" "$note_date" "$pct" "$trigger" <<'PY'
import re, sys
path, date, pct, trigger = sys.argv[1:5]
text = open(path, encoding="utf-8").read()
note = f"Context compacted ({pct}% full, {trigger}) on {date} — prefer a new chat for the next repo task; handover is current."
new = re.sub(
    r"(## Rollover note\n)(?:\(empty\)|[^\n#]*(?:\n(?![#]).*)*)",
    rf"\1{note}\n",
    text,
    count=1,
)
if new != text:
    open(path, "w", encoding="utf-8").write(new)
PY
  fi
fi

if [[ "$strength" == "strong" ]]; then
  msg="Context window compacted at ${pct}% (~${tokens}/${window} tokens). For the next chunk of git-gud work, start a new chat — docs/agent-handover.md will load automatically. You can keep this thread open for reference."
else
  msg="Context window at ${pct}% — conversation was summarized. When you switch to the next repo task, start a new chat; handover is in docs/agent-handover.md."
fi

jq -n --arg msg "$msg" '{user_message: $msg}'
