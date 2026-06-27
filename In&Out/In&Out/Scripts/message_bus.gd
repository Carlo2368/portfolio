extends Node

signal on_click(signal_name)
signal game1(signal_name)
signal damage(signal_name)
signal See(lista)
var UnlockedLevels : Array = []
var FirstTimeStartingGame : bool = true
var Admin : bool = false
var AdminPermission : bool = false
var Cheats : bool = false
var CheckPointNumber : Vector2 = Vector2.ZERO
var num : int = 1
var died = false
var canmove = false
var deathstate = false
var keypadunlocked = ""
var keypadunlocked2 = ""
var canmove2 = true
var die2 = false
var wait = true
var unlockpassword = false
var unlockpassword2 = false
var unlockpasswordfile = false
var currentlevel : int = 1
var scene3 : bool = false
var activepin = 1
var soundfirsttime = true
