class_name ShopUI
extends Node

var control : Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	control = $"."

func _on_back_button_pressed() -> void:
	control.visible = !control.visible
	IncrementalGameManager.shop_is_up = control.visible 
