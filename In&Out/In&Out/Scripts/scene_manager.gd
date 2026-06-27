extends Node2D

@export var SavePath : String

func _ready() -> void:
	LoadProgress()
	if MessageBus.FirstTimeStartingGame:
		print("First time")
		MessageBus.FirstTimeStartingGame = false
		LoadProgress()
	if len(MessageBus.UnlockedLevels) >= 1:
		get_tree().change_scene_to_file("res://Scenes/Desktop.tscn")
	else:
		get_tree().change_scene_to_file("res://Scenes/Scene_0.tscn")
	if "U4" in MessageBus.UnlockedLevels and "U8" not in MessageBus.UnlockedLevels:
		get_tree().change_scene_to_file("res://main.tscn")
	
func LoadProgress():
	if FileAccess.file_exists(SavePath):
		var save_file = FileAccess.open(SavePath, FileAccess.READ)
		var LoadString = save_file.get_line()
		LoadString = LoadString.split(" ")
		#print(LoadString)
		MessageBus.UnlockedLevels = LoadString
		for i in MessageBus.UnlockedLevels:
			MessageBus.on_click.emit(i)
			
		#if MessageBus.UnlockedLevels[-2] == "true":
			#MessageBus.Admin = true
		#else:
			#MessageBus.Admin = false
		#if MessageBus.UnlockedLevels[-1] == "true":
			#MessageBus.AdminPermission = true
		#else:
			#MessageBus.AdminPermission = false
	else:
		print("No save data")
		MessageBus.UnlockedLevels = []
