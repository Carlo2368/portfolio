extends PathFollow2D

var speed : float = 0.1
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@export var player: CharacterBody2D
@onready var timer: Timer = $Timer
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var flip = true
var see = true

func _physics_process(delta: float) -> void:
	if self.progress_ratio >= 0.5 and flip and self.progress_ratio <= 0.55:
		ray_cast_2d.target_position = - ray_cast_2d.target_position
		flip = false
		animated_sprite_2d.flip_h = false
	elif self.progress_ratio >= 0 and self.progress_ratio <= 0.05 and !flip:
		ray_cast_2d.target_position = - ray_cast_2d.target_position
		flip = true
		animated_sprite_2d.flip_h = true
	self.progress_ratio += delta * speed
	if ray_cast_2d.is_colliding():
		if ray_cast_2d.get_collider() == player:
			if see:
				print("see")
				animated_sprite_2d.play("WalkSee")
				timer.start()
				see = false
		else:
			animated_sprite_2d.play("WalkNotSee")
			timer.stop()
			see = true
	else:
		animated_sprite_2d.play("WalkNotSee")
		timer.stop()
		see = true

func _on_timer_timeout() -> void:
	MessageBus.die2 = true
