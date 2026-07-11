# Agent handover

Updated: 2026-07-11 · branch: `main` (start `02-under-ceiba-canopy` for kata work)

## Active workstream

- Kata: 02_under_ceiba_canopy — v0.1.0 (not started)
- Mode: Learn
- Next: gym — Path replay (Subsystem A)

## This chat was doing

Kata switch from 01 → 02. Graduated incubator spec; scaffolded `katas/godot/02_under_ceiba_canopy/` docs + `.gitignore`.

## Resume here

- **01 paused:** v0.2.0 shipped; v0.3.0 not started — resume at [`katas/godot/01_evening_news/learning-log.md`](../katas/godot/01_evening_news/learning-log.md).
- **02 active:** spec [`incubator/02_under_ceiba_canopy/02_under_ceiba_canopy.md`](../incubator/02_under_ceiba_canopy/02_under_ceiba_canopy.md); kata README + log in `katas/godot/02_under_ceiba_canopy/`.
- **Scaffold done:** boot / gym / level shells; ship invariants wired.
- **Gym station 1:** Path replay — car on baked `Path2D`, canopy hidden, no audio/guess UI yet.

## Do not re-litigate

- git-gud = factory; GameLauncher = launch-only.
- Prod win/ESC → `quit()`, not boot — route through `Navigator.leave_scene()`.
- Gym components in `scenes/components/`; gym scenes are thin wrappers only.
- No player steering during autonomous run (level gate — gym path replay may show car for debug).

## Rollover note

**Start a new chat** for 02 implementation — kata switch. Branch: `02-under-ceiba-canopy` when you branch. Handover is current.
