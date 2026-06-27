extends Node2D

@export var Good_PIN : String = ""
var PIN = ""
@export var label: Label
@export var pin2 : bool = true

func _ready() -> void:
	MessageBus.on_click.connect(whenpressed)

func whenpressed(signal_name):
	if signal_name is Array:
		if pin2 and MessageBus.activepin == 2:
			if signal_name[0] == "PP1":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "1"
					label.text += "1"
			elif signal_name[0] == "PP2":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "2"
					label.text += "2"
			elif signal_name[0] == "PP3":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "3"
					label.text += "3"
			elif signal_name[0] == "PP4":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "4"
					label.text += "4"
			elif signal_name[0] == "PP5":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "5"
					label.text += "5"
			elif signal_name[0] == "PP6":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "6"
					label.text += "6"
			elif signal_name[0] == "PP7":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "7"
					label.text += "7"
			elif signal_name[0] == "PP8":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "8"
					label.text += "8"
			elif signal_name[0] == "PP9":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "9"
					label.text += "9"
			elif signal_name[0] == "PP0":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "0"
					label.text += "0"
			elif signal_name[0] == "PP*":
				PIN = ""
				label.text = ""
			elif signal_name[0] == "PP#":
				if pin2 and MessageBus.activepin == 2:
					if PIN == Good_PIN:
						print(PIN)
						MessageBus.keypadunlocked2 = Good_PIN
						MessageBus.unlockpassword2 = true
						print(self.name)
						MessageBus.canmove2 = true
						self.hide()
					else:
						PIN = ""
						label.text = "Zły PIN"
				elif !pin2 and MessageBus.activepin == 1:
					if PIN == Good_PIN:
						print(PIN)
						MessageBus.keypadunlocked = Good_PIN
						MessageBus.unlockpassword = true
						print(self.name)
						MessageBus.canmove2 = true
						self.hide()
					else:
						PIN = ""
						label.text = "Zły PIN"
		elif !pin2 and MessageBus.activepin == 1:
			if signal_name[0] == "PP1":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "1"
					label.text += "1"
			elif signal_name[0] == "PP2":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "2"
					label.text += "2"
			elif signal_name[0] == "PP3":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "3"
					label.text += "3"
			elif signal_name[0] == "PP4":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "4"
					label.text += "4"
			elif signal_name[0] == "PP5":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "5"
					label.text += "5"
			elif signal_name[0] == "PP6":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "6"
					label.text += "6"
			elif signal_name[0] == "PP7":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "7"
					label.text += "7"
			elif signal_name[0] == "PP8":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "8"
					label.text += "8"
			elif signal_name[0] == "PP9":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "9"
					label.text += "9"
			elif signal_name[0] == "PP0":
				if label.text == "Zły PIN":
					label.text = ""
				if PIN.length() <= 3:
					PIN += "0"
					label.text += "0"
			elif signal_name[0] == "PP*":
				PIN = ""
				label.text = ""
			elif signal_name[0] == "PP#":
				if pin2 and MessageBus.activepin == 2:
					if PIN == Good_PIN:
						print(PIN)
						MessageBus.keypadunlocked2 = Good_PIN
						MessageBus.unlockpassword2 = true
						print(self.name)
						MessageBus.canmove2 = true
						self.hide()
					else:
						PIN = ""
						label.text = "Zły PIN"
				elif !pin2 and MessageBus.activepin == 1:
					if PIN == Good_PIN:
						print(PIN)
						MessageBus.keypadunlocked = Good_PIN
						MessageBus.unlockpassword = true
						print(self.name)
						MessageBus.canmove2 = true
						self.hide()
					else:
						PIN = ""
						label.text = "Zły PIN"
