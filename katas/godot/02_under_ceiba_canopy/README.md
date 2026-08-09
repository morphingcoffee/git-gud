# 02 — Under Ceiba Canopy

Spec: [`incubator/02_under_ceiba_canopy`](../../../incubator/02_under_ceiba_canopy/02_under_ceiba_canopy.md)

| | |
|--|--|
| **Gym verdict** | yes |
| **Gym stations** | Path replay (Subsystem A), audio telemetry (Subsystem B), guess UI (Subsystem C) |
| **Level** | Occluded autonomous run → mark exit → reveal path |

## Patterns (registry)

- P-nav-autoload, P-feature-static, P-component-api
- P-custom-resource *(path defs — when routes are data-driven)*

## Traps expected

- T-input-esc, T-scene-changed, T-autoload-lifetime, T-ship-exit, T-static-vs-autoload, T-await-free
- T-spatial-audio, T-path-follow

Catalog: [`docs/godot-kata-patterns.md`](../../../docs/godot-kata-patterns.md)

## Build order

1. **Project + ship invariants** — layout, Navigator, boot picker
2. **Gym — Path replay** ← start mechanics here
3. Gym — audio telemetry
4. Gym — guess UI
5. **Level** — Phase 1 MVP (canopy + full loop)

## Open in Godot

**New Project** → path `katas/godot/02_under_ceiba_canopy`, renderer **Forward+**, create `project.godot` here (Learn path — you edit in editor).

Reuse ship patterns from `01_evening_news` (`Navigator`, `FeatureInteractor`, dev boot → gym/level, `production` export feature later).

## CI builds (GameLauncher)

*Not wired yet.* Mirror [`.github/workflows/export-evening-news.yml`](../../../.github/workflows/export-evening-news.yml) when v0.1.0 ships. Tag pattern: `under_ceiba_canopy-v*`.
