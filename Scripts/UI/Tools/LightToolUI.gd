class_name LightToolUI
extends Node

@export var sleepUpgrade : Sprite3D

var tool : LightTool
var STAT_TO_DISPLAY : Monster.MonsterStatType = Monster.MonsterStatType.RESTFULNESS

func _ready() -> void:
	update_tool(STAT_TO_DISPLAY)
	ToolManager.on_tool_changed.connect(update_tool)

func update_tool(toolType : Monster.MonsterStatType) -> void :
	if(toolType == STAT_TO_DISPLAY):
		tool = ToolManager.get_tool_by_type(toolType)
		sleepUpgrade.texture = tool.SCENE_SPRITE_FULL
	
