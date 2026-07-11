extends Control

# --- Signal handlers ---

func _on_quit_button_pressed() -> void:
	Navigator.quit_game()

func _on_gym_button_pressed() -> void:
	Navigator.load_gym()

func _on_level_button_pressed() -> void:
	Navigator.load_level()
