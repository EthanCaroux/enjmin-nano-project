class_name MonsterHealthStat
extends Resource

@export var NAME : String
@export var DECAY_CURVE_OVER_GROWTH : Curve
@export var SATISFACTION_DECAY_CURVE_OVER_STAT : Curve
@export var STARTING_VALUE : float = 100

@export var WARNING_ZONE : int = 50
@export var DANGER_ZONE : int = 20

var current_value : float = 0

func reset() -> void:
	current_value = STARTING_VALUE

func _tick(offset : float) -> void:
	decay(offset)
	
func decay(offset : float) -> void:
	current_value = maxf(current_value - DECAY_CURVE_OVER_GROWTH.sample(offset), 0)

func add(value : float) -> void:
	current_value = minf(current_value + value, 100)

func get_satisfaction_decay() -> float :
	return SATISFACTION_DECAY_CURVE_OVER_STAT.sample(current_value)
