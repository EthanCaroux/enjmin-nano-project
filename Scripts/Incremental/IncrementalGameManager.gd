# GameManager.gd
#class_name IncrementalGameManager
extends Node

#Signals
signal on_process(delta : float)
signal on_tick(delta : float)

var money : float = 0
@export var monster : Monster

var tick_timer : float
@export var tick_cooldown : float = 1

#Items
var StationaryItems : Array[StationaryBuffItem]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	monster.start()
	tick_timer = tick_cooldown

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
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
