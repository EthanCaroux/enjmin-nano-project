extends StaticBody3D

class_name Interactable

signal interacted()
signal toggled_on
signal toggled_off

@export var active : bool

func interact():
	active = !active
	
	interacted.emit()
	if active:
		toggled_on.emit()
	else:
		toggled_off.emit()
