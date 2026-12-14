class_name LightUI
extends Node

@export var lightpanel : Panel
@export var light : LightTool

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	lightpanel.visible = light.on_off
