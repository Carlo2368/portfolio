extends CharacterBody2D

var target
var hit_pos

const  speed = 40
@export var player : Node2D
@onready var nav_agent := $NavigationAgent2D as NavigationAgent2D
@export var speedpath : float = 0.1
@export var path_follow_2d : PathFollow2D
var once = false
var see = false
var detect_radius = 100
var vis_color = Color(.867, .91, .247, 0.1)
var laser_color = Color(1.0, .329, .298, 0.5)

func _ready() -> void:
	#makepath()
	MessageBus.damage.connect(die)
	MessageBus.See.connect(DoYouSee)
	
func DoYouSee(Lista):
	if Lista[1] == $".":
		see = Lista[0]
	
func die(signal_name):
	if signal_name == self:
		print("ded")
		queue_free()

func _process(delta: float) -> void:
	path_follow_2d.progress_ratio += delta * speedpath
	#if !see:
		#once = false
		#path_follow_2d.progress_ratio += delta * speedpath
	#else:
		#once = true
		#self.reparent($"../../..")
		#path_follow_2d.progress_ratio = 0
		

func _physics_process(_delta: float) -> void:
	#if int(self.global_position.x) == int(path_follow_2d.global_position.x) and int(self.global_position.y) == int(path_follow_2d.global_position.y) and !once:
		#self.reparent(path_follow_2d)
	#if self.get_parent() != path_follow_2d:
		#path_follow_2d.progress_ratio = 0
		#var next_path_pos := nav_agent.get_next_path_position()
		#var dir := global_position.direction_to(next_path_pos)
		#velocity = dir * speed
		#move_and_slide()
		queue_redraw()
		
#func makepath() -> void:
	#if see:
		#nav_agent.target_position = player.global_position
	#else:
		#nav_agent.target_position = path_follow_2d.global_position

func _draw():
	draw_circle(Vector2(), detect_radius, laser_color)
	#if target:
		#for hit in hit_pos:
			#draw_circle((hit - position).rotated(-rotation), 5, laser_color)
			#draw_line(Vector2(), (hit - position).rotated(-rotation), laser_color)

#func _on_timer_timeout() -> void:
	#makepath()
