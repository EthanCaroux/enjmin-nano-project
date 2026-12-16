extends StaticBody3D

class_name Interactable

signal interacted()
signal toggled_on
signal toggled_off

@export var active : bool
@export var can_only_be_disabled_once : bool
var shows_interact_cursor = true
var is_not_disableable : bool

func interact():
	if !active and is_not_disableable:
		return
	
	active = !active
	if !active and can_only_be_disabled_once:
		is_not_disableable = true
	
	interacted.emit()
	if active:
		toggled_on.emit()
	else:
		toggled_off.emit()
