extends Control


func _on_gym_dsp_bench_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/gym/dsp_bench.tscn")


func _on_level_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level/room.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
