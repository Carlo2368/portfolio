extends Node2D

@export var ButtonFunctions : Array = []

func _ready() -> void:
	MessageBus.on_click.connect(OnSignal)
	MessageBus.on_click.emit("Settings")
	MessageBus.on_click.emit("Settings")

func OnSignal(signal_name):
	for j in signal_name:
		if j is String:
			if j[0] == "U":
				if j not in MessageBus.UnlockedLevels:
					MessageBus.UnlockedLevels.append(j)
				
	for i in ButtonFunctions:
		if i[0] in signal_name:
			get_tree().change_scene_to_file(i[1])
