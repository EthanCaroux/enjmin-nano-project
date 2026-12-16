class_name InteractableLightbulb
extends InteractableModelAndLight

@export var light_intensity_range : Vector2 = Vector2(0.1,0.6)
@export var light_lerp_speed : float = 2
var blinking_duration : float = 2.39
var light_intensity_target : float = 0.6

@export var sound_blink : FmodEventEmitter3D

var blinking_timer : float

func _process(delta : float) -> void:
	if not active:
		light_source.light_energy = 0
		sound_blink.stop()
		return
	
	light_source.light_energy = lerp(light_source.light_energy, light_intensity_target, delta * light_lerp_speed)
	
	if blinking_timer > 0:
		light_intensity_target = RandomNumberGenerator.new().randf_range(light_intensity_range.x, light_intensity_range.y)
		blinking_timer -= delta
	elif blinking_timer <= 0:
		light_intensity_target = light_intensity_range.y

func blink():
	blinking_timer = blinking_duration
	sound_blink.play()
