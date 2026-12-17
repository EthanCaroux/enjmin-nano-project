extends Control

var time_passed : float = 0
@export var label : Label

func _process(delta: float) -> void:
	time_passed = IncrementalGameManager.monster.time_passed
	
	var minutes: int = floor(time_passed / 60.0)
	var seconds: int = time_passed - minutes * 60
	var time_string: String = "%02d:%02d" % [minutes, seconds]
	label.text = time_string
