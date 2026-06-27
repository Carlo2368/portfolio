extends Area2D

@export var checkpointnumber : Vector2

func _on_body_entered(body: Node2D) -> void:
	MessageBus.CheckPointNumber = self.position
