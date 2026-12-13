class_name MonsterStatsUI
extends Node

@export var MonsterAllStatsUI: Dictionary[Monster.MonsterStatType, MonsterStatUI]

#func initialize_attributes(monsterStats : Dictionary[Monster.MonsterStatType, MonsterHealthStat]) -> void :
	#for key in MonsterAllStatsUI.keys():
		#MonsterAllStatsUI[key].initialize_attributes(monsterStats[key])

func try_initialize_attribute(type : Monster.MonsterStatType, stat : MonsterStat) -> bool:
	if(MonsterAllStatsUI.keys().has(type)):
		MonsterAllStatsUI[type].initialize_attributes(stat)
		return true
	else : 
		return false

func _tick(delta: float) -> void:
	for key in MonsterAllStatsUI.keys():
		MonsterAllStatsUI[key]._tick(delta)
