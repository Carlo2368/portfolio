extends Node2D

func _ready() -> void:
	var scenet = preload("res://Scenes/Scene_1.tscn")
	var tempscenet = scenet.instantiate()
	self.add_child(tempscenet)
	print()
	if MessageBus.scene3:
		self.get_child(0).queue_free()
		var scene3 = preload("res://Scenes/scene_3.tscn")
		var tempscene3 = scene3.instantiate()
		self.add_child(tempscene3)
