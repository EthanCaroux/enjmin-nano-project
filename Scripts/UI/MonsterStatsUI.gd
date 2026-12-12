class_name MonsterStatsUI
extends Node

@export var MonsterHealthStatsUI: Dictionary[Monster.MonsterStatType, HealthStatUI]

func initialize_attributes(monsterHealthStats : Dictionary[Monster.MonsterStatType, MonsterHealthStat]) -> void :
	for key in MonsterHealthStatsUI.keys():
		MonsterHealthStatsUI[key].initialize_attributes(monsterHealthStats[key])

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _tick(delta: float) -> void:
	for key in MonsterHealthStatsUI.keys():
		MonsterHealthStatsUI[key]._tick(delta)
