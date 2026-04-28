extends Panel

func _ready():
	$VBoxContainer/Label.text = Global.User.Name
	$VBoxContainer/Label2.text = Global.User.Surname
	$VBoxContainer/Label3.text = Global.User.Fatherhood
	$VBoxContainer/Label4.text = Global.User.Telephone
	$VBoxContainer/Label5.text = Global.User.Email

func _process(delta):
	get_viewport().set_input_as_handled()
	set_process_unhandled_input(true)
	set_focus_mode(Control.FOCUS_ALL)
	if $VBoxContainer/Button.is_pressed():
		self.visible = false
		$"../ColorRect".visible = false
