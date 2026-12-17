extends Node

@export var emitter : FmodEventEmitter2D
@export var emitter_screamer : FmodEventEmitter3D
@export var max_value := 6.0

var value := 2

enum AmbienceMode {
	MainMenu,
	Onboarding,
	Kawaii,
	Kowaii,
	Screamer
}

func _ready() -> void:
	if not emitter.started:
		emitter.play()
	await get_tree().process_frame
	emitter.set_parameter("Flipometre", value)

func set_mode(mode : AmbienceMode):
	match mode:
		AmbienceMode.MainMenu:
			value = 1
		AmbienceMode.Onboarding:
			value = 2
		AmbienceMode.Kawaii:
			value = 3
		AmbienceMode.Kowaii:
			value = 4
		AmbienceMode.Screamer:
			value = 0
			emitter_screamer.play()
