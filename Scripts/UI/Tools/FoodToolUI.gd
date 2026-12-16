class_name FoodToolUI
extends Node

@export var foodUpgrade : Sprite3D
@export var EMPTY_SPRITE : Texture2D

var tool : FoodTool
var STAT_TO_DISPLAY : Monster.MonsterStatType = Monster.MonsterStatType.SATIATION

func _ready() -> void:
	update_tool(STAT_TO_DISPLAY)
	ToolManager.on_tool_changed.connect(update_tool)

func update_tool(toolType : Monster.MonsterStatType) -> void :
	if(toolType == STAT_TO_DISPLAY):
		tool = ToolManager.get_tool_by_type(toolType)

func _process(delta: float) -> void:
	if(tool.bowl_filled) :
		foodUpgrade.texture = tool.SCENE_SPRITE_FULL
	else:
		foodUpgrade.texture = EMPTY_SPRITE
