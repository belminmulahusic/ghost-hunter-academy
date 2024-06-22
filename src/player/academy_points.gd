class_name AcademyPoints
extends Node

@export var value: float


func add(_value: float) -> bool:
	if value + _value >= 0:
		value += _value
		Global.academy_points_updated.emit()
		return true
	return false

func sub(_value: float) -> bool:
	return add(-_value)
