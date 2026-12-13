class_name HealthStatUI
extends Node

@export var label : Label
@export var number_pop_position : Node
var stat : MonsterHealthStat

var last_value : float
var last_int_value : int

func initialize_attributes(statToDisplay : MonsterHealthStat) -> void :
	stat = statToDisplay
	_tick(0)
	
func _tick(delta : float) -> void:
	var difference = int(stat.current_value) - last_int_value
	if(difference != 0):
		UiAnimations.display_number(difference, number_pop_position.global_position)
		label.text = stat.NAME + " : %d" % stat.current_value
		
	last_value = stat.current_value
	last_int_value = last_value
	
