extends CharacterBody2D

const SPEED = 200.0
const LadSpeed = 100.0
const JUMP_VELOCITY = -500.0
var speed_multiplayer: float = 1.5
var isLaddering = false
var hide = false
@export var level = 0

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var animated_sprite_2d_2: AnimatedSprite2D = $AnimatedSprite2D2
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _ready() -> void:
	if !MessageBus.soundfirsttime:
		audio_stream_player_2d.play()
	MessageBus.on_click.connect(OnLadder)
	MessageBus.die2 = false

func OnLadder(signalname):
	if signalname is String:
		if signalname == "Ladon":
			isLaddering = true
		if signalname == "Ladoff":
			isLaddering = false 

func _physics_process(delta: float) -> void:
	if MessageBus.die2:
		MessageBus.keypadunlocked = false
		MessageBus.unlockpassword2 = false
		MessageBus.soundfirsttime = false
		if level == 0:
			get_tree().reload_current_scene()
			
		elif level == 1:
			get_tree().reload_current_scene()
			
	if MessageBus.canmove2:
		if not is_on_floor():
			velocity += get_gravity() * delta
		var direction := Input.get_axis("Left", "Right")
		var UpDown := Input.get_axis("Up", "Down")
		if direction:
			animated_sprite_2d_2.play("Walk")
			velocity.x = direction * SPEED
		else:
			animated_sprite_2d_2.stop()
			velocity.x = move_toward(velocity.x, 0, SPEED)
		if direction > 0:
			animated_sprite_2d_2.flip_h = false
		elif direction < 0:
			animated_sprite_2d_2.flip_h = true
		if isLaddering:
			if UpDown:
				velocity.y = UpDown * LadSpeed
			else:
				velocity.y = move_toward(velocity.y, 0, LadSpeed)
	else:
		animated_sprite_2d_2.stop()

	move_and_slide()
