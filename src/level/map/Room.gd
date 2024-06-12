class_name Room
extends Node2D

var base_temperature: float
var current_temperature: float
var ghost_spawnpoint: Vector2
var area: Area2D
var item_spots: Array[Node]


func _init(
	base_temp: float, ghost_spawn: Vector2, _area: Area2D, _item_spots: Array[Node]
) -> void:
	self.current_temperature = base_temp
	self.base_temperature = base_temp
	self.ghost_spawnpoint = ghost_spawn
	self.area = _area
	self.item_spots = _item_spots
