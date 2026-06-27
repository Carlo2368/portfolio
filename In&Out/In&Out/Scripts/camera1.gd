extends Camera2D

@onready var player: CharacterBody2D = $"../Player"

func _physics_process(delta: float) -> void:
	self.position = player.position
