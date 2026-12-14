class_name ShopUI
extends Node

var control : Control
var shop : Shop

@export var buttons : Array[Button]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	control = $"."

func initialize_attributes(items : Array[StationaryBuffItem]) -> void:
	for i in items.size():
		buttons[i].text = "Buy : " + items[i].NAME + "\n Cost : "  + str(items[i].COST) + "\n Effect : " + str(items[i].EFFECT)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_back_button_pressed() -> void:
	control.visible = !control.visible
