# Agent handover

Updated: 2026-07-05 · branch: `01-evening-news`

## Active workstream

- Kata: 01_evening_news (level — room)
- Mode: Learn
- Next: level deviation init + win detection (Subsystem B)

## This chat was doing

01 Evening News — level room scaffold; spec revised: live scrub is the level loop, Subsystem B = deviation + win.

## Resume here

- Level: `room.tscn` instances `crt.tscn`; boot Level button wired.
- Subsystem B: on enter, random bounded offsets from one optimal target; player live-scrubs back; win within tolerance.
- Index: [`docs/learning-log.md`](learning-log.md) · kata log: [`katas/godot/01_evening_news/learning-log.md`](../katas/godot/01_evening_news/learning-log.md)
- Plan: [`docs/PLAN.md`](PLAN.md)

## Do not re-litigate

- Reusable `crt.tscn`; gym = thin wrapper; component API not pub/sub DTO bus for one panel.
- Live scrubbing is the level loop — not a pre-set-only config gate (spec revised 2026-07-05).
- `cutoff_hz` not `center_hz`; clamp warning = upstream bug signal.
- Effect lookup by index OK for single-instance Bench chain.
- git-gud = factory; GameLauncher = launch-only integration (no IPC yet).

## Rollover note

Next: deviation init + win detection in `room.gd`. Branch: `01-evening-news` · Spec: [`incubator/01_evening_news/01_evening_news.md`](../incubator/01_evening_news/01_evening_news.md).
