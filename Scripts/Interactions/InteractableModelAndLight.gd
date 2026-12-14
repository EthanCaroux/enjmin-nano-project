class_name InteractableModelAndLight
extends Interactable

@export var model_active : Node3D
@export var model_inactive : Node3D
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
	
	model_active.visible = active
	model_inactive.visible = !active
