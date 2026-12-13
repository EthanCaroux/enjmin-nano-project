class_name MonsterHealthStat
extends MonsterStat

@export var DECAY_CURVE_OVER_GROWTH : Curve
@export var SATISFACTION_DECAY_CURVE_OVER_STAT : Curve

func _tick(offset : float) -> void:
	print_debug("good call")
	decay(DECAY_CURVE_OVER_GROWTH.sample(offset))

func get_satisfaction_decay() -> float :
	return SATISFACTION_DECAY_CURVE_OVER_STAT.sample(current_value)
