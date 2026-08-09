# Agent handover

Updated: 2026-08-09 · branch: `agent-setup-hardening` (PR) / resume kata on `02-under-ceiba-canopy`

## Active workstream

- Kata: 02_under_ceiba_canopy — gym Path replay in progress (local WIP uncommitted)
- Mode: Learn
- Next: gym — Path replay (Subsystem A); also land `agent-setup-hardening` PR

## This chat was doing

Implemented the 15 agent-setup improvements (rules/skills rewrite, hooks, verify_kata, reusable export CI, `_template`, docs sync). Global `~/.cursor/skills/learn-or-delegate` deleted.

## Resume here

- **Infra PR:** branch `agent-setup-hardening` — review/merge; CI: `check-katas` + dispatched `Export evening_news`.
- **02 WIP (do not lose):** local uncommitted `gym.gd` / `gym.tscn` / `art/` / `scenes/components/` — stays off the infra commits.
- **After merge:** `main` pull + delete branch; resume Learn on 02 Path replay. `verify_kata.sh` will fail on WIP until `class_name InfinityCar` on `gym.gd`, leftover `print()`, and `len` shadow are fixed.

## Do not re-litigate

- git-gud = factory; GameLauncher = launch-only.
- Prod win/ESC → `quit()`, not boot — route through `Navigator.leave_scene()`.
- Quiz/commit gates are mechanical (`.cursor/state/pending-quiz` + hooks).
- New katas copy `katas/godot/_template/`; do not retype Navigator from the pattern doc.
- Status lives in `docs/learning-log.md` only.

## Rollover note

Infra chunk is in a PR. **Start a new chat** for 02 Path replay after merge (or continue this one for PR review). Branch for kata work: `02-under-ceiba-canopy`.
