class_name HealthStatUI
extends Node

@export var label : Label
var stat : MonsterHealthStat

var last_value : float

func initialize_attributes(statToDisplay : MonsterHealthStat) -> void :
	stat = statToDisplay
	_tick(0)
	
func _tick(delta : float) -> void:
	last_value = stat.current_value
	label.text = stat.NAME + " : %d" % stat.current_value
