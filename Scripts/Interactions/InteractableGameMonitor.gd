class_name InteractableGameMonitor
extends Interactable

@export var player_controller : PlayerController
@export var game_screen : Control
@export var sub_viewport : SubViewport
@export var model_outline : Node3D
@export var model_normal : Node3D

@export_group("Screen pointer")
@export var screen_quad : MeshInstance3D
@export var fake_cursor : TextureRect
@export var cursor_hotspot : Vector2 = Vector2.ZERO

@export_group("Cursor shapes")
@export var cursor_arrow : Texture2D
@export var cursor_arrow_hotspot : Vector2 = Vector2.ZERO
@export var cursor_hand : Texture2D
@export var cursor_hand_hotspot : Vector2 = Vector2.ZERO

var _cursor_hotspot : Vector2 = Vector2.ZERO
var _current_shape : int = -1

var mouse_pos : Vector2 = Vector2(-1.0, -1.0)
var over_screen : bool = false

func _ready() -> void:
	toggled_on.connect(_on_toggled_on)
	toggled_off.connect(_on_toggled_off)
	player_controller.screen_mode_toggled_on.connect(_on_screen_mode_toggled_on)
	player_controller.screen_mode_toggled_off.connect(_on_screen_mode_toggled_off)

	_on_screen_mode_toggled_on()
	_apply_state()

func _exit_tree() -> void:
	_restore_real_cursor()

func _process(_delta : float) -> void:
	if active:
		return
		
	_update_pointer(get_viewport().get_mouse_position())
	
	if over_screen:
		_update_cursor_shape()

func _input(event : InputEvent) -> void:
	if active:
		return

	if event is InputEventKey:
		sub_viewport.push_input(event)

	elif event is InputEventMouseMotion:
		_update_pointer(event.position)

	elif event is InputEventMouseButton:
		_update_pointer(event.position)

		# releases are always forwarded, otherwise a button pressed on the
		# screen could stay "held" if you let go outside of it
		if over_screen or not event.pressed:
			var button := event.duplicate() as InputEventMouseButton
			button.position = mouse_pos
			button.global_position = mouse_pos
			sub_viewport.push_input(button)

			if over_screen:
				# remove this line if it conflicts with your player controller
				get_viewport().set_input_as_handled()



# --- pointer logic ---
func _update_pointer(window_pos : Vector2) -> void:
	var hit : Variant = _project_to_screen(window_pos)

	if hit == null:
		if over_screen:
			over_screen = false
			_on_pointer_left()
		return

	var p : Vector2 = hit
	var rel := p - mouse_pos

	if not over_screen:
		over_screen = true
		rel = Vector2.ZERO
		_on_pointer_entered()
	elif rel.is_zero_approx():
		return

	mouse_pos = p
	_update_cursor_sprite()
	_push_motion(p, rel)

# returns the position inside the subviewport, or null if not over the screen
func _project_to_screen(window_pos : Vector2) -> Variant:
	var cam := get_viewport().get_camera_3d()
	if cam == null or screen_quad == null or screen_quad.mesh == null:
		return null

	var origin := cam.project_ray_origin(window_pos)
	var dir := cam.project_ray_normal(window_pos)

	# do the whole intersection in the quad's local space,
	# so scale, rotation and off-center meshes all just work
	var inv := screen_quad.global_transform.affine_inverse()
	var l_origin := inv * origin
	var l_dir := inv.basis * dir

	# the quad faces +Z, so a ray coming from the front travels towards -Z
	if l_dir.z >= 0.0:
		return null

	var aabb := screen_quad.mesh.get_aabb()
	var t := (aabb.position.z - l_origin.z) / l_dir.z
	if t < 0.0:
		return null

	var local := l_origin + l_dir * t

	var uv := Vector2(
		(local.x - aabb.position.x) / aabb.size.x,
		1.0 - (local.y - aabb.position.y) / aabb.size.y
	)
	if uv.x < 0.0 or uv.x > 1.0 or uv.y < 0.0 or uv.y > 1.0:
		return null

	return uv * Vector2(sub_viewport.size)

func _push_motion(pos : Vector2, rel : Vector2) -> void:
	var motion := InputEventMouseMotion.new()
	motion.position = pos
	motion.global_position = pos
	motion.relative = rel
	motion.button_mask = Input.get_mouse_button_mask()
	sub_viewport.push_input(motion)

func _on_pointer_entered() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	_current_shape = -1
	_update_fake_cursor_visibility()
	
func _on_pointer_left() -> void:
	_restore_real_cursor()
	_update_fake_cursor_visibility()
	# motion far outside the viewport makes controls drop their hover state
	_push_motion(Vector2(-10000.0, -10000.0), Vector2.ZERO)

func _restore_real_cursor() -> void:
	# only undo our own change, the player controller may have set another mode
	if Input.mouse_mode == Input.MOUSE_MODE_HIDDEN:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _release_pointer() -> void:
	if over_screen:
		over_screen = false
		_on_pointer_left()

func _update_cursor_sprite() -> void:
	if fake_cursor:
		fake_cursor.position = mouse_pos - _cursor_hotspot
		
func _update_fake_cursor_visibility() -> void:
	if fake_cursor:
		fake_cursor.visible = over_screen and !active

func _update_cursor_shape() -> void:
	if fake_cursor == null:
		return

	var shape : int = Control.CURSOR_ARROW
	var hovered := sub_viewport.gui_get_hovered_control()
	if hovered != null and hovered != fake_cursor:
		var local := hovered.get_global_transform_with_canvas().affine_inverse() * mouse_pos
		shape = hovered.get_cursor_shape(local)

		if shape == Control.CURSOR_ARROW and hovered is BaseButton:
			if not (hovered as BaseButton).disabled:
				shape = Control.CURSOR_POINTING_HAND
	
	if shape == _current_shape:
		return
	_current_shape = shape

	match shape:
		Control.CURSOR_POINTING_HAND:
			_set_cursor(cursor_hand, cursor_hand_hotspot)
		_:
			_set_cursor(cursor_arrow, cursor_arrow_hotspot)

func _set_cursor(tex : Texture2D, hotspot : Vector2) -> void:
	# fall back to the arrow if that shape has no texture assigned
	if tex == null:
		tex = cursor_arrow
		hotspot = cursor_arrow_hotspot
	fake_cursor.texture = tex
	fake_cursor.reset_size()  # TextureRect grows with the texture but doesn't shrink on its own
	_cursor_hotspot = hotspot
	_update_cursor_sprite()


# --- state ---
func _on_toggled_on() -> void:
	_apply_state()

func _on_toggled_off() -> void:
	_apply_state()

func _apply_state() -> void:
	if !active:
		player_controller.toggle_screen_mode(true)
		is_not_disableable = true

	_apply_visuals()

func _on_screen_mode_toggled_on() -> void:
	active = false
	is_not_disableable = true
	over_screen = false
	mouse_pos = Vector2(-1.0, -1.0)
	_apply_visuals()

func _on_screen_mode_toggled_off() -> void:
	active = true
	is_not_disableable = false
	_release_pointer()
	_apply_visuals()

func _apply_visuals() -> void:
	# game_screen.visible = !active
	_update_fake_cursor_visibility()

	shows_interact_cursor = active
	model_outline.visible = active
	model_normal.visible = !active
