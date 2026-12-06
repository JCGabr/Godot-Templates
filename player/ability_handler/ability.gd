@abstract
extends Resource
class_name Ability

@export var cooldown: float

@abstract func set_up(player: Player) -> void
@abstract func active() -> void
