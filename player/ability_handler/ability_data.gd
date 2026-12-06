@abstract
extends Resource
class_name AbilityData

@export var cooldown: float

@abstract func active(player: Node) -> void
