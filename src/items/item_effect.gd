## The base class for item effects
class_name ItemEffect
extends Node

var placed_item: PlaceItem
var item: Item

## Is called when a placed item gets picked up
func on_pickup() -> void:
	return

## Is called when a usable item is used or inside the process of an placed item.
## Returns true if the effect could successfully be executed
func execute() -> bool:
	return false
