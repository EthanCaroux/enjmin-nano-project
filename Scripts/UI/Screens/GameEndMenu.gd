extends Control

@export var ending_images: Array[Texture2D] = []
@export_file("*.tscn") var main_scene_path: String

@export var ending_image: TextureRect
@export var restart_button: Button
@export var quit_button: Button
@export var text_kawaii : Label
@export var text_kowaii : Label

func _ready() -> void:
	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)
	_show_ending_image(GameManager.current_ending)

func _show_ending_image(ending : GameManager.EndingTypes) -> void:
	if not ending_image:
		return
		
	var index := ending as int
	if index < 0 or index >= ending_images.size():
		return
	ending_image.texture = ending_images[index]
	text_kawaii.visible = ending == GameManager.EndingTypes.BadKawaii
	text_kowaii.visible = ending == GameManager.EndingTypes.BadKowaii

func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(main_scene_path)

func _on_quit_pressed() -> void:
	get_tree().quit()
