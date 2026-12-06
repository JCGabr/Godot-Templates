extends Node
class_name AbilityHandler

@export var input_buffer: InputBuffer
@export var player: Player

var max_abilities: int = 5
var abilities: Array[AbilityData]

func set_ability(index: int, ability_data: AbilityData) -> AbilityData:
	if index >= abilities.size() or index <= 0:
		return ability_data
	
	if abilities[index] != null:
		var to_return: AbilityData = abilities[index]
		abilities[index] = ability_data
		return to_return
	
	abilities[index] = ability_data
	return null

func _ready() -> void:
	abilities.resize(max_abilities)

func _process(_delta: float) -> void:
	for i in range(5):
		var key: String = "%s" % [i+1]
		if input_buffer.has_action(key) and abilities[i] != null:
			abilities[i].active(player)
