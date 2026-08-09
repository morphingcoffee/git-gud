# Ship checklist — NN_name

Definition of done for a GameLauncher-ready kata. Tick before tagging a release.
Everything marked **(auto)** is checked by `scripts/verify_kata.sh`.

## Layout

- [ ] **(auto)** `common/` holds autoloads and `class_name` utilities only — no `.tscn`
- [ ] **(auto)** No autoload registered from a script under `scenes/`
- [ ] **(auto)** `build/` is gitignored
- [ ] Components live in `scenes/components/`; gym and level instance them instead of rewiring

## Code

- [ ] **(auto)** Every `class_name` matches its filename in snake_case
- [ ] **(auto)** No shadowed builtins, no leftover `print()`, no raw `KEY_*` keycodes
- [ ] **(auto)** Every function has a return type
- [ ] `@onready` refs to instanced components are typed via `class_name`

## Navigation and input

- [ ] **(auto)** No `change_scene_to_*` outside `common/` — Navigator owns transitions
- [ ] One owner for global ESC: `ui_cancel` in `_unhandled_input`, `is_action_pressed`, `not event.is_echo()`, `set_input_as_handled()`

## Ship profile

- [ ] **(auto)** Each ship preset carries `custom_features="production"`
- [ ] **(auto)** `run/main_scene.production` points at the level scene
- [ ] Dev: win/ESC → `Navigator.leave_scene()` → boot picker
- [ ] Production: win/ESC → `quit()` — never lands back in dev boot
- [ ] Gym is not reachable from the shipped level

## Release

- [ ] `config/version` bumped in `project.godot`
- [ ] Caller workflow added for `export-godot-kata.yml`; tag pushed (`name-v0.1.0`)
- [ ] Artifacts downloaded and registered in GameLauncher (`tools/deploy/`)
- [ ] Installed build launches, plays, exits cleanly, launcher regains focus
- [ ] `learning-log.md` **Next:** updated for what comes after the release
