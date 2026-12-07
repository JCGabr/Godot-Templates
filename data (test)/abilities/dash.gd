extends Ability
class_name Dash

var movement_module: MovementModule
var camera_module: CameraModule

@export var force: float = 20

func set_up(player: Player) -> void:
	for i in player.modules:
		if i is MovementModule:
			movement_module = i
		if i is CameraModule:
			camera_module = i

func active() -> void: 
	movement_module.apply_force(-camera_module.global_basis.z ,force)
