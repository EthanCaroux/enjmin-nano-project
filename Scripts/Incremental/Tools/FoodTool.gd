class_name FoodTool
extends Tool

@export_group("Data")
@export var VALUE : float = 20.0
@export var MONEY_GENERATED: float = 10.0
@export var COOLDOWN: float = 20.0
@export var UPGRADE : FoodTool:
	set(value):
		UPGRADE = value
		TOOL_UPGRADE = value

var tool_timer : float = 0
var readyToUse = false

var STAT_TO_TARGET : Monster.MonsterStatType = Monster.MonsterStatType.SATIATION

var bowl_filled : bool = false

func _init() -> void:
	TARGETED_STAT = STAT_TO_TARGET

func start() -> void:
	IncrementalGameManager.on_process.connect(_tick)

func reset() -> void:
	bowl_filled = false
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
	bowl_filled = true
	tool_timer = COOLDOWN
	readyToUse = false
	
func ready_to_use() -> bool :
	return readyToUse

func upgrade_tool() -> void:
	if(IncrementalGameManager.money >= UPGRADE_COST and TOOL_UPGRADE != null):
		if UPGRADE.NAME == "Raw Meat":
			ToolManager.has_acquired_raw_meat_tool()
		IncrementalGameManager.gain_money(-UPGRADE_COST)
		ToolManager.foodTool = UPGRADE
		ToolManager.on_tool_changed.emit(TARGETED_STAT)
