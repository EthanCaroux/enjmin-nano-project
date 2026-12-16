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
	upgradeImage.texture = automatic.SHOP_IMAGE
	automateCostLabel.text = str(automatic.COST)
	automateImage.visible = false
	update_tool(STAT_TO_DISPLAY)
	ToolManager.on_tool_changed.connect(update_tool)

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
