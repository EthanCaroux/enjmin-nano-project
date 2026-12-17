class_name MonsterStatIconUI
extends TextureProgressBar

@export var STAT_TO_DISPLAY : Monster.MonsterStatType

@export_group("Colors")
@export var normal_color : Color = Color.WHITE
@export var warning_color : Color = Color.ORANGE
@export var danger_color : Color = Color.RED

@export_group("Animation")
@export var fill_speed : float = 150.0

@export_group("Audio")
@export var sound : FmodEventEmitter3D

var stat : MonsterStat
var target_ratio : float
var audio_played : bool = false

func _ready() -> void:
	stat = IncrementalGameManager.monster.get_stat_by_type(STAT_TO_DISPLAY)
	IncrementalGameManager.on_process.connect(_tick)
	
	_refresh()
	ratio = target_ratio
	
func _tick(_delta : float) -> void:
	_refresh()

func _process(delta : float) -> void:
	ratio = move_toward(ratio, target_ratio, fill_speed * delta)

func _refresh() -> void:
	target_ratio = clampf(inverse_lerp(0.0, 100.0, stat.current_value), 0.0, 1.0)
	
	if stat.current_value < stat.DANGER_ZONE:
		tint_progress = danger_color
		if sound != null and not audio_played:
			sound.play()
			audio_played = true
	elif stat.current_value < stat.WARNING_ZONE:
		tint_progress = warning_color
	else:
		tint_progress = normal_color
		audio_played = false
