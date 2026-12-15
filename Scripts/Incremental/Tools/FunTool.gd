class_name FunTool
extends Tool

@export_group("Data")
@export var INCENTIVE_MIN : int
@export var INCENTIVE_MAX : int

@export var MINIMUM_SPENT_TIME : float
@export var MAXIMUM_SPENT_TIME : float

@export var VALUE : float = 20.0
@export var MONEY_GENERATED: float = 10.0

var necessary_clicks : int
var next_cooldown : float

var current_click_amount : int

var tool_timer : float = 0
var playing = false
var readyToUse = false

var STAT_TO_TARGET : Monster.MonsterStatType = Monster.MonsterStatType.FUN
@export var UPGRADE : FunTool:
	set(value):
		UPGRADE = value
		TOOL_UPGRADE = value

func _init() -> void:
	TARGETED_STAT = STAT_TO_TARGET

func start() -> void:
	reset()
	IncrementalGameManager.on_process.connect(_tick)

func randomizeTimes() -> void:
	necessary_clicks = randi_range(INCENTIVE_MIN,INCENTIVE_MAX)
	next_cooldown = randf_range(MINIMUM_SPENT_TIME,MAXIMUM_SPENT_TIME)

func click_fun() -> void:
	if(!playing) :
		current_click_amount += 1
		if(current_click_amount >= necessary_clicks):
			start_cooldown()

func reset() -> void:
	playing = false
	readyToUse = false
	tool_timer = 0
	current_click_amount = 0
	randomizeTimes()

func start_cooldown() -> void:
	playing = true
	tool_timer = next_cooldown
	readyToUse = false

func _tick(delta: float) -> void:
	if(tool_timer > 0):
		tool_timer = maxf(tool_timer - delta, 0)
		if(tool_timer <= 0):
			readyToUse = true
			
	if(readyToUse):
		IncrementalGameManager.gain_money(MONEY_GENERATED)
		IncrementalGameManager.monster.get_stat_by_type(TARGETED_STAT).add(VALUE)
		reset()

func upgrade_tool() -> void:
	if(IncrementalGameManager.money >= UPGRADE_COST and TOOL_UPGRADE != null):
		IncrementalGameManager.gain_money(-UPGRADE_COST)
		ToolManager.funTool = UPGRADE
		ToolManager.on_tool_changed.emit(TARGETED_STAT)
