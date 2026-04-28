extends Panel

var categories = load("res://Scenes/categories.tscn")

func _process(_delta):
	if $"VBoxContainer/#Continue".is_pressed():
		$VBoxContainer/ErrorLabel.text = ''
		var dir = DirAccess.open("Users")
		dir.list_dir_begin()
		var file = dir.get_next()
		while file != "":
			var resource = ResourceLoader.load("Users/"+file)
			if resource != null:
				if resource.Login == $"VBoxContainer/#Login".text:
					if resource.Password==$"VBoxContainer/#Password".text:
						Global.User = resource
						Global.SelectedRole=Global.User.Role
						get_tree().change_scene_to_packed(categories)
						break
					else:
						$VBoxContainer/ErrorLabel.text = "Неверный логин или пароль!"
						break
			file = dir.get_next()
