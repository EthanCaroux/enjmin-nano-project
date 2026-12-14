class_name Tool
extends Resource

@export var VALUE : float = 20.0
@export var MONEY_GENERATED: float = 10.0
@export var COOLDOWN: float = 20.0
@export var UPGRADE_COST: float = 100.0
@export var TOOL_UPGRADE: Tool

var tool_timer : float = 0
var readyToUse = false

func _ready() -> void:
	reset()
	
func reset() -> void:
	tool_timer = 0
	readyToUse = false
	
func _tick(delta: float) -> void:
	if(tool_timer > 0):
		tool_timer = maxf(tool_timer - delta, 0)
		if(tool_timer <= 0):
			readyToUse = true

func start_cooldown() -> void:
	tool_timer = COOLDOWN
	readyToUse = false
	
func ready_to_use() -> bool :
	return readyToUse
