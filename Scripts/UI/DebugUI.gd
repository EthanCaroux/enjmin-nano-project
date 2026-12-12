extends Control

@export var gameManager : GameManager

func _process(delta: float) -> void:
	#$"Monster Stats/Satisfaction".text = "Satisfaction : %d" % gameManager.monster.satisfaction
	$"Monster Stats/Growth".text = "Growth : %d" % gameManager.monster.growth
	
	$"General Stats/Money".text = "Money : %d" % gameManager.money
	
	monster_health_stats_state_feedback()

func monster_health_stats_state_feedback() -> void:
	pass
