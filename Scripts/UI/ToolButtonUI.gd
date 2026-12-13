class_name ToolButtonUI
extends Node

var tool : Tool
@export var cooldown_bar : TextureProgressBar

func initialize_attributes(toolToDisplay : Tool) -> void :
	tool = toolToDisplay
	cooldown_bar.max_value = tool.COOLDOWN
	cooldown_bar.step = 0.001
	cooldown_bar.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(tool.tool_timer > 0):
		cooldown_bar.value = tool.tool_timer
		cooldown_bar.visible = true
	else:
		cooldown_bar.visible = false
