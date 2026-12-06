@abstract
extends Item
class_name Ability

@export var cooldown: float

@abstract func set_up(player: Player) -> void
@abstract func active() -> void
