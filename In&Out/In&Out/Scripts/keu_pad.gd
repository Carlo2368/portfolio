extends Area2D

var isin = false

@onready var player: CharacterBody2D = $"../Player"
@export var keypadart : Node2D
@export var pin2 : bool = false

func _process(delta: float) -> void:
	if pin2:
		if isin and Input.is_action_pressed("Up") and !MessageBus.unlockpassword2:
			MessageBus.activepin = 2
			keypadart.show()
			MessageBus.canmove2 = false
		if isin and Input.is_action_pressed("Down"):
			keypadart.hide()
			MessageBus.canmove2 = true
	else:
		if isin and Input.is_action_pressed("Up") and !MessageBus.unlockpassword:
			MessageBus.activepin = 1
			keypadart.show()
			MessageBus.canmove2 = false
		if isin and Input.is_action_pressed("Down"):
			keypadart.hide()
			MessageBus.canmove2 = true

func _on_body_entered(body: Node2D) -> void:
	if body == player:
		isin = true

func _on_body_exited(body: Node2D) -> void:
	if body == player:
		isin = false
