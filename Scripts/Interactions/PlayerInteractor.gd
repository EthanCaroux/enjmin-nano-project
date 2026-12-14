extends Node3D

@export var camera : Camera3D
var RAY_LENGTH : float = 1000

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		try_interact()

func _process(delta: float) -> void:
	var result = probe()
	change_cursor(result)

func probe() -> Dictionary:
	var space_state = get_world_3d().direct_space_state
	var mousepos = get_viewport().get_mouse_position()

	var origin = camera.project_ray_origin(mousepos)
	var end = origin + camera.project_ray_normal(mousepos) * RAY_LENGTH
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	query.collide_with_areas = true

	return space_state.intersect_ray(query)

func change_cursor(result : Dictionary) -> void:
	if not result.is_empty() and result.collider is Interactable and result.collider.shows_interact_cursor:
		Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	else:
		Input.set_default_cursor_shape(Input.CURSOR_ARROW)

func try_interact() -> void:
	var result = probe()
	if not result.is_empty() and result.collider is Interactable:
		result.collider.interact()
