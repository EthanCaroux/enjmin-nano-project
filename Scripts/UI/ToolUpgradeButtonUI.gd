class_name ToolUpgradeButtonUI
extends Node

var current_tool : Tool
@export var STAT_TO_DISPLAY : Monster.MonsterStatType

@export_group("Display Tool")
@export var statLabel : Label
@export var upgradeLabel : Label
@export var currentToolImage : TextureRect

@export_group("Display Automatic")
@export var automatic : Automatic
@export var upgradeImage : TextureRect
@export var automateCostLabel : Label
@export var automateImage : TextureRect

func _ready() -> void:
	upgradeImage.texture = automatic.CANT_AFFORD_SHOP_IMAGE
	automateCostLabel.text = str(automatic.COST)
	automateImage.visible = false
	update_tool(STAT_TO_DISPLAY)
	ToolManager.on_tool_changed.connect(update_tool)
	IncrementalGameManager.on_tick.connect(_tick)
	IncrementalGameManager.on_money_changed.connect(update_shop)

func _tick(delta: float) -> void:
	update_shop()

func update_shop()-> void:
	if(current_tool.TOOL_UPGRADE != null):
		if(IncrementalGameManager.money < current_tool.UPGRADE_COST):
			currentToolImage.texture = current_tool.TOOL_UPGRADE.CANT_AFFORD_TOOL_IMAGE
		else :
			currentToolImage.texture = current_tool.TOOL_UPGRADE.TOOL_IMAGE
	else :
		currentToolImage.texture = current_tool.TOOL_IMAGE
	
	if(!automatic.activated):
		if(IncrementalGameManager.money < automatic.COST):
			upgradeImage.texture = automatic.CANT_AFFORD_SHOP_IMAGE
		else :
			upgradeImage.texture = automatic.SHOP_IMAGE

func update_tool(toolType : Monster.MonsterStatType) -> void:
	if(toolType == STAT_TO_DISPLAY):
		current_tool = ToolManager.get_tool_by_type(toolType)
		if(current_tool):
			statLabel.text = IncrementalGameManager.monster.get_stat_by_type(current_tool.TARGETED_STAT).NAME
			upgradeLabel.text = "MAX LVL"
			
			currentToolImage.texture = current_tool.TOOL_IMAGE

			if(current_tool.TOOL_UPGRADE):
				upgradeLabel.text = "%d" % current_tool.UPGRADE_COST

func upgrade_tool() -> void :
	if(current_tool):
		ToolManager.try_upgrade_tool(STAT_TO_DISPLAY)

func pressed_automatic() -> void:
	automatic.try_buy()
	if(automatic.activated):
		automateCostLabel.text = ""
		upgradeImage.texture = automatic.BOUGHT_SHOP_IMAGE
		automateImage.visible = true
