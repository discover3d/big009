extends Node

var UI_OPT
var PLAYER
var LEVEL1
var ITEMDATABASE
var INVENTORY

var damaged_objects = []

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

# warning-ignore:unused_argument
func _process(delta):
	if Input.is_physical_key_pressed(KEY_ALT):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	else:
		Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)


