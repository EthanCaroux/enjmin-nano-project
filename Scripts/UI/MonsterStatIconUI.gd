class_name MonsterStatIconUI
extends Node

@export var STAT_TO_DISPLAY : Monster.MonsterStatType
@export var icon : TextureRect
@export var gradient : Sprite2D
@export var sound: FmodEventEmitter3D

var stat : MonsterStat

var last_value : float
var last_int_value : int

var blinking_timer = 0
var in_warning : bool = false
var in_danger : bool = false
var warning_cooldown : float = 0.4
var danger_cooldown : float = 0.15
var audio_played : bool = false


func _ready() -> void:
	stat = IncrementalGameManager.monster.get_stat_by_type(STAT_TO_DISPLAY)
	IncrementalGameManager.on_tick.connect(_tick)
	
	
func _tick(delta : float) -> void:
	var int_value : int = stat.current_value
	var difference = int_value - last_int_value
	
	if(difference != 0):
		if(int_value < stat.WARNING_ZONE):
			if(int_value < stat.DANGER_ZONE):
				in_danger = true
				if sound != null and audio_played == false:
					sound.play()
					audio_played = true
			else : 
				in_warning = true
		elif(last_int_value < stat.WARNING_ZONE):
			in_warning = false
			in_danger = false
			audio_played = false

	last_value = stat.current_value
	last_int_value = last_value

func _process(delta : float) -> void :
	if(blinking_timer > 0):
		blinking_timer = maxf(blinking_timer - delta, 0)
		if(blinking_timer <= 0):
			icon.visible = !icon.visible
	else :
		if(in_warning) :
				if(in_danger) :
					blinking_timer = danger_cooldown
				else :
					blinking_timer = warning_cooldown
		else : 
			icon.visible = false
