#!/usr/bin/env bash
# Validate relative markdown links in rules, skills, and docs.
#
#   scripts/check_doc_links.sh [paths...]
#
# Default paths: .cursor/rules .cursor/skills docs incubator README.md
# Exit 1 if any relative link points at a path that does not exist.
set -uo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 1

targets=("$@")
if [[ ${#targets[@]} -eq 0 ]]; then
  targets=(.cursor/rules .cursor/skills docs incubator README.md)
fi

failures=0
checked=0

while IFS= read -r file; do
  dir=$(dirname "$file")
  # Pull the target out of every ](...) markdown link on the line.
  while IFS= read -r link; do
    [[ -z "$link" ]] && continue
    case "$link" in
      http://*|https://*|mailto:*|\#*) continue ;;
    esac
    target="${link%%#*}"
    [[ -z "$target" ]] && continue
    checked=$((checked + 1))
    if [[ ! -e "$dir/$target" ]]; then
      printf 'broken link: %s -> %s\n' "$file" "$link"
      failures=$((failures + 1))
    fi
  done < <(grep -oE '\]\([^)]+\)' "$file" | sed -E 's/^\]\(//; s/\)$//')
done < <(find "${targets[@]}" -name '*.md' -o -name '*.mdc' 2>/dev/null | sort)

if [[ $failures -gt 0 ]]; then
  printf '\n%d broken link(s) in %d checked.\n' "$failures" "$checked"
  exit 1
fi

printf 'doc links OK (%d checked).\n' "$checked"
