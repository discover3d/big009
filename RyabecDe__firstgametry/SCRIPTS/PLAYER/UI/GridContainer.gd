extends GridContainer

func _ready():
	Glb.INVENTORY = self

func update_inventory(inventory):
	for c in self.get_children():
		self.remove_child(c)
		c.queue_free()
	var i=0
	for item in inventory.get_items():
		if item.item_reference.Id != "coin":
			var item_background = ColorRect.new()
			item_background.color = "5acccccc"
			item_background.size_flags_horizontal = SIZE_EXPAND_FILL
			item_background.rect_min_size.y = 60
			add_child(item_background)
			
			var icon_background = TextureRect.new()
			icon_background.texture = load("res://TEXTURES/UI/SLOTS/ItemSlot.png")
			icon_background.stretch_mode = TextureRect.STRETCH_SCALE_ON_EXPAND
			icon_background.expand = true
			icon_background.rect_min_size.x=60
			icon_background.rect_min_size.y=60
			get_child(i).add_child(icon_background)
			
			var item_icon = TextureRect.new()
			item_icon.texture = item.item_reference.icon
			item_icon.set_script(load("res://SCRIPTS/PLAYER/UI/ItemChoice.gd"))
			item_icon.Item = item
			item_icon.stretch_mode = TextureRect.STRETCH_KEEP_CENTERED
			item_icon.rect_min_size.x=60
			item_icon.rect_min_size.y=60
			var dmg=item.item_reference.Damage
			var wht=item.item_reference.Weight
			item_icon.hint_tooltip = "Damage: "+str(dmg)+" | Weight: "+str(wht)
			get_child(i).add_child(item_icon)
			
			var item_label = Label.new()
			item_label.theme=load("res://SCENES/PLAYER/UI/FontTheme.tres")
			var Slot = "<"+str(item.InSlot)+">" if item.InSlot!=null else ""
			if item.Amount > 1:
				item_label.text = item.item_reference.Name + " (%s) " % item.Amount + Slot
			else:
				item_label.text = item.item_reference.Name+" "+Slot
			item_label.margin_left = 65
			item_label.margin_top = 25
			item_label.set_script(load("res://SCRIPTS/PLAYER/UI/ItemChoice.gd"))
			item_label.Item = item
			get_child(i).add_child(item_label)
			i+=1
			
			#if item.InSlot == "Right Hand":
				#../Dimming/
			#	$"../../Hands/ScrollContainer6".drop_data(null,item)
			#if item.InSlot == "Left Hand":
				#../Dimming/
			#	$"../../Hands/ScrollContainer7".drop_data(null,item)
		else:
			$"../../Cash".text = str(item.Amount)

