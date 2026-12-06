extends Level
#class_name Tutorial

func _ready() -> void:
	super()
	_spawn_player()

func _spawn_player() -> void:
	if data == null or data.player == null or not data.player.can_instantiate():
		push_error("[%s]: invalid level data" % name)
		return
	player = data.player.instantiate()
	spawn.add_child(player)
