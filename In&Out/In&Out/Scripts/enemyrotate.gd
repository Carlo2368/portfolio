extends CharacterBody2D

@export var detect_radius : int
var vis_color = Color(1.0, .329, .298, 0.1)
var laser_color = Color(1.0, .329, .298)
var bullet = preload("res://Scenes/Bullet.tscn")
var bullet_speed = 500
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

var target
var can_shoot = true
var hit_pos
@onready var timer: Timer = $Timer

func _ready():
	var shape = CircleShape2D.new()
	shape.radius = detect_radius
	$Visibility/CollisionShape2D.shape = shape

func _physics_process(delta):
	#queue_redraw()
	if target:
		aim()

func aim():
	hit_pos = []
	var space_state = get_world_2d().direct_space_state
	var target_extents = target.get_node("CollisionShape2D").shape.extents - Vector2(5, 5)
	var nw = target.global_position - target_extents
	var se = target.global_position + target_extents
	var ne = target.global_position + Vector2(target_extents.x, -target_extents.y)
	var sw = target.global_position + Vector2(-target_extents.x, target_extents.y)
	for pos in [target.global_position, nw, ne, se, sw]:
		var query = PhysicsRayQueryParameters2D.create(self.global_position, pos, collision_mask)
		query.exclude = [self]
		var result = space_state.intersect_ray(query)
		space_state.intersect_ray(query)
		if result:
			hit_pos.append(result.position)
			if result.collider.name == "Player":
				rotation = (target.global_position - self.global_position).angle()
				#MessageBus.See = true
				MessageBus.See.emit([true, $".."])
				if can_shoot:
					shoot(pos)
				break
		else:
			#MessageBus.See = false
			MessageBus.See.emit([false, $".."])

#func _draw():
	#draw_circle(Vector2(), detect_radius, vis_color)
	#if target:
		#for hit in hit_pos:
			#draw_circle((hit - global_position).rotated(-rotation), 5, laser_color)
			#draw_line(Vector2(), (hit - global_position).rotated(-rotation), laser_color)

func _on_Visibility_body_entered(body):
	if target:
		return
	if body:
		target = body


func _on_Visibility_body_exited(body):
	if body == target:
		target = null
		MessageBus.See.emit([false, $".."])

func shoot(pos):
	audio_stream_player_2d.play()
	var bullet_instance = bullet.instantiate()
	bullet_instance.position = get_global_position()
	bullet_instance.rotation_degrees = rotation_degrees
	bullet_instance.apply_impulse(Vector2(bullet_speed, 0).rotated(rotation),Vector2())
	get_tree().get_root().call_deferred("add_child", bullet_instance)
	can_shoot = false
	timer.start()

func _on_ShootTimer_timeout():
	can_shoot = true
