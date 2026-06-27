extends ColorRect

@onready var timer: Timer = $"../Timer"

func _on_timer_timeout() -> void:
	self.queue_free()
