class_name Ghost

# Ghost Information
var name: String
var base_speed := 10
var base_aggro := 1.0
var hunt_speed := 20
var aggro_multiplier: float
var speed_multiplier: float
var temperature: Vector2

var exorcism_item: String

# Evidences
var is_emf5 := false
var is_freezing := false
var is_heating := false
var is_writing := false
var is_uv := false
#TODO for testing true
var is_ouija := true

func _init(
	_name: String, _aggro_multiplier: float, _speed_multiplier: float, temp: Vector2
) -> void:
	self.name = _name
	self.aggro_multiplier = _aggro_multiplier
	self.speed_multiplier = _speed_multiplier
	self.temperature = temp
	self.is_freezing = temp.y < 0
	self.is_heating = temp.x > 35
# More functions will be added in Sprint 2 when needed
