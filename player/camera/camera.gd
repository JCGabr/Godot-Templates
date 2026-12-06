extends Node3D
class_name PlayerCamera

@export var spring_arm: SpringArm3D

@export_category("Attributes")

@export_subgroup("Constraints")
@export var can_zoom: bool = true
@export var is_mouse_capture: bool = true

@export_subgroup("Camera")
@export var mouse_sens: float = 0.005
@export_range(-90, 90, 1, "degrees") var max_pitch: float = 89
@export_range(-90, 90, 1, "degrees") var min_pitch: float = -89

@export_subgroup("Arm")
@export var zoom_step: float = 0.1
@export var zoom_speed: float = 10
@export_range(0, 8, 1) var max_arm_length: float = 8
@export_range(0, 8, 1) var min_arm_length: float = 3

var _target_length: float

#region methods

func _toggle_mouse() -> void:
	if is_mouse_capture and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		is_mouse_capture = false
	elif not is_mouse_capture and Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		is_mouse_capture = true

#endregion

func _ready() -> void:
	assert(spring_arm != null, "[%s]: invalid spring arm" % name)
	if mouse_sens <= 0:
		push_warning("[%s]: mouse_sens is 0 or less" % name)
	if zoom_step <= 0:
		push_warning("[%s]: zoom_step is 0 or less" % name)
	if zoom_speed <= 0:
		push_warning("[%s]: zoom_speed is 0 or less" % name)
	spring_arm.spring_length = clampf(spring_arm.spring_length, min_arm_length, max_arm_length)
	_target_length = spring_arm.spring_length
	
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if not is_mouse_capture:
		return
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sens)
		rotation.x = clampf(
			rotation.x - event.relative.y * mouse_sens,
			deg_to_rad(min_pitch),
			deg_to_rad(max_pitch)
		)
	if event is InputEventMouseButton and can_zoom:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			_target_length -= zoom_step
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_target_length += zoom_step
		_target_length = clamp(_target_length, min_arm_length, max_arm_length)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		_toggle_mouse()
	
	if not is_mouse_capture:
		return
	spring_arm.spring_length = lerpf(spring_arm.spring_length, _target_length, delta * zoom_speed)
