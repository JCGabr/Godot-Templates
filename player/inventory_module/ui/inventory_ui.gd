extends Control

@export var slot_ui_scene: PackedScene
@export var container_slots: HBoxContainer
@export var slots_ui: Array[Control]

func _on_inventory_initialized(slots: int) -> void:
	for i in range(slots):
		var slot_ui: Control = slot_ui_scene.instantiate()
		container_slots.add_child(slot_ui)
		slots_ui.append(slot_ui)

func _on_changed_slot(new_item: Item, old_item: Item, index: int) -> void:
	var slot_ui = slots_ui[index]
	
	if new_item == null:
		slot_ui.name_label.text = "Name"
		slot_ui.name_type.text = "Type"
	
	slot_ui.name_label.text = new_item.id
	if new_item is Ability:
		slot_ui.name_type.text = "ability"
	elif new_item is Equipment:
		slot_ui.name_type.text = "equipment"
	
	print(old_item)

func _ready() -> void:
	assert(slot_ui_scene != null, "[%s]: invalid slot ui")
