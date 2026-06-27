extends Node2D


func _ready() -> void:
	MessageBus.on_click.connect(OnSignal)
	OnSignal()

func OnSignal():
	print(MessageBus.UnlockedLevels)
	for i in MessageBus.UnlockedLevels:
		MessageBus.on_click.emit(i)
	if "U8" in MessageBus.UnlockedLevels:
		MessageBus.on_click.emit("B1")
	if "End" in MessageBus.UnlockedLevels:
		MessageBus.on_click.emit("B2")
