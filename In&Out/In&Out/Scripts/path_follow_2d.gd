extends PathFollow2D

@export var speed : float = 0.008
var canmovve : bool = true

func _process(delta: float) -> void:
	if canmovve:
		progress_ratio += delta * speed
