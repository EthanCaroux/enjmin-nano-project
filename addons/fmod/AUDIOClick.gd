
extends Node3D

#@export var event: EventAsset


#UI
#@onready var EnableP1 = $EnableP1
#@onready var EnableP2 = $EnableP2
#@onready var DisableP1 = $DisableP1
@onready var Click : FmodEventEmitter3D = $Click



# Called when the node enters the scene tree for the first time.
#func _ready() -> void:






func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		Click.play()
