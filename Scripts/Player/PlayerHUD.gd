extends Control

class_name PlayerHUD

@export var mouse_edge_left : ColorRect
@export var mouse_edge_right : ColorRect
@export var mouse_edge_bottom : ColorRect

func update_edges_available(left : bool, right : bool, bottom : bool) -> void:
	mouse_edge_left.visible = left
	mouse_edge_right.visible = right
	mouse_edge_bottom.visible = bottom

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _unhandled_key_input(event: InputEvent) -> void:
	if not event.is_pressed() or event.is_echo():
		return

	match event.keycode:
		KEY_F11:
			toggle_fullscreen()
		KEY_ESCAPE:
			get_tree().quit()

func toggle_fullscreen() -> void:
	var window := get_window()

	if window.mode in [Window.MODE_FULLSCREEN, Window.MODE_EXCLUSIVE_FULLSCREEN]:
		window.mode = Window.MODE_WINDOWED
		window.size = Vector2i(1600, 900)
		window.move_to_center()
	else:
		window.mode = Window.MODE_FULLSCREEN
