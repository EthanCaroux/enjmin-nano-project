class_name MonsterModelManager
extends Node3D

@export var kawaii_sizes : Array[Vector3]

@export var monster_kawaii : Node3D
@export var monster_kowaii : Node3D
@export var anim_kawaii : AnimationPlayer
@export var anim_kowaii : AnimationPlayer

func _ready() -> void:
	monster_kowaii.visible = false
	monster_kawaii.visible = true
	anim_kawaii.play("IDLE")

func switch_to_kowaii():
	monster_kawaii.visible = false
	monster_kowaii.visible = true
	anim_kowaii.play("IDLE")
