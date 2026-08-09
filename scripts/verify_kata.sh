#!/usr/bin/env bash
# Mechanical checks for a Godot kata — the parts of godot-typing.mdc and the ship
# invariants that need no judgement.
#
#   scripts/verify_kata.sh                          # every kata with a project.godot
#   scripts/verify_kata.sh katas/godot/01_evening_news
#   scripts/verify_kata.sh --update-baseline <kata> # accept current findings as legacy
#
# Findings are counted per (file, kind). A kata may carry a .verify-baseline of
# known legacy counts; the run fails only when a count goes UP. New code is held
# to the bar, old code can be cleaned up on its own schedule.
set -uo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 1

UPDATE_BASELINE=0
if [[ "${1:-}" == "--update-baseline" ]]; then
  UPDATE_BASELINE=1
  shift
fi

FINDINGS=$(mktemp)
WARNINGS_OUT=$(mktemp)
trap 'rm -f "$FINDINGS" "$WARNINGS_OUT"' EXIT

# finding <file> <kind> <human message>
finding() { printf '%s\t%s\t%s\n' "$1" "$2" "$3" >>"$FINDINGS"; }
warn()    { printf '  warn   %s\n' "$1" >>"$WARNINGS_OUT"; }

to_snake() {
  printf '%s' "$1" | sed -E 's/([a-z0-9])([A-Z])/\1_\2/g; s/([A-Z]+)([A-Z][a-z])/\1_\2/g' | tr '[:upper:]' '[:lower:]'
}

collect_kata() {
  local kata="$1"
  local seen_classes=""

  while IFS= read -r file; do
    [[ -z "$file" ]] && continue
    local base declared
    base=$(basename "$file" .gd)
    declared=$(grep -oE '^class_name[[:space:]]+[A-Za-z0-9_]+' "$file" | awk '{print $2}' | head -1)

    if [[ -n "$declared" ]]; then
      local expected
      expected=$(to_snake "$declared")
      if [[ "$expected" != "$base" ]]; then
        finding "$file" class_name_file "class_name $declared belongs in ${expected}.gd (file name matches class_name)"
      fi
      if [[ " $seen_classes " == *" $declared "* ]]; then
        finding "$file" class_name_dup "class_name $declared is already declared elsewhere in this kata"
      fi
      seen_classes="$seen_classes $declared"
    fi

    while IFS= read -r hit; do
      [[ -z "$hit" ]] && continue
      finding "$file" shadow_builtin "line ${hit%%:*}: shadows a GDScript builtin — rename"
    done < <(grep -nE '^[[:space:]]*var[[:space:]]+(len|range|str|min|max|abs|sign|floor|ceil|round|clamp|pow|exp|log|type|size|print)[[:space:]]*[:=]' "$file")

    while IFS= read -r hit; do
      [[ -z "$hit" ]] && continue
      finding "$file" leftover_print "line ${hit%%:*}: leftover print() — remove or use push_warning/push_error"
    done < <(grep -nE '^[[:space:]]*print[[:space:]]*\(' "$file")

    while IFS= read -r hit; do
      [[ -z "$hit" ]] && continue
      finding "$file" untyped_return "line ${hit%%:*}: function has no return type"
    done < <(grep -nE '^[[:space:]]*func[[:space:]]+[A-Za-z0-9_]+\(.*\)[[:space:]]*:[[:space:]]*$' "$file")

    if grep -qE '\bKEY_[A-Z]' "$file"; then
      finding "$file" raw_keycode "raw KEY_* keycode — use an InputMap action (ui_cancel, …)"
    fi

    while IFS= read -r hit; do
      [[ -z "$hit" ]] && continue
      warn "$file:${hit%%:*}: untyped var — prefer := or an explicit type"
    done < <(grep -nE '^[[:space:]]*var[[:space:]]+[A-Za-z0-9_]+[[:space:]]*=[^=]' "$file")
  done < <(find "$kata" -name '*.gd' -not -path '*/.godot/*' -not -path '*/build/*' | sort)

  while IFS= read -r hit; do
    [[ -z "$hit" ]] && continue
    finding "$hit" scene_change "change_scene_to_* outside common/ — route through the Navigator autoload"
  done < <(grep -rlE 'change_scene_to_(file|packed)' "$kata/scenes" 2>/dev/null | sort)

  while IFS= read -r hit; do
    [[ -z "$hit" ]] && continue
    finding "$hit" common_tscn "common/ holds scripts only — move this scene under scenes/"
  done < <(find "$kata/common" -name '*.tscn' 2>/dev/null | sort)

  while IFS= read -r line; do
    [[ -z "$line" ]] && continue
    case "$line" in
      *scenes/*) finding "$kata/project.godot" autoload_scenes "autoload '$line' lives under scenes/ — move it to common/" ;;
    esac
  done < <(sed -n '/^\[autoload\]/,/^\[/p' "$kata/project.godot" | grep -E '^[A-Za-z0-9_]+=' || true)

  if [[ -f "$kata/export_presets.cfg" ]]; then
    grep -q 'custom_features="production"' "$kata/export_presets.cfg" ||
      finding "$kata/export_presets.cfg" ship_production_feature 'no preset carries custom_features="production"'
    grep -q '^run/main_scene.production=' "$kata/project.godot" ||
      finding "$kata/project.godot" ship_prod_main_scene "missing run/main_scene.production override"
  else
    warn "$kata: no export_presets.cfg yet (fine before ship)"
  fi

  if [[ -d "$kata/build" ]] && ! git check-ignore -q "$kata/build" 2>/dev/null; then
    finding "$kata/build" build_tracked "build/ exists but is not gitignored"
  fi

  if [[ ! -f "$kata/learning-log.md" ]]; then
    warn "$kata: no learning-log.md"
  elif ! grep -q '^\*\*Next:\*\*' "$kata/learning-log.md"; then
    warn "$kata/learning-log.md: no **Next:** line"
  fi
}

report_kata() {
  local kata="$1" baseline="$1/.verify-baseline"
  local failed=0 baselined=0

  # counts per file+kind
  local counts
  counts=$(cut -f1,2 "$FINDINGS" | sort | uniq -c | awk '{print $2"\t"$3"\t"$1}')

  if [[ $UPDATE_BASELINE -eq 1 ]]; then
    {
      printf '# Legacy findings accepted for %s. Counts may go down, never up.\n' "$kata"
      printf '# Regenerate: scripts/verify_kata.sh --update-baseline %s\n' "$kata"
      printf '%s\n' "$counts"
    } >"$baseline"
    printf '  baseline written: %d entries in %s\n' "$(printf '%s' "$counts" | grep -c . || true)" "$baseline"
    return 0
  fi

  while IFS=$'\t' read -r file kind count; do
    [[ -z "$file" ]] && continue
    local allowed=0
    if [[ -f "$baseline" ]]; then
      allowed=$(awk -F'\t' -v f="$file" -v k="$kind" '$1==f && $2==k {print $3}' "$baseline" | head -1)
      allowed=${allowed:-0}
    fi
    if (( count > allowed )); then
      while IFS=$'\t' read -r f k detail; do
        [[ "$f" == "$file" && "$k" == "$kind" ]] && printf '  ERROR  %s: %s\n' "$f" "$detail"
      done <"$FINDINGS"
      failed=$((failed + count - allowed))
    else
      baselined=$((baselined + count))
    fi
  done <<<"$counts"

  cat "$WARNINGS_OUT"
  (( baselined > 0 )) && printf '  note   %d baselined legacy finding(s) — clear them when you next touch this kata\n' "$baselined"
  return $failed
}

targets=("$@")
if [[ ${#targets[@]} -eq 0 ]]; then
  while IFS= read -r project; do
    targets+=("$(dirname "$project")")
  done < <(find katas -name 'project.godot' -not -path '*/.godot/*' | sort)
fi

total_failures=0
for kata in "${targets[@]}"; do
  kata="${kata%/}"
  printf '\n== %s ==\n' "$kata"
  if [[ ! -f "$kata/project.godot" ]]; then
    printf '  skipped (no project.godot)\n'
    continue
  fi
  : >"$FINDINGS"
  : >"$WARNINGS_OUT"
  collect_kata "$kata"
  report_kata "$kata" || total_failures=$((total_failures + $?))
done

if (( total_failures > 0 )); then
  printf '\n%d new finding(s) — fix them, or run --update-baseline if this is accepted legacy code.\n' "$total_failures"
  exit 1
fi

printf '\nverify OK\n'
