extends Node
class_name Level

@export var spawn: Node
@export var data: LevelData

var player: CharacterBody3D

func _ready() -> void:
	assert(spawn != null,"[%s]: invalid spawn" % name)
