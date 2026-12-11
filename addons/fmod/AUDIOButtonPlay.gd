
extends Node3D

#@export var event: EventAsset


#UI

@onready var sound: FmodEventEmitter3D = get_child(0) as FmodEventEmitter3D



func _ready() -> void:
	var parent_button := get_parent() as BaseButton
	

	parent_button.pressed.connect(_on_parent_button_pressed)


func _on_parent_button_pressed() -> void:
	sound.play()
