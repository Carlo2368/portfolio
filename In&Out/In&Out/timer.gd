extends Timer


func _on_timeout() -> void:
	if self.wait_time >= 0.45:
		self.wait_time -= 0.15 * self.wait_time
	else:
		self.wait_time -= 0.002 * self.wait_time
