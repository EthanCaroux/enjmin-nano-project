#TODO : Handle tools more cleanly
class_name LightTool
extends Resource

@export var NAME : String
@export var VALUE_PER_TICK : float = 20.0
@export var MONEY_GENERATED_PER_TICK: float = 0.0
@export var UPGRADE_COST: float = 100.0
@export var TOOL_UPGRADE: LightTool

var tool_timer : float = 0
var on_off : bool
var cooldown : float = 0
var readyToUse = false

func _ready() -> void:
	reset()
	
func reset() -> void:
	on_off = false
	tool_timer = 0
	
func _tick(delta: float) -> void:
	if(tool_timer > 0 and on_off):
		tool_timer = maxf(tool_timer - delta, 0)
		if(tool_timer <= 0):
			readyToUse = true

func toggle() -> void:
	print_debug("gettting toggled")
	start_cooldown()
	on_off = !on_off

func start_cooldown() -> void:
	tool_timer = cooldown
	readyToUse = false

func ready_to_use() -> bool :
	return readyToUse
