extends Node3D

@export var camera : PlayerController
var RAY_LENGTH : float = 1000

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		try_interact()

func _process(delta: float) -> void:
	var result = probe()
	var over_interactable := _is_hovering_interactable(result)
	CursorManager.request_pointer(self, over_interactable or camera.is_over_clickable_edge())

func _exit_tree() -> void:
	CursorManager.request_pointer(self, false)

func _is_hovering_interactable(result : Dictionary) -> bool:
	if result.is_empty() or not result.collider is Interactable:
		return false
	var collider : Interactable = result.collider
	if not collider.shows_interact_cursor:
		return false
	if collider.is_not_player_enableable:
		return collider.active
	return true

func try_interact() -> void:
	# Edge clicks belong to the camera controller
	if camera.is_over_clickable_edge():
		return
	var result = probe()
	if not result.is_empty() and result.collider is Interactable:
		result.collider.player_interact()

func probe() -> Dictionary:
	var space_state = get_world_3d().direct_space_state
	var mousepos = get_viewport().get_mouse_position()

	var origin = camera.project_ray_origin(mousepos)
	var end = origin + camera.project_ray_normal(mousepos) * RAY_LENGTH
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	query.collide_with_areas = true

	return space_state.intersect_ray(query)
