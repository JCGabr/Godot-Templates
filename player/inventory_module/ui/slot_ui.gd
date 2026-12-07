extends Control
class_name SlotUI

signal item_dropped(from_index: int, to_index: int)
signal cross_drop_requested(source: SlotUI, target: SlotUI)

@export var name_label: Label
@export var type_label: Label

var item: Item
var index: int = -1
var module: Node

func accepts_item(new_item: Item) -> bool:
	return module != null and module.can_set_item(new_item, index)

func _get_drag_data(at_position: Vector2) -> Variant:
	if item == null:
		return null
	var preview: Control = self.duplicate()
	preview.position = -at_position
	var container : Control = Control.new()
	container.add_child(preview)
	set_drag_preview(container)
	return {"source": self, "item": item}

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	if not data is Dictionary:
		return false
	var source = data.get("source")
	if not is_instance_valid(source) or not source is SlotUI:
		return false
	if source == self or source.module == null or module == null:
		return false
	if source.module == module and source.index == index:
		return false
	var incoming: Item = source.module.get_item(source.index)
	var outgoing: Item = module.get_item(index)
	if incoming == null or incoming != data.get("item"):
		return false
	return accepts_item(incoming) and source.accepts_item(outgoing)

func _drop_data(at_position: Vector2, data: Variant) -> void:
	if _can_drop_data(at_position, data):
		var source: SlotUI = data["source"]
		if source.module == module:
			item_dropped.emit(source.index, index)
		else:
			cross_drop_requested.emit(source, self)

func _ready() -> void:
	assert(name_label != null, "[%s]: invalid label" % name)
	assert(type_label != null, "[%s]: invalid label" % name)
