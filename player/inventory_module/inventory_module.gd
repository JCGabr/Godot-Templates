extends Node
class_name InventoryModule

signal inventory_initialized(slots: int)
signal slot_changed(new_item: Item, index: int)

@export var inventory: Array[Item]
@export var max_slots_inventory: int = 5

func add_item(item: Item) -> bool:
	var index : int = inventory.find(null)
	if index == -1:
		return false
	inventory[index] = item
	slot_changed.emit(item, index)
	return true

func swap_items(from_index: int, to_index: int) -> void:
	if from_index == to_index:
		return
	if from_index < 0 or from_index >= inventory.size():
		return
	if to_index < 0 or to_index >= inventory.size():
		return

	var item_from: Item = inventory[from_index]
	var item_to: Item = inventory[to_index]

	inventory[from_index] = item_to
	inventory[to_index] = item_from

	slot_changed.emit(item_to, from_index)
	slot_changed.emit(item_from, to_index)

func _ready() -> void:
	inventory.resize(max_slots_inventory)
	inventory_initialized.emit(max_slots_inventory)

func get_item(index: int) -> Item:
	if index < 0 or index >= inventory.size():
		return null
	return inventory[index]

func can_set_item(_item: Item, index: int) -> bool:
	return index >= 0 and index < inventory.size()

func set_item(item: Item, index: int) -> void:
	if not can_set_item(item, index):
		return
	inventory[index] = item
	slot_changed.emit(item, index)

func get_slot_count() -> int:
	return inventory.size()
