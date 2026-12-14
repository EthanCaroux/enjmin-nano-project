extends Control

@export var gameManager : IncrementalGameManager

func _process(delta: float) -> void:
	#$"Monster Stats/Satisfaction".text = "Satisfaction : %d" % gameManager.monster.satisfaction
	$"Monster Stats/Growth".text = "Growth : %d" % gameManager.monster.growth
	
	$"General Stats/Money".text = "Money : %d" % gameManager.money
