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

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	monster.start()
	for key in MonsterStatTools.keys():
		MonsterStatTools[key].start()
		
	tick_timer = tick_cooldown
	light_tool.cooldown = tick_cooldown
	
	on_tool_changed.connect(tool_changed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	on_process.emit(delta)
	if(monster == null) : return
	
	tick_timer = maxf(tick_timer - delta, 0)
	try_use_tools(delta)
	if(tick_timer <= 0):
		on_tick.emit(tick_cooldown)
		tick_timer = tick_cooldown

func gain_money(value : float) -> void :
	money += value
	money = maxf(money, 0)
			
func add_stationary_item(item : StationaryBuffItem) -> void:
	StationaryItems.append(item)
	item.start()

func tool_changed(type : Monster.MonsterStatType) -> void:
	MonsterStatTools[type].start()

#TODO : Remove Light Tool leftovers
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
