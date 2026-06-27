extends StaticBody2D

@export var doorunlockname : String = "DONOTOPEN"
@export var door_33: AnimatedSprite2D
@export var door_22: AnimatedSprite2D
@export var pin2 : bool = false


func _ready() -> void:
	MessageBus.keypadunlocked = ""
	MessageBus.keypadunlocked2 = ""
	MessageBus.unlockpassword = false
	MessageBus.unlockpassword2 = false
	door_22.play("door2")
	door_33.play("door2")

func _physics_process(delta: float) -> void:
	if pin2:
		if MessageBus.keypadunlocked2 == doorunlockname:
			door_22.play("Door")
			door_33.play("Door")
			self.collision_layer = 8
	else:
		if MessageBus.keypadunlocked == doorunlockname:
			door_22.play("Door")
			door_33.play("Door")
			self.collision_layer = 8
