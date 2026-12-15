# GameManager.gd
#class_name IncrementalGameManager
extends Node

#Signals
signal on_process(delta : float)
signal on_tick(delta : float)
signal on_tool_changed(toolType : Monster.MonsterStatType)

var money : float = 0
@export var monster : Monster

var tick_timer : float
@export var tick_cooldown : float = 1

#Items
var StationaryItems : Array[StationaryBuffItem]

#Tools
@export var light_tool : LightTool
@export var MonsterStatTools: Dictionary[Monster.MonsterStatType, Tool]


#@export_group("UI Elements")
#@export var ItemsObtainedUI : ItemsDisplayUI
#@export var MoneyDisplay : Array[MoneyUI]
#@export var LightToolDisplay : LightUI
#@export var UpgradeButtonsDisplay : UpgradeButtonsUI

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	monster.start()
	for key in MonsterStatTools.keys():
		MonsterStatTools[key].start()
		
	tick_timer = tick_cooldown
	light_tool.cooldown = tick_cooldown
	
	on_tool_changed.connect(tool_changed)
	#LightToolDisplay.light = light_tool
	#UpgradeButtonsDisplay.initialize_attributes(light_tool,MonsterStatTools)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	on_process.emit(delta)
	if(monster == null) : return
	
	tick_timer = maxf(tick_timer - delta, 0)
	try_use_tools(delta)
	if(tick_timer <= 0):
		use_stationary_items(tick_cooldown)
		gain_money(monster.get_money_value())
		
		monster._tick(tick_cooldown)
		#
		#for moneyDisplay in MoneyDisplay :
			#moneyDisplay._tick(tick_cooldown,money)
			
		on_tick.emit(tick_cooldown)
		tick_timer = tick_cooldown

func gain_money(value : float) -> void :
	money += value
	money = maxf(money, 0)

func upgrade_tool(statAffected : Monster.MonsterStatType) -> void :
	if(!MonsterStatTools.keys().has(statAffected)) :
		if(statAffected == 3) :
			if(money >= light_tool.UPGRADE_COST and light_tool.TOOL_UPGRADE != null):
				gain_money(-light_tool.UPGRADE_COST)
				light_tool = light_tool.TOOL_UPGRADE
				#LightToolDisplay.light = light_tool
		
func try_use_tools(delta : float) -> void:
	
	#TODO : Hangle Light tool cleanly
	light_tool._tick(delta)
	if(light_tool.ready_to_use()):
		print_debug("ready to use")
		monster.get_stat_by_type(Monster.MonsterStatType.RESTFULNESS).add(light_tool.VALUE_PER_TICK)
		light_tool.start_cooldown()
	
func use_stationary_items(delta : float) -> void:
	for item in StationaryItems:
		item._tick(delta)
		if(item.ready_to_use()):
			gain_money(item.MONEY_GENERATED_PER_COOLDOWN)
			monster.get_stat_by_type(item.STAT_TO_AFFECT).add(item.VALUE_TO_ADD)
			item.start_cooldown()
			
func add_stationary_item(item : StationaryBuffItem) -> void:
	StationaryItems.append(item)
	#ItemsObtainedUI.assign_item(item, StationaryItems.size() - 1)
	item.start_cooldown()

func tool_changed(type : Monster.MonsterStatType) -> void:
	MonsterStatTools[type].start()
	
