class_name HealthStatUI
extends Node

@export var label : Label
@export var number_pop_position : Node
@export var WARNING_COLOR : Color = Color.ORANGE
@export var DANGER_COLOR : Color = Color.RED

var stat : MonsterHealthStat

var last_value : float
var last_int_value : int

func initialize_attributes(statToDisplay : MonsterHealthStat) -> void :
	stat = statToDisplay
	_tick(0)
	
func _tick(delta : float) -> void:
	var int_value : int = stat.current_value
	var difference = int_value - last_int_value
	
	if(difference != 0):
		if(int_value < stat.WARNING_ZONE):
			if(int_value < stat.DANGER_ZONE):
				label.set("theme_override_colors/font_color",DANGER_COLOR)
			else : 
				label.set("theme_override_colors/font_color",WARNING_COLOR)
		elif(last_int_value < stat.WARNING_ZONE):
			label.set("theme_override_colors/font_color",Color.BLACK)
			
		
		UiAnimations.display_number(difference, number_pop_position.global_position)
		label.text = stat.NAME + " : %d" % stat.current_value
		
	last_value = stat.current_value
	last_int_value = last_value
	
