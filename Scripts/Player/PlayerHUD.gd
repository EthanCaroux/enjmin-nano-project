extends Control

class_name PlayerHUD

@export var mouse_edge_left : ColorRect
@export var mouse_edge_right : ColorRect
@export var mouse_edge_bottom : ColorRect

func update_edges_available(left : bool, right : bool, bottom : bool) -> void:
	mouse_edge_left.visible = left
	mouse_edge_right.visible = right
	mouse_edge_bottom.visible = bottom
