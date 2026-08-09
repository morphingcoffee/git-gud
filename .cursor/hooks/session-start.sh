#!/usr/bin/env bash
# Injects docs/agent-handover.md (and any pending quiz) into new composer sessions.
set -euo pipefail

HANDOVER="docs/agent-handover.md"
PENDING_QUIZ=".cursor/state/pending-quiz"
PREFIX="Background git-gud workstream state — ignore unless the user is resuming repo/kata work."
MAX_BYTES=3072

if [[ ! -f "$HANDOVER" ]]; then
  printf '%s\n' '{"additional_context":""}'
  exit 0
fi

# Section-aware trim: keep the preamble, then whole sections in priority order.
# A byte-level cut would silently drop "Do not re-litigate", which is the part
# that stops settled decisions being reopened in the next chat.
handover=$(MAX_BYTES="$MAX_BYTES" python3 - "$HANDOVER" <<'PY'
import os, re, sys

budget = int(os.environ["MAX_BYTES"])
text = open(sys.argv[1], encoding="utf-8").read()

parts = re.split(r"^(## .*)$", text, flags=re.M)
preamble = parts[0]
sections = [
    (order, parts[i], parts[i + 1])
    for order, i in enumerate(range(1, len(parts) - 1, 2))
]

priority = ["do not re-litigate", "active workstream", "resume here", "rollover note"]

def rank(section) -> int:
    name = section[1][3:].strip().lower()
    return priority.index(name) if name in priority else len(priority)

used = len(preamble.encode("utf-8"))
kept, dropped = [], []
for section in sorted(sections, key=rank):
    order, heading, body = section
    size = len((heading + body).encode("utf-8"))
    if used + size > budget:
        dropped.append(heading[3:].strip())
        continue
    used += size
    kept.append(section)

kept.sort(key=lambda s: s[0])

out = preamble + "".join(h + b for _, h, b in kept)
if dropped:
    out += "\n(sections omitted for injection budget: %s — read the file if relevant)\n" % ", ".join(dropped)
sys.stdout.write(out)
PY
)

combined="${PREFIX}

${handover}"

if [[ -s "$PENDING_QUIZ" ]]; then
  combined="${combined}

## Pending quiz (blocks new steps, commits, and pushes)

$(head -c 500 "$PENDING_QUIZ")"
fi

python3 -c '
import json, sys
print(json.dumps({"additional_context": sys.stdin.read()}))
' <<<"$combined"
