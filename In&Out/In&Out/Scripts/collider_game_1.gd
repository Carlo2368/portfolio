extends Area2D

@export var m1 : String = ""
@export var m2 : String = ""
@export var checkpoint : bool = true
@export var pos : Vector2
@export var player : Node2D

var isin = false

func _ready() -> void:
	MessageBus.game1.connect(_on_body_entered)
	MessageBus.game1.connect(_on_body_exited)
		
func _physics_process(delta: float) -> void:
	if player != null:
		if global_position.distance_to(player.global_position) <= 40 and isin:
			print("in",global_position,player.global_position)
			MessageBus.game1.emit(m1)
			isin = false
		elif !isin and global_position.distance_to(player.global_position) > 40:
			MessageBus.game1.emit(m2)
			print("out",global_position,player.global_position)
			isin = true

func _on_body_entered(body: Node2D) -> void:
	print(self.name)
	
	if checkpoint:
		MessageBus.CheckPointNumber = self.position
	MessageBus.game1.emit(m1)
	

func _on_body_exited(body: Node2D) -> void:
	print(self.name)
	MessageBus.game1.emit(m2)
