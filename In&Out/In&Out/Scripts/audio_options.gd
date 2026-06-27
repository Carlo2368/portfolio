extends Control


func _ready() -> void:
	if FileAccess.file_exists("user://sound.save"):
		var save_file = FileAccess.open("user://sound.save", FileAccess.READ)
		var LoadString = save_file.get_line()
		LoadString = LoadString.split(" ")
		print(LoadString)
		if LoadString[0] != "-inf":
			$VBoxContainer/Muzyka.value = db_to_linear(float(LoadString[0]))
			AudioServer.set_bus_volume_db(1, linear_to_db(float(LoadString[0])))
		else:
			$VBoxContainer/Muzyka.value = db_to_linear(-36)
			AudioServer.set_bus_volume_db(1, linear_to_db(-36))
		if LoadString[1] != "-inf":
			$"VBoxContainer/Efekty dźwiękowe".value = db_to_linear(float(LoadString[1]))
			AudioServer.set_bus_volume_db(2, linear_to_db(float(LoadString[1])))
		else:
			$"VBoxContainer/Efekty dźwiękowe".value = db_to_linear(-36)
			AudioServer.set_bus_volume_db(2, linear_to_db(-36))
	else:
		$VBoxContainer/Muzyka.value = db_to_linear(AudioServer.get_bus_volume_db(1))
		$"VBoxContainer/Efekty dźwiękowe".value = db_to_linear(AudioServer.get_bus_volume_db(2))

func _on_mouse_exited() -> void:
	release_focus()


func _on_efekty_dżwiękowe_mouse_exited() -> void:
	release_focus()
