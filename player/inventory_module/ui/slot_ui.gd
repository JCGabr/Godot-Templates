extends Control

signal item_dropped(from_index: int, to_index: int)

@export var name_label: Label
@export var type_label: Label

var item: Item
var index: int = -1

func _get_drag_data(at_position: Vector2) -> Variant:
	if item == null:
		return null
	var preview: Control = self.duplicate()
	preview.position = -at_position
	
	var container: Control = Control.new()
	container.add_child(preview)
	
	set_drag_preview(container)
	return {"from_index": index}

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	return data is Dictionary and data.get("from_index", -1) != index

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	item_dropped.emit(data["from_index"], index)

func _ready() -> void:
	assert(name_label != null, "[%s]: invalid label" % name)
	assert(type_label != null, "[%s]: invalid label" % name)
