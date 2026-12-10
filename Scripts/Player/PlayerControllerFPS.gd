# Base FPS Camera Controller by "Yosoyfreeman" on GitHub
# https://github.com/yosoyfreeman/godot_fps_camera/blob/main/player/src/aim_look.gd

extends Node3D

@export var head : Node3D

@export_subgroup("Pitch", "pitch_")
@export_range(-90, 90, 0.1, "degrees") var pitch_max: float = 90
@export_range(-90, 90, 0.1, "degrees") var pitch_min: float = -90

@export_subgroup("Mouse", "mouse_")

## How many degrees the camera rotates by each unit reported by the mouse.
## This should be an small value and depends on your intended exposed [member sensitivity]. [br][br]
## The default value is meant to work with a sensitivity of [b]5[/b], in a range of [b]0 - 10[/b].
@export_range(0.01, 0.01, 0.01, "hide_slider", "or_greater", "degrees") var mouse_degrees_per_unit: float = 0.01

## The sensitivity the user is meant to adjust.[br] [br]If [member mouse_degrees_per_unit] is [b]0.5[/b]
## and this value is set to [b]2[/b] the final result will be [b]1[/b] degree of rotation by each unit.
@export_range(0.1, 10, 0.05, "or_greater") var mouse_sensitivity: float = 5

func _ready() -> void:
	Input.set_use_accumulated_input(false)

func _unhandled_input(event)->void:
	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		if event is InputEventKey:
			if event.is_action_pressed("ui_cancel"):
				get_tree().quit()

		if event is InputEventMouseButton:
			if event.button_index == 1:
				Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

		return

	if event is InputEventKey:
		if event.is_action_pressed("ui_cancel"):
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

		return

	if event is InputEventMouseMotion:
		mouse_look(event)

## Handles aim look with the mouse.
func mouse_look(event: InputEventMouseMotion)-> void:
	var motion: Vector2 = event.screen_relative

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
