extends CollisionShape2D

func _ready():
	pass

func _process(delta):
	for i in $"..".get_overlapping_areas():
				i.get_parent().reduse_hp(9999999999)
