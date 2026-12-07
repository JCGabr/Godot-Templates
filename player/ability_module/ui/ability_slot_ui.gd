extends SlotUI
class_name AbilitySlotUI


func accepts_item(new_item: Item) -> bool:
	if new_item != null and not new_item is Ability:
		return false

	return super.accepts_item(new_item)
