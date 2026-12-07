extends Node
class_name EquipmentModule

signal stats_changed(stats: Dictionary)
signal inventory_initialized(slots: int)
signal slot_changed(new_item: Item, index: int)

var head: Equipment
var shoulder: Equipment
var chest: Equipment
var hands: Equipment
var legs: Equipment
var feet: Equipment

var stats: Dictionary[String, float] = {}
const VALID_STATS: Array[String] = ["damage", "defense", "speed"]
const SLOT_TYPES = [Equipment.Type.HEAD, Equipment.Type.SHOULDER,
	Equipment.Type.CHEST, Equipment.Type.HANDS, Equipment.Type.LEGS,
	Equipment.Type.FEET]

func get_slot_count() -> int:
	return SLOT_TYPES.size()

func get_item(index: int) -> Item:
	match index:
		0: return head
		1: return shoulder
		2: return chest
		3: return hands
		4: return legs
		5: return feet
	return null

func can_set_item(item: Item, index: int) -> bool:
	if index < 0 or index >= get_slot_count():
		return false
	return item == null or (item is Equipment and item.type == SLOT_TYPES[index])

func set_item(item: Item, index: int) -> void:
	if not can_set_item(item, index):
		return
	var previous : Equipment = get_item(index) as Equipment
	var equipment : Equipment = item as Equipment
	if previous == equipment:
		return
	match index:
		0: head = equipment
		1: shoulder = equipment
		2: chest = equipment
		3: hands = equipment
		4: legs = equipment
		5: feet = equipment
	remove_stats(previous)
	add_stats(equipment)
	stats_changed.emit(stats)
	slot_changed.emit(equipment, index)

func set_equipment(equipment: Equipment) -> Equipment:
	if equipment == null:
		return null
	var index : int = SLOT_TYPES.find(equipment.type)
	if index == -1:
		push_error("[%s]: invalid equipment type %s" % [name, equipment.type])
		return null
	var previous : Equipment = get_item(index) as Equipment
	set_item(equipment, index)
	return previous

func add_stats(equipment: Equipment) -> void:
	if equipment == null:
		return
	for stat in equipment.stats:
		if stat not in VALID_STATS:
			push_error("[%s]: invalid equipment stat %s" % [name, stat])
			continue
		stats[stat] = stats.get(stat, 0.0) + equipment.stats[stat]

func remove_stats(equipment: Equipment) -> void:
	if equipment == null:
		return
	for stat in equipment.stats:
		if stats.has(stat):
			stats[stat] -= equipment.stats[stat]

func _ready() -> void:
	inventory_initialized.emit(get_slot_count())
