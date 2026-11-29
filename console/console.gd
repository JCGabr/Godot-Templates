extends Control

@export var line_edit: LineEdit

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_console"):
		visible = !visible

func _on_line_edit_text_submitted(new_text: String) -> void:
	var words: PackedStringArray = new_text.split(" ")
	if words.is_empty():
		return
	
	if(words[0] == "change_level"):
		if words.size() < 2:
			push_error("[%s]: missing argument for change_level" % name)
		var level_id: String = words[1]
		print_rich("[color=green][%s]:[/color] Level changed to \"%s\"" % [name, level_id])
		LevelManager.to_level(level_id)
	else:
		push_error("[%s]: unknown command \"%s\"" % [name, words[0]])
	
	line_edit.clear()
