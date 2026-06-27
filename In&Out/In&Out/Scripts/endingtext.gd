extends CanvasLayer

@onready var _1: Label = $"1"
@onready var _2: Label = $"2"
@onready var _3: Label = $"3"
@onready var _4: Label = $"4"
@onready var _5: Label = $"5"
@onready var _11: AnimationPlayer = $"11"
@onready var _22: AnimationPlayer = $"22"
@onready var _33: AnimationPlayer = $"33"
@onready var _44: AnimationPlayer = $"44"
@onready var _55: AnimationPlayer = $"55"
@onready var timer: Timer = $Timer2
var o1 = true
var o2 = true
var o3 = true
var o4 = true
var o5 = true
var playing = false

func _process(delta: float) -> void:
	if MessageBus.num == 1:
		if o1:
			playing = false
			_11.play("type1")
			o1 = false
		if !_11.is_playing():
			MessageBus.num += 1
	elif MessageBus.num == 2:
		if o2:
			playing = false
			_22.play("type2")
			o2 = false
		if !_22.is_playing() and !playing:
			timer.start()
			playing = true
	elif MessageBus.num == 3:
		if o3:
			playing = false
			_44.play("type4")
			o3 = false
			_1.hide()
			_2.hide()
			_3.show()
			_4.show()
		if !_44.is_playing():
			MessageBus.num += 1
	elif MessageBus.num == 4:
		if o4:
			playing = false
			_33.play("type3")
			o4 = false
		if !_33.is_playing() and !playing:
			timer.start()
			playing = true
	elif MessageBus.num == 5:
		if o5:
			playing = false
			_55.play("type5")
			o5 = false
			_3.hide()
			_4.hide()
		if !_55.is_playing() and !playing:
			timer.start()
			playing = true
	elif MessageBus.num == 6:
		timer.start()
		MessageBus.UnlockedLevels.append("End")
		MessageBus.scene3 = false
		get_tree().change_scene_to_file("res://Scenes/Desktop.tscn")
