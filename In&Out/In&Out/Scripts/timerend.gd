extends Timer

func _on_timeout() -> void:
	MessageBus.num += 1
