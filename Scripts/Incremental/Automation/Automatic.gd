class_name Automatic
extends Resource

@export_group("Display Data")
@export var NAME : String
@export var COST: int = 100.0

@export_group("Display")
@export var SHOP_IMAGE : Texture2D
@export var CANT_AFFORD_SHOP_IMAGE : Texture2D
@export var BOUGHT_SHOP_IMAGE : Texture2D
@export var SCENE_SPRITE_FULL : Texture2D
var TARGETED_STAT : Monster.MonsterStatType

var activated : bool = false

func start() -> void:
	pass

func reset() -> void:
	activated = false

func try_buy() -> void:
	if(IncrementalGameManager.money > COST and !activated):
		IncrementalGameManager.gain_money(-COST)
		IncrementalGameManager.add_stationary_item(self)
		activated = true
	
