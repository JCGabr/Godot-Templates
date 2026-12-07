extends SlotUI
class_name EquipmentSlotUI

var allowed_type: Equipment.Type

func accepts_item(new_item: Item) -> bool:
	if new_item != null:
		if not new_item is Equipment or new_item.type != allowed_type:
			return false
	return super.accepts_item(new_item)
