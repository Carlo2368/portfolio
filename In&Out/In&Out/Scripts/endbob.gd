extends Area2D

@export var level1 : bool = false

func _on_body_entered(body: Node2D) -> void:
	MessageBus.unlockpassword = true
	MessageBus.keypadunlocked = false
	if !level1:
		#var new_scene = load("res://Scenes/scene_2_2.tscn")
		MessageBus.currentlevel += 1
		MessageBus.soundfirsttime = true
		get_tree().reload_current_scene()
		#get_tree().unload_current_scene()
		#var scene = load("res://Scenes/scene_2_2.tscn")
		#get_tree().change_scene("res://Scenes/scene_2_2.tscn")
		#get_tree().change_scene_to_file("res://Scenes/scene_2_2.tscn")
	else:
		MessageBus.soundfirsttime = true
		MessageBus.UnlockedLevels.append("U4")
		MessageBus.currentlevel = 1
		get_tree().change_scene_to_file("res://main.tscn")
