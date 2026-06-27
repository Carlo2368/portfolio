extends Node2D

@onready var quit_pop_out: Node2D = $QuitPopOut
@onready var settings: Node2D = $Settings

func _ready() -> void:
	MessageBus.on_click.connect(OnSignal)
	quit_pop_out.visible = false
	settings.visible = false
	
func OnSignal(signal_name):
	if "Quit?" in signal_name:
		quit_pop_out.visible = !quit_pop_out.is_visible_in_tree()
	elif "Settings" in signal_name:
		settings.visible = !settings.is_visible_in_tree()
