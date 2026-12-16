extends Node

#Script rapidos juste pour communiquer lechec pendant le proto
#j'ai rajouté un son


@export var LoseScreen : Panel
@export var sound: FmodEventEmitter3D
var sound_played := false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(!LoseScreen.visible):
		LoseScreen.visible = IncrementalGameManager.monster.get_stat_by_type(Monster.MonsterStatType.SATISFACTION).current_value <= 0.5
		
	if LoseScreen.visible and not sound_played:
		sound.play()
		sound_played = true
