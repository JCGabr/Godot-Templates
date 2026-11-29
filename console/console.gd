extends Control

@export var line_edit: LineEdit
@export var logs: VBoxContainer

#region methods

func _create_log(msg: String, is_error: bool = false) -> void:
	var log_label: Label = Label.new()
	if is_error:
		push_error("[%s]: %s" % [name, msg])
		log_label.add_theme_color_override("font_color",Color.RED)
	else:
		print_rich("[color=green][%s]:[/color] %s" % [name, msg])
		log_label.add_theme_color_override("font_color",Color.GREEN)
	
	log_label.text = "[Console]: " + msg
	logs.add_child(log_label)
	if logs.get_child_count() > 5:
		logs.get_child(0).queue_free()

#endregion

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("toggle_console"):
		visible = !visible

func _on_line_edit_text_submitted(new_text: String) -> void:
	var words: PackedStringArray = new_text.split(" ")
	if words.is_empty():
		return
	
	match words[0]:
		"change_level":
			if words.size() < 2:
				_create_log("Missing argument for change_level", true)
				return

			var level_id: String = words[1]
			if LevelManager.to_level(level_id):
				_create_log("Level changed to \"%s\"" % level_id)
			else:
				_create_log("Level \"%s\" changed not found" % level_id, true)
				return
		_:
			_create_log("Unknown command \"%s\"" % words[0], true)
			return
	
	line_edit.clear()
