class_name ItemsDisplayUI
extends Node

@export var displayLabels : Array[Label]

func assign_item(item : StationaryBuffItem, index : int):
	displayLabels[index].text = item.NAME
