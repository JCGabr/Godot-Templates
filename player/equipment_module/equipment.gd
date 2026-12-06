extends Resource
class_name Equipment

enum Type{
	HEAD,
	SHOULDER,
	CHEST,
	HANDS,
	LEGS,
	FEET
};

@export var type: Type
@export var stats: Dictionary
