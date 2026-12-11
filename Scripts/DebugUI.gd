extends Control

@export var gameManager : GameManager

func _process(delta: float) -> void:
	$"Monster Stats/Satisfaction".text = "Satisfaction : %d" % gameManager.monster.satisfaction
	$"Monster Stats/Growth".text = "Growth : %d" % gameManager.monster.growth
	$"Monster Stats/Satiation".text = "Satiation : %d" % gameManager.monster.satiation
	$"Monster Stats/Cleanliness".text = "Cleanliness : %d" % gameManager.monster.cleanliness
	$"Monster Stats/Fun".text = "Fun : %d" % gameManager.monster.fun
	$"Monster Stats/Restfulness".text = "Restfulness : %d" % gameManager.monster.restfulness
	
	$"General Stats/Money".text = "Money : %d" % gameManager.money
	
	monster_health_stats_state_feedback()

func monster_health_stats_state_feedback() -> void:
	for truc in gameManager.monster.satisfaction_decay_over_satiation_curve.FEEDBACKS :
		if(gameManager.monster.satiation <=  truc.VALUE) :
			$"Monster Stats/Satiation".set("theme_override_colors/font_color",truc.COLOR)
