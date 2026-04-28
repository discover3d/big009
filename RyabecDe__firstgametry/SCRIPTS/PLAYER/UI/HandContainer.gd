extends ScrollContainer

var Engaged = false
var DefaultIcon = preload("res://TEXTURES/UI/SLOTS/Hand.png")
var Item = null


func _ready():
	default()
# warning-ignore:return_value_discarded

func default():
	set_icon(DefaultIcon)

func set_icon(texture):
	if not Engaged:
		$TextureRect/Icon.texture = texture
		
func enable():
	$TextureRect/TextureRect2.visible = true
func disable():
	$TextureRect/TextureRect2.visible = false

func get_drag_data(_position):
	if Engaged:
		Item.InSlot = null
		Item = null
		Glb.PLAYER._on_player_inventory_changed()
		Engaged = false
		set_icon(DefaultIcon)
		Glb.PLAYER.State_RightHand = null
		return null

#func set_item(data):

# warning-ignore:unused_argument
func can_drop_data(position, data):
	return data

func drop_data(_position, data):
	if not Engaged:
		Engaged = true
		if data.item_reference.Type == "Weapon":
			Item = data
			Item.InSlot = hint_tooltip
			set_icon(Item.item_reference.icon)
			Glb.PLAYER._on_player_inventory_changed()
			Glb.PLAYER.State_RightHand = Item
	else:
		return
