extends CanvasLayer

@onready var _1: Label = $"1"
@onready var _11: AnimationPlayer = $"11"
@onready var timer: Timer = $Timer

var playing = false

func _ready() -> void:
	_11.play("type1")
	$Timer.start()




func _on_timer_timeout() -> void:
	MessageBus.game1.emit("stop")
