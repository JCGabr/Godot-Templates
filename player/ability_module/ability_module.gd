extends Node
class_name AbilityModule

signal inventory_initialized(slots: int)
signal slot_changed(new_item: Item, index: int)

@export var input_buffer: InputBufferModule
@export var player: Player

var max_abilities: int = 5
var abilities: Array[Ability]


func get_slot_count() -> int:
	return abilities.size()


func get_item(index: int) -> Item:
	if index < 0 or index >= abilities.size():
		return null

	return abilities[index]


func can_set_item(item: Item, index: int) -> bool:
	if index < 0 or index >= abilities.size():
		return false

	return item == null or item is Ability


func set_item(item: Item, index: int) -> void:
	if not can_set_item(item, index):
		return

	var ability : Ability = item as Ability
	if abilities[index] == ability:
		return

	abilities[index] = ability
	if ability != null:
		ability.set_up(player)

	slot_changed.emit(ability, index)


func set_ability(ability: Ability, index: int = -1) -> Ability:
	if index == -1:
		index = abilities.find(null)

	if not can_set_item(ability, index):
		return ability

	var previous: Ability = abilities[index]

	set_item(ability, index)

	return previous


func swap_items(from_index: int, to_index: int) -> void:
	if from_index == to_index:
		return

	if from_index < 0 or from_index >= abilities.size():
		return

	if to_index < 0 or to_index >= abilities.size():
		return

	var item_from: Ability = abilities[from_index]
	var item_to: Ability = abilities[to_index]

	abilities[from_index] = item_to
	abilities[to_index] = item_from

	slot_changed.emit(item_to, from_index)
	slot_changed.emit(item_from, to_index)


func _ready() -> void:
	abilities.resize(max_abilities)
	inventory_initialized.emit(get_slot_count())


func _process(_delta: float) -> void:
	for i in range(abilities.size()):
		var key: String = "%s" % [i + 1]

		if input_buffer.has_action(key) and abilities[i] != null:
			abilities[i].active()
