extends Node

@export var spriteToManipulate : Sprite2D
var in_danger : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	IncrementalGameManager.on_tick.connect(_tick)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _tick(delta: float) -> void:
	for key in IncrementalGameManager.monster.MonsterAllStats.keys():
		var stat = IncrementalGameManager.monster.MonsterAllStats[key]
		in_danger = stat.current_value <= stat.DANGER_ZONE
		if(in_danger) :
			break
	
	if(in_danger):
		if spriteToManipulate.visible == true :
			spriteToManipulate.visible = false
		else :
			spriteToManipulate.visible = true
	else:
		spriteToManipulate.visible = false
