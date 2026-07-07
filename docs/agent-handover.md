# Agent handover

Updated: 2026-07-07 · branch: `01-evening-news`

## Active workstream

- Kata: 01_evening_news — Subsystem C polish (materials)
- Mode: Learn
- Next: room wall + floor materials on `room.glb` (`room.tscn` editable children)

## This chat was doing

Subsystem C blockout + import: CRT (screen split), room shell, level lighting (WorldEnvironment, glow, omni, emissive screen). Quiz gated. Commits through `431602d`.

## Resume here

- **Blender 5.1.2** — [5.1 manual](https://docs.blender.org/manual/en/5.1/) only. Pin: [`art_assets/blender/README.md`](../art_assets/blender/README.md).
- **Done:** `art/crt.glb`, `art/room.glb`, `crt.tscn` (omni + body/screen materials), `room.tscn` (WorldEnvironment + glow).
- **Next session:** dark `room_wall.tres` / `room_floor.tres` → surface overrides on `room` instance meshes.
- Kata log: [`katas/godot/01_evening_news/learning-log.md`](../katas/godot/01_evening_news/learning-log.md)

## Do not re-litigate

- Knobs stay procedural in Godot; screen is separate mesh in `crt.glb`.
- `WorldEnvironment` lives on **level** (`room.tscn`), not `crt.tscn`.
- git-gud = factory; GameLauncher = launch-only. Project version **0.2.0** = next ship target after v0.1.0.

## Rollover note

Good point to **start a new chat** next session — handover is current. Branch: `01-evening-news`.
