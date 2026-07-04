extends Resource

class_name AmpData

@export var volume_db: float
@export var fraction: float

func _init(volume_db: float = 0.0, fraction: float = 0.0):
	self.volume_db = volume_db
	self.fraction = fraction
