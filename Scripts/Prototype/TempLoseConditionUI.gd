extends Node

#Script rapidos juste pour communiquer lechec pendant le proto

@export var LoseScreen : Panel

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(!LoseScreen.visible):
		LoseScreen.visible = IncrementalGameManager.monster.get_stat_by_type(Monster.MonsterStatType.SATISFACTION).current_value <= 0.5
