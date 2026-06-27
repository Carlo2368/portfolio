extends CharacterBody2D
const SPEED = 175
var bullet_speed = 500
var bullet = preload("res://Scenes/Bullet_player.tscn")
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _ready() -> void:
	if !MessageBus.soundfirsttime:
		audio_stream_player_2d.play()
	MessageBus.damage.connect(die)
	if MessageBus.CheckPointNumber != Vector2.ZERO:
		self.position = MessageBus.CheckPointNumber
	
func die(signal_name):
	if signal_name == self:
		MessageBus.See.emit([false, $".."])
		MessageBus.soundfirsttime = false
		get_tree().change_scene_to_file("res://Scenes/scene_3.tscn")

func _physics_process(delta: float) -> void:
	var direction := Vector2.ZERO
	if Input.is_action_just_pressed("Clicked"):
		pass
		#fire()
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
	else:
		velocity = Vector2.ZERO
	move_and_slide()
	#look_at(get_global_mouse_position())

func fire():
	var bullet_instance = bullet.instantiate()
	bullet_instance.position = get_global_position()
	bullet_instance.rotation_degrees = rotation_degrees
	bullet_instance.apply_impulse(Vector2(bullet_speed, 0).rotated(rotation),Vector2())
	get_tree().get_root().call_deferred("add_child", bullet_instance)
