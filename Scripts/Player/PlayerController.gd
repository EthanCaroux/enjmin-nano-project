extends Camera3D

class_name PlayerController

enum TouchedEdge {
	NONE,
	LEFT,
	RIGHT
}

@export var playerHUD : PlayerHUD

@export_category("Mouse")
@export_range(25, 500, 5) var mouse_screen_border_size : int  = 100

@export_category("Camera")
@export_range(0.5, 50, 0.5) var camera_lerp_speed : float = 10
@export var camera_default_position : int
@export var camera_wrap_around : bool
@export var camera_positions : Array[Node3D]

@export_category("Sound")
@export var sound_switchangle : FmodEventEmitter3D

var current_camera_position : int
var viewport_size : Vector2
var last_touched_edge : TouchedEdge

func _ready() -> void:
	Input.set_use_accumulated_input(false)
	viewport_size = get_viewport().get_visible_rect().size
	current_camera_position = clampi(camera_default_position, 0, camera_positions.size()-1)

func _unhandled_input(event) -> void:
	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		if event is InputEventKey:
			if event.is_action_pressed("ui_cancel"):
				get_tree().quit()
	
	# Has moved the mouse
	if event is InputEventMouseMotion:
		# What edge of the screen was touched
		var value : TouchedEdge = get_touched_edge(event.position)
		
		# Cursor isnt outside window
		var in_window : bool = is_cursor_in_window(event.position)
		
		# Ensure player has left the edge they previously touched
		var left_edge : bool = last_touched_edge == TouchedEdge.NONE
		
		if (in_window and left_edge):
			on_touched_edge(value)


func _process(delta : float) -> void:
	viewport_size = get_viewport().get_visible_rect().size
	update_camera(delta)

func update_camera(delta : float) -> void:
	var target : Node3D = camera_positions[current_camera_position] 
	var weight : float = clampf(delta * camera_lerp_speed, 0.0, 1.0)
	transform = transform.interpolate_with(target.transform, weight)

func on_touched_edge(touched_edge: TouchedEdge) -> void:
	var old_camera_position = current_camera_position
	var size := camera_positions.size()
	if size == 0:
		return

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
		
		# Update HUD to reflect
		var visible_left : bool = current_camera_position > 0
		var visible_right : bool = current_camera_position < size-1
		playerHUD.update_edges_available(visible_left, visible_right)
	
	last_touched_edge = touched_edge
	if current_camera_position != old_camera_position:
		sound_switchangle.play()

func get_touched_edge(mouse_pos) -> TouchedEdge:
	var touched_edge : TouchedEdge = TouchedEdge.NONE
	
	# Left edge
	if (mouse_pos.x < mouse_screen_border_size):
		return TouchedEdge.LEFT
		
	# Right edge
	elif (mouse_pos.x > viewport_size.x - mouse_screen_border_size):
		return TouchedEdge.RIGHT
		
	if last_touched_edge != TouchedEdge.NONE and touched_edge == TouchedEdge.NONE:
		last_touched_edge = TouchedEdge.NONE
	
	return touched_edge

func is_cursor_in_window(mouse_position) -> bool:
	var win := get_window()
	var cursor := Vector2(DisplayServer.mouse_get_position())
	var win_rect := Rect2(Vector2(win.position), Vector2(win.size))
	return win_rect.has_point(cursor)
