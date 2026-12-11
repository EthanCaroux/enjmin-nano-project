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
