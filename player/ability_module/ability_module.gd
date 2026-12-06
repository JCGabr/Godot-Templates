extends Node
class_name AbilityModule

@export var input_buffer: InputBufferModule
@export var player: Player

var max_abilities: int = 5
var abilities: Array[Ability]

func set_ability(ability: Ability, index: int = -1) -> Ability:
	if index == -1:
		for i in range(max_abilities):
			if abilities[i] == null:
				abilities[i] = ability
				ability.set_up(player)
				return null
		
	if index >= abilities.size() or index <= 0:
		return ability
	
	if abilities[index] != null:
		var to_return: Ability = abilities[index]
		abilities[index] = ability
		return to_return
	
	abilities[index] = ability
	ability.set_up(player)
	return null

func _ready() -> void:
	abilities.resize(max_abilities)
	set_ability(Dash.new())

func _process(_delta: float) -> void:
	for i in range(5):
		var key: String = "%s" % [i+1]
		if input_buffer.has_action(key) and abilities[i] != null:
			abilities[i].active()
