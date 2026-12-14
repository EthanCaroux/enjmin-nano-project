extends Control

class_name PlayerHUD

@export var mouse_edge_left : ColorRect
@export var mouse_edge_right : ColorRect

func update_edges_available(left : bool, right : bool) -> void:
	mouse_edge_left.visible = left
	mouse_edge_right.visible = right
