extends Area2D

func _ready() -> void:
	MessageBus.on_click.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	MessageBus.on_click.emit("Ladon")
	
func _on_body_exited(body: Node2D) -> void:
	MessageBus.on_click.emit("Ladoff")
