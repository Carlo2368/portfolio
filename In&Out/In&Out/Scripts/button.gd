extends Area2D

@export var locked : bool = false
@export var locked_changed : bool = false
@export var signal_name : Array = []
@export var lock_name : String = "no_signal"
var stop = false

var hovering : bool = false


func _ready() -> void:
	MessageBus.on_click.connect(_process)
	MessageBus.on_click.connect(check_if_locked)

func _on_mouse_entered() -> void:
	hovering = true
func _on_mouse_exited() -> void:
	hovering = false

	
func _process(_delta: float) -> void:
	if MessageBus.unlockpassword and !stop and lock_name == "U4":
		stop = true
		locked = false
	if hovering and not locked:
		if Input.is_action_just_pressed("Clicked"):
			MessageBus.on_click.emit(signal_name)
func check_if_locked(if_lock):
	if lock_name in if_lock:
		locked = locked_changed
