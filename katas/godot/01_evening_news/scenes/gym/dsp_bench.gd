extends Node3D

# --- Node refs ---

@onready var amplify_slider: HSlider = $CanvasLayer/Control/AmplifySlider
@onready var bandpass_slider: HSlider = $CanvasLayer/Control/BandpassSlider
@onready var panner_slider: HSlider = $CanvasLayer/Control/PannerSlider

@onready var crt: Crt = $CrtInstance

# --- Signal handlers ---

func _on_amplify_slider_value_changed(value: float) -> void:
	crt.set_amp_fraction(value)

func _on_bandpass_slider_value_changed(value: float) -> void:
	crt.set_bandpass_fraction(value)

func _on_panner_slider_value_changed(value: float) -> void:
	crt.set_panner_fraction(value)

func _on_crt_instance_new_state() -> void:
	_init_hsliders()

# --- Setup helpers ---

func _init_hsliders() -> void:
	amplify_slider.set_value_no_signal(crt.get_amp_fraction())
	bandpass_slider.set_value_no_signal(crt.get_bandpass_fraction())
	panner_slider.set_value_no_signal(crt.get_panner_fraction())

# --- Lifecycle ---

func _ready() -> void:
	_init_hsliders()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.keycode == Key.KEY_ESCAPE:
		get_viewport().set_input_as_handled()
		get_tree().change_scene_to_file("res://scenes/boot.tscn")
