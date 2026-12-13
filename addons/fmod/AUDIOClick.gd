
extends Node3D

#@export var event: EventAsset


#UI
#@onready var EnableP1 = $EnableP1
#@onready var EnableP2 = $EnableP2
#@onready var DisableP1 = $DisableP1
@onready var Sound : FmodEventEmitter3D = $Sound



# Called when the node enters the scene tree for the first time.
#func _ready() -> void:






func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		Sound.play()
