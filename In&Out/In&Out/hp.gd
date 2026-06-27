extends Label


func _process(delta):
	self.text = "Złoto:" + str(Game.Gold)
