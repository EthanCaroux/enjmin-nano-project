extends Node

signal on_tool_changed(toolType : Monster.MonsterStatType)
signal on_tool_used(toolType : Monster.MonsterStatType)
signal on_upgraded_to_raw_meat_tool

var MonsterStatTools: Dictionary[Monster.MonsterStatType, Tool]

@export var lightTool : LightTool
@export var funTool : FunTool
@export var foodTool : FoodTool
@export var cleanTool : CleanTool

func _ready() -> void:
	on_tool_changed.connect(tool_changed)
	MonsterStatTools[lightTool.TARGETED_STAT] = lightTool
	MonsterStatTools[funTool.TARGETED_STAT] = funTool
	MonsterStatTools[foodTool.TARGETED_STAT] = foodTool
	MonsterStatTools[cleanTool.TARGETED_STAT] = cleanTool
	
	for key in MonsterStatTools.keys():
		MonsterStatTools[key].start()

func get_tool_by_type(type : Monster.MonsterStatType) -> Tool:
	return MonsterStatTools[type]

func try_interact_with(type : Monster.MonsterStatType) -> void:
	on_tool_used.emit(type)
	if(type == Monster.MonsterStatType.RESTFULNESS):
		lightTool.toggle()
		funTool.reset()
		foodTool.reset()
	if(type == Monster.MonsterStatType.SATIATION):
		if(lightTool.onOff):
			if(!foodTool.bowl_filled):
				funTool.reset()
				foodTool.start_cooldown()
	if(type == Monster.MonsterStatType.FUN):
		if(lightTool.onOff):
			if(!funTool.playing):
				foodTool.reset()
				funTool.click_fun()
	if(type == Monster.MonsterStatType.CLEANLINESS):
		if(!cleanTool.bowl_filled):
			cleanTool.start_cooldown()

func try_upgrade_tool(type : Monster.MonsterStatType) -> void:
	if(type == Monster.MonsterStatType.RESTFULNESS):
		lightTool.upgrade_tool()
	if(type == Monster.MonsterStatType.SATIATION):
		foodTool.upgrade_tool()
	if(type == Monster.MonsterStatType.FUN):
		funTool.upgrade_tool()
	if(type == Monster.MonsterStatType.CLEANLINESS):
		cleanTool.upgrade_tool()
		
func tool_changed(type : Monster.MonsterStatType) -> void:
	if(type == Monster.MonsterStatType.RESTFULNESS):
		lightTool.start()
		MonsterStatTools[type] = lightTool
	if(type == Monster.MonsterStatType.SATIATION):
		foodTool.start()
		MonsterStatTools[type] = foodTool
	if(type == Monster.MonsterStatType.FUN):
		funTool.start()
		MonsterStatTools[type] = funTool
	if(type == Monster.MonsterStatType.CLEANLINESS):
		cleanTool.start()
		MonsterStatTools[type] = cleanTool

func has_acquired_raw_meat_tool():
	on_upgraded_to_raw_meat_tool.emit()
