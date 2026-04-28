extends Control

func _ready():
	var parrent_node=get_node("/root/Control/#BackgroundColor/ScrollContainer/VBoxContainer")
	for child_node in parrent_node.get_children():
		parrent_node.remove_child(child_node)
		child_node.queue_free()
	var dir = DirAccess.open("Products/")
	dir.list_dir_begin()
	var file = dir.get_next()
	while file != "":
		var resource = ResourceLoader.load("Products/"+file)
		if resource != null:
			showproduct(resource)
		else:
			break
		file = dir.get_next()

func showproduct(src):
	var new_node = load("res://Scenes/ProductField.tscn").instantiate()
	new_node.find_child("ProductName").text = src.Name
	new_node.find_child("Producer").text = src.Producer
	new_node.find_child("Price").text = str(src.Price)+" грн"
	new_node.product = src
	get_node("/root/Control/#BackgroundColor/ScrollContainer/VBoxContainer").add_child(new_node)
