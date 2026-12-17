extends Camera3D

class_name PlayerController

enum TouchedEdge {
	NONE,
	LEFT,
	RIGHT,
	BOTTOM
}

signal screen_mode_toggled_on
signal screen_mode_toggled_off

@export var playerHUD : PlayerHUD

@export_category("Mouse")
@export_range(25, 500, 5) var mouse_screen_border_size_sides : int  = 100
@export_range(25, 500, 5) var mouse_screen_border_size_bottom : int  = 100

@export_category("Camera")
@export_range(0.5, 50, 0.5) var camera_lerp_speed : float = 10
@export var camera_default_position : int
@export var camera_wrap_around : bool
@export var camera_positions : Array[Node3D]
@export var camera_position_screen : Node3D
@export var camera_position_screen_zoomed : Node3D
@export var camera_position_ending : Node3D

@export_category("Sound")
@export var sound_switchangle : FmodEventEmitter3D
@export var sound_zoom : FmodEventEmitter3D
@export var sound_unzoom : FmodEventEmitter3D

var current_camera_position : int
var current_camera_target : Node3D
var viewport_size : Vector2
var last_touched_edge : TouchedEdge
var is_in_screen_mode : bool
var is_in_tutorial_mode : bool
var is_in_ending_mode : bool

func _ready() -> void:
	Input.set_use_accumulated_input(false)
	viewport_size = get_viewport().get_visible_rect().size
	current_camera_position = clampi(camera_default_position, 0, camera_positions.size()-1)

func start_tutorial_mode() -> void:
	# Prevents interaction with camera 
	is_in_tutorial_mode = true
	is_in_screen_mode = true
	
	# Starts in zoomed in mode
	current_camera_target = camera_position_screen_zoomed
	
	# Hides HUD edges
	playerHUD.update_edges_available(false, false, false)
	
	# Signals the game monitor to be active
	screen_mode_toggled_on.emit()


func end_tutorial_mode() -> void:
	is_in_tutorial_mode = false
	current_camera_target = camera_position_screen
	playerHUD.update_edges_available(false, false, true)
	sound_unzoom.play()

func _unhandled_input(event) -> void:
	if is_in_ending_mode:
		return

	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		if event is InputEventKey and event.is_action_pressed("ui_cancel"):
			get_tree().quit()

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		var edge := get_available_edge_under_mouse()
		if edge != TouchedEdge.NONE:
			on_touched_edge(edge)
			get_viewport().set_input_as_handled()
			return

	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_LEFT:
			on_touched_edge(TouchedEdge.LEFT)
		elif event.keycode == KEY_RIGHT:
			on_touched_edge(TouchedEdge.RIGHT)
		elif event.keycode == KEY_DOWN:
			on_touched_edge(TouchedEdge.BOTTOM)

func _process(delta : float) -> void:
	viewport_size = get_viewport().get_visible_rect().size
	update_camera(delta)
	CursorManager.request_pointer(self, get_available_edge_under_mouse() != TouchedEdge.NONE)

func _exit_tree() -> void:
	CursorManager.request_pointer(self, false)

func update_camera(delta : float) -> void:
	var target : Node3D = current_camera_target 
	var weight : float = clampf(delta * camera_lerp_speed, 0.0, 1.0)
	transform = transform.interpolate_with(target.transform, weight)

func on_touched_edge(touched_edge: TouchedEdge) -> void:
	if is_in_tutorial_mode or is_in_ending_mode:
		return
	
	var old_camera_position = current_camera_position
	var size := camera_positions.size()
	if size == 0:
		return

	if !is_in_screen_mode:
		# Adding size before the modulo keeps the result positive when going below 0
		if camera_wrap_around:
			if touched_edge == TouchedEdge.LEFT:
				current_camera_position = (current_camera_position - 1 + size) % size
			elif touched_edge == TouchedEdge.RIGHT:
				current_camera_position = (current_camera_position + 1) % size
		else:
			if touched_edge == TouchedEdge.LEFT:
				current_camera_position = clampi(current_camera_position - 1, 0, size-1)
			elif touched_edge == TouchedEdge.RIGHT:
				current_camera_position = clampi(current_camera_position + 1, 0, size-1)
		
		current_camera_target = camera_positions[current_camera_position]
	elif touched_edge == TouchedEdge.BOTTOM:
		toggle_screen_mode(false)
	
	last_touched_edge = touched_edge
	
	# Play sound
	if current_camera_position != old_camera_position:
		sound_switchangle.play()
	
	update_hud()

func get_touched_edge(mouse_pos : Vector2) -> TouchedEdge:
	if mouse_pos.x < mouse_screen_border_size_sides:
		return TouchedEdge.LEFT
	elif mouse_pos.x > viewport_size.x - mouse_screen_border_size_sides:
		return TouchedEdge.RIGHT
	elif mouse_pos.y > viewport_size.y - mouse_screen_border_size_bottom:
		return TouchedEdge.BOTTOM
	return TouchedEdge.NONE

func is_edge_available(edge : TouchedEdge) -> bool:
	# Mirrors the logic in on_touched_edge and update_hud so hover and click agree
	if is_in_screen_mode:
		return edge == TouchedEdge.BOTTOM
	if camera_wrap_around:
		return edge == TouchedEdge.LEFT or edge == TouchedEdge.RIGHT
	match edge:
		TouchedEdge.LEFT:
			return current_camera_position > 0
		TouchedEdge.RIGHT:
			return current_camera_position < camera_positions.size() - 1
	return false

func get_available_edge_under_mouse() -> TouchedEdge:
	if is_in_tutorial_mode or is_in_ending_mode:
		return TouchedEdge.NONE
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		return TouchedEdge.NONE
	var edge := get_touched_edge(get_viewport().get_mouse_position())
	if edge != TouchedEdge.NONE and is_edge_available(edge):
		return edge
	return TouchedEdge.NONE

func is_over_clickable_edge() -> bool:
	return get_available_edge_under_mouse() != TouchedEdge.NONE

func toggle_screen_mode(active : bool):
	if is_in_tutorial_mode:
		return
	
	is_in_screen_mode = active
	if active:
		current_camera_target = camera_position_screen
		sound_zoom.play()
	else:
		current_camera_target = camera_positions[camera_default_position]
		sound_unzoom.play()
		screen_mode_toggled_off.emit()
	
	update_hud()

func set_to_ending_mode():
	is_in_ending_mode = true
	current_camera_target = camera_position_ending
	playerHUD.update_edges_available(false, false, false)

func update_hud():
	if is_in_tutorial_mode:
		return
	
	if !camera_wrap_around:
		var visible_left : bool = !is_in_screen_mode && current_camera_position > 0
		var visible_right : bool = !is_in_screen_mode && current_camera_position < camera_positions.size()-1
		playerHUD.update_edges_available(visible_left, visible_right, is_in_screen_mode)
	else:
		playerHUD.update_edges_available(!is_in_screen_mode, !is_in_screen_mode, is_in_screen_mode)

func is_cursor_in_window(mouse_position) -> bool:
	var win := get_window()
	var cursor := Vector2(DisplayServer.mouse_get_position())
	var win_rect := Rect2(Vector2(win.position), Vector2(win.size))
	return win_rect.has_point(cursor)
