extends Control

var Item

func get_drag_data(_position):
	var preview = TextureRect.new()
	preview.texture = Item.item_reference.icon
	set_drag_preview(preview)
	return Item
	
