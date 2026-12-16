extends Node
class_name AudioAmbienceManager

@export var emitter: FmodEventEmitter2D
@export var step_time := 3.0
@export var max_value := 6.0

var value := 0.0

func _ready() -> void:
	if not emitter.started:
		emitter.play()
	await get_tree().process_frame
	emitter.set_parameter("Flipometre", value)

	var t := Timer.new()
	t.wait_time = step_time
	t.timeout.connect(increase_flipometre)
	add_child(t)
	t.start()

func increase_flipometre() -> void:
	value = minf(value + 1.0, max_value)
	emitter.set_parameter("Flipometre", value)
