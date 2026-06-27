extends Area2D

@onready var bullet: RigidBody2D = $".."

func _on_body_entered(body: Node2D) -> void:
	MessageBus.damage.emit(body)
	bullet.queue_free()
