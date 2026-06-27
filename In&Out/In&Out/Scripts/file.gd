extends Area2D

@export var label: Node
@export var player : Node2D

func _ready() -> void:
	label.hide()

func _physics_process(delta: float) -> void:
	if global_position.distance_to(player.global_position) >= 28:
		label.hide()
	else:
		label.show()
