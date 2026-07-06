# 01 — Evening News

Spec: [`incubator/01_evening_news`](../../../incubator/01_evening_news/01_evening_news.md)

| | |
|--|--|
| **Gym verdict** | thin |
| **Gym stations** | DSP bench (required), asset check (optional) |
| **Level** | Random deviation on enter + live scrub to optimal + win detection |

## Patterns (registry)

- P-nav-autoload, P-feature-static, P-component-api

## Traps expected

- T-input-esc, T-scene-changed, T-autoload-lifetime, T-ship-exit, T-static-vs-autoload, T-await-free (win timer)

Catalog: [`docs/godot-kata-patterns.md`](../../../docs/godot-kata-patterns.md)

## Build order

1. **Gym — DSP bench** ← start here
2. Gym — asset check (when Blender exports exist)
3. **Level** — Phase 1 MVP

## Open in Godot

Create the project here via **New Project** (Learn path) — see kata README after `project.godot` exists.
