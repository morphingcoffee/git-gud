# Agent handover

Updated: 2026-07-04 · branch: `01-evening-news`

## Active workstream

- Kata: 01_evening_news (gym — dsp_bench)
- Mode: Learn
- Next: level scaffold (Subsystem B)

## This chat was doing

01 Evening News gym — CanvasLayer dev UI, thin Crt component API, dsp_bench wiring.

## Resume here

- `scenes/components/crt/` — Crt fraction API, three `knob.tscn` instances; `new_state` syncs gym sliders.
- Index: [`docs/learning-log.md`](learning-log.md) · kata log: [`katas/godot/01_evening_news/learning-log.md`](../katas/godot/01_evening_news/learning-log.md)
- Plan: [`docs/PLAN.md`](PLAN.md)

## Do not re-litigate

- Reusable `crt.tscn`; gym = thin wrapper; component API not pub/sub DTO bus for one panel.
- `cutoff_hz` not `center_hz`; clamp warning = upstream bug signal.
- Effect lookup by index OK for single-instance Bench chain.
- git-gud = factory; GameLauncher = launch-only integration (no IPC yet).

## Rollover note

3D knobs done — **start a new chat** for level scaffold. Branch: `01-evening-news` · Next: level (Subsystem B).
