extends Resource

signal inventory_changed

export var _Items = Array() setget set_items, get_items

func get_items():
	return _Items

func set_items(Items):
	_Items = Items
	emit_signal("inventory_changed")
	
func remove_item(ID, Amount): #1
	if Amount <=0:
		return
	var remaining_Amount = Amount
	
	var item = Glb.ITEMDATABASE.get_item(ID)
	
	for index in range(_Items.size()):
		if remaining_Amount == 0:
			break
		var inventory_item = _Items[index]
		if inventory_item.item_reference.Id == item.Id:
			remaining_Amount = inventory_item.Amount - Amount #1 - 1 = 0
			inventory_item.Amount -= Amount #0
			print(inventory_item.Amount)
			if inventory_item.Amount <= 0: #true
				print(index) # to prof
				
				_Items.remove(index) # СХУЯЛИ ТЫ НИХУЯ НЕ УДАЛЯЕШЬ БЛЯДОТА ЕБУЧАЯ
	emit_signal("inventory_changed")
	# Я в ахуе. Эта хуйня просто ни пизды не делает
	# АХУЕТЬ ЭТА ПИЗДА ВООБЩЕ НАОБОРОТ ЕГО ДОБАВИЛО ЭТО ПИЗДЕЦ КАКОЙ то
	
func add_item(ID, Amount):
	if Amount <= 0:
		return
	var item = Glb.ITEMDATABASE.get_item(ID)
	if not item:
		return
		
	var remaining_Amount = Amount
	var MaxStack = item.MaxStack if item.Stackable else 1
	
	if item.Stackable:
		for index in range(_Items.size()):
			if remaining_Amount == 0:
				break
			var inventory_item = _Items[index]
			
			if inventory_item.item_reference.Id != ID:
				continue
			if inventory_item.Amount < MaxStack:
				var original_Amount = inventory_item.Amount
				inventory_item.Amount = min(original_Amount+remaining_Amount, MaxStack)
				remaining_Amount -= inventory_item.Amount - original_Amount
	while remaining_Amount > 0:
		var new_item = {
			item_reference = item,
			Amount = min(remaining_Amount, MaxStack),
			InSlot = null
		}
		_Items.append(new_item)
		remaining_Amount -= new_item.Amount
		
	emit_signal("inventory_changed")
