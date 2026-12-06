@abstract
extends Resource
class_name Ability

@export var cooldown: float

@abstract func active(player: Player) -> void
