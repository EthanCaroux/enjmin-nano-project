extends FmodEventEmitter3D

const FLIPOMETRE_PARAMETER := "Flipometre"
const START_VALUE := 0.0
const END_VALUE := 5.0
const DURATION_SECONDS := 300.0

var elapsed_seconds := 0.0

func _ready() -> void:
	set_parameter(FLIPOMETRE_PARAMETER, START_VALUE)

func _process(delta: float) -> void:
	elapsed_seconds = minf(elapsed_seconds + delta, DURATION_SECONDS)
	var progress := elapsed_seconds / DURATION_SECONDS
	set_parameter(FLIPOMETRE_PARAMETER, lerpf(START_VALUE, END_VALUE, progress))

	if elapsed_seconds >= DURATION_SECONDS:
		set_process(false)
