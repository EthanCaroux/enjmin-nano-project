class_name LightTool
extends Tool

@export_group("Data")
@export var VALUE_PER_TICK : float = 20.0
@export var MONEY_GENERATED_PER_TICK: float = 10.0
@export var UPGRADE : LightTool:
	set(value):
		UPGRADE = value
		TOOL_UPGRADE = value


var STAT_TO_TARGET : Monster.MonsterStatType = Monster.MonsterStatType.RESTFULNESS


var onOff : bool = true

func _init() -> void:
	TARGETED_STAT = STAT_TO_TARGET

func toggle() -> void:
	onOff = !onOff

func set_light(turnOn : bool) -> void:
	onOff = turnOn

func start() -> void:
	IncrementalGameManager.on_tick.connect(_tick)
	
func _tick(delta: float) -> void:
	if(!onOff):
		IncrementalGameManager.gain_money(MONEY_GENERATED_PER_TICK)
		IncrementalGameManager.monster.get_stat_by_type(TARGETED_STAT).add(VALUE_PER_TICK)

func upgrade_tool() -> void:
	if(IncrementalGameManager.money >= UPGRADE_COST and TOOL_UPGRADE != null):
		IncrementalGameManager.gain_money(-UPGRADE_COST)
		ToolManager.lightTool = UPGRADE
		ToolManager.on_tool_changed.emit(TARGETED_STAT)
