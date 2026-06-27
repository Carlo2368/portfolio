extends Node2D

var turned = true
@export var player : Node2D
@onready var timer_2: Timer = $Timer2
var isseen = false
@export var przesunieciex : int
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


func _on_timer_timeout() -> void:
	turned = !turned

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == player:
		isseen = true
		animated_sprite_2d.play("c2")
		timer_2.start()
		
func _on_area_2d_body_exited(body: Node2D) -> void:
	if body == player:
		isseen = false
		animated_sprite_2d.play("c1")
		timer_2.stop()

func _physics_process(delta: float) -> void:
	if turned:
		self.transform.x = -self.transform.x
		turned = false

func _on_timer_2_timeout() -> void:
	MessageBus.die2 = true
