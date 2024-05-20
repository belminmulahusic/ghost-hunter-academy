extends Node2D

class_name Room

var base_temperature : float
var current_temperature : float
var ghost_spawnpoint : Vector2
var area : Area2D


func _init(base_temp : float, ghost_spawn : Vector2, area : Area2D) -> void:
	self.current_temperature = base_temp
	self.base_temperature = base_temp
	self.ghost_spawnpoint = ghost_spawn
	self.area = area

