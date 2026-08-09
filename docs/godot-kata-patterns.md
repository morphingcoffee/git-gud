# Godot kata pattern registry

Catalog for designing, scaffolding, and reviewing Godot katas. Not a tutorial — tag rows in specs and READMEs; skills link here instead of duplicating full tables.

Golden scaffold (copy this): [`katas/godot/_template/`](../katas/godot/_template/).
Worked example of the full ship profile: [`katas/godot/01_evening_news/`](../katas/godot/01_evening_news/).

---

## Ship invariants (every Godot kata)

Apply at scaffold time; verify before export.

- **Layout:** `common/` for autoloads and `class_name` utilities; `scenes/` for `.tscn` + scene-local `.gd` only; `build/` gitignored.
- **Navigation:** Navigator-style autoload centralizes `change_scene_to_*`; no scattered `change_scene_to_file` in scene scripts.
- **Production feature:** export preset `custom_features="production"`; `run/main_scene.production` → level scene; runtime via `OS.has_feature("production")`.
- **GameLauncher exit contract:** prod win/ESC → `get_tree().quit()` (process exit = return to launcher); dev → boot via `Navigator.leave_scene()`.
- **Input:** `ui_cancel` + `_unhandled_input`; `is_action_pressed` + `not event.is_echo()`; `set_input_as_handled()` when acting; one global ESC owner.

Detail: [kata-gym-level § Dev vs production](../.cursor/skills/kata-gym-level/SKILL.md), [godot-typing.mdc](../.cursor/rules/godot-typing.mdc).

---

## Patterns (apply at design / scaffold time)

| ID | Pattern | Use when | Owner doc | Exercised in |
|----|---------|----------|-----------|--------------|
| P-nav-autoload | Scene navigation autoload | Boot + gym + ship level | godot-typing | 01 |
| P-feature-static | `class_name` feature checks | Dev vs prod branching without tree | godot-typing | 01 |
| P-component-api | Reusable scene get/set API | Gym + level share a rig | godot-typing | 01 |
| P-session-autoload | Match/timer state autoload | Timed session with freeze | kata-gym-level | 03 (planned) |
| P-custom-resource | Immutable kata data in `Resource` | Path defs, audio maps — not runtime state | godot-typing | — |
| P-tool-warnings | `tool` + `_get_configuration_warnings()` | Editor-time validation for miswired components | godot-typing | — |

---

## Traps (quiz when step touches — do not pre-teach)

| ID | Trap | Must not slip | Exercised in |
|----|------|---------------|--------------|
| T-range-init | `Range.value` in script | Emits `value_changed`; use `set_value_no_signal` for init | 01 |
| T-signal-stale | Stale `.tscn` signal connections | Handler deleted → runtime error on emit | 01 |
| T-onready-order | `@onready` + parent `_ready()` | Children ready before parent `_ready()` | 01 |
| T-node-infer | `$NodePath` to instanced component | Infers `Node`; use `class_name` + typed `@onready` | 01 |
| T-signal-emitter | `Append Source` on signal | Passes emitter, not parent | 01 |
| T-input-esc | Global back / ESC | `is_action_pressed` vs `is_action`; echo; `set_input_as_handled`; one owner | 01 |
| T-input-handled | `set_input_as_handled()` | Binds to current Viewport dispatch — sync, main thread only | 01 |
| T-scene-changed | `change_scene_to_*` | End-of-frame; `current_scene` null briefly; `await scene_changed` to await | 01 |
| T-autoload-lifetime | Autoload vs scene node | Autoload survives scene swap; not freed with `current_scene` | 01 |
| T-ship-exit | Ship exit | Prod must `quit()`, not `change_scene_to_file(boot)` | 01 |
| T-static-vs-autoload | Static vs autoload | Tree work → autoload; pure `OS.has_feature` → static `class_name` | 01 |
| T-await-free | `await` / timer on scene node | Node freed mid-await; cancel on `tree_exiting` or use autoload | 01, 03 |
| T-queue-free | `queue_free()` | Node stays in tree until idle frame; refs/signals may still fire | — |
| T-hard-nodepath | Hard `$NodePath` / scene coupling | Reparent or `change_scene` breaks paths; signals up / `%UniqueName` | — |
| T-instantiate-own | `instantiate()` + `add_child` | Who frees whom; `change_scene` frees old `current_scene` | — |
| T-scene-pause | `get_tree().paused = true` | `process_mode` on nodes/autoloads; `PROCESS_MODE_ALWAYS` vs `INHERIT` | 03 |
| T-timer-pause | `SceneTree.create_timer` / `Timer` | `process_always` vs paused tree | 03 |
| T-physics-mask | Collision layers & masks | Mask mismatch = no hit | 03 |
| T-area-monitor | `Area3D` / `RigidBody3D` contact signals | Monitoring / `contact_monitor` must be enabled | 03 |
| T-spatial-audio | `AudioStreamPlayer2D` / `3D` pitch & pan | Player vs bus; 2D pan vs 3D attenuation — different APIs | 02, 03 |
| T-path-follow | `PathFollow2D` / `progress` | Progress wraps; sample follower in `_process` | 02 |
| T-mouse-drag | Mouse drag in `_unhandled_input` | Press/release span frames; GUI may eat events first | 03 |
| T-tween-node | `create_tween()` on scene node | Tween dies with node; bind to autoload or pause on scene pause | — |
| T-groups | Groups (`add_to_group`) | Stringly-typed; not a substitute for autoload policy | — |
| T-signal-lifecycle | Signal `connect` without lifecycle | Stale callables if target freed; disconnect or `CONNECT_ONE_SHOT` | — |

---

## Promotion rules

- **New trap from a kata session** → append a row with the kata ID. The quiz picker in [learn-or-delegate](../.cursor/skills/learn-or-delegate/SKILL.md) reads this table directly.
- **Row exercised in 2+ katas** → candidate to promote an API pattern into [godot-typing.mdc](../.cursor/rules/godot-typing.mdc).
- **Row quizzed wrong twice** → keep it near the top of this table (or call it out in the kata README traps list) so the picker hits it first.
- **Rarely delete** — mark deprecated if superseded.

Workflow for new katas: [kata-gym-level § Creating a new kata](../.cursor/skills/kata-gym-level/SKILL.md).
