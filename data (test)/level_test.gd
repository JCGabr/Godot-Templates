extends Level
#class_name Tutorial

func _ready() -> void:
	super()
	_spawn_player()

func _spawn_player() -> void:
	if _data == null or _data.player == null or not _data.player.can_instantiate():
		push_error("[%s]: invalid level data" % name)
		return
	player = _data.player.instantiate()
	spawn.add_child(player)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("w"):
		player.get_node("Move").apply_force(Vector3(1,1,0),10)
		
