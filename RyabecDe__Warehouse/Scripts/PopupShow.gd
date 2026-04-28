extends TextureRect

func _ready():
	set_process_input(true)
	$"../../Popup".visible=false


func _input(event):
	if event.is_action_pressed("click"):
		if Rect2(position, size).has_point(get_global_mouse_position()):
			$"../../AnimationPlayer".play("popup_show")
			$"../../ColorRect".visible=true
