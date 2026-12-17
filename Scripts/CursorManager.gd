extends Node

# Keyed by source instance id so each script owns its own entry
var _pointer_requests : Dictionary = {}

func _ready() -> void:
	# Run after every other _process so this has the final say on the frame
	process_priority = 1000

func request_pointer(source : Object, wants_pointer : bool) -> void:
	var id := source.get_instance_id()
	if wants_pointer:
		_pointer_requests[id] = true
	else:
		_pointer_requests.erase(id)

func _process(_delta : float) -> void:
	var shape := Input.CURSOR_POINTING_HAND if not _pointer_requests.is_empty() else Input.CURSOR_ARROW
	Input.set_default_cursor_shape(shape)
