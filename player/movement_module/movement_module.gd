extends Node
class_name MovementModule

@export_group("Dependency")
@export var input_buffer: InputBufferModule

@export_group("Character")
@export var body: CharacterBody3D
@export var forward_node: Node3D

@export_group("Attributes")
@export var max_speed: float = 5
@export var acceleration: float = 25
@export var deceleration: float = 10
@export var jump_force: float = 10

var move_input: Vector2 = Vector2.ZERO

var _local_grip: float = 1
var _bonus_speed: float = 0
var _bonus_acceleration: float = 0
var _bonus_deceleration: float = 0

var _vertical_velocity: Vector3 = Vector3.ZERO
var _movement_velocity: Vector3 = Vector3.ZERO
var _external_force_velocity: Vector3 = Vector3.ZERO

#region public methods

func apply_force(impulse: Vector3, multiplier: float = 1) -> void:
	_external_force_velocity += impulse * multiplier

#endregion

#region private methods 

func _gravity(delta: float) -> void:
	if not body.is_on_floor():
		_vertical_velocity += body.get_gravity() * delta
	elif _vertical_velocity.y < 0:
		_vertical_velocity.y = 0

func _jump() -> void:
	if body.is_on_floor() and input_buffer.has_action("space"):
		_vertical_velocity.y += jump_force
	
func _move(delta: float) -> void:
	var direction: Vector3 = Basis(Vector3.UP, forward_node.global_rotation.y) * Vector3(move_input.x, 0, move_input.y)

	var target_vector: Vector3 = direction * (max_speed + _bonus_speed)
	var horizontal_velocity: Vector3 = Vector3(_movement_velocity.x, 0, _movement_velocity.z)
	
	if move_input.is_zero_approx():
		horizontal_velocity = horizontal_velocity.move_toward(Vector3.ZERO, delta * (deceleration + _bonus_deceleration) * _local_grip)
	else:
		horizontal_velocity = horizontal_velocity.move_toward(target_vector, delta * (acceleration + _bonus_acceleration) * _local_grip)
	
	_movement_velocity.x = horizontal_velocity.x
	_movement_velocity.z = horizontal_velocity.z

func _external_forces(delta: float) -> void:
	_external_force_velocity = _external_force_velocity.move_toward(Vector3.ZERO, delta * (deceleration + _bonus_deceleration))

#endregion

#region signals

func _on_grip_changed(value: float) -> void:
	_local_grip = value

func _on_stats_changed(stats: Dictionary) -> void:
	var value: float = stats.get("speed", 0.0)
	_bonus_speed = value
	_bonus_acceleration = value * 0.25
	_bonus_deceleration = value * 0.25

#endregion

func _ready() -> void:
	assert(body != null, "[%s]: invalid body" % name)
	assert(input_buffer != null, "[%s]: invalid input buffer" % name)
	
	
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
	_external_forces(delta)
	
	var _velocity: Vector3 = _vertical_velocity + _movement_velocity + _external_force_velocity
	body.velocity = _velocity
	
	body.move_and_slide()
