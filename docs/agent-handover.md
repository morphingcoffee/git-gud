# Agent handover

Updated: 2026-07-05 · branch: `01-evening-news`

## Active workstream

- Kata: 01_evening_news (gym — dsp_bench)
- Mode: Learn
- Next: level scaffold (Subsystem B)

## This chat was doing

01 Evening News — CanvasLayer gym UI, Crt fraction API, 3D knobs, knob direction fix (lerp mapping in `knob.gd`).

## Resume here

- `scenes/components/crt/` — `class_name Crt`, get/set fraction, `knob.tscn` ×3; `new_state` → gym slider resync.
- `knob.gd` — rotation↔fraction in knob only; `lerp(MAX, MIN, f)` with `MIN < MAX` for `clampf`; do not swap MIN/MAX constants.
- Gym: `dsp_bench.gd` + `CanvasLayer`/`Control` sliders; pull init; `crt: Crt = $CrtInstance`.
- Index: [`docs/learning-log.md`](learning-log.md) · kata log: [`katas/godot/01_evening_news/learning-log.md`](../katas/godot/01_evening_news/learning-log.md)
- Plan: [`docs/PLAN.md`](PLAN.md)

## Do not re-litigate

- Reusable `crt.tscn`; gym = thin wrapper; component API not pub/sub DTO bus for one panel.
- Knob direction: normalize in `knob.gd` (mapping or drag sign), not per-knob flags on Crt.
- `cutoff_hz` not `center_hz`; clamp warning = upstream bug signal.
- Effect lookup by index OK for single-instance Bench chain.
- git-gud = factory; GameLauncher = launch-only integration (no IPC yet).

## Rollover note

**Start a new chat** tomorrow for level scaffold. Handover loads automatically. Branch: `01-evening-news` (pushed) · Next: level (Subsystem B).
