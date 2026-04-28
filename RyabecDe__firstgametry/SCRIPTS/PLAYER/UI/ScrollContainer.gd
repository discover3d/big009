extends ScrollContainer

var Engaged = false

func _ready():
	set_icon(null)

func set_icon(texture):
	if not is_engaged():
		$TextureRect/Icon.texture = texture
func enable():
	$TextureRect/TextureRect2.visible = true
func disable():
	$TextureRect/TextureRect2.visible = false
func is_engaged():
	return Engaged

func can_drop_data(_position, data):
	return data

func drop_data(_position, data):
	var type = data.item_reference.Type
	if type == "Usable":
		set_icon(data.item_reference.icon)
	else:
		return
