extends Button

var guest = load("res://Scenes/guestproducts.tscn")
var buyer = load("res://Scenes/buyerproducts.tscn")

func _process(_delta):
	if self.is_pressed():
		if Global.SelectedRole == "Guest":
			get_tree().change_scene_to_packed(guest)
		elif Global.SelectedRole == "Buyer":
			get_tree().change_scene_to_packed(buyer)
	
