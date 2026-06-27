extends PathFollow2D

@export var speedpath : float = 0.1

func _ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	self.progress_ratio += delta * speedpath
