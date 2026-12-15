class_name ToolButtonUI
extends Node

var tool : Tool
@export var cooldown_bar : TextureProgressBar
@export var button : Button
@export var STAT_TO_DISPLAY : Monster.MonsterStatType

func _ready() -> void:
	update_tool(STAT_TO_DISPLAY)
	reset()
	IncrementalGameManager.on_tool_changed.connect(update_tool)

func reset() -> void :
	cooldown_bar.max_value = tool.COOLDOWN
	cooldown_bar.step = 0.001
	cooldown_bar.visible = false

func update_tool(toolType : Monster.MonsterStatType) -> void :
	if(toolType == STAT_TO_DISPLAY):
		tool = IncrementalGameManager.MonsterStatTools[STAT_TO_DISPLAY]
		button.text = tool.NAME
		reset()

func _process(delta: float) -> void:
	if(tool.tool_timer > 0):
		cooldown_bar.value = tool.tool_timer
		cooldown_bar.visible = true
	else:
		cooldown_bar.visible = false

func start_tool() -> void :
	if(tool.tool_timer <= 0) :
		tool.start_cooldown()
		
	#if(statAffected == Monster.MonsterStatType.RESTFULNESS):
		#light_tool.toggle()
		#MonsterStatTools[Monster.MonsterStatType.SATIATION].reset()
		#MonsterStatTools[Monster.MonsterStatType.FUN].reset()
	#else : 
		#if((statAffected == Monster.MonsterStatType.SATIATION) or (statAffected == Monster.MonsterStatType.FUN)):
			#if(light_tool.on_off) : 
				#return
			#if((statAffected == Monster.MonsterStatType.SATIATION) and MonsterStatTools[Monster.MonsterStatType.FUN].tool_timer > 0):
				#return
			#if((statAffected == Monster.MonsterStatType.FUN) and MonsterStatTools[Monster.MonsterStatType.SATIATION].tool_timer > 0):
				#return
		#var toolToUse = MonsterStatTools[statAffected]
		#if(toolToUse):
			#if(toolToUse.tool_timer <= 0):
				#toolToUse.start_cooldown()
