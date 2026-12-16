class_name AutomaticLight
extends Automatic

@export var TURN_ON_THRESHOLD : int
@export var TURN_OFF_THRESHOLD : int
var lightTool : LightTool

func _init() -> void:
	TARGETED_STAT = Monster.MonsterStatType.RESTFULNESS

func start() -> void:
	lightTool = ToolManager.get_tool_by_type(Monster.MonsterStatType.RESTFULNESS)
	IncrementalGameManager.on_tick.connect(_tick)

func reset() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _tick(delta: float) -> void:
	if(activated):
		if(IncrementalGameManager.monster.get_stat_by_type(lightTool.STAT_TO_TARGET).current_value < TURN_OFF_THRESHOLD):
			lightTool.set_light(false)
		if(IncrementalGameManager.monster.get_stat_by_type(lightTool.STAT_TO_TARGET).current_value > TURN_ON_THRESHOLD):
			lightTool.set_light(true)
