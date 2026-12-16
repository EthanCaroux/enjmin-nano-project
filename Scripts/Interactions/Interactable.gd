extends StaticBody3D

class_name Interactable

signal interacted()
signal toggled_on
signal toggled_off

@export var active : bool
@export var is_not_player_enableable : bool = false
var is_not_disableable : bool
var shows_interact_cursor = true

func interact():
	if !active and is_not_disableable:
		return
	
	active = !active
	
	interacted.emit()
	if active:
		toggled_on.emit()
	else:
		toggled_off.emit()

func player_interact():
	if !active and is_not_player_enableable:
		return
	
	interact()
