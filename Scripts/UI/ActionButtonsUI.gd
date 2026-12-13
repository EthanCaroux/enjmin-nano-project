class_name ActionButtonsUI
extends Node

@export var MonsterStatToolsUI: Dictionary[Monster.MonsterStatType, ToolButtonUI]

func initialize_attributes(monsterStatTools: Dictionary[Monster.MonsterStatType, Tool]) -> void :
	for key in MonsterStatToolsUI.keys():
		MonsterStatToolsUI[key].initialize_attributes(monsterStatTools[key])
