extends Control

# --- Signal handlers ---

func _on_gym_dsp_bench_pressed() -> void:
	Navigator.load_gym()

func _on_level_pressed() -> void:
	Navigator.load_level()

func _on_quit_pressed() -> void:
	Navigator.quit_game()
