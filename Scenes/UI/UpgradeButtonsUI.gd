class_name UpgradeButtonsUI
extends Control

var light_tool : LightTool
var MonsterStatTools: Dictionary[Monster.MonsterStatType, Tool]

@export var food_button : Button
@export var clean_button : Button
@export var fun_button : Button
@export var rest_button : Button

func initialize_attributes(light : LightTool, tools : Dictionary[Monster.MonsterStatType, Tool]) :
	light_tool = light
	MonsterStatTools = tools

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(light_tool and MonsterStatTools):
		if(MonsterStatTools[Monster.MonsterStatType.SATIATION].TOOL_UPGRADE):
			food_button.text = "Upgrade to : " + MonsterStatTools[Monster.MonsterStatType.SATIATION].TOOL_UPGRADE.NAME + "| Price : " + str(MonsterStatTools[Monster.MonsterStatType.SATIATION].UPGRADE_COST)
		else:
			food_button.text = "No more upgrades"
			
		if(MonsterStatTools[Monster.MonsterStatType.CLEANLINESS].TOOL_UPGRADE):
			clean_button.text = "Upgrade to : " + MonsterStatTools[Monster.MonsterStatType.CLEANLINESS].TOOL_UPGRADE.NAME + "| Price : " + str(MonsterStatTools[Monster.MonsterStatType.CLEANLINESS].UPGRADE_COST)
		else:
			clean_button.text = "No more upgrades"
			
		if(MonsterStatTools[Monster.MonsterStatType.FUN].TOOL_UPGRADE):
			fun_button.text = "Upgrade to : " + MonsterStatTools[Monster.MonsterStatType.FUN].TOOL_UPGRADE.NAME + "| Price : " + str(MonsterStatTools[Monster.MonsterStatType.FUN].UPGRADE_COST)
		else :
			fun_button.text = "No more upgrades"
			
		if(light_tool.TOOL_UPGRADE):
			rest_button.text = "Upgrade to : " + light_tool.NAME + "| Price : " + str(light_tool.UPGRADE_COST)
		else : 
			rest_button.text = "No more upgrades"
