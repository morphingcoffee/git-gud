#!/usr/bin/env bash
# Learn mode: Godot-owned files are edited in the Godot editor, not on disk.
# Asks for approval before the agent writes .tscn / .tres / project.godot / .import
# (preToolUse hook — approving is the user's explicit Delegate permission).
set -uo pipefail

input=$(cat)

if ! command -v jq >/dev/null 2>&1; then
  printf '%s\n' '{"permission":"allow"}'
  exit 0
fi

paths=$(printf '%s' "$input" | jq -r '
  [ .tool_input.path?, .tool_input.file_path?, .tool_input.target_file?,
    (.tool_input.edits? // [] | .[]?.path?) ]
  | map(select(. != null)) | .[]' 2>/dev/null)

guarded=""
while IFS= read -r p; do
  [[ -z "$p" ]] && continue
  case "$p" in
    *.tscn|*.tres|*.import|*/project.godot|project.godot)
      guarded="${guarded:+$guarded, }$p"
      ;;
  esac
done <<<"$paths"

if [[ -z "$guarded" ]]; then
  printf '%s\n' '{"permission":"allow"}'
  exit 0
fi

jq -n --arg files "$guarded" '{
  permission: "ask",
  user_message: ("Agent wants to write Godot-owned file(s): " + $files +
    "\nLearn mode expects you to make this change in the Godot editor. Approve only if you are delegating it."),
  agent_message: ("Godot-owned file write requires explicit user permission: " + $files +
    ". If this is Learn mode, do not retry — describe the Inspector change instead.")
}'
