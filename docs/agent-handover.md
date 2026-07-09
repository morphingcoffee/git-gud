# Agent handover

Updated: 2026-07-09 · branch: `01-evening-news`

## Active workstream

- Kata: 01_evening_news — v0.2.0 ship (optional)
- Mode: Learn
- Next: optional v0.2.0 ship (GameLauncher catalog, tag `evening_news-v0.2.0`, CI export)

## This chat was doing

Subsystem C materials complete: Poly Haven floor + brick PBR, `room_floor.tres` / `room_wall.tres`, Blender per-face UVs, albedo mood tint, texture attributions. Verify + learning-log + README status update.

## Resume here

- **Done:** Subsystem C — `room.glb` UVs, materials, `room.tscn` overrides, `art/textures/ATTRIBUTION.md`.
- **Ship when ready:** project `config/version` already **0.2.0** — tag, GameLauncher catalog, CI per [`katas/godot/01_evening_news/README.md`](../katas/godot/01_evening_news/README.md).
- Kata log: [`katas/godot/01_evening_news/learning-log.md`](../katas/godot/01_evening_news/learning-log.md)

## Do not re-litigate

- Knobs stay procedural in Godot; screen is separate mesh in `crt.glb`.
- `WorldEnvironment` lives on **level** (`room.tscn`), not `crt.tscn`.
- Materials authored in Godot (`.tres` overrides), not embedded in glTF.
- git-gud = factory; GameLauncher = launch-only.

## Rollover note

Good point to **start a new chat** for v0.2.0 ship work — handover is current. Branch: `01-evening-news`.
