extends Label


func _ready() -> void:
	if "U4" in MessageBus.UnlockedLevels:
		self["theme_override_colors/font_color"] = Color.DARK_GREEN
