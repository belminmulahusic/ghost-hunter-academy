class_name Ghost

# Ghost Information
var name: String
var base_speed := 10
var base_aggro := 1.0
var hunt_speed := 20
var aggro_multiplier : float
var speed_multiplier : float

# Evidences
var is_emf5 := false
var is_freezing := false
var is_writing := false
var is_UV := false


func _init(name: String, aggro_multiplier: float, speed_multiplier: float) -> void:
	self.name = name
	self.aggro_multiplier = aggro_multiplier
	self.speed_multiplier = speed_multiplier
	
# More functions will be added in Sprint 2 when needed
