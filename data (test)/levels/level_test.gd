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
	
	for i in player.modules:
		if i is InventoryModule:
			var e: Equipment = Equipment.new()
			e.stats = {"speed":10}
			e.type = Equipment.Type.HEAD
			e.id = "Helmet"
			
			var d: Ability = Dash.new()
			d.id = "dash"
			d.force = 10
			i.add_item(e)
			i.add_item(d)
