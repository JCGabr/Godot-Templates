extends Node
#class_name LevelManager

@export var container: Node
@export_dir var levels_directory: String

var current_level: Level

func _ready() -> void:
	assert(container != null,"[%s]: invalid container" % name)
	assert(not levels_directory.is_empty(),"[%s]: invalid level directory" % name)


func to_level(id: StringName) -> bool: 
	var level: Level = load_level(id)
	if level == null:
		push_error("[%s]: invalid level" % name)
		return false
	
	current_level = level
	for child in container.get_children():
		child.queue_free()
	
	container.add_child(current_level)
	return true

func load_level(id: StringName) -> Level:
	var path: String = levels_directory.path_join("%s_data.tres" % id)
	if not ResourceLoader.exists(path):
		push_error("[%s]: invalid level data path" % name)
		return null
	
	var level_resource: LevelData = load(path) as LevelData
	if level_resource == null or level_resource.scene == null or not level_resource.scene.can_instantiate():
		push_error("[%s]: invalid level data" % name)
		return null
	
	var level: Level = level_resource.scene.instantiate() as Level
	if level == null:
		push_error("[%s]: invalid level" % name)
		return null
	
	level.setup(level_resource)
	return level
