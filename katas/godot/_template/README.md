# NN — Kata Name

Spec: `incubator/NN_name/NN_name.md`

| | |
|--|--|
| **Gym verdict** | yes / thin / skip |
| **Gym stations** | Station A (Subsystem A), … |
| **Level** | One line on the Phase 1 MVP loop |

## Patterns (registry)

- P-nav-autoload, P-feature-static, …

## Traps expected

- T-input-esc, T-scene-changed, T-ship-exit, …

Catalog: [`docs/godot-kata-patterns.md`](../../../docs/godot-kata-patterns.md)

## Build order

1. **Project + ship invariants** — layout, Navigator, boot picker
2. Gym — station A
3. Gym — station B
4. **Level** — Phase 1 MVP

## Open in Godot

**New Project** → path `katas/godot/NN_name`, renderer Forward+, `project.godot` created here.

Copied from `katas/godot/_template`:

- `common/navigation/navigator.gd` — register as autoload `Navigator`; edit the three scene constants
- `common/features/feature_interactor.gd` — `class_name`, no autoload
- `ship-checklist.md` — tick before the first export

## CI builds (GameLauncher)

Add a caller workflow next to [`.github/workflows/export-godot-kata.yml`](../../../.github/workflows/export-godot-kata.yml) — see the [github-actions skill](../../../.cursor/skills/github-actions/SKILL.md). Tag pattern: `name-v*`.
