extends InventoryUI
class_name EquipmentUI

func _configure_slot(slot_ui: SlotUI, index: int) -> void:
	super._configure_slot(slot_ui, index)
	var equipment_slot : EquipmentSlotUI = slot_ui as EquipmentSlotUI
	equipment_slot.allowed_type = EquipmentModule.SLOT_TYPES[index]

func _on_changed_slot(item: Item, index: int) -> void:
	super._on_changed_slot(item, index)
	if index < 0 or index >= slots_ui.size():
		return
	var slot_ui = slots_ui[index]
	if item == null:
		slot_ui.name_label.text = "Empty"
	slot_ui.type_label.text = str(Equipment.Type.find_key(EquipmentModule.SLOT_TYPES[index]))

func _toggle_inventory_ui() -> void:
	visible = not visible
	if mouse_filter == Control.MOUSE_FILTER_IGNORE:
		mouse_filter = Control.MOUSE_FILTER_PASS
	else:
		mouse_filter = Control.MOUSE_FILTER_IGNORE

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("i"):
		_toggle_inventory_ui()
