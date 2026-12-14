class_name InteractableGameMonitor
extends Interactable

@export var player_controller : PlayerController
@export var game_screen : Control
@export var game_manager : IncrementalGameManager
@export var model_outline : Node3D
@export var model_normal : Node3D

func _ready() -> void:
	toggled_on.connect(_on_toggled_on)
	toggled_off.connect(_on_toggled_off)
	player_controller.screen_mode_toggled_off.connect(_on_screen_mode_toggled_off)
	_apply_state()

func _on_toggled_on() -> void:
	_apply_state()

func _on_toggled_off() -> void:
	_apply_state()

func _apply_state() -> void:	
	if !active:
		player_controller.toggle_screen_mode(true)
		is_not_disableable = true
	
	_apply_visuals()

func _on_screen_mode_toggled_off() -> void:
	active = true
	is_not_disableable = false
	_apply_visuals()

func _apply_visuals() -> void:
	game_screen.visible = !active
	# game_manager.set_process(!active)
	
	shows_interact_cursor = active
	model_outline.visible = active
	model_normal.visible = !active
