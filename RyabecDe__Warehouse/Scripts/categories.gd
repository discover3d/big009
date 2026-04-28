extends Control

func _process(_delta):
	if not $Timer.time_left:
		var categories = []
		var parrent_node=get_node("/root/Control/#BackgroundColor/ScrollContainer/GridContainer")
		for child_node in parrent_node.get_children():
			parrent_node.remove_child(child_node)
			child_node.queue_free()
		var dir = DirAccess.open("Products/")
		dir.list_dir_begin()
		var file = dir.get_next()
		while file != "":
			var resource = ResourceLoader.load("Products/"+file)
			if resource != null:
				if resource.Category not in categories:
					categories.append(resource.Category)
			else:
				break
			file = dir.get_next()
		for i in categories:
			showcategory(i)
		$Timer.start()

func showcategory(nodename):
	var new_node = load("res://Scenes/CategoryField.tscn").instantiate()
	new_node.find_child("Category").text = nodename
	get_node("/root/Control/#BackgroundColor/ScrollContainer/GridContainer").add_child(new_node)
