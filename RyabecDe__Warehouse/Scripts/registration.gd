extends Panel

var aumenu = load("res://Scenes/aumenu.tscn")

func _process(_delta):
	if $"VBoxContainer/#Continue".is_pressed():
		$VBoxContainer/ErrorLabel.text=''
		var Person = Autorized.new()
		var dir = DirAccess.open("Users")
		dir.list_dir_begin()
		var file = dir.get_next()
		while file != "":
			var resource = ResourceLoader.load("Users/"+file)
			if resource != null:
				if resource.Login == $"VBoxContainer/GridContainer/#Login".text:
					$VBoxContainer/ErrorLabel.text = "Такой логин уже существует!"
					break
				else:
					if $"VBoxContainer/GridContainer/#Password".text==$"VBoxContainer/GridContainer/#ConPassword".text:
						Person.Name = $"VBoxContainer/GridContainer/#Name".text
						Person.Surname = $"VBoxContainer/GridContainer/#Surname".text
						Person.Fatherhood = $"VBoxContainer/GridContainer/#Fatherhood".text
						Person.Telephone = $"VBoxContainer/GridContainer/#Telephone".text
						Person.Email = $"VBoxContainer/GridContainer/#Email".text
						Person.Login = $"VBoxContainer/GridContainer/#Login".text
						Person.Password = $"VBoxContainer/GridContainer/#Password".text
						Person.Role = "Buyer"
						if $"VBoxContainer/GridContainer/#Password".text !="":
							var file_path = "Users/"+Person.Login+".tres"
							ResourceSaver.save(Person,file_path)
							get_tree().change_scene_to_packed(aumenu)
						else:
							$VBoxContainer/ErrorLabel.text = "Введите пароль!"
					else:
						$VBoxContainer/ErrorLabel.text = "Пароли не совпадают!"
					break
