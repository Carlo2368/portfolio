extends Control


func _ready() -> void:
	MessageBus.on_click.connect(Apply)

func _process(delta: float) -> void:
	pass

func Apply(signal_name):
	if "Settings" in signal_name:
		AudioServer.set_bus_volume_db(1, linear_to_db($SoundOptions/VBoxContainer/Muzyka.value))
		AudioServer.set_bus_volume_db(2, linear_to_db($"SoundOptions/VBoxContainer/Efekty dźwiękowe".value))
		var save_file = FileAccess.open("user://sound.save",FileAccess.WRITE)
		var SaveString : String = "" + str(linear_to_db($SoundOptions/VBoxContainer/Muzyka.value)) + " " + str(linear_to_db($"SoundOptions/VBoxContainer/Efekty dźwiękowe".value))
		save_file.store_line(SaveString)
		print(SaveString)
