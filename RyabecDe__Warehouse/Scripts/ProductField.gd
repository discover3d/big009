extends Button

var product : Product
var productinfo = load("res://Scenes/ProductForm.tscn")


func _process(delta):
	if self.is_pressed():
		Global.SelectedProduct = product
		get_tree().change_scene_to_packed(productinfo)
