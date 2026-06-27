extends Node2D


@onready var path = preload("res://Stage 1.tscn")

func _on_timer_timeout():
	var tempPath = path.instantiate()
	add_child(tempPath)
	


func _on_button_pressed() -> void:
	$"../Label4".visible = false
	$"../Label5".visible = false
	$"../UI/Button".visible = false
	$"../UI/Button".disabled = true
	print("wszedłeś we mnie")
	$Timer.start()
