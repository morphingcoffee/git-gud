extends Node

# --- Const ---

const SCENE_BOOT: String = "res://scenes/boot.tscn"
const SCENE_LEVEL: String= "res://scenes/level/room.tscn"
const SCENE_GYM: String = "res://scenes/gym/dsp_bench.tscn"

# --- Lifecycle ---

func _init() -> void:
	_assert_scene_exists(SCENE_BOOT)
	_assert_scene_exists(SCENE_LEVEL)
	_assert_scene_exists(SCENE_GYM)

# --- Main API ---

func load_level() -> void:
	get_tree().change_scene_to_file(SCENE_LEVEL)
	
func load_gym() -> void:
	get_tree().change_scene_to_file(SCENE_GYM)
	
func load_boot() -> void:
	get_tree().change_scene_to_file(SCENE_BOOT)
	
func quit_game() -> void:
	get_tree().quit()

func leave_scene() -> void:
	var prod = FeatureInteractor.is_production()
	var level = _is_level()
	var gym = _is_gym()
	
	if level and prod:
		quit_game()
	elif level:
		load_boot()
	elif gym:
		load_boot()
		
# --- Helpers ---

func _is_level() -> bool:
	return get_tree().current_scene.scene_file_path == SCENE_LEVEL
	
func _is_gym() -> bool:
	return get_tree().current_scene.scene_file_path == SCENE_GYM

func _assert_scene_exists(path: String) -> void:
	if ResourceLoader.exists(path):
		return
	var message: String = "Navigator: scene not found: %s" % path
	push_error(message)
	assert(false, message)
