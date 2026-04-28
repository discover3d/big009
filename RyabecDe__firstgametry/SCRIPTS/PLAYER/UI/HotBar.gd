extends Control

var Hided = false

onready var Slots = {
	1:$HotContainer/Container1,
	2:$HotContainer/Container2,
	3:$HotContainer/Container3
	
}

func _ready():
	pass

func _process(delta):
	if $"../..".State_RightHand:
		$HandContainer/ScrollContainer6.Item = $"../..".State_RightHand
		$HandContainer/ScrollContainer6/TextureRect/Icon.texture = $"../..".State_RightHand.item_reference.icon
	else:
		$HandContainer/ScrollContainer6.default()

func set_slot(set_number,dis_number):
	Slots[dis_number].disable()
	Slots[set_number].enable()
	
func hide():
	$AnimationPlayer.play("disappear")
	#yield($AnimationPlayer, "animation_finished")
	Hided = true

func show():
	$AnimationPlayer.play_backwards("disappear")
	yield($AnimationPlayer, "animation_finished")
	Hided = false
	
func is_hided():
	return Hided
