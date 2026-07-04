extends Resource

class_name BandpassData

@export var cutoff_hz: float
@export var fraction: float

func _init(cutoff_hz: float, fraction: float):
	self.cutoff_hz = cutoff_hz
	self.fraction = fraction
