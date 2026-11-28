extends Node

@export_category("Character")
@export var body: CharacterBody3D
@export var forward_node: Node3D

@export_category("Attributes")
@export var max_speed: float = 5
@export var acceleration: float = 25
@export var deceleration: float = 10
@export var jump_force: float = 10

var move_input: Vector2 = Vector2.ZERO

var _local_grip: float = 1

#region methods 

func _gravity(delta: float) -> void:
	if not body.is_on_floor():
		body.velocity += body.get_gravity() * delta

func _jump() -> void:
	if body.is_on_floor() and Input.is_action_just_pressed("ui_accept"):
		body.velocity.y = jump_force
	
func _move(delta: float) -> void:
	var direction: Vector3 = Basis(Vector3.UP, forward_node.global_rotation.y) * Vector3(move_input.x, 0, move_input.y)

	var target_vector: Vector3 = direction * max_speed
	var horizontal_velocity: Vector3 = Vector3(body.velocity.x, 0, body.velocity.z)
	if move_input.is_zero_approx():
		horizontal_velocity = horizontal_velocity.move_toward(Vector3.ZERO, delta * deceleration * _local_grip)
	else:
		horizontal_velocity = horizontal_velocity.move_toward(target_vector, delta * acceleration * _local_grip)
	body.velocity.x = horizontal_velocity.x
	body.velocity.z = horizontal_velocity.z

#endregion

#region signals

func _on_grip_changed(value: float) -> void:
	_local_grip = value

#endregion

func _ready() -> void:
	assert(body != null, "[%s]: invalid body" % name)
	
	if max_speed <= 0:
		push_warning("[%s]: max_speed is 0 or less" % name)
	if acceleration <= 0:
		push_warning("[%s]: acceleration is 0 or less" % name)
	if deceleration <= 0:
		push_warning("[%s]: deceleration is 0 or less" % name)
	
	if forward_node == null:
		push_warning("[%s]: invalid forward_node" % name)
		forward_node = body

func _physics_process(delta: float) -> void:
	move_input = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	_gravity(delta)
	_jump()
	_move(delta)
	
	body.move_and_slide()
