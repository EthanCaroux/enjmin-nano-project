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
	var mode := DisplayServer.window_get_mode()
	var is_fullscreen := mode in [
		DisplayServer.WINDOW_MODE_FULLSCREEN,
		DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
	]
	DisplayServer.window_set_mode(
		DisplayServer.WINDOW_MODE_WINDOWED if is_fullscreen
		else DisplayServer.WINDOW_MODE_FULLSCREEN
	)
