class_name FoodToolButtonUI
extends Node

var tool : FoodTool
@export var show_cooldown = false
@export var cooldown_bar : TextureProgressBar
@export var button : Button
var STAT_TO_DISPLAY : Monster.MonsterStatType = Monster.MonsterStatType.SATIATION

func _ready() -> void:
	update_tool(STAT_TO_DISPLAY)
	reset()
	ToolManager.on_tool_changed.connect(update_tool)

func reset() -> void :
	cooldown_bar.max_value = tool.COOLDOWN
	cooldown_bar.step = 0.001
	cooldown_bar.visible = false

func update_tool(toolType : Monster.MonsterStatType) -> void :
	if(toolType == STAT_TO_DISPLAY):
		tool = ToolManager.get_tool_by_type(toolType)
		#button.text = tool.NAME
		reset()

func _process(delta: float) -> void:
	if(tool.tool_timer > 0 and show_cooldown):
		cooldown_bar.value = tool.tool_timer
		cooldown_bar.visible = true
	else:
		cooldown_bar.visible = false


func start_tool() -> void:
	ToolManager.try_interact_with(STAT_TO_DISPLAY)
