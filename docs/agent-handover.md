# Agent handover

Updated: 2026-07-07 · branch: `01-evening-news` (merge PR #3; local cleanup optional)

## Active workstream

- Kata: 01_evening_news — **Subsystem C** (Blender → glb → Godot)
- Mode: Learn
- Next: CRT blockout → `crt.glb` in `art_assets/blender/01_evening_news/exports/` → import smoke test

## This chat was doing

Ship complete (v0.1.0 on GameLauncher). Started Subsystem C — user installed **Blender 5.1.2**.

## Resume here

- **Blender 5.1.2** — all agent guidance must reference [5.1 manual](https://docs.blender.org/manual/en/5.1/), **not** 4.5 LTS. Pin: [`art_assets/blender/README.md`](../art_assets/blender/README.md).
- Scope: CRT body + room shell in Blender; **knobs stay procedural** in Godot.
- Step 1: blockout CRT (~0.7 × 0.8 × 1.2 m), save `crt.blend`, export `crt.glb`, apply scale before export.
- Kata log: [`katas/godot/01_evening_news/learning-log.md`](../katas/godot/01_evening_news/learning-log.md)

## Do not re-litigate

- Reusable `crt.tscn`; gym = thin wrapper; component API not pub/sub DTO bus for one panel.
- Live scrubbing is the level loop — not a pre-set-only config gate.
- git-gud = factory; GameLauncher = launch-only integration (no IPC yet).
- v0.1.0 shipped with primitive meshes — Subsystem C is polish + pipeline, not a ship blocker.

## Rollover note

None — continue Subsystem C in this thread or start fresh; handover is current.
