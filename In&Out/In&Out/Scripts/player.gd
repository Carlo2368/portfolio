extends CharacterBody2D

@export var SPEED : float = 100.0
var is_in_collider : bool = false
var is_in_collider_safe : bool = true
var stop_follow : bool = false
var invin = true
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

@onready var canvas_layer_2: CanvasLayer = $Camera2D/CanvasLayer2
@onready var _1: Label = $"Camera2D/CanvasLayer2/1"
@onready var _2: Label = $"Camera2D/CanvasLayer2/2"
@onready var _11: AnimationPlayer = $"Camera2D/CanvasLayer2/11"
@onready var _22: AnimationPlayer = $"Camera2D/CanvasLayer2/22"
@onready var timer: Timer = $Camera2D/CanvasLayer2/Timer
var currtext = false
var starttimerone = false
var stop1 = false
var stop2 = false

func _ready() -> void:
	if !MessageBus.soundfirsttime:
		audio_stream_player_2d.play()
	MessageBus.game1.connect(ColliderCheck)
	if MessageBus.CheckPointNumber != Vector2.ZERO:
		print(MessageBus.CheckPointNumber)
		self.position = MessageBus.CheckPointNumber
	_1.visible_ratio = 0
	_2.visible_ratio = 0
	
func ColliderCheck(signal_name):
	if signal_name == "stop" and !stop_follow:
		stop_follow = true
	if !stop_follow:
		if signal_name == "Insafe":
			is_in_collider_safe = true
		elif signal_name == "Outsidesafe":
			is_in_collider_safe = false
		if signal_name == "In":
			is_in_collider = true
		elif signal_name == "Outside":
			is_in_collider = false
	else:
		is_in_collider = true

func _physics_process(delta: float) -> void:
	#print(is_in_collider, is_in_collider_safe)
	if stop_follow:
		MessageBus.canmove = false
		if !starttimerone:
			canvas_layer_2.show()
			starttimerone = true
			_11.play("c1")
		elif !_11.is_playing() and !stop1:
			stop1 = true
			_22.play("c2")
		elif !_22.is_playing() and !stop2:
			timer.start()
			stop2 = true
		elif currtext:
			MessageBus.UnlockedLevels.append("U0")
			MessageBus.CheckPointNumber = Vector2.ZERO
			MessageBus.soundfirsttime = true
			get_tree().change_scene_to_file("res://Scenes/Desktop.tscn")
	elif not is_in_collider and not is_in_collider_safe and not invin:
		MessageBus.died = true
		MessageBus.soundfirsttime = false
		get_tree().reload_current_scene()
	var direction := Vector2.ZERO
	if MessageBus.canmove:
		if Input.is_action_pressed("Left"):
			direction.x -= 1
		if Input.is_action_pressed("Right"):
			direction.x += 1
		if Input.is_action_pressed("Up"):
			direction.y -= 1
		if Input.is_action_pressed("Down"):
			direction.y += 1
		if direction != Vector2.ZERO:
			direction = direction.normalized()
			velocity = direction * SPEED
			#$AnimatedSprite2D.flip_h = direction.x < 0
			#$AnimatedSprite2D.play('chodzi')
		else:
			velocity = Vector2.ZERO
			#$AnimatedSprite2D.play('stoi')
		move_and_slide()

func _on_timer_timeout() -> void:
	invin = false
	is_in_collider_safe = true


func _on_timer_end_timeout() -> void:
	currtext = true
