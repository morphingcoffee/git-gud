extends Node3D

# --- Const ---

const AMP_FRACTION_OPTIMAL: float = 0.5
const AMP_FRACTION_TARGET_TOLERANCE: float = 0.05

const BANDPASS_FRACTION_OPTIMAL: float = 0.5
const BANDPASS_FRACTION_TARGET_TOLERANCE: float = 0.05

const PANNER_FRACTION_OPTIMAL: float = 0.5
const PANNER_FRACTION_TARGET_TOLERANCE: float = 0.05

# --- Node refs ---

@onready var crt: Crt = $Crt
@onready var progress_label: Label = $CanvasLayer/Control/Progress
@onready var win_label: Label = $CanvasLayer/Control/Win

# --- State ---
var amp_fraction_deviation: float = 0.0
var bandpass_fraction_deviation: float = 0.0
var panner_fraction_deviation: float = 0.0
var total_initial_deviation: float = 0.0
var total_current_deviation: float = 0.0
var won: bool = false

# --- Signal handlers ---

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.keycode == Key.KEY_ESCAPE:
		get_viewport().set_input_as_handled()
		get_tree().change_scene_to_file("res://scenes/boot.tscn")

# --- Lifecycle ---

func _ready() -> void:
	_detune_tv()
	_update_progress_label()

# --- Helpers ---

func _detuned_fraction(optimal_fraction: float, target_tolerance: float) -> float:
	var rand_deviation: float = randf_range(target_tolerance, 1.0 - target_tolerance)
	
	# ensure if we overshoot, we "rotate" around to stay within the bounds
	var detuned_fraction = fposmod(optimal_fraction + rand_deviation, 1.0)
	return detuned_fraction
	
func _detune_tv() -> void:
	var detuned_amp_fraction = _detuned_fraction(AMP_FRACTION_OPTIMAL, AMP_FRACTION_TARGET_TOLERANCE)
	crt.set_amp_fraction(detuned_amp_fraction)
	var amp_deviation = abs(AMP_FRACTION_OPTIMAL-detuned_amp_fraction)
	print("Amp detuned. Deviation: ", snapped(amp_deviation, 0.01))
	
	var detuned_bandpass_fraction = _detuned_fraction(BANDPASS_FRACTION_OPTIMAL, BANDPASS_FRACTION_TARGET_TOLERANCE)
	crt.set_bandpass_fraction(detuned_bandpass_fraction)
	var bandpass_deviation = abs(BANDPASS_FRACTION_OPTIMAL-detuned_bandpass_fraction)
	print("Bandpass detuned. Deviation: ", snapped(bandpass_deviation, 0.01))
	
	var detuned_panner_fraction = _detuned_fraction(PANNER_FRACTION_OPTIMAL, PANNER_FRACTION_TARGET_TOLERANCE)
	crt.set_panner_fraction(detuned_panner_fraction)
	var panner_deviation = abs(PANNER_FRACTION_OPTIMAL-detuned_panner_fraction)
	print("Panner detuned. Deviation: ", snapped(panner_deviation, 0.01))
	
	_update_deviation_stats(true)
	
func _update_deviation_stats(set_initial_state: bool = false) -> void:
	var amp_unclamped_deviation: float = abs(AMP_FRACTION_OPTIMAL-crt.get_amp_fraction())-AMP_FRACTION_TARGET_TOLERANCE
	amp_fraction_deviation = clamp(amp_unclamped_deviation, 0.0, 1.0)
	
	var bandpass_unclamped_deviation: float = abs(BANDPASS_FRACTION_OPTIMAL-crt.get_bandpass_fraction())-BANDPASS_FRACTION_TARGET_TOLERANCE
	bandpass_fraction_deviation = clamp(bandpass_unclamped_deviation, 0.0, 1.0)
	
	var panner_unclamped_deviation: float = abs(PANNER_FRACTION_OPTIMAL-crt.get_panner_fraction())-PANNER_FRACTION_TARGET_TOLERANCE
	panner_fraction_deviation = clamp(panner_unclamped_deviation, 0.0, 1.0)
	
	total_current_deviation = amp_fraction_deviation + bandpass_fraction_deviation + panner_fraction_deviation
	if (set_initial_state):
		total_initial_deviation = total_current_deviation
	
func _update_progress_label() -> void:
	var raw_progress: float = inverse_lerp(total_initial_deviation, 0.0, total_current_deviation)
	var clamped_progress: float = clampf(raw_progress, 0.0, 1.0)
	var progress_percentage: int = round(clamped_progress*100)
	if (progress_percentage == 100 && !won):
		_trigger_endgame()
	progress_label.text = "Progress: %d%%" % progress_percentage
	
func _trigger_endgame() -> void:
	won = true
	win_label.visible = true
	await get_tree().create_timer(5.0).timeout
	get_tree().change_scene_to_file("res://scenes/boot.tscn")
	
func _on_crt_new_state() -> void:
	_update_deviation_stats()
	_update_progress_label()
