extends CanvasLayer

onready var Anim=$AnimationPlayer
var ACTIVE = false

func _unhandled_input(event):
	if event is InputEventKey and ACTIVE:
		var list = [KEY_ESCAPE]
		if event.scancode in list:
			get_tree().paused = false
			Anim.play_backwards("appear")
			ACTIVE = false
			yield($AnimationPlayer, "animation_finished")
			visible = false

func appear():
	visible = true
	ACTIVE = true
	Anim.play("appear")
