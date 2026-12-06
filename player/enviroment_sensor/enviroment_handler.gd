extends ShapeCast3D
class_name EnviromentHandler

signal ground_grip_changed(value: float)

var ground_grip: float = 0.65:
	set(value):
		if value != ground_grip:
			if value > 2 or value <= 0:
				push_error("[%s]: tried to set value %s, out of range grip" % [name, value]) 
				return
			ground_grip = value
			ground_grip_changed.emit(value)

#region methods

func _get_ground() -> void:
	if not is_colliding():
		ground_grip = 1
	
	for i in get_collision_count():
		var collider: = get_collider(i)
		if collider is Surface:
			ground_grip = collider.grip
	

#endregion

func _physics_process(_delta: float) -> void:
	_get_ground()
