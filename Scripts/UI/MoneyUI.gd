class_name MoneyUI
extends Node

@export var label : Label
@export var number_pop_position : Node
@export var pop : bool = true
@export var soundAdd: FmodEventEmitter3D
@export var soundLose: FmodEventEmitter3D

var last_value : float
var last_int_value : int

func _ready() -> void:
	IncrementalGameManager.on_process.connect(_tick)
	
func _tick(delta : float) -> void:
	var int_value : int = IncrementalGameManager.money
	var difference = int_value - last_int_value
	
	if(difference != 0):
		if(pop):
			UiAnimations.display_number(difference, number_pop_position.global_position)
		label.text = "Money : %d" % IncrementalGameManager.money
		
	last_value = IncrementalGameManager.money
	last_int_value = last_value

	
	if(difference >0) and soundAdd != null:
		pass
		# soundAdd.play()
	elif(difference <0) and soundLose != null:
		soundLose.play()
