class_name MoneyUI
extends Node

@export var label : Label
@export var number_pop_position : Node

var last_value : float
var last_int_value : int

func _ready() -> void:
	IncrementalGameManager.on_tick.connect(_tick)
	
func _tick(delta : float) -> void:
	var int_value : int = IncrementalGameManager.money
	var difference = int_value - last_int_value
	
	if(difference != 0):
		UiAnimations.display_number(difference, number_pop_position.global_position)
		label.text = "Money : %d" % IncrementalGameManager.money
		
	last_value = IncrementalGameManager.money
	last_int_value = last_value
	
