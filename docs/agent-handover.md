# Agent handover

Updated: 2026-07-05 · branch: `01-evening-news`

## Active workstream

- Kata: 01_evening_news (level — Phase 1 MVP loop done)
- Mode: Learn
- Next: gameplay feel (optimal tuning) or Subsystem C (Blender CRT mesh)

## This chat was doing

01 Evening News — level Subsystem B complete: detune, progress, win UI, 5s return to boot.

## Resume here

- Level loop: boot → room → detune → scrub → win → boot (`room.gd`, `level_endgame_theme.tres`).
- Spec: live scrub is the level loop; deviation on enter + win validation.
- Index: [`docs/learning-log.md`](learning-log.md) · kata log: [`katas/godot/01_evening_news/learning-log.md`](../katas/godot/01_evening_news/learning-log.md)

## Do not re-litigate

- Reusable `crt.tscn`; gym = thin wrapper; component API not pub/sub DTO bus for one panel.
- Live scrubbing is the level loop — not a pre-set-only config gate (spec revised 2026-07-05).
- Full-screen UI `Control`: anchors full rect + `mouse_filter = Ignore` so 3D knobs receive clicks.
- `cutoff_hz` not `center_hz`; clamp warning = upstream bug signal.
- git-gud = factory; GameLauncher = launch-only integration (no IPC yet).

## Rollover note

Phase 1 MVP loop ships on branch. **Start a new chat** for Blender import or GameLauncher export. Branch: `01-evening-news`.
