class_name MoneyUI
extends Node

@export var label : Label
@export var number_pop_position : Node

var last_value : float
var last_int_value : int
	
func _tick(delta : float, current_money_value : float) -> void:
	var int_value : int = current_money_value
	var difference = int_value - last_int_value
	
	if(difference != 0):
		UiAnimations.display_number(difference, number_pop_position.global_position)
		label.text = "Money : %d" % current_money_value
		
	last_value = current_money_value
	last_int_value = last_value
	
