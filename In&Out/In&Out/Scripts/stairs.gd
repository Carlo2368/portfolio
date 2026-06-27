extends Area2D

var isin = false

@onready var player: CharacterBody2D = $"../Game/Player"
@export var stairs : Node2D
@onready var timer: Timer = $Timer
var wait = false
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

func _process(delta: float) -> void:
	if isin and Input.is_action_just_pressed("Up"):
		player.position = stairs.position
		audio_stream_player_2d.play()

func _on_body_entered(body: Node2D) -> void:
	if body == player:
		print("in")
		isin = true

func _on_body_exited(body: Node2D) -> void:
	if body == player:
		print("out")
		isin = false
