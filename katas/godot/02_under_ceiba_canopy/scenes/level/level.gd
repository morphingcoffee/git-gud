extends Node2D

# --- Signal handlers ---

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and !event.is_echo():
		get_viewport().set_input_as_handled()
		Navigator.leave_scene()
