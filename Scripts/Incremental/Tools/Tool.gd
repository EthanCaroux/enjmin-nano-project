class_name Tool
extends Resource

@export_group("Display Data")
@export var NAME : String
@export var UPGRADE_COST: float = 100.0

@export_group("Display")
@export var TOOL_IMAGE : Texture2D
@export var CANT_AFFORD_TOOL_IMAGE : Texture2D
@export var SCENE_SPRITE_FULL : Texture2D

var TARGETED_STAT : Monster.MonsterStatType
var TOOL_UPGRADE: Tool

func start() -> void:
	pass

func reset() -> void:
	pass
	
func upgrade_tool() -> void:
	pass
