extends Node3D

class_name Crt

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

# --- State Vars ---
@onready var _amp_data = AmpData.new(amplify.volume_db, _unmap_range(SPANS["amp_db"], amplify.volume_db))
@onready var _bandpass_data = BandpassData.new(bandpass.cutoff_hz, _unmap_range(SPANS["bandpass_hz"], bandpass.cutoff_hz))
@onready var _panner_data = PannerData.new(panner.pan, _unmap_range(SPANS["pan"], panner.pan))

# --- API ---

func get_amp_fraction() -> float:
	return _amp_data.fraction
	
func set_amp_fraction(fraction: float) -> void:
	var f = clamp(fraction, 0.0, 1.0)
	var volume_db = _map_range(SPANS["amp_db"], f)
	_amp_data = AmpData.new(volume_db, f)
	amplify.volume_db = volume_db
	
func get_bandpass_fraction() -> float:
	return _bandpass_data.fraction
	
func set_bandpass_fraction(fraction: float) -> void:
	var f = clamp(fraction, 0.0, 1.0)
	var bandpass_hz = _map_range(SPANS["bandpass_hz"], f)
	_bandpass_data = BandpassData.new(bandpass_hz, f)
	bandpass.cutoff_hz = bandpass_hz

func get_panner_fraction() -> float:
	return _panner_data.fraction
	
func set_panner_fraction(fraction: float) -> void:
	var f = clamp(fraction, 0.0, 1.0)
	var pan = _map_range(SPANS["pan"], f)
	_panner_data = PannerData.new(pan, f)
	panner.pan = pan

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
