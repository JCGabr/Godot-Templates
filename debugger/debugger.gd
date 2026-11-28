extends Node
#class_name Debugger

var is_active: bool = false

func _ready() -> void:
	var args: PackedStringArray = OS.get_cmdline_user_args()
	if not args.is_empty():
		is_active = true
	
	var level_arg_index: int = args.find("--level")
	if level_arg_index != -1:
		var level_arg_value: String = args.get(level_arg_index + 1)
		if not level_arg_value.is_empty():
			print_rich("[color=green][%s]:[/color] Level changed to %s" % [name, level_arg_value])
			LevelManager.to_level(level_arg_value)
		else:
			push_error("[%s]: missing argument for --level" % name)
