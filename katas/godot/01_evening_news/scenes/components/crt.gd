extends Node3D

# --- Const ---

const SPANS := {
	"bandpass_hz": Vector2(200.0, 8000.0),
	"amp_db": Vector2(-20.0, 10.0),
	"pan": Vector2(-1.0, 1.0),
}

# --- Bus / DSP refs ---

@onready var bench_bus: int = AudioServer.get_bus_index("Bench")
@onready var amplify: AudioEffectAmplify = AudioServer.get_bus_effect(bench_bus, 0)
@onready var bandpass: AudioEffectBandPassFilter = AudioServer.get_bus_effect(bench_bus, 1)
@onready var panner: AudioEffectPanner = AudioServer.get_bus_effect(bench_bus, 2)

# --- Node refs ---

@onready var bandpass_slider: HSlider = $BandpassSlider
@onready var amplify_slider: HSlider = $AmplifySlider
@onready var panner_slider: HSlider = $PannerSlider

# --- Signal handlers ---

func _on_bandpass_value_changed(value: float) -> void:
	bandpass.cutoff_hz = _map_range(SPANS["bandpass_hz"], value)

func _on_amplify_value_changed(value: float) -> void:
	amplify.volume_db = _map_range(SPANS["amp_db"], value)

func _on_panner_value_changed(value: float) -> void:
	panner.pan = _map_range(SPANS["pan"], value)

# --- Setup helpers ---

func _initialize_sliders() -> void:
	bandpass_slider.set_value_no_signal(_unmap_range(SPANS["bandpass_hz"], bandpass.cutoff_hz))
	amplify_slider.set_value_no_signal(_unmap_range(SPANS["amp_db"], amplify.volume_db))
	panner_slider.set_value_no_signal(_unmap_range(SPANS["pan"], panner.pan))

# --- Lifecycle ---

func _ready() -> void:
	_initialize_sliders()

# --- Helpers ---

func _map_range(span: Vector2, fraction: float) -> float:
	var f = clamp(fraction, 0.0, 1.0)
	if not is_equal_approx(f, fraction):
		print("Warning: clamp applied")
	return lerpf(span.x, span.y, f)

func _unmap_range(span: Vector2, value: float) -> float:
	var f = clamp(value, span.x, span.y)
	if not is_equal_approx(f, value):
		print("Warning: clamp applied")
	return inverse_lerp(span.x, span.y, f)
