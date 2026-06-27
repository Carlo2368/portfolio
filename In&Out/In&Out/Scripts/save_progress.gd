extends Node2D

@export var SavePath : String

func _ready() -> void:
	MessageBus.on_click.connect(SaveProgress)

func SaveProgress(signal_name):
	if "QuitGameSave" in signal_name:
		var save_file = FileAccess.open(SavePath,FileAccess.WRITE)
		var SaveString : String = ""
		var CharPos : int = 0
		for i in MessageBus.UnlockedLevels:
			if CharPos != 0:
				SaveString = SaveString + " " + i
			else:
				SaveString = i
			CharPos += 1
		#SaveString = SaveString + " " + str(MessageBus.Admin)
		#SaveString = SaveString + " " + str(MessageBus.AdminPermission)
		save_file.store_line(SaveString)
		#print(SaveString)
		get_tree().quit()
	elif "QuitGameNoSave" in signal_name:
		get_tree().quit()
	elif "DeleteProgress" in signal_name:
		MessageBus.UnlockedLevels = []
		DirAccess.remove_absolute(SavePath)
		get_tree().quit()
