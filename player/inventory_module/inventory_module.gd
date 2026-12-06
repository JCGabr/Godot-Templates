extends Node
class_name InventoryModule

@export var inventory: Array[Item]
@export var max_slots_inventory: int = 10

func set_item(item: Item, index: int = -1) -> Ability:
	if index == -1:
		for i in range(max_slots_inventory):
			if inventory[i] == null:
				inventory[i] = item
				return null
		
	if index >= inventory.size() or index <= 0:
		return item
	
	if inventory[index] != null:
		var to_return: Ability = inventory[index]
		inventory[index] = item
		return to_return
	
	inventory[index] = item
	return null

func _ready() -> void:
	inventory.resize(max_slots_inventory)
