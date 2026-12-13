# GameManager.gd
class_name GameManager
extends Node

var money : float = 0
@export var monster : Monster

var tick_timer : float
@export var tick_cooldown : float = 1

#Tools
@export var MonsterStatTools: Dictionary[Monster.MonsterStatType, Tool]
@export var ToolButtonsUI : ActionButtonsUI

@export var MoneyDisplay : MoneyUI

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tick_timer = tick_cooldown
	ToolButtonsUI.initialize_attributes(MonsterStatTools)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(monster == null) : return
	
	for tool in MonsterStatTools.values():
			tool._tick(delta)
	
	tick_timer = maxf(tick_timer - delta, 0)
	
	if(tick_timer <= 0):
		monster._tick(tick_cooldown)
		
		gain_money(monster.get_money_value())
		MoneyDisplay._tick(tick_cooldown,money)
		tick_timer = tick_cooldown

func gain_money(value : float) -> void :
	money += value
	money = maxf(money, 0)

func use_tool(statAffected : Monster.MonsterStatType) -> void : 
	var toolToUse = MonsterStatTools[statAffected]
	if(toolToUse.tool_timer <= 0):
		monster.get_stat_by_type(statAffected).add(toolToUse.VALUE)
		gain_money(toolToUse.MONEY_GENERATED)
		toolToUse.start_cooldown()

func upgrade_tool(statAffected : Monster.MonsterStatType) -> void : 
	var toolToUse = MonsterStatTools[statAffected]
	if(money >= toolToUse.UPGRADE_COST and toolToUse.TOOL_UPGRADE != null):
		gain_money(-toolToUse.UPGRADE_COST)
		MonsterStatTools[statAffected] = toolToUse.TOOL_UPGRADE
		ToolButtonsUI.update(statAffected,toolToUse.TOOL_UPGRADE)
		
