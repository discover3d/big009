extends Node

var ItemsList = Array()

func _ready():
	append_by_path("res://ITEMS/OTHER/")
	append_by_path("res://ITEMS/WEAPON/TWOHANDED/")
	append_by_path("res://ITEMS/WEAPON/ONEHANDED/")
	Glb.ITEMDATABASE = self

func append_by_path(path):
	var directory = Directory.new()
	directory.open(path)
	directory.list_dir_begin()
	var filename = directory.get_next()
	while(filename):
		if not directory.current_is_dir() and ".tres" in filename:
			ItemsList.append(load(path + "%s" % filename))
	
		filename = directory.get_next()

func get_item(ID):
	for Item in ItemsList:
		if Item.Id == ID:
			return Item
	return null
