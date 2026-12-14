# GameManager.gd
class_name IncrementalGameManager
extends Node

var money : float = 0
@export var monster : Monster

var tick_timer : float
@export var tick_cooldown : float = 1

#Items
var StationaryItems : Array[StationaryBuffItem]

#Tools
@export var MonsterStatTools: Dictionary[Monster.MonsterStatType, Tool]


@export_group("UI Elements")
@export var ToolButtonsUI : ActionButtonsUI
@export var ItemsObtainedUI : ItemsDisplayUI
@export var MoneyDisplay : MoneyUI

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tick_timer = tick_cooldown
	ToolButtonsUI.initialize_attributes(MonsterStatTools)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(monster == null) : return
	
	tick_timer = maxf(tick_timer - delta, 0)
	try_use_tools(delta)
	if(tick_timer <= 0):
		use_stationary_items(tick_cooldown)
		gain_money(monster.get_money_value())
		
		monster._tick(tick_cooldown)
		
		MoneyDisplay._tick(tick_cooldown,money)
		tick_timer = tick_cooldown

func gain_money(value : float) -> void :
	money += value
	money = maxf(money, 0)

func start_tool(statAffected : Monster.MonsterStatType) -> void : 
	var toolToUse = MonsterStatTools[statAffected]
	if(toolToUse.tool_timer <= 0):
		toolToUse.start_cooldown()

func upgrade_tool(statAffected : Monster.MonsterStatType) -> void : 
	var toolToUse = MonsterStatTools[statAffected]
	if(money >= toolToUse.UPGRADE_COST and toolToUse.TOOL_UPGRADE != null):
		gain_money(-toolToUse.UPGRADE_COST)
		MonsterStatTools[statAffected] = toolToUse.TOOL_UPGRADE
		ToolButtonsUI.update(statAffected,toolToUse.TOOL_UPGRADE)
		
func try_use_tools(delta : float) -> void:
	for key in MonsterStatTools.keys():
		var tool = MonsterStatTools[key]
		tool._tick(delta)
		if(tool.ready_to_use()):
			gain_money(tool.MONEY_GENERATED)
			monster.get_stat_by_type(key).add(tool.VALUE)
			tool.reset()
	
func use_stationary_items(delta : float) -> void:
	for item in StationaryItems:
		item._tick(delta)
		if(item.ready_to_use()):
			gain_money(item.MONEY_GENERATED_PER_COOLDOWN)
			monster.get_stat_by_type(item.STAT_TO_AFFECT).add(item.VALUE_TO_ADD)
			item.start_cooldown()
			
func add_stationary_item(item : StationaryBuffItem) -> void:
	StationaryItems.append(item)
	ItemsObtainedUI.assign_item(item, StationaryItems.size() - 1)
	item.start_cooldown()


func use_tool(extra_arg_0: int) -> void:
	pass # Replace with function body.
