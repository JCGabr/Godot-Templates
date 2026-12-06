extends Node
class_name InventoryModule

signal inventory_initialized(slots: int)
signal slot_changed(new_item: Item, old_item: Item, index: int)

@export var inventory: Array[Item]
@export var max_slots_inventory: int = 5

func set_item(item: Item, index: int = -1) -> Item:
	if index == -1:
		for i in range(max_slots_inventory):
			if inventory[i] == null:
				inventory[i] = item
				slot_changed.emit(item, null, i)
				return null
		
	if index >= inventory.size() or index < 0:
		return item
	
	if inventory[index] != null:
		var to_return: Item = inventory[index]
		inventory[index] = item
		slot_changed.emit(item, to_return, index)
		return to_return
	
	inventory[index] = item
	slot_changed.emit(item, null, index)
	return null

func _ready() -> void:
	inventory.resize(max_slots_inventory)
	inventory_initialized.emit(max_slots_inventory)
