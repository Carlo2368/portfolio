extends Node2D

var scene2 = preload("res://Scenes/Scene_2.tscn")
var scene2_2 = preload("res://Scenes/Scene_2_2.tscn")

func _ready() -> void:
	if MessageBus.currentlevel == 1:
		var tempscene2 = scene2.instantiate()
		self.add_child(tempscene2)
	if MessageBus.currentlevel == 2:
		var tempscene2_2 = scene2_2.instantiate()
		self.add_child(tempscene2_2)
