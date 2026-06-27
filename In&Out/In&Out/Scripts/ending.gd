extends ColorRect

@onready var timer: Timer = $"../Timer"

func _ready() -> void:
	MessageBus.on_click.connect(End)

func End(signal_name):
	timer.start()

func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://Scenes/end.tscn")
