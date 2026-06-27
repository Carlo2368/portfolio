extends CanvasLayer

@onready var _1: Label = $"1"
@onready var _2: Label = $"2"
@onready var _3: Label = $"3"
@onready var _4: Label = $"4"
@onready var _11: AnimationPlayer = $"11"
@onready var _22: AnimationPlayer = $"22"
@onready var _33: AnimationPlayer = $"33"
@onready var _44: AnimationPlayer = $"44"
@onready var timer: Timer = $Timer
var o1 = true
var o2 = true
var o3 = true
var o4 = true
var playing = false

func _ready() -> void:
	_1.visible_ratio = 0
	_2.visible_ratio = 0
	_3.visible_ratio = 0
	_4.visible_ratio = 0	
	
	
func _process(delta: float) -> void:
	if !MessageBus.died:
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
				_33.play("typex")
				o4 = false
			if !_33.is_playing() and !playing:
				timer.start()
				playing = true
		elif MessageBus.num == 5:
			MessageBus.canmove = true
			self.queue_free()
	else:
		MessageBus.num = 1
		self.queue_free()
