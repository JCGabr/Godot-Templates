extends Node
class_name EquipmentModule

signal stats_changed(stats: Dictionary)

var head: Equipment
var shoulder: Equipment
var chest: Equipment
var hands: Equipment
var legs: Equipment
var feet: Equipment

var stats: Dictionary[String, float]
const VALID_STATS : Array[String] = ["damage", "defense", "speed"]

func set_equipment(equipment: Equipment) -> Equipment:
	var previous: Equipment = null

	match equipment.type:
		Equipment.Type.HEAD:
			previous = head
			head = equipment
		Equipment.Type.SHOULDER:
			previous = shoulder
			shoulder = equipment
		Equipment.Type.CHEST:
			previous = chest
			chest = equipment
		Equipment.Type.HANDS:
			previous = hands
			hands = equipment
		Equipment.Type.LEGS:
			previous = legs
			legs = equipment
		Equipment.Type.FEET:
			previous = feet
			feet = equipment
		_:
			push_error("[%s]: invalid equipment type %s" % [name, equipment.type])
			return null
	
	add_stats(equipment)
	remove_stats(previous)
	stats_changed.emit(stats)
	return previous

func add_stats(equipment: Equipment) -> void:
	if equipment == null:
		return
	
	for stat in equipment.stats: 
		if stat not in VALID_STATS:
			push_error("[%s]: invalid equipment stat %s" % [name, stat])
			continue
		stats[stat] = stats.get(stat, 0) + equipment.stats[stat]

func remove_stats(equipment: Equipment) -> void:
	if equipment == null:
		return
	
	for stat in equipment.stats:
		if stats.has(stat):
			stats[stat] -= equipment.stats[stat]
