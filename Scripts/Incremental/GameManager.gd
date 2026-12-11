# GameManager.gd
class_name GameManager
extends Node

var money : float = 0
@export var monster : Monster

var tick_timer : float
@export var tick_cooldown : float = 1

#Tools
@export var MonsterStatTools: Dictionary[Monster.MonsterStatType, Tool]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tick_timer = tick_cooldown

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(monster == null) : return
	
	tick_timer = maxf(tick_timer - delta, 0)
	if(tick_timer <= 0):
		monster._tick(tick_cooldown)
		for tool in MonsterStatTools.values():
			tool._tick(tick_cooldown)
		gain_money(monster.get_money_value())
		tick_timer = tick_cooldown

func gain_money(value : float) -> void :
	money += value

func lose_money(value : float) -> void :
	money = maxf(money - value, 0)

func use_tool(statAffected : Monster.MonsterStatType) -> void : 
	var toolToUse = MonsterStatTools[statAffected]
	if(toolToUse.tool_timer <= 0):
		monster.get_stat_by_type(statAffected).add(toolToUse.VALUE)
		gain_money(toolToUse.MONEY_GENERATED)
		toolToUse.start_cooldown()

func upgrade_tool(statAffected : Monster.MonsterStatType) -> void : 
	var toolToUse = MonsterStatTools[statAffected]
	if(money >= toolToUse.UPGRADE_COST and toolToUse.TOOL_UPGRADE != null):
		lose_money(toolToUse.UPGRADE_COST)
		toolToUse = toolToUse.TOOL_UPGRADE
