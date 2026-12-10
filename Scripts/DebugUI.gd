extends Control

@export var gameManager : GameManager
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$"Monster Stats/Satisfaction".text = "Satisfaction : " + str(gameManager.monster.satisfaction);
	$"Monster Stats/Growth".text = "Growth : " + str(gameManager.monster.growth);
	$"Monster Stats/Satiation".text = "Satiation : " + str(gameManager.monster.satiation);
	$"Monster Stats/Cleanliness".text = "Cleanliness : " + str(gameManager.monster.cleanliness);
	$"Monster Stats/Fun".text = "Fun : " + str(gameManager.monster.fun);
	$"Monster Stats/Restfulness".text = "Restfulness : " + str(gameManager.monster.restfulness);
	
	$"General Stats/Money".text = "Money : " + str(gameManager.money);
