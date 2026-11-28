extends Node

signal ground_grip_changed(value: float)

@export var body: CharacterBody3D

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
	if not body.is_on_floor():
		return
	
	for i in body.get_slide_collision_count():
		var collision: KinematicCollision3D = body.get_slide_collision(i)
		var collider: Object = collision.get_collider()
		
		if collider is Surface:
			ground_grip = collider.grip

#endregion

func _ready() -> void:
	assert(body != null, "[%s]: invalid body" % name)

func _physics_process(_delta: float) -> void:
	_get_ground()
