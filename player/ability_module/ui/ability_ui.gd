extends InventoryUI
class_name AbilityUI


func _on_changed_slot(item: Item, index: int) -> void:
	super._on_changed_slot(item, index)
	var slot_ui = slots_ui[index]

	if item == null:
		slot_ui.name_label.text = "Empty"

	slot_ui.type_label.text = str(index + 1)


func _toggle_inventory_ui() -> void:
	visible = not visible
	if mouse_filter == Control.MOUSE_FILTER_IGNORE:
		mouse_filter = Control.MOUSE_FILTER_PASS
	else:
		mouse_filter = Control.MOUSE_FILTER_IGNORE

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("i"):
		_toggle_inventory_ui()
