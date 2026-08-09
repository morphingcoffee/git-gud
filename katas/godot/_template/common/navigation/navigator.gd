extends Node

## Golden Navigator. Register as an autoload named `Navigator` in project.godot.
## Every scene change in the kata goes through here — no `change_scene_to_file`
## in scene scripts (see docs/godot-kata-patterns.md, P-nav-autoload).
##
## Adjust the three constants to the kata's scene paths, nothing else.

# --- Const ---

const SCENE_BOOT: String = "res://scenes/boot.tscn"
const SCENE_GYM: String = "res://scenes/gym/gym.tscn"
const SCENE_LEVEL: String = "res://scenes/level/level.tscn"

# --- Lifecycle ---

func _init() -> void:
	_assert_scene_exists(SCENE_BOOT)
	_assert_scene_exists(SCENE_GYM)
	_assert_scene_exists(SCENE_LEVEL)

# --- Main API ---

func load_boot() -> void:
	get_tree().change_scene_to_file(SCENE_BOOT)

func load_gym() -> void:
	get_tree().change_scene_to_file(SCENE_GYM)

func load_level() -> void:
	get_tree().change_scene_to_file(SCENE_LEVEL)

func quit_game() -> void:
	get_tree().quit()

## Dev: gym and level return to the boot picker.
## Production: the process exits, which is how GameLauncher sees "player is done".
func leave_scene() -> void:
	if _is_gym():
		load_boot()
	elif _is_level() and not FeatureInteractor.is_production():
		load_boot()
	else:
		quit_game()

# --- Helpers ---

func _is_gym() -> bool:
	return get_tree().current_scene.scene_file_path == SCENE_GYM

func _is_level() -> bool:
	return get_tree().current_scene.scene_file_path == SCENE_LEVEL

func _assert_scene_exists(path: String) -> void:
	if ResourceLoader.exists(path):
		return
	var message: String = "Navigator: scene not found: %s" % path
	push_error(message)
	assert(false, message)
