class_name FunToolButtonUI
extends Node

var tool : FunTool
@export var button : Button
var STAT_TO_DISPLAY : Monster.MonsterStatType = Monster.MonsterStatType.FUN

func _ready() -> void:
	update_tool(STAT_TO_DISPLAY)
	ToolManager.on_tool_changed.connect(update_tool)

func update_tool(toolType : Monster.MonsterStatType) -> void :
	if(toolType == STAT_TO_DISPLAY):
		tool = ToolManager.get_tool_by_type(toolType)
		button.text = tool.NAME

func start_tool() -> void:
	ToolManager.try_interact_with(STAT_TO_DISPLAY)
