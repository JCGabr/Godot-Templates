extends Control
class_name InventoryUI

signal swap_requested(from_index: int, to_index: int)

@export var module: Node
@export var slot_ui_scene: PackedScene
@export var container_slots: BoxContainer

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

func _configure_slot(slot_ui: SlotUI, index: int) -> void:
	slot_ui.index = index
	slot_ui.module = module

func _on_cross_drop_requested(source: SlotUI, target: SlotUI) -> void:
	var incoming: Item = source.module.get_item(source.index)
	var outgoing: Item = target.module.get_item(target.index)
	if incoming == null or not target.accepts_item(incoming) or not source.accepts_item(outgoing):
		return
	source.module.set_item(outgoing, source.index)
	target.module.set_item(incoming, target.index)

func _on_inventory_initialized(slots: int) -> void:
	for i in range(slots):
		var slot_ui : SlotUI = slot_ui_scene.instantiate() as SlotUI
		_configure_slot(slot_ui, i)
		slot_ui.cross_drop_requested.connect(_on_cross_drop_requested)
		slot_ui.item_dropped.connect(_on_slot_item_ui_changed)
		container_slots.add_child(slot_ui)
		slots_ui.append(slot_ui)
		_on_changed_slot(module.get_item(i), i)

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
	assert(module != null, "[%s]: invalid module" % name)
	assert(slot_ui_scene != null, "[%s]: invalid slot ui" % name)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("i"):
		_toggle_inventory_ui()
