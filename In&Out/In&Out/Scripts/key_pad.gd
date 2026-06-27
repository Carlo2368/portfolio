extends VBoxContainer

@export var Good_PIN : String = ""
var PIN = ""
@export var doorunlockname : String = "DONOTOPEN"
@onready var label: Label = $Label

func _on_1_pressed() -> void:
	if label.text == "Zły PIN":
		label.text = ""
	if PIN.length() <= 3:
		PIN += "1"
		label.text += "1"


func _on_2_pressed() -> void:
	if label.text == "Zły PIN":
		label.text = ""
	if PIN.length() <= 3:
		PIN += "2"
		label.text += "2"

func _on_3_pressed() -> void:
	if label.text == "Zły PIN":
		label.text = ""
	if PIN.length() <= 3:
		PIN += "3"
		label.text += "3"


func _on_4_pressed() -> void:
	if label.text == "Zły PIN":
		label.text = ""
	if PIN.length() <= 3:
		PIN += "4"
		label.text += "4"


func _on_5_pressed() -> void:
	if label.text == "Zły PIN":
		label.text = ""
	if PIN.length() <= 3:
		PIN += "5"
		label.text += "5"


func _on_6_pressed() -> void:
	if label.text == "Zły PIN":
		label.text = ""
	if PIN.length() <= 3:
		PIN += "6"
		label.text += "6"


func _on_7_pressed() -> void:
	if label.text == "Zły PIN":
		label.text = ""
	if PIN.length() <= 3:
		PIN += "7"
		label.text += "7"


func _on_8_pressed() -> void:
	if label.text == "Zły PIN":
		label.text = ""
	if PIN.length() <= 3:
		PIN += "8"
		label.text += "8"


func _on_9_pressed() -> void:
	if label.text == "Zły PIN":
		label.text = ""
	if PIN.length() <= 3:
		PIN += "9"
		label.text += "9"


func _on_0_pressed() -> void:
	if label.text == "Zły PIN":
		label.text = ""
	if PIN.length() <= 3:
		PIN += "0"
		label.text += "0"


func _on_hash_pressed() -> void:
	if PIN == Good_PIN:
		MessageBus.on_click.emit(doorunlockname)
		MessageBus.keypadunlocked = true
		MessageBus.canmove2 = true
		self.hide()
	else:
		PIN = ""
		label.text = "Zły PIN"


func _on_star_pressed() -> void:
	PIN = ""
	label.text = ""
