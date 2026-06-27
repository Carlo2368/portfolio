extends AudioStreamPlayer2D

@onready var first_music: AudioStreamPlayer2D = $FirstMusic
var once = false
var once2 = false
var onece3 = false

func _ready() -> void:
	first_music.play()


func _process(delta: float) -> void:
	if len(MessageBus.UnlockedLevels) != 0:
		if MessageBus.UnlockedLevels[-1] == "End" and onece3:
			first_music.stop()
			self.play()
			onece3 = true
		if MessageBus.UnlockedLevels[-1] == "U9" and !once2:
			self.stop()
			first_music.play()
			once2 = true
		elif len(MessageBus.UnlockedLevels) > 0 and !once:
			once = true
			first_music.stop()
			self.play()
