class_name ToolUpgradeButtonUI
extends Node

var current_tool : Tool
@export var STAT_TO_DISPLAY : Monster.MonsterStatType

@export var button : Button

func _ready() -> void:
	update_tool(STAT_TO_DISPLAY)
	IncrementalGameManager.on_tool_changed.connect(update_tool)

func update_tool(toolType : Monster.MonsterStatType) -> void:
	if(toolType == STAT_TO_DISPLAY):
		button.text = "No more upgrades"
		current_tool = IncrementalGameManager.MonsterStatTools[STAT_TO_DISPLAY]
		if(current_tool):
			if(current_tool.TOOL_UPGRADE):
				button.text = "Upgrade to : " + current_tool.TOOL_UPGRADE.NAME + "| Price : " + str(current_tool.UPGRADE_COST)

func upgrade_tool() -> void :
	if(current_tool):
		current_tool.upgrade_tool()
