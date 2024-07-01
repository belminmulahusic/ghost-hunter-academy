class_name GhostData
extends Resource

@export_group("Ghost Information")
@export var name: String
@export var aggro_multiplier: float
@export var temperature: Vector2
@export var exorcism_item: int
@export var description: String

@export_group("Evidences")
@export var is_emf5 := false
@export var is_writing := false
@export var is_ouija := false


func _init(
	_name: String = "",
	_aggro_multiplier: float = 1,
	temp: Vector2 = Vector2.ZERO,
	_exorcism_item: int = -1,
	_description: String = "",
	_is_emf5: bool = false,
	_is_writing: bool = false,
	_is_ouija: bool = false
) -> void:
	self.name = _name
	self.aggro_multiplier = _aggro_multiplier
	self.temperature = temp
	self.exorcism_item = _exorcism_item
	self.description = _description

	self.is_emf5 = _is_emf5
	self.is_writing = _is_writing
	self.is_ouija = _is_ouija


func is_freezing() -> bool:
	return temperature.y < 0

func is_heating() -> bool:
	return temperature.x > 35
