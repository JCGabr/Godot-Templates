extends Node
class_name Level

@export var spawn: Node

var _data: LevelData

var player: CharacterBody3D

func _ready() -> void:
	assert(spawn != null,"[%s]: invalid spawn" % name)

func setup(data: LevelData) -> void:
	_data = data
