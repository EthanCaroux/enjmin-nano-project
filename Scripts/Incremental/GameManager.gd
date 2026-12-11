# GameManager.gd
class_name GameManager
extends Node

var money : float = 0
@export var monster : Monster

var tick_timer : float
@export var tick_cooldown : float = 1

#Tools
@export var food_tool : Tool
@export var clean_tool : Tool
@export var fun_tool : Tool
@export var rest_tool : Tool

var food_tool_timer : float = 0
var clean_tool_timer : float = 0
var fun_tool_timer : float = 0
var rest_tool_timer : float = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tick_timer = tick_cooldown

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(monster == null) : return
	
	tick_timer = maxf(tick_timer - delta, 0)
	food_tool_timer = maxf(food_tool_timer - delta, 0)
	clean_tool_timer = maxf(clean_tool_timer - delta, 0)
	fun_tool_timer = maxf(fun_tool_timer - delta, 0)
	rest_tool_timer = maxf(rest_tool_timer - delta, 0)
	
	if(tick_timer <= 0):
		monster._tick(tick_cooldown)
		gain_money(monster.get_money_value())
		tick_timer = tick_cooldown

func gain_money(value : float) -> void :
	money += value

func lose_money(value : float) -> void :
	money = maxf(money - value, 0)

func use_tool(tool : int) -> void : 
	if(tool == 0):
		if(food_tool_timer <= 0):
			monster.add_satiation(food_tool.VALUE)
			gain_money(food_tool.MONEY_GENERATED)
			food_tool_timer = food_tool.COOLDOWN
			
	if(tool == 1):
		if(clean_tool_timer <= 0):
			monster.add_cleanliness(clean_tool.VALUE)
			gain_money(clean_tool.MONEY_GENERATED)
			clean_tool_timer = clean_tool.COOLDOWN
			
	if(tool == 2):
		if(fun_tool_timer <= 0):
			monster.add_fun(fun_tool.VALUE)
			gain_money(fun_tool.MONEY_GENERATED)
			fun_tool_timer = fun_tool.COOLDOWN
			
	if(tool == 3):
		if(rest_tool_timer <= 0):
			monster.add_restfulness(rest_tool.VALUE)
			gain_money(rest_tool.MONEY_GENERATED)
			rest_tool_timer = rest_tool.COOLDOWN

func upgrade_tool(tool : int) -> void : 
	if(tool == 0):
		if(money >= food_tool.UPGRADE_COST and food_tool.TOOL_UPGRADE != null) :
			lose_money(food_tool.UPGRADE_COST)
			food_tool = food_tool.TOOL_UPGRADE
			
	if(tool == 1):
		if(money >= clean_tool.UPGRADE_COST and clean_tool.TOOL_UPGRADE != null) :
			lose_money(clean_tool.UPGRADE_COST)
			clean_tool = clean_tool.TOOL_UPGRADE
			
	if(tool == 2):
		if(money >= fun_tool.UPGRADE_COST and fun_tool.TOOL_UPGRADE != null) :
			lose_money(fun_tool.UPGRADE_COST)
			fun_tool = fun_tool.TOOL_UPGRADE
			
	if(tool == 3):
		if(money >= rest_tool.UPGRADE_COST and rest_tool.TOOL_UPGRADE != null) :
			lose_money(rest_tool.UPGRADE_COST)
			rest_tool = rest_tool.TOOL_UPGRADE
