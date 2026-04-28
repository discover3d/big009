extends Panel


func _process(delta):
	get_viewport().set_input_as_handled()
	set_process_unhandled_input(true)
	set_focus_mode(Control.FOCUS_ALL)
	if $VBoxContainer/Button.is_pressed():
		$"../AnimationPlayer".play_backwards("popup_show")
		$"../ColorRect".visible = false
	if Global.SelectedRole=="Buyer":
