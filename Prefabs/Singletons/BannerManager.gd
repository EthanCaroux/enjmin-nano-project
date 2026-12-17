extends Control

@export var RESTING_POSITION : Control
@export var PIVOT_TO_MOVE : Control
@export var BANNER_SPEED : int
@export var BANNER_PANEL : Panel
@export var BannerLabel : Label

var timer : float

func display_on_banner(text : String, time : float) -> void:
	BannerLabel.text = text
	timer = time

func reset_banner() -> void:
	BANNER_PANEL.visible = false
	PIVOT_TO_MOVE.position = RESTING_POSITION.position

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(timer > 0):
		BANNER_PANEL.visible = true
		PIVOT_TO_MOVE.position.x += BANNER_SPEED * delta
		timer = maxf(timer - delta, 0)
		if(timer <= 0):
			BannerLabel.text = ""
			reset_banner()
