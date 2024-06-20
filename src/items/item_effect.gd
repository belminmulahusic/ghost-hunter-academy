class_name ItemEffect
extends Node

var placed_item: PlaceItem
var item: Item

func consume() -> bool:
	return false

func on_pickup() -> void:
	return

func execute() -> bool:
	return false
