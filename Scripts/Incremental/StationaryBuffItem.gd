class_name StationaryBuffItem
extends Resource

@export var NAME : String
@export var EFFECT : String
@export var STAT_TO_AFFECT: Monster.MonsterStatType
@export var COST : int = 20.0
@export var VALUE_TO_ADD : float = 20.0
@export var MONEY_GENERATED_PER_COOLDOWN: float = 0
@export var COOLDOWN: float = 1.0
@export var UPGRADE_COST: float = 100.0
@export var ITEM_UPGRADE: StationaryBuffItem

var item_timer : float = 0

func start() -> void:
	IncrementalGameManager.on_process.connect(_tick)
	start_cooldown()
	
func _tick(delta: float) -> void:
	if(item_timer > 0):
		item_timer = maxf(item_timer - delta, 0)
		if(item_timer <= 0):
			IncrementalGameManager.gain_money(MONEY_GENERATED_PER_COOLDOWN)
			IncrementalGameManager.monster.get_stat_by_type(STAT_TO_AFFECT).add(VALUE_TO_ADD)
			start_cooldown()

func start_cooldown() -> void:
	item_timer = COOLDOWN
