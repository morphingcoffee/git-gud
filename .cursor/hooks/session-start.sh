#!/usr/bin/env bash
# Injects docs/agent-handover.md into new composer sessions (sessionStart hook).
set -euo pipefail

HANDOVER="docs/agent-handover.md"
PREFIX="Background git-gud workstream state — ignore unless the user is resuming repo/kata work."
MAX_BYTES=2048

if [[ ! -f "$HANDOVER" ]]; then
  printf '%s\n' '{"additional_context":""}'
  exit 0
fi

content=$(cat "$HANDOVER")
combined="${PREFIX}

${content}"

# Truncate by bytes (UTF-8 safe enough for handover markdown)
if [[ $(printf '%s' "$combined" | wc -c | tr -d ' ') -gt $MAX_BYTES ]]; then
  combined=$(printf '%s' "$combined" | head -c "$MAX_BYTES")
  combined="${combined}

… (handover truncated for injection limit)"
fi

python3 -c '
import json, sys
print(json.dumps({"additional_context": sys.stdin.read()}))
' <<<"$combined"
