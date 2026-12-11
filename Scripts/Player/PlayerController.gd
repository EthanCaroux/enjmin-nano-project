extends Node3D

@export var head : Node3D

@export_subgroup("Pitch", "pitch_")
@export_range(-90, 90, 0.1, "degrees") var pitch_max: float = 90
@export_range(-90, 90, 0.1, "degrees") var pitch_min: float = -90

@export_subgroup("Yaw", "yaw_")
@export_range(-180, 180, 0.1, "degrees") var yaw_max: float = 90
@export_range(-180, 180, 0.1, "degrees") var yaw_min: float = -90

@export_subgroup("Mouse", "mouse_")
@export_range(0, 1000, 1) var mouse_screen_border_size = 100

@export_range(0.01, 0.01, 0.01, "hide_slider", "or_greater", "degrees") var mouse_degrees_per_unit : float = 0.01

@export var mouse_sensitivity : Vector2 = Vector2(5, 5)

var mouse_position : Vector2
var viewport_size : Vector2
var mouse_inside_window : bool

func _ready() -> void:
	Input.set_use_accumulated_input(false)
	viewport_size = get_viewport().get_visible_rect().size
	mouse_inside_window = is_cursor_in_window()

func _unhandled_input(event)->void:
	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		if event is InputEventKey:
			if event.is_action_pressed("ui_cancel"):
				get_tree().quit()
	
	if event is InputEventMouseMotion:
		mouse_position = event.position

func _process(delta: float) -> void:
	# Prevent mouse movement outside of window
	viewport_size = get_viewport().get_visible_rect().size
	mouse_inside_window = is_cursor_in_window()
	
	# Move camera in the direction of the edge the cursor is on (or not at all if not close to edge)
	var direction := Vector2.ZERO
	if mouse_inside_window:
		direction = mouse_position_within_move_bounds(mouse_position)
	mouse_look(direction)

func mouse_position_within_move_bounds(mouse_pos) -> Vector2:
	var direction : Vector2
	
	# Left edge
	if (mouse_pos.x < mouse_screen_border_size):
		var amt = 1 - inverse_lerp(0, mouse_screen_border_size, mouse_position.x)
		direction.x = -amt
		print(amt)
		
	# Right edge
	elif (mouse_pos.x > viewport_size.x - mouse_screen_border_size):
		var amt = inverse_lerp(viewport_size.x - mouse_screen_border_size, viewport_size.x, mouse_position.x)
		direction.x = amt
		print(amt)
		
	# Upper edge
	if (mouse_pos.y < mouse_screen_border_size):
		var amt = 1 - inverse_lerp(0, mouse_screen_border_size, mouse_position.y)
		direction.y = -amt
		print(amt)
		
	# Lower edge
	elif (mouse_pos.y > viewport_size.y - mouse_screen_border_size):
		var amt = inverse_lerp(viewport_size.y - mouse_screen_border_size, viewport_size.y, mouse_position.y)
		direction.y = amt
		print(amt)
		
	return direction



## Handles aim look with the mouse.
func mouse_look(direction:Vector2)-> void:
	var motion : Vector2 = direction
	
	motion *= mouse_degrees_per_unit
	motion *= mouse_sensitivity

	add_yaw(motion.x)
	add_pitch(motion.y)
	clamp_pitch()

## Rotates the character around the local Y axis by a given amount (In degrees) to achieve yaw.
func add_yaw(amount)->void:
	if is_zero_approx(amount):
		return

	rotate_object_local(Vector3.DOWN, deg_to_rad(amount))
	orthonormalize()


## Rotates the head around the local x axis by a given amount (In degrees) to achieve pitch.
func add_pitch(amount)->void:
	if is_zero_approx(amount):
		return

	head.rotate_object_local(Vector3.LEFT, deg_to_rad(amount))
	head.orthonormalize()


## Clamps the pitch between pitch_min and pitch_max.
func clamp_pitch()->void:
	if head.rotation.x > deg_to_rad(pitch_min) and head.rotation.x < deg_to_rad(pitch_max):
		return

	head.rotation.x = clamp(head.rotation.x, deg_to_rad(pitch_min), deg_to_rad(pitch_max))
	head.orthonormalize()
	
func is_cursor_in_window() -> bool:
	var win := get_window()
	var cursor := Vector2(DisplayServer.mouse_get_position())
	var win_rect := Rect2(Vector2(win.position), Vector2(win.size))
	return win_rect.has_point(cursor)
