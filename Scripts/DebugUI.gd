extends Control

@export var gameManager : GameManager

func _process(delta: float) -> void:
	$"Monster Stats/Satisfaction".text = "Satisfaction : %d" % gameManager.monster.satisfaction
	$"Monster Stats/Growth".text = "Growth : %d" % gameManager.monster.growth
	$"Monster Stats/Satiation".text = "Satiation : %d" % gameManager.monster.get_stat_by_type(Monster.MonsterStatType.SATIATION).current_value
	$"Monster Stats/Cleanliness".text = "Cleanliness : %d" % gameManager.monster.get_stat_by_type(Monster.MonsterStatType.CLEANLINESS).current_value
	$"Monster Stats/Fun".text = "Fun : %d" % gameManager.monster.get_stat_by_type(Monster.MonsterStatType.FUN).current_value
	$"Monster Stats/Restfulness".text = "Restfulness : %d" % gameManager.monster.get_stat_by_type(Monster.MonsterStatType.RESTFULNESS).current_value
	
	$"General Stats/Money".text = "Money : %d" % gameManager.money
	
	monster_health_stats_state_feedback()

func monster_health_stats_state_feedback() -> void:
	pass
