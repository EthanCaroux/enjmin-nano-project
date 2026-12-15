class_name LightUI
extends Node

@export var lightpanel : Panel
var light : LightTool

func _ready() -> void:
	light = ToolManager.lightTool

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	lightpanel.visible = !light.onOff

func toggle_light() -> void:
	ToolManager.try_interact_with(light.STAT_TO_TARGET)
