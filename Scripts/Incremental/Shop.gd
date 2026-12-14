class_name Shop
extends Node

@export var ShopDisplay : ShopUI
@export var incrementalGameManager : IncrementalGameManager
@export var ITEMS_ON_SALE : Array[StationaryBuffItem]

func _ready() -> void:
	ShopDisplay.initialize_attributes(ITEMS_ON_SALE)

func try_buy_item(key : int) -> void:
	var itemToBuy = ITEMS_ON_SALE[key]
	if (itemToBuy.COST < incrementalGameManager.money):
		incrementalGameManager.add_stationary_item(itemToBuy)
