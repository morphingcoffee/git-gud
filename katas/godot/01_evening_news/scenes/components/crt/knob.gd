extends MeshInstance3D

# --- Signals ---

signal knob_rotated(fraction: float)

# --- Const ---

const MIN_ROTATION: float = -TAU
const MAX_ROTATION: float = 0.0

# --- Exports ---

@export var sensitivity: float = 10.0

# --- State ---

var is_rotating: bool = false
var current_rotation: float = 0.0

# --- API ---

func set_fraction(fraction: float) -> void:
	_update_rotation_absolute(lerp(MIN_ROTATION, MAX_ROTATION, fraction))

func get_fraction() -> float:
	return inverse_lerp(MIN_ROTATION, MAX_ROTATION, current_rotation)

# --- Signal handlers ---

func _on_static_body_3d_input_event(
	camera: Node,
	event: InputEvent,
	event_position: Vector3,
	normal: Vector3,
	shape_idx: int,
) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			is_rotating = true
		elif is_rotating:
			is_rotating = false

# --- Lifecycle ---

func _unhandled_input(event: InputEvent) -> void:
	if not is_rotating:
		return

	if event is InputEventMouseButton and not event.is_pressed():
		is_rotating = false
	elif event is InputEventMouseMotion:
		_update_rotation(event.relative.y)

# --- Helpers ---

func _update_rotation(delta: float) -> void:
	var screen_height: float = get_viewport().get_visible_rect().size.y
	var normalized_delta: float = delta / screen_height
	var rotation_delta: float = normalized_delta * sensitivity
	_update_rotation_absolute(current_rotation + rotation_delta)
	knob_rotated.emit(get_fraction())

func _update_rotation_absolute(rotation: float) -> void:
	current_rotation = clampf(rotation, MIN_ROTATION, MAX_ROTATION)
	self.rotation.x = current_rotation
