class_name AutomaticFood
extends Automatic

@export var VALUE_PER_TICK : float = 20.0
@export var MONEY_GENERATED_PER_TICK: float = 10.0
@export var COOLDOWN: float = 2.0
var foodTool : FoodTool
var automatic_timer : float = 0

func _init() -> void:
	TARGETED_STAT = Monster.MonsterStatType.SATIATION

func start() -> void:
	automatic_timer = COOLDOWN
	IncrementalGameManager.on_tick.connect(_tick)

func _tick(delta: float) -> void:
	if(activated):
		if(automatic_timer > 0):
			automatic_timer = maxf(automatic_timer - delta, 0)
			if(automatic_timer <= 0):
				IncrementalGameManager.gain_money(MONEY_GENERATED_PER_TICK)
				IncrementalGameManager.monster.get_stat_by_type(Monster.MonsterStatType.SATIATION).add(VALUE_PER_TICK)
				automatic_timer = COOLDOWN
