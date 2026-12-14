class_name ToolButtonUI
extends Node

var tool : Tool
@export var cooldown_bar : TextureProgressBar
@export var STAT_TO_DISPLAY : Monster.MonsterStatType

func _ready() -> void:
	update_tool(STAT_TO_DISPLAY)
	cooldown_bar.max_value = tool.COOLDOWN
	cooldown_bar.step = 0.001
	cooldown_bar.visible = false
	IncrementalGameManager.on_tool_changed.connect(update_tool)
	
func update_tool(toolType : Monster.MonsterStatType) -> void :
	if(toolType == STAT_TO_DISPLAY):
		tool = IncrementalGameManager.MonsterStatTools[STAT_TO_DISPLAY]

func _process(delta: float) -> void:
	if(tool.tool_timer > 0):
		cooldown_bar.value = tool.tool_timer
		cooldown_bar.visible = true
	else:
		cooldown_bar.visible = false
