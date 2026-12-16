# IncrementalGameManager.gd
#class_name IncrementalGameManager
extends Node

#S  ignals
signal on_process(delta : float)
signal on_tick(delta : float)

var money : float = 0
@export var monster : Monster

var tick_timer : float
var tick_cooldown : float = 0

# Items
var StationaryItems : Array[StationaryBuffItem]

func setup(value : float) -> void:
	monster.start()
	tick_cooldown = value
	tick_timer = tick_cooldown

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
			
func add_stationary_item(item : StationaryBuffItem) -> void:
	StationaryItems.append(item)
	item.start()
