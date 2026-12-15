class_name Tool
extends Resource

@export_group("Data")
@export var NAME : String
@export var VALUE : float = 20.0
@export var MONEY_GENERATED: float = 10.0
@export var COOLDOWN: float = 20.0
@export var UPGRADE_COST: float = 100.0
@export var TARGETED_STAT : Monster.MonsterStatType
@export var TOOL_UPGRADE: Tool

@export_group("Display")
@export var TOOL_IMAGE : Texture2D

var tool_timer : float = 0
var readyToUse = false

func start() -> void:
	IncrementalGameManager.on_process.connect(_tick)

func reset() -> void:
	readyToUse = false
	tool_timer = 0
	
func _tick(delta: float) -> void:
	if(tool_timer > 0):
		tool_timer = maxf(tool_timer - delta, 0)
		if(tool_timer <= 0):
			readyToUse = true
	if(readyToUse):
		IncrementalGameManager.gain_money(MONEY_GENERATED)
		IncrementalGameManager.monster.get_stat_by_type(TARGETED_STAT).add(VALUE)
		reset()

func start_cooldown() -> void:
	tool_timer = COOLDOWN
	readyToUse = false
	
func ready_to_use() -> bool :
	return readyToUse

func upgrade_tool() -> void:
	if(IncrementalGameManager.money >= UPGRADE_COST and TOOL_UPGRADE != null):
		IncrementalGameManager.gain_money(-UPGRADE_COST)
		IncrementalGameManager.MonsterStatTools[TARGETED_STAT] = TOOL_UPGRADE
		IncrementalGameManager.on_tool_changed.emit(TARGETED_STAT)
