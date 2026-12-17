extends Node3D
class_name TrueEndScreen

@export_file("*.tscn") var main_scene_path: String

@export var label: Label
@export var restart_button: TextureButton
@export var quit_button: TextureButton
@export var model_anim : AnimationPlayer

## Characters revealed per second
@export var chars_per_second: float = 30.0

var _reveal_tween: Tween

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	visibility_all(false)
	
	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)

func activate():
	print ("activated")
	visibility_all(true)
	model_anim.play("IDLE")
	reveal_label()

func reveal_label() -> void:
	print("revealing label")
	
	# Stop any reveal that is still running
	if _reveal_tween and _reveal_tween.is_valid():
		_reveal_tween.kill()

	label.visible_ratio = 0.0

	var total := float(label.get_total_character_count())
	if total == 0.0 or chars_per_second <= 0.0:
		label.visible_ratio = 1.0
		return

	var duration := total / chars_per_second
	_reveal_tween = create_tween()
	_reveal_tween.tween_property(label, "visible_ratio", 1.0, duration)

func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(main_scene_path)

func _on_quit_pressed() -> void:
	get_tree().quit()

func visibility_all(value : bool) -> void:
	for child in get_children():
		if child is CanvasItem:
			child.visible = value
