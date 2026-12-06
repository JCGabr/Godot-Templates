extends Node
class_name InputBufferModule

@export var buffer_max_time: float = 0.15 

var _buffer: Dictionary[String, float]

func _capture() -> void:
	if Input.is_action_just_pressed("space"):
		_buffer["space"] = Time.get_ticks_msec() / 1000.0
	
	for i in range(5):
		var key: String = "%s" % [i+1]
		if Input.is_action_just_pressed(key):
			_buffer[key] = Time.get_ticks_msec() / 1000.0

func has_action(action: String) -> bool:
	if not _buffer.has(action):
		return false
	else:
		if buffer_max_time < Time.get_ticks_msec() / 1000.0 - _buffer[action]:
			_buffer.erase(action)
			return false
		_buffer.erase(action)
		return true

func _process(_delta: float) -> void:
	_capture()
