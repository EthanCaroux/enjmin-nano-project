extends Control
class_name InterruptionManager

signal on_interruption_started
signal on_interruption_stopped

@export var group_game_ui : Control
@export var group_interruption_ui : Control
@export var label_hint : Label
@export var sound_start : FmodEventEmitter3D
@export var sound_stop : FmodEventEmitter3D

var is_interrupting : bool = false

func _ready() -> void:
	group_game_ui.visible = true
	group_interruption_ui.visible = false

func start_interruption(text : String) -> void:
	if is_interrupting:
		return
	is_interrupting = true
	group_game_ui.visible = false
	group_interruption_ui.visible = true
	label_hint.text = text.replace("\\n", "\n")
	on_interruption_started.emit()
	sound_start.play()

func stop_interruption() -> void:
	if not is_interrupting:
		return
	is_interrupting = false
	group_game_ui.visible = true
	group_interruption_ui.visible = false
	on_interruption_stopped.emit()
	sound_stop.play()
