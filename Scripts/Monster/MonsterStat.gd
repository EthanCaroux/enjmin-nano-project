class_name MonsterStat
extends Resource

@export var NAME : String
@export var STARTING_VALUE : float = 100
@export var WARNING_ZONE : int = 50
@export var DANGER_ZONE : int = 20

var current_value : float = 0

func start() -> void:
	reset()

func reset() -> void:
	current_value = STARTING_VALUE

func _tick(offset : float) -> void:
	decay(offset)
	current_value = minf(current_value, 100)
	
func decay(offset : float) -> void:
	current_value = maxf(current_value - offset, 0)

func add(value : float) -> void:
	current_value = minf(current_value + value, 100)
