extends Control

signal swap_requested(from_index: int, to_index: int)

@export var slot_ui_scene: PackedScene
@export var container_slots: HBoxContainer

var slots_ui: Array[Control] = []

#region methods

func _toggle_inventory_ui() -> void:
	if mouse_filter == Control.MOUSE_FILTER_IGNORE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		mouse_filter = Control.MOUSE_FILTER_PASS
	elif mouse_filter == Control.MOUSE_FILTER_PASS:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		mouse_filter = Control.MOUSE_FILTER_IGNORE

#endregion

#region signal methods

func _on_slot_item_ui_changed(from_index: int, to_index: int) -> void:
	swap_requested.emit(from_index, to_index)

func _on_inventory_initialized(slots: int) -> void:
	for i in range(slots):
		var slot_ui: Control = slot_ui_scene.instantiate()
		slot_ui.index = i
		slot_ui.item_dropped.connect(_on_slot_item_ui_changed)
		container_slots.add_child(slot_ui)
		slots_ui.append(slot_ui)

func _on_changed_slot(item: Item, index: int) -> void:
	var slot_ui = slots_ui[index]
	slot_ui.item = item

	if item == null:
		slot_ui.name_label.text = "Name"
		slot_ui.type_label.text = "Type"
		return

	slot_ui.name_label.text = item.id
	if item is Ability:
		slot_ui.type_label.text = "ability"
	elif item is Equipment:
		slot_ui.type_label.text = "equipment"

#endregion

func _ready() -> void:
	assert(slot_ui_scene != null, "[%s]: invalid slot ui" % name)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("i"):
		_toggle_inventory_ui()
