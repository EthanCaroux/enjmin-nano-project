extends Node3D

@export var camera : Camera3D
var RAY_LENGTH : float = 1000

func _ready() -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		try_interact()

func _process(delta: float) -> void:
	pass

func try_interact():
	var space_state = get_world_3d().direct_space_state
	var mousepos = get_viewport().get_mouse_position()

	var origin = camera.project_ray_origin(mousepos)
	var end = origin + camera.project_ray_normal(mousepos) * RAY_LENGTH
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	query.collide_with_areas = true

	var result = space_state.intersect_ray(query)
	if not result.is_empty():
		var hit = result.collider
		if hit is Interactable:
			hit.interact()
		
		print("Hit: ", hit.name)
