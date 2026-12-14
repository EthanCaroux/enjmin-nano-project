extends Control

@export var gameManager : IncrementalGameManager
var time_passed : float = 0

func _process(delta: float) -> void:
	time_passed += delta
	#$"Monster Stats/Satisfaction".text = "Satisfaction : %d" % gameManager.monster.satisfaction
	$"Monster Stats/Growth".text = "Growth : %d" % gameManager.monster.growth
	
	$"General Stats/Money".text = "Money : %d" % gameManager.money
	
	var minutes: int = floor(time_passed / 60.0)
	var seconds: int = time_passed - minutes * 60
	var time_string: String = "%02d:%02d" % [minutes, seconds]
	$TimerDisplay.text = time_string
