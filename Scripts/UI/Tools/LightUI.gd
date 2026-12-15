class_name LightUI
extends Node

@export var lightpanel : Panel

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	lightpanel.visible = !ToolManager.lightTool.onOff

func toggle_light() -> void:
	ToolManager.try_interact_with(Monster.MonsterStatType.RESTFULNESS)
