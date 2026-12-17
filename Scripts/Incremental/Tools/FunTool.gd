class_name FunTool
extends Tool

@export_group("Data")
@export var VALUE_PER_CLICK : float = 20.0
@export var MONEY_GENERATED_PER_CLICK: float = 10.0

var readyToUse = false

var STAT_TO_TARGET : Monster.MonsterStatType = Monster.MonsterStatType.FUN
@export var UPGRADE : FunTool:
	set(value):
		UPGRADE = value
		TOOL_UPGRADE = value

func _init() -> void:
	TARGETED_STAT = STAT_TO_TARGET

func click_fun() -> void:
	BannerManager.display_on_banner("lalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalalala", 2.0)
	IncrementalGameManager.gain_money(MONEY_GENERATED_PER_CLICK)
	IncrementalGameManager.monster.get_stat_by_type(TARGETED_STAT).add(VALUE_PER_CLICK)

func upgrade_tool() -> void:
	if(IncrementalGameManager.money >= UPGRADE_COST and TOOL_UPGRADE != null):
		IncrementalGameManager.gain_money(-UPGRADE_COST)
		ToolManager.funTool = UPGRADE
		ToolManager.on_tool_changed.emit(TARGETED_STAT)
