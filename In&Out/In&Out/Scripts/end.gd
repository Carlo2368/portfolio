extends Area2D

@onready var color_rect: ColorRect = $"../ColorRect"
@onready var timer: Timer = $"../Timer"


func _on_body_entered(body: Node2D) -> void:
	print("end")
	MessageBus.soundfirsttime = true
	timer.start()
	color_rect.show()
