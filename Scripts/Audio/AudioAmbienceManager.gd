extends Node

@export var emitter : FmodEventEmitter3D
@export var emitter_screamer : FmodEventEmitter3D
@export var emitter_lofi : FmodEventEmitter3D
@export var max_value := 6.0

var value := 2

enum AmbienceMode {
	MainMenu,
	Onboarding,
	Kawaii,
	Kowaii,
	Screamer,
	GoodEnding
}

func _ready() -> void:
	while FmodServer.banks_still_loading():
		await get_tree().process_frame
	
	emitter.set_parameter("Flipometre", value)
	if not emitter.started:
		emitter.play()

func set_mode(mode : AmbienceMode):
	emitter_lofi.stop()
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
		AmbienceMode.GoodEnding:
			value = 0
			emitter_lofi.play()
