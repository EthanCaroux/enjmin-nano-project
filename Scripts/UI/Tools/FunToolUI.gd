class_name FunToolUI
extends Node

@export var funUpgrade : Sprite3D

var tool : FunTool
var STAT_TO_DISPLAY : Monster.MonsterStatType = Monster.MonsterStatType.FUN

func _ready() -> void:
	update_tool(STAT_TO_DISPLAY)
	ToolManager.on_tool_changed.connect(update_tool)

func update_tool(toolType : Monster.MonsterStatType) -> void :
	if(toolType == STAT_TO_DISPLAY):
		tool = ToolManager.get_tool_by_type(toolType)
		funUpgrade.texture = tool.SCENE_SPRITE_FULL
	
