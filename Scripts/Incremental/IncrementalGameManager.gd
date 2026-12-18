# IncrementalGameManager.gd
#class_name IncrementalGameManager
extends Node

#Signals
signal on_process(delta : float)
signal on_tick(delta : float)
signal on_new_item(stat : Monster.MonsterStatType)
signal on_money_changed()

var money : float = 0
@export var monster : Monster
@export var FollowsGameManager = true

var tick_timer : float
var tick_cooldown : float = 1

# Items
var StationaryItems : Array[Automatic]

var shop_is_up : bool

func _ready() -> void:
	if(FollowsGameManager) :
		return
	else :
		tick_timer = tick_cooldown
		
func _process(delta: float) -> void:
	if(FollowsGameManager) :
		return
	else :
		tick(delta)

func setup(value : float) -> void:
	monster.start()
	tick_cooldown = value
	tick_timer = tick_cooldown

func reset() -> void:
	money = 0
	monster.reset()
	for item in StationaryItems :
		item.reset()
	StationaryItems.clear()

func tick(delta: float) -> void:
	on_process.emit(delta)
	if(monster == null) : return
	
	tick_timer = maxf(tick_timer - delta, 0)
	if(tick_timer <= 0):
		on_tick.emit(tick_cooldown)
		tick_timer = tick_cooldown

func gain_money(value : float) -> void :
	money += value
	money = maxf(money, 0)
	on_money_changed.emit()
			
func add_stationary_item(item : Automatic) -> void:
	StationaryItems.append(item)
	item.start()
	on_new_item.emit(item)
