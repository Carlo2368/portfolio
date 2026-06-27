extends Node2D

@onready var line_edit: LineEdit = $"../CanvasLayer/LineEdit"
@onready var text_edit: TextEdit = $"../CanvasLayer/TextEdit"
@onready var path: TextEdit = $"../CanvasLayer/Path"


var lines : Array = []
var wpisane_komendy : Array = [""]
var obecna_pozycja : int = 0
var byla_komenda : bool = true
var user : String = r"C:\Users\User> "
var podawaniehasla = false
@export var wskazówki = []

func _ready() -> void:
	line_edit.grab_focus()
	MessageBus.on_click.connect(_process)
	if MessageBus.Admin:
		user = r"C:\Users\Admin> "
		path.text = r"C:\Users\Admin> "
	lines.append("KokOS wersja 1.07")
	InaczejSieNieDalo()
	lines.append("""Wpisz komendę "pomoc" aby zobaczyć pełną listę komend""")
	InaczejSieNieDalo()

func Refill(x):
	for i in range(x):
		lines.pop_at(0)
	text_edit.clear()
	for i in lines:
		text_edit.text += "\n" + i
	line_edit.clear()
	
func Podpowiedz():
	if byla_komenda:
		if obecna_pozycja < 0:
			obecna_pozycja = 0
		if obecna_pozycja >= len(wpisane_komendy):
			obecna_pozycja = len(wpisane_komendy) - 1
		line_edit.text = wpisane_komendy[-obecna_pozycja]
		byla_komenda = false
		
func InaczejSieNieDalo():
	if len(lines) > 19:
		Refill(1)
	else:
		text_edit.text += "\n" + lines[-1]

func _process(delta: float) -> void:
	if line_edit.has_focus():
		if Input.is_action_just_pressed("StrzałkaWGórę"):
			obecna_pozycja += 1
			byla_komenda = true
			line_edit.clear()
			print(obecna_pozycja)
		elif Input.is_action_just_pressed("StrzałkaWDół"):
			obecna_pozycja -= 1
			byla_komenda = true
			line_edit.clear()
			print(obecna_pozycja)
		Podpowiedz()
	if Input.is_action_just_pressed("Enter"):
		if line_edit.text != "":
			wpisane_komendy.append(line_edit.text)
		if podawaniehasla:
			if line_edit.text.to_lower() == "bardzotrudnehaslo":
				lines.append("Uprawnienia przyznane")
				path.text = r"C:\Users\Admin> "
				user = r"C:\Users\Admin> "
				MessageBus.Admin = true
				podawaniehasla = false
			else:
				lines.append("Niepoprawne hasło")
				podawaniehasla = false
			InaczejSieNieDalo()
		elif line_edit.text.to_lower() == "pomoc":
			lines.append("Oto lista dostępnych komend wraz z wyjaśnieniem:")
			InaczejSieNieDalo()
			lines.append("wyczyść - czyści widok konsoli")
			InaczejSieNieDalo()
			lines.append("zainstaluj [nazwa programu]- instaluje wybrany program")
			InaczejSieNieDalo()
			lines.append("informacje - podaje informacje o komputerze")
			InaczejSieNieDalo()
			lines.append("skan - skanuje komputer w poszukiwaniu zagrożeń")
			InaczejSieNieDalo()
			lines.append("czas - podaje obecny czas")
			InaczejSieNieDalo()
			lines.append("wskazówka - podaje przydatną wskazówkę na temat bezpieczeństwa")
			InaczejSieNieDalo()
			lines.append(":)")
			InaczejSieNieDalo()
			lines.append("uprawnienia administratora - przyznaje uprawnienia administratora, wymaga hasła")
			InaczejSieNieDalo()
			lines.append("wykradnij dane - wykrada dane użytkownika (twoja specjalna funkcja jako wirus)")
			InaczejSieNieDalo()
		elif line_edit.text.to_lower() == "uprawnienia administratora":
			if MessageBus.Admin:
				lines.append("Uprawnienia już wcześniej przyznane")
				InaczejSieNieDalo()
			else:
				lines.append("Podaj hasło")
				InaczejSieNieDalo()
				podawaniehasla = true
		elif line_edit.text.to_lower() == "sv_cheats 1":
			if MessageBus.Cheats:
				lines.append("Widzę, że trzeba po sobie zatrzeć ślady... Cheaty wyłączone")
				MessageBus.Cheats = false
			else:
				lines.append("Tryb deweloperski aktywny, miłej gry ;)")
				MessageBus.Cheats = true
			InaczejSieNieDalo()

		elif line_edit.text.to_lower() == "obejście uprawnienia administratora" and MessageBus.Cheats:
			lines.append("Uprawnienia przyznane")
			MessageBus.Admin = true
			MessageBus.AdminPermission = true
			path.text = r"C:\Users\Admin> "
			user = r"C:\Users\Admin> "
			InaczejSieNieDalo()
		
		elif line_edit.text.to_lower().begins_with("wyślij sygnał") and MessageBus.Cheats:
			if len(line_edit.text.split(" ")) >= 3:
				if line_edit.text.split(" ")[2] != "":
					lines.append('Sygnał "{sygnal}" wysłany'.format({"sygnal":line_edit.text.split(" ")[2]}))
					MessageBus.on_click.emit([line_edit.text.split(" ")[2]])
				else:
					lines.append("Zapomniałeś podać nazwy sygnału...")
			else:
				lines.append("Zapomniałeś podać nazwy sygnału...")
			InaczejSieNieDalo()

		elif line_edit.text.to_lower() == "wyczyść":
			line_edit.clear()
			text_edit.clear()
			lines = []
		elif line_edit.text.to_lower() == "":
			lines.append(user)
			InaczejSieNieDalo()
		elif line_edit.text.to_lower() == ":)":
			lines.append(":)")
			InaczejSieNieDalo()
		elif line_edit.text.to_lower() == "czas":
			var time = Time.get_time_dict_from_system()
			lines.append("%02d:%02d:%02d" % [time.hour, time.minute, time.second])
			InaczejSieNieDalo()
		elif line_edit.text.to_lower() == "skan":
			lines.append("Nie znaleziono zagrożeń...")
			InaczejSieNieDalo()
		elif line_edit.text.to_lower() == "informacje":
			lines.append("OS:  KokOS wersja 1.07")
			InaczejSieNieDalo()
			lines.append("CPU:  NovaCore X7")
			InaczejSieNieDalo()
			lines.append("RAM:  16 Gigabajtów DDR9")
			InaczejSieNieDalo()
			lines.append("GPU:  RTX 8090")
			InaczejSieNieDalo()
			lines.append("Pojemność dysku:  1TB")
			InaczejSieNieDalo()
		elif line_edit.text.to_lower().begins_with("zainstaluj "):
			lines.append("Wystąpił błąd podczas pobirania, spróbój ponownie później...")
			InaczejSieNieDalo()
		elif line_edit.text.to_lower().begins_with("zainstaluj"):
			lines.append("Nie podano nazwy programu do zainstalowania")
			InaczejSieNieDalo()
		elif line_edit.text.to_lower() == "wskazówka":
			lines.append(wskazówki.pick_random())
			InaczejSieNieDalo()
		elif line_edit.text.to_lower() == "wykradnij dane":
			if MessageBus.Admin:
				lines.append("Kopiowanie danych...")
				$"../Timer".start()
			else:
				lines.append("Wymagane uprawnienia administratora")
			InaczejSieNieDalo()
		else:
			lines.append("Komenda nierozpoznana przez system, spróbuj ponownie")
			if len(lines) > 21:
				Refill(1)
			else:
				text_edit.text += "\n" + lines[-1]
		line_edit.clear()

func _on_timer_timeout() -> void:
	lines.append("Dane pomyślnie skopiowane")
	InaczejSieNieDalo()
	$"../Timer2".start()

func _on_timer_2_timeout() -> void:
	lines.append("Rozpoczynanie skewencji ucieczki z komputera...")
	InaczejSieNieDalo()
	$"../Timer3".start()

func _on_timer_3_timeout() -> void:
	MessageBus.scene3 = true
	MessageBus.UnlockedLevels.append("U9")
	get_tree().reload_current_scene()
