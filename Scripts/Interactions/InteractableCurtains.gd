class_name InteractableCurtains
extends Interactable

@export var model_open : Node3D
@export var model_closed : Node3D
@export var light_source : Light3D

func _ready() -> void:
	toggled_on.connect(_on_toggled_on)
	toggled_off.connect(_on_toggled_off)
	_apply_state()

func _on_toggled_on() -> void:
	_apply_state()

func _on_toggled_off() -> void:
	_apply_state()

func _apply_state() -> void:
	if light_source:
		light_source.visible = active
	
	model_open.visible = active
	model_closed.visible = !active
