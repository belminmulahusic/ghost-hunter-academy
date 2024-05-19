extends Node2D

class_name Room

var base_temperature : float
var ghost_spawnpoint : Vector2


func _init(base_temp : float, ghost_spawn : Vector2) -> void:
	self.base_temperature = base_temp
	self.ghost_spawnpoint = ghost_spawn


