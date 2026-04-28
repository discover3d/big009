extends Button

var loginmenu = load("res://Scenes/loginmenu.tscn")
var regmenu = load("res://Scenes/regmenu.tscn")
var aumenu = load("res://Scenes/aumenu.tscn")
var categories = load("res://Scenes/categories.tscn")


func _process(_delta):
	if self.is_pressed():
		if self.name=="#LogInButton":
			get_tree().change_scene_to_packed(loginmenu)
		elif self.name=="#Back":
			get_tree().change_scene_to_packed(aumenu)
		elif self.name=="#SignUpButton":
			get_tree().change_scene_to_packed(regmenu)
		elif self.name=="#GuestButton":
			Global.SelectedRole = "Guest"
			get_tree().change_scene_to_packed(categories)
		elif self.name=="#ExitButton":
			get_tree().quit()
		
